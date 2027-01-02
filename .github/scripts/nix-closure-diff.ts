import { bytes, table, write } from './shared/format.ts'

const COMMENT_LIMIT = 60000

type Version = { name: string | null }

type Package = {
	name: string
	status: string
	versions: { kind: string; old?: Version; new?: Version; version?: Version }[]
}

type Diff = { diffs: Package[]; size_old: number; size_new: number }

// `1.16.6-lib` -> `1.16.6`
function strip(version?: Version) {
	return version?.name?.replace(/([-_][a-z]+)+$/, '')
}

function updateType(from: string, to: string) {
	const [a, b] = [from, to].map((version) => (version.match(/^\d+(\.\d+)*/)?.[0] ?? '').split('.').map(Number)) as [number[], number[]]
	const index = Array.from({ length: Math.max(a.length, b.length) }).findIndex((_, i) => (a[i] ?? 0) !== (b[i] ?? 0))

	if (index === -1) return 'patch'
	if ((a[index] ?? 0) > (b[index] ?? 0)) return 'rollback'
	return ['major', 'minor'][index] ?? 'patch'
}

function delta(value: number) {
	return value === 0 ? '0 B' : `${value > 0 ? '+' : '-'}${bytes(Math.abs(value))}`
}

async function diff(from: string, to: string): Promise<Diff> {
	const result = await new Deno.Command('dix', { args: ['diff', '--output=json', from, to], stderr: 'inherit' }).output()
	if (!result.success) throw new Error(`dix exited with ${result.code}`)

	return JSON.parse(new TextDecoder().decode(result.stdout))
}

function changes({ name, status, versions }: Package) {
	return versions.flatMap(({ kind, ...version }) => {
		const [from, to, only] = [version.old, version.new, version.version].map(strip)

		if (from && to && from !== to) return [[name, updateType(from, to), `\`${from}\` → \`${to}\``]]
		if (only && (status === 'Added' || status === 'Removed')) return [[name, kind, `\`${only}\``]]

		return []
	})
}

const [previous = 'previous', current = 'current', destination = 'comment.md'] = Deno.args
const files = (await Array.fromAsync(Deno.readDir(current))).map((entry) => entry.name).toSorted()
const updates = new Map<string, string[]>()
const totals: string[][] = []

for (const file of files) {
	if (!await Deno.stat(`${previous}/${file}`).catch(() => null)) continue

	const { diffs, size_old, size_new } = await diff(`${previous}/${file}`, `${current}/${file}`)
	totals.push([file.replace(/\.json$/, ''), `${bytes(size_old)} → ${bytes(size_new)}`, delta(size_new - size_old)])

	for (const row of diffs.filter(({ name }) => !name.startsWith('nixos-system-')).flatMap(changes)) {
		updates.set(row.join(), row)
	}
}

function render(rows: string[][], notice: string[] = []) {
	const packages = ['This PR contains the following package updates:', '', table(['Package', 'Update', 'Change'], rows, [0, 1, 2])]

	return [
		...(rows.length > 0 ? packages : ['This PR contains no package updates.']),
		'',
		...notice,
		table(['Profile', 'Closure size', 'Size'], totals, [0, 1]),
	].join('\n')
}

if (totals.length > 0) {
	const rows = [...updates.values()].toSorted(([a = ''], [b = '']) => a.localeCompare(b))
	const full = render(rows)
	let shown = rows.length

	while (render(rows.slice(0, shown)).length > COMMENT_LIMIT) shown--

	const run = ['GITHUB_SERVER_URL', 'GITHUB_REPOSITORY', 'GITHUB_RUN_ID'].map((key) => Deno.env.get(key))
	const notice = [
		'> [!NOTE]',
		`> Only ${shown} of ${rows.length} package updates are shown due to the comment length limit. See the [CI run](${run[0]}/${run[1]}/actions/runs/${run[2]}) for the full list.`,
		'',
	]

	await write(full)
	await Deno.writeTextFile(destination, shown < rows.length ? render(rows.slice(0, shown), notice) : full)
}
