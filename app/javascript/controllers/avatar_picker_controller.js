import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "current", "previousPreview", "nextPreview", "label"]
  static values = {
    avatars: Array,
    selected: String
  }

  connect() {
    this.index = this.avatarsValue.findIndex((avatar) => avatar.key === this.selectedValue)
    if (this.index < 0) this.index = 0
    this.render()
  }

  previous() {
    this.index = (this.index - 1 + this.avatarsValue.length) % this.avatarsValue.length
    this.render()
  }

  next() {
    this.index = (this.index + 1) % this.avatarsValue.length
    this.render()
  }

  render() {
    const current = this.avatarsValue[this.index]
    const previous = this.avatarsValue[(this.index - 1 + this.avatarsValue.length) % this.avatarsValue.length]
    const next = this.avatarsValue[(this.index + 1) % this.avatarsValue.length]

    this.inputTarget.value = current.key
    this.currentTarget.textContent = current.emoji
    this.previousPreviewTarget.textContent = previous.emoji
    this.nextPreviewTarget.textContent = next.emoji
    if (this.hasLabelTarget) this.labelTarget.textContent = current.label
  }
}
