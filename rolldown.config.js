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
