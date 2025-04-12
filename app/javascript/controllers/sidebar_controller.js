import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="sidebar"
export default class extends Controller {
  static targets = ["menu"];

  connect() {
    console.log("Sidebar Stimulus Controller Connected");
  }

  toggle(event) {
    event.preventDefault();

    const targetId = event.currentTarget.getAttribute("href").replace("#", "");
    const targetMenu = document.getElementById(targetId);

    if (targetMenu) {
      const isOpen = targetMenu.classList.contains("show");

      if (isOpen) {
        this.closeMenu(targetMenu);
      } else {
        this.openMenu(targetMenu);
      }
    }
  }

  openMenu(menu) {
    menu.style.height = "0"; // Start with 0 height
    menu.classList.add("show");
    setTimeout(() => {
      menu.style.height = menu.scrollHeight + "px"; // Expand smoothly
    }, 10);
  }

  closeMenu(menu) {
    menu.style.height = menu.scrollHeight + "px"; // Set current height
    setTimeout(() => {
      menu.style.height = "0"; // Collapse smoothly
    }, 10);
    setTimeout(() => {
      menu.classList.remove("show");
    }, 500); // Match CSS transition time
  }
}
