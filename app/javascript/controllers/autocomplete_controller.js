import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  // static targets = ["input", "results"]

  // search() {
  //   clearTimeout(this.timeout)
  //   this.timeout = setTimeout(() => this.fetchResults(), 250)
  // }

  // async fetchResults() {
  //   const query = this.inputTarget.value.trim()
  //   if (query.length < 2) {
  //     this.resultsTarget.innerHTML = ""
  //     return
  //   }
  //   const response = await fetch(`/foods/autocomplete?query=${encodeURIComponent(query)}`)
  //   this.resultsTarget.innerHTML = await response.text()
  // }

  // escapeHtml(value) {
  //   const div = document.createElement("div")
  //   div.textContent = value
  //   return div.innerHTML
  // }

  static targets = ["input"]
  search() {
    clearTimeout(this.timeout)
    this.timeout = setTimeout(() => this.inputTarget.form.requestSubmit(), 250)
  }
}