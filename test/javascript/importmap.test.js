import { afterEach, describe, expect, it } from "vitest"

import turboPower from "../../app/assets/javascripts/turbo_power.esm.js?raw"
import turboRails from "../../node_modules/@hotwired/turbo-rails/app/assets/javascripts/turbo.js?raw"
import turbo from "../../node_modules/@hotwired/turbo/dist/turbo.es2017-esm.js?raw"

const stream = `<turbo-stream action="add_css_class" target="element" classes="active"><template></template></turbo-stream>`

const moduleUrl = (source) => URL.createObjectURL(new Blob([source], { type: "text/javascript" }))

async function visitPage(pins, script) {
  const imports = Object.fromEntries(Object.entries(pins).map(([name, source]) => [name, moduleUrl(source)]))
  const page = document.createElement("iframe")

  const result = new Promise((resolve, reject) => {
    window.addEventListener("message", ({ source, data }) => {
      if (source !== page.contentWindow) return
      data === "ready" ? resolve(page.contentDocument) : reject(new Error(data.error))
    })
  })

  page.srcdoc = `
    <!DOCTYPE html>
    <script>window.addEventListener("error", (event) => parent.postMessage({ error: event.message }, "*"))</script>
    <script type="importmap">${JSON.stringify({ imports })}</script>
    <div id="element"></div>
    <script type="module">
      ${script}
      parent.postMessage("ready", "*")
    </script>
  `
  document.body.append(page)

  return result
}

describe("turbo_power.esm.js in an import map", () => {
  afterEach(() => document.querySelectorAll("iframe").forEach((page) => page.remove()))

  it("works with the pins of a stock Rails app", async () => {
    const page = await visitPage({ "turbo_power": turboPower, "@hotwired/turbo-rails": turboRails }, `
      import { Turbo } from "@hotwired/turbo-rails"
      import TurboPower from "turbo_power"

      TurboPower.initialize(Turbo.StreamActions)
    `)

    page.body.insertAdjacentHTML("beforeend", stream)

    await expect.poll(() => page.querySelector("#element").className).toBe("active")
  })

  it("works with the namespace import of @hotwired/turbo", async () => {
    const page = await visitPage({ "turbo_power": turboPower, "@hotwired/turbo": turbo }, `
      import * as Turbo from "@hotwired/turbo"
      import TurboPower from "turbo_power"

      TurboPower.initialize(Turbo.StreamActions)
    `)

    page.body.insertAdjacentHTML("beforeend", stream)

    await expect.poll(() => page.querySelector("#element").className).toBe("active")
  })

  it("works with the StreamActions import of @hotwired/turbo", async () => {
    const page = await visitPage({ "turbo_power": turboPower, "@hotwired/turbo": turbo }, `
      import { StreamActions } from "@hotwired/turbo"
      import TurboPower from "turbo_power"

      TurboPower.initialize(StreamActions)
    `)

    page.body.insertAdjacentHTML("beforeend", stream)

    await expect.poll(() => page.querySelector("#element").className).toBe("active")
  })

  it("registers single actions", async () => {
    const page = await visitPage({ "turbo_power": turboPower, "@hotwired/turbo-rails": turboRails }, `
      import { Turbo } from "@hotwired/turbo-rails"
      import TurboPower, { AttributeActions } from "turbo_power"

      TurboPower.initialize(Turbo.StreamActions, { add_css_class: AttributeActions.add_css_class })
    `)

    page.body.insertAdjacentHTML("beforeend", stream)

    await expect.poll(() => page.querySelector("#element").className).toBe("active")
    expect(page.defaultView.Turbo.StreamActions).not.toHaveProperty("remove_css_class")
  })
})
