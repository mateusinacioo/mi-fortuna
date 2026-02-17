import { Controller } from "@hotwired/stimulus"
import { formatBRL } from "utils/currency"

export default class extends Controller {
  static targets = [
    "modal", "form", "method", "id", "name", "value", "receivedDate",
    "recurring", "recurringFields", "recurringCount", "recurringInterval"
  ]

  open(event) {
    const { id, name, value, receivedDate } = event.params

    this.formTarget.reset()
    this.idTarget.value = id || ""
    this.nameTarget.value = name || ""
    this.valueTarget.value = value ? formatBRL(value) : ""
    this.receivedDateTarget.value = receivedDate || new Date().toISOString().split("T")[0]

    // Reset recurring fields
    this.recurringTarget.checked = false
    this.recurringFieldsTarget.classList.add("hidden")

    this.methodTarget.value = id ? "patch" : "post"
    this.formTarget.action = id ? `/receitas/${id}` : "/receitas"

    this.modalTarget.classList.remove("hidden")
    this.nameTarget.focus()
  }

  close() {
    this.modalTarget.classList.add("hidden")
  }

  closeOnEscape(event) {
    if (event.key === "Escape") {
      this.close()
    }
  }

  closeOnOverlay(event) {
    if (event.target === event.currentTarget) {
      this.close()
    }
  }

  toggleRecurring() {
    if (this.recurringTarget.checked) {
      this.recurringFieldsTarget.classList.remove("hidden")
    } else {
      this.recurringFieldsTarget.classList.add("hidden")
    }
  }
}
