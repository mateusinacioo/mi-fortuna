import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modal", "form", "id", "name", "statusActive", "statusInactive", "errors"]

  open(event) {
    const { id, name, status } = event.params

    this.resetForm()
    this.idTarget.value = id || ""
    this.nameTarget.value = name || ""

    if (status === "inactive") {
      this.statusInactiveTarget.checked = true
    } else {
      this.statusActiveTarget.checked = true
    }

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

  async submit(event) {
    event.preventDefault()

    const id = this.idTarget.value
    const isEdit = id !== ""
    const url = isEdit ? `/categorias/${id}` : "/categorias"
    const method = isEdit ? "PATCH" : "POST"

    try {
      const response = await fetch(url, {
        method: method,
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
          "Accept": "application/json"
        },
        body: JSON.stringify({
          category: {
            name: this.nameTarget.value,
            status: this.getSelectedStatus()
          }
        })
      })

      const data = await response.json()

      if (response.ok) {
        window.location.reload()
      } else {
        this.showErrors(data.errors)
      }
    } catch (error) {
      this.showErrors(["Erro ao salvar categoria"])
    }
  }

  getSelectedStatus() {
    return this.statusActiveTarget.checked ? "active" : "inactive"
  }

  showErrors(errors) {
    this.errorsTarget.querySelector("p").textContent = errors.join(", ")
    this.errorsTarget.classList.remove("hidden")
  }

  resetForm() {
    this.formTarget.reset()
    this.errorsTarget.classList.add("hidden")
    this.statusActiveTarget.checked = true
  }
}
