import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modal", "form", "id", "name", "dueDay", "method"]

  open(event) {
    const { id, name, dueDay } = event.params

    this.formTarget.reset()
    this.idTarget.value = id || ""
    this.nameTarget.value = name || ""
    this.dueDayTarget.value = dueDay || ""
    this.methodTarget.value = id ? "patch" : "post"
    this.formTarget.action = id ? `/cartoes/${id}` : "/cartoes"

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
}
