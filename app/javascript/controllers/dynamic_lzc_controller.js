import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="dynamic-lzc"
export default class extends Controller {
  static targets = ["lzcSelect"];

  updateLzcList(event) {
    const districtId = event.target.value;
    console.log(districtId);

    fetch(`/pza_admins/institute_registration?district_id=${districtId}`, {
      method: "GET", // Use GET instead of POST
      headers: {
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]')
          .content, // CSRF token
      },
    })
      .then((response) => response.json()) // Parse the JSON response
      .then((data) => {
        // Update the LZC dropdown with the new options
        const lzcSelect = document.getElementById("madrassa_list_lzc_id");
        lzcSelect.innerHTML = data.lzc_options; // Set the new options

        // Optionally, you can reset the selected value (e.g., to prompt)
        lzcSelect.value = ""; // Reset the selection
      })
      .catch((error) => {
        console.error("Error fetching LZC options:", error);
      });
  }
}
