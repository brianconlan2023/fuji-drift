import type { MapChoice } from './mapMenu.ts'

// Phones, foldables, and tablets launch directly into the interactive map & touch controls.
document.querySelector('#mobile-notice')?.remove()

// Give the aerial photograph priority over the much larger driving assets.
async function warmScene(signal: AbortSignal) {
  const connection = (navigator as Navigator & { connection?: { saveData: boolean } }).connection
  if (connection?.saveData) return
  await document.querySelector<HTMLImageElement>('#aerial img')!.decode()
  if (signal.aborted) return
  const { preloadScene } = await import('./materials.ts')
  await preloadScene(signal)
}

const [{ showMap }, { sound }] = await Promise.all([import('./mapMenu.ts'), import('./sound.ts')])
const audio = sound()
let first: MapChoice | undefined
if (!location.hash || location.hash === '#map') {
  const loading = document.querySelector('#loading')!
  loading.remove()
  const menu = showMap(0, audio)
  const preload = new AbortController()
  void warmScene(preload.signal).catch(() => { /* Play can load on demand. */ })
  first = await menu
  preload.abort()
  document.body.append(loading)
}

// A tap on W can end while the world is loading. Keep a held accelerator
// through the handoff, but never start a drive with a stuck key.
const events = new AbortController()
if (first && 'key' in first) {
  const press = first
  window.addEventListener('keyup', e => {
    if (e.code === press.key.code) press.held = false
  }, { signal: events.signal })
  window.addEventListener('blur', () => { press.held = false }, { signal: events.signal })
}
const { startGame } = await import('./main.ts')
events.abort()
await startGame(audio, first)
