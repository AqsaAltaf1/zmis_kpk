import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="toggle-fields"
export default class extends Controller {
  static targets = [
    "source",
    "districtFields",
    "hospitalFields",
    "healthAccountHead",
    "accountHead",
    "districtSelect",
    "hospitalSelect",
  ];

  connect() {
    // Hide all fields initially
    this.toggleFields();
  }

  toggleFields() {
    const selectedValue = this.sourceTarget.value;

    // Hide all fields first and reset selects
    this.districtFieldsTarget.classList.add("d-none");
    this.hospitalFieldsTarget.classList.add("d-none");
    this.healthAccountHeadTarget.classList.add("d-none");
    this.accountHeadTarget.classList.add("d-none");

    // Reset select values when hidden
    this.districtSelectTarget.value = "";
    this.hospitalSelectTarget.value = "";

    // Show relevant fields
    if (selectedValue === "District") {
      this.districtFieldsTarget.classList.remove("d-none");
      this.accountHeadTarget.classList.remove("d-none");
    } else if (selectedValue === "Hospital") {
      this.hospitalFieldsTarget.classList.remove("d-none");
      this.healthAccountHeadTarget.classList.remove("d-none");
    }
  }
}
