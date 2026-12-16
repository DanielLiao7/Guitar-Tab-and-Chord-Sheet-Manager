import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="sheet-form"
export default class extends Controller {
  connect() {
    console.log("Sheet Editing");
  }
}
