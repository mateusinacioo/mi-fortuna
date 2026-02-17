import { Controller } from "@hotwired/stimulus"
import { maskCurrency, parseBRL } from "utils/currency"

export default class extends Controller {
  static targets = [
    "modal", "form", "method", "id",
    "name", "value", "category", "purchaseDate", "status",
    "recurring", "recurringFields", "recurringCount", "recurringInterval"
  ]

  connect() {
    this.valueTarget.addEventListener("input", this.formatCurrency.bind(this))
    this.valueTarget.addEventListener("focus", this.clearIfZero.bind(this))
  }

  open(event) {
    const params = event.params || {}

    this.formTarget.reset()
    this.recurringFieldsTarget.classList.add("hidden")

    if (params.id) {
      this.idTarget.value = params.id
      this.methodTarget.value = "patch"
      this.formTarget.action = `/despesas/${params.id}`
      this.nameTarget.value = params.name || ""
      this.valueTarget.value = params.value ? this.formatValue(params.value) : ""
      this.categoryTarget.value = params.categoryId || ""
      this.purchaseDateTarget.value = params.purchaseDate || ""
      this.statusTarget.value = params.status || "paid"
      this.recurringTarget.checked = false
    } else {
      this.idTarget.value = ""
      this.methodTarget.value = "post"
      this.formTarget.action = "/despesas"
      this.purchaseDateTarget.value = new Date().toISOString().split("T")[0]
      this.statusTarget.value = "paid"
    }

    this.modalTarget.classList.remove("hidden")
    this.nameTarget.focus()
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

  toggleRecurring() {
    if (this.recurringTarget.checked) {
      this.recurringFieldsTarget.classList.remove("hidden")
    } else {
      this.recurringFieldsTarget.classList.add("hidden")
    }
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
    // Convert BRL format to decimal before submit
    const rawValue = parseBRL(this.valueTarget.value)
    this.valueTarget.value = rawValue
  }
}
