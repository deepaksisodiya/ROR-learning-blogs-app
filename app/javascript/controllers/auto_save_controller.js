import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["titleField", "contentField", "status", "publishedField"];
  static values = {
    postId: String,
    saveUrl: String,
  };

  connect() {
    console.log("Auto-save controller connected!");
    console.log("Post ID:", this.postIdValue);
    console.log("Save URL:", this.saveUrlValue);

    // Your task: implement these calls
    this.loadSavedData();
    this.startAutoSave();
  }

  disconnect() {
    // Clean up timer when controller disconnects
    if (this.saveTimer) {
      clearInterval(this.saveTimer);
    }
  }

  loadSavedData() {
    const saved = localStorage.getItem(`draft_${this.postIdValue}`);

    if (saved) {
      const data = JSON.parse(saved);
      this.titleFieldTarget.value = data.title || "";
      this.contentFieldTarget.value = data.content || "";
      this.publishedFieldTarget.checked = data.published || false; // Add this lin
      console.log("Restored draft from:", data.timestamp);
    }
  }

  startAutoSave() {
    this.saveTimer = setInterval(() => {
      console.log("Auto-save timer fired!");
      this.saveToLocalStorage();
    }, 10000); // Save every 10 seconds
  }

  showSaveStatus(message, type = "info") {
    this.statusTarget.textContent = message;
    this.statusTarget.style.display = "block";

    if (type === "success") {
      this.statusTarget.style.backgroundColor = "#d4edda";
      this.statusTarget.style.color = "#155724";
    } else if (type === "error") {
      this.statusTarget.style.backgroundColor = "#f8d7da";
      this.statusTarget.style.color = "#721c24";
    } else {
      this.statusTarget.style.backgroundColor = "#d1ecf1";
      this.statusTarget.style.color = "#0c5460";
    }

    // Hide after 3 seconds
    setTimeout(() => {
      this.statusTarget.style.display = "none";
    }, 3000);
  }

  fieldChanged() {
    // Called when user types in title or content
    console.log("Field changed!");

    this.saveToLocalStorage();
    this.showSaveStatus("Saving...", "info");

    // Your task: implement these
    // 1. Save current data to localStorage immediately
    // 2. Show "Saving..." status
    // 3. Reset the auto-save timer
  }

  saveToLocalStorage() {
    // Step 1: Get the current form data
    const data = {
      title: this.titleFieldTarget.value,
      published: this.publishedFieldTarget.checked,
      content: this.contentFieldTarget.value,
      timestamp: new Date().toISOString(),
    };

    localStorage.setItem(`draft_${this.postIdValue}`, JSON.stringify(data));
    this.showSaveStatus("Draft saved!", "success");
  }
}
