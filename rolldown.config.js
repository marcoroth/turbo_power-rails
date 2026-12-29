// The app already loads Turbo through `@hotwired/turbo-rails`, and the import map of a
// stock Rails app has no pin for `@hotwired/turbo`. Leaving the import out keeps the app
// from failing to resolve it, or from loading Turbo a second time.
const withoutTurbo = {
  name: "without-turbo",
  resolveId(source) {
    return source === "@hotwired/turbo" ? "\0turbo" : null
  },
  load(id) {
    return id === "\0turbo" ? { code: "", moduleSideEffects: false } : null
  }
}

export default [
  {
    input: "turbo_power",
    output: [
      {
        file: "app/assets/javascripts/turbo_power.esm.js",
        format: "esm",
        sourcemap: true,
        minify: true
      }
    ],
    plugins: [withoutTurbo],
    platform: "browser"
  }
]
