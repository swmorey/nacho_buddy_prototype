import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { fallbackUrl: String }

  back(event) {
    this.navigate(event, "back")
  }

  forward(event) {
    this.navigate(event, "forward")
  }

  navigate(event, direction) {
    if (window.history.length <= 1) return

    event.preventDefault()

    if (direction === "forward") {
      window.history.forward()
    } else {
      window.history.back()
    }
  }
}
