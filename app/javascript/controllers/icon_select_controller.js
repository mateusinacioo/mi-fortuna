import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button", "dropdown", "hiddenInput", "selectedIcon", "selectedText", "search"]
  static values = { open: Boolean }

  connect() {
    this.openValue = false
    this.clickOutsideHandler = this.clickOutside.bind(this)
    document.addEventListener("click", this.clickOutsideHandler)
  }

  disconnect() {
    document.removeEventListener("click", this.clickOutsideHandler)
  }

  toggle(event) {
    event.stopPropagation()
    this.openValue = !this.openValue
    this.dropdownTarget.classList.toggle("hidden", !this.openValue)
    if (this.openValue && this.hasSearchTarget) {
      this.searchTarget.value = ""
      this.searchTarget.focus()
      this.filterOptions("")
    }
  }

  select(event) {
    const option = event.currentTarget
    const value = option.dataset.value
    const label = option.dataset.label
    const icon = option.dataset.icon

    this.hiddenInputTarget.value = value

    if (icon && this.hasSelectedIconTarget) {
      this.selectedIconTarget.src = icon
      this.selectedIconTarget.classList.remove("hidden")
    } else if (this.hasSelectedIconTarget) {
      this.selectedIconTarget.classList.add("hidden")
    }

    if (this.hasSelectedTextTarget) {
      this.selectedTextTarget.textContent = label || "Selecione"
    }

    this.close()

    // Dispatch custom event for parent controllers to listen
    this.element.dispatchEvent(new CustomEvent("icon-select:change", {
      detail: { value, label, icon },
      bubbles: true
    }))
  }

  filter(event) {
    this.filterOptions(event.target.value)
  }

  filterOptions(term) {
    const normalizedTerm = term.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "")
    const options = this.dropdownTarget.querySelectorAll("[data-option]")

    options.forEach(option => {
      const label = (option.dataset.label || "").toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "")
      option.classList.toggle("hidden", normalizedTerm && !label.includes(normalizedTerm))
    })
  }

  close() {
    this.openValue = false
    this.dropdownTarget.classList.add("hidden")
  }

  clickOutside(event) {
    if (!this.element.contains(event.target)) {
      this.close()
    }
  }

  // Set value programmatically (for modal edit)
  setValue(value) {
    this.hiddenInputTarget.value = value || ""

    if (!value) {
      if (this.hasSelectedIconTarget) this.selectedIconTarget.classList.add("hidden")
      if (this.hasSelectedTextTarget) this.selectedTextTarget.textContent = this.element.dataset.placeholder || "Selecione"
      return
    }

    const option = this.dropdownTarget.querySelector(`[data-value="${value}"]`)
    if (option) {
      const label = option.dataset.label
      const icon = option.dataset.icon

      if (icon && this.hasSelectedIconTarget) {
        this.selectedIconTarget.src = icon
        this.selectedIconTarget.classList.remove("hidden")
      }
      if (this.hasSelectedTextTarget) {
        this.selectedTextTarget.textContent = label
      }
    }
  }
}
