import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    basePath: String,
    year: Number,
    month: Number
  }

  previous() {
    this.navigate(-1)
  }

  next() {
    this.navigate(1)
  }

  navigate(delta) {
    let month = this.monthValue + delta
    let year = this.yearValue

    if (month < 1) {
      month = 12
      year -= 1
    } else if (month > 12) {
      month = 1
      year += 1
    }

    window.location.href = `${this.basePathValue}?year=${year}&month=${month}`
  }

  goToMonth(event) {
    const month = parseInt(event.currentTarget.dataset.month)
    const year = parseInt(event.currentTarget.dataset.year)
    window.location.href = `${this.basePathValue}?year=${year}&month=${month}`
  }

  changeYear(event) {
    const year = parseInt(event.target.value)
    window.location.href = `${this.basePathValue}?year=${year}&month=${this.monthValue}`
  }
}
