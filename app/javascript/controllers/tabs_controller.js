import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "panel"]
  static values = { active: { type: Number, default: 0 } }

  connect() {
    this.showTab(this.activeValue)
  }

  select(event) {
    const index = parseInt(event.currentTarget.dataset.tabIndex)
    this.activeValue = index
    this.showTab(index)
  }

  showTab(index) {
    this.tabTargets.forEach((tab, i) => {
      if (i === index) {
        tab.classList.add("bg-green-500", "text-white")
        tab.classList.remove("text-gray-600")
      } else {
        tab.classList.remove("bg-green-500", "text-white")
        tab.classList.add("text-gray-600")
      }
    })

    this.panelTargets.forEach((panel, i) => {
      if (i === index) {
        panel.classList.remove("hidden")
      } else {
        panel.classList.add("hidden")
      }
    })
  }
}
