import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  filter(event) {
    const status = event.target.value
    const searchParams = new URLSearchParams(window.location.search)

    if (status) {
      searchParams.set("status", status)
    } else {
      searchParams.delete("status")
    }

    window.location.search = searchParams.toString()
  }
}
