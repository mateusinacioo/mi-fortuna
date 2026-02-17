import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modal", "form", "id", "name", "accountType", "iconSelect", "method"]

  connect() {
    // Listen for icon-select changes to auto-fill name
    this.element.addEventListener("icon-select:change", this.onBankSelected.bind(this))
  }

  open(event) {
    const { id, name, accountType, icon } = event.params

    this.formTarget.reset()
    this.idTarget.value = id || ""
    this.nameTarget.value = name || ""
    this.accountTypeTarget.value = accountType || ""
    this.methodTarget.value = id ? "patch" : "post"
    this.formTarget.action = id ? `/contas/${id}` : "/contas"

    // Set icon select value
    const iconSelectController = this.iconSelectTarget.querySelector("[data-controller='icon-select']")
    if (iconSelectController) {
      const ctrl = this.application.getControllerForElementAndIdentifier(iconSelectController, "icon-select")
      if (ctrl) ctrl.setValue(icon || "")
    }

    this.modalTarget.classList.remove("hidden")
    this.nameTarget.focus()
  }

  onBankSelected(event) {
    const { label } = event.detail
    // Auto-fill name if empty
    if (label && !this.nameTarget.value) {
      this.nameTarget.value = label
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
}
