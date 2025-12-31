import { Controller } from "@hotwired/stimulus"
import { maskCurrency, parseBRL } from "utils/currency"

export default class extends Controller {
  connect() {
    this.element.addEventListener("input", this.format.bind(this))
    this.element.addEventListener("blur", this.formatOnBlur.bind(this))
    this.element.addEventListener("focus", this.clearIfZero.bind(this))
  }

  format(event) {
    const value = event.target.value

    // Se estiver vazio, mantém vazio
    if (!value) return

    // Aplica máscara de moeda
    event.target.value = maskCurrency(value)
  }

  formatOnBlur(event) {
    if (event.target.value === "" || event.target.value === "0,00") {
      event.target.value = ""
    }
  }

  // Limpa o campo se o valor for 0,00 quando recebe foco
  clearIfZero(event) {
    if (event.target.value === "0,00") {
      event.target.value = ""
    }
  }

  // Método público para obter o valor numérico
  getNumericValue() {
    return parseBRL(this.element.value)
  }
}
