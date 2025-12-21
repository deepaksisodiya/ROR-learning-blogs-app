import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["content", "button"]

  connect() {
    console.log("Post preview controller connected!")
    // Start with content hidden and add smooth transitions
    this.contentTarget.style.display = "none"
    this.contentTarget.style.transition = "all 0.3s ease"
    this.contentTarget.style.opacity = "0"
  }

  toggle() {
    if (this.contentTarget.style.display === "none") {
      // Show content with fade-in animation
      this.contentTarget.style.display = "block"
      setTimeout(() => {
        this.contentTarget.style.opacity = "1"
      }, 10)
      this.buttonTarget.textContent = "Hide Preview"
      this.buttonTarget.style.background = "#dc3545" // Red when showing
    } else {
      // Hide content with fade-out animation
      this.contentTarget.style.opacity = "0"
      setTimeout(() => {
        this.contentTarget.style.display = "none"
      }, 300)
      this.buttonTarget.textContent = "Show Preview"
      this.buttonTarget.style.background = "#28a745" // Green when hidden
    }
  }
}