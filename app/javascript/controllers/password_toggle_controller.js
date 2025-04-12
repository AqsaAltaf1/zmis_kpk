import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="password-toggle"
export default class extends Controller {
  connect() {
    console.log($("#foundation_password"));
    $("#visi--off").show();
    $("#visi--on").hide();
    $("#visi--off").click(function () {
      $("#visi--on").show();
      $("#visi--off").hide();
      $("#hospital_user_password").attr("type", "text");
    });
    $("#visi--on").click(function () {
      $("#visi--off").show();
      $("#visi--on").hide();
      $("#hospital_user_password").attr("type", "password");
    });
    $("#visi--off-foundation").show();
    $("#visi--on-foundation").hide();
    $("#visi--off-foundation").click(function () {
      $("#visi--on-foundation").show();
      $("#visi--off-foundation").hide();
      $("#foundation_password").attr("type", "text");
    });
    $("#visi--on-foundation").click(function () {
      $("#visi--off-foundation").show();
      $("#visi--on-foundation").hide();
      $("#foundation_password").attr("type", "password");
    });
    $("#visi--off-district").show();
    $("#visi--on-district").hide();
    $("#visi--off-district").click(function () {
      $("#visi--on-district").show();
      $("#visi--off-district").hide();
      $("#district_password").attr("type", "text");
    });
    $("#visi--on-district").click(function () {
      $("#visi--off-district").show();
      $("#visi--on-district").hide();
      $("#district_password").attr("type", "password");
    });
    $("#visi--off-user").show();
    $("#visi--on-user").hide();
    $("#visi--off-user").click(function () {
      $("#visi--on-user").show();
      $("#visi--off-user").hide();
      $("#user_password").attr("type", "text");
    });
    $("#visi--on-user").click(function () {
      $("#visi--off-user").show();
      $("#visi--on-user").hide();
      $("#user_password").attr("type", "password");
    });
  }

  password(e) {
    var password_field = $(e.currentTarget).prev("input")[0];
    var icon = $(e.currentTarget).closest("svg")[0];

    if (password_field.type === "password") {
      icon.classList.remove("fa-eye-slash");
      icon.classList.add("fa-eye");
      password_field.type = "text";
    } else {
      icon.classList.remove("fa-eye");
      icon.classList.add("fa-eye-slash");
      password_field.type = "password";
    }
  }
}
