import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["select", "summary"]

  connect() {
    this.render()
  }

  render() {
    if (!this.hasSummaryTarget) return

    const pills = this.selectTargets
      .map((select) => select.selectedOptions[0]?.textContent?.trim())
      .filter(Boolean)
      .map((label) => `<span class="rounded-full bg-white px-3 py-1.5 text-xs font-semibold text-slate-700 shadow-sm ring-1 ring-[#f3dec9]">${this.escape(label)}</span>`)

    this.summaryTarget.innerHTML = pills.join("")
  }

  escape(value) {
    return value
      .replaceAll("&", "&amp;")
      .replaceAll("<", "&lt;")
      .replaceAll(">", "&gt;")
      .replaceAll('"', "&quot;")
      .replaceAll("'", "&#39;")
  }
}
