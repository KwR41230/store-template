import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  submit() {
    // Store the input element's ID and form ID to find it again after updates
    const focusedElement = document.activeElement
    const inputId = focusedElement.id || null
    const formId = this.element.id || null
    
    // Submit the form
    this.element.requestSubmit()
    
    // Use a small delay and requestAnimationFrame to ensure all Turbo updates are done
    requestAnimationFrame(() => {
      setTimeout(() => {
        // Try to find and focus the input by ID first, then by falling back to the stored reference
        let inputToFocus = null
        
        if (inputId) {
          inputToFocus = document.getElementById(inputId)
        }
        
        if (!inputToFocus && focusedElement && focusedElement.isConnected) {
          inputToFocus = focusedElement
        }
        
        if (inputToFocus) {
          inputToFocus.focus()
        }
      }, 10)
    })
  }
}
