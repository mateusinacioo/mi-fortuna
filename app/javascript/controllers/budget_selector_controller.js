import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["month", "year"]
  static values = { basePath: String }

  changeDate() {
    const month = this.monthTarget.value
    const year = this.yearTarget.value
    window.location.href = `${this.basePathValue}?year=${year}&month=${month}`
  }
}
