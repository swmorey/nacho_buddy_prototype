import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static classes = ["visible"]
  static values = { delay: { type: Number, default: 2000 } }

  connect() {
    this.timeout = setTimeout(() => {
      this.element.classList.remove("pointer-events-none", "opacity-0", "translate-y-2")
      this.element.classList.add(...this.visibleClasses)
    }, this.delayValue)
  }

  disconnect() {
    clearTimeout(this.timeout)
  }
}
