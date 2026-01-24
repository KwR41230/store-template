import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["drawer"]

  connect() {
    // Listen for custom "open-cart" event on the document
    document.addEventListener("open-cart", this.open.bind(this))
  }

  open(event) {
    if (event) event.preventDefault()
    this.element.classList.add("open")
  }

  close(event) {
    if (event) event.preventDefault()
    this.element.classList.remove("open")
  }
}
