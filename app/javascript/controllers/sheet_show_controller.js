import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="sheet-show"
export default class extends Controller {
  connect() {
    console.log("Sheet Showing");
    var options = {
      transpose: 0,
      diagrams: true,
      tabs: true,
      bg: '#f6f6f6'
    };

    tabsaurus(options);
  }
}
