import { Controller } from "@hotwired/stimulus"
import { formatBRL, parseBRL } from "utils/currency"

export default class extends Controller {
  static targets = ["modal", "form", "id", "name", "value", "errors"]

  open(event) {
    const { id, name, value } = event.params

    this.resetForm()
    this.idTarget.value = id || ""
    this.nameTarget.value = name || ""

    // Formata o valor para exibição (ex: 2500.0 -> 2.500,00)
    this.valueTarget.value = value ? formatBRL(value) : ""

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
    const url = isEdit ? `/receitas/${id}` : "/receitas"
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
          income: {
            name: this.nameTarget.value,
            value: parseBRL(this.valueTarget.value)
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
      this.showErrors(["Erro ao salvar receita"])
    }
  }

  showErrors(errors) {
    this.errorsTarget.querySelector("p").textContent = errors.join(", ")
    this.errorsTarget.classList.remove("hidden")
  }

  resetForm() {
    this.formTarget.reset()
    this.errorsTarget.classList.add("hidden")
  }
}
