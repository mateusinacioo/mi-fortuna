import { Controller } from "@hotwired/stimulus"
import { maskCurrency, parseBRL } from "utils/currency"

export default class extends Controller {
  static targets = [
    "modal", "form", "id", "method",
    "name", "brandSelect", "accountSelect", "creditLimit",
    "closingDay", "dueDay"
  ]

  connect() {
    this.creditLimitTarget.addEventListener("input", this.formatCurrency.bind(this))
    this.creditLimitTarget.addEventListener("focus", this.clearIfZero.bind(this))
  }

  open(event) {
    const params = event.params || {}

    this.formTarget.reset()

    if (params.id) {
      this.idTarget.value = params.id
      this.methodTarget.value = "patch"
      this.formTarget.action = `/cartoes/${params.id}`
      this.nameTarget.value = params.name || ""
      this.setIconSelect(this.accountSelectTarget, params.accountId || "")
      this.creditLimitTarget.value = params.creditLimit ? this.formatValue(params.creditLimit) : ""
      this.closingDayTarget.value = params.closingDay || ""
      this.dueDayTarget.value = params.dueDay || ""
    } else {
      this.idTarget.value = ""
      this.methodTarget.value = "post"
      this.formTarget.action = "/cartoes"
      this.setIconSelect(this.accountSelectTarget, "")
    }

    // Set brand icon select value
    this.setIconSelect(this.brandSelectTarget, params.brand || "")

    this.modalTarget.classList.remove("hidden")
    this.nameTarget.focus()
  }

  setIconSelect(container, value) {
    const el = container.querySelector("[data-controller='icon-select']")
    if (el) {
      const ctrl = this.application.getControllerForElementAndIdentifier(el, "icon-select")
      if (ctrl) ctrl.setValue(value)
    }
  }

  close() {
    this.modalTarget.classList.add("hidden")
  }

  closeOnEscape(event) {
    if (event.key === "Escape") this.close()
  }

  closeOnOverlay(event) {
    if (event.target === event.currentTarget) this.close()
  }

  formatCurrency(event) {
    const value = event.target.value
    if (!value) return
    event.target.value = maskCurrency(value)
  }

  clearIfZero(event) {
    if (event.target.value === "0,00") {
      event.target.value = ""
    }
  }

  formatValue(value) {
    const num = parseFloat(value) || 0
    return num.toLocaleString("pt-BR", {
      minimumFractionDigits: 2,
      maximumFractionDigits: 2
    })
  }

  submitForm(event) {
    const rawValue = parseBRL(this.creditLimitTarget.value)
    this.creditLimitTarget.value = rawValue
  }
}
