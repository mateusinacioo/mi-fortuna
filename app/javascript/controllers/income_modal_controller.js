import { Controller } from "@hotwired/stimulus"
import { formatBRL } from "utils/currency"

export default class extends Controller {
  static targets = [
    "modal", "form", "method", "id", "name", "value", "receivedDate",
    "accountSelect",
    "recurring", "recurringFields", "recurringCount", "recurringInterval"
  ]

  open(event) {
    const { id, name, value, receivedDate, accountId } = event.params

    this.formTarget.reset()
    this.idTarget.value = id || ""
    this.nameTarget.value = name || ""
    this.valueTarget.value = value ? formatBRL(value) : ""
    this.receivedDateTarget.value = receivedDate || new Date().toISOString().split("T")[0]

    // Set account icon select value
    this.setIconSelect(this.accountSelectTarget, accountId || "")

    // Reset recurring fields
    this.recurringTarget.checked = false
    this.recurringFieldsTarget.classList.add("hidden")

    this.methodTarget.value = id ? "patch" : "post"
    this.formTarget.action = id ? `/receitas/${id}` : "/receitas"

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
