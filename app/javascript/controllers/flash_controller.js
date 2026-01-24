import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    // Automatically close after 5 seconds
    setTimeout(() => {
      this.close()
    }, 5000)
  }

  close(event) {
    if (event) event.preventDefault()
    
    // Slide out animation
    this.element.style.opacity = "0"
    this.element.style.transform = "translateX(50px)"
    
    // Remove from DOM after animation completes
    setTimeout(() => {
      this.element.remove()
    }, 300)
  }
}
