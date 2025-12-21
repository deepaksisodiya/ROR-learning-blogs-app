import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["input", "counter", "warning"];

  static values = { maxLength: Number };

  connect() {
    console.log("character counter connected");
    this.updateCounter();
  }

  updateCount() {
    // Fix 1: Add const and fix spelling
    const currentTextLength = this.inputTarget.value.length;

    // Fix 2: Use correct variable name
    const remaining = this.maxLengthValue - currentTextLength;

    // Fix 3: Show the remaining count
    this.counterTarget.textContent = `${remaining} characters remaining`;

    // Fix 4: Complete the conditional logic
    if (remaining < 0) {
      this.warningTarget.style.display = "block"; // Show warning
      this.counterTarget.style.color = "red"; // Red text
    } else {
      this.warningTarget.style.display = "none"; // Hide warning
      this.counterTarget.style.color = "green"; // Green text
    }
  }
}
