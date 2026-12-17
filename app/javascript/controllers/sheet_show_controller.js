import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="sheet-show"
export default class extends Controller {
  connect() {
    var options = {
      transpose: 0,
      diagrams: true,
      tabs: true,
      bg: '#f6f6f6',
      size: 0
    };

    tabsaurus(options);

    // Init
    const chord_diagram_switch = document.getElementById("chord-diagram-switch");
    chord_diagram_switch.checked = true;
    const transposer = document.getElementById("transposer");
    transposer.value = "0";
    const text_size_range = document.getElementById("text-size-range");
    text_size_range.value = "2";

    // Listeners
    chord_diagram_switch.addEventListener("change", (event) => {
      options["diagrams"] = event.target.checked;
      tabsaurus(options);
    });

    transposer.addEventListener("click", (event) => {
      options["transpose"] = parseInt(event.target.value);
      tabsaurus(options);
    });
    text_size_range.addEventListener("input", (event) => {
      options["size"] = (parseInt(event.target.value)-2);
      tabsaurus(options);
    });
  }
}
