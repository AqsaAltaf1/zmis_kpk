import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="tabs"
export default class extends Controller {
  static targets = ["link", "content"]; // targets for the links and content blocks

  connect() {
    this.showTab(0); // Show the first tab by default
  }

  show(event) {
    event.preventDefault(); // Prevent the default link action
    const index = event.currentTarget.dataset.index; // Get the index from the data attribute
    this.showTab(index); // Call the method to display the corresponding tab
  }

  showTab(index) {
    // Iterate over the link elements and toggle the "active" class
    this.linkTargets.forEach((link, i) => {
      if (i == index) {
        link.classList.add("active-tab"); // Add active class to the selected link
      } else {
        link.classList.remove("active-tab"); // Remove active class from other links
      }
    });

    // Iterate over the content elements and show the selected one, hide others
    this.contentTargets.forEach((content, i) => {
      content.style.display = i == index ? "block" : "none";
    });
  }
}
