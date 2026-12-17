import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="sheet-form"
export default class extends Controller {
  connect() {
    console.log("Sheet Editing");

    // Init
    const content_field = document.getElementById("sheet-content");
    const stave_button = document.getElementById("stave-button");
    const stave = `
e|-
B|-
G|-
D|-
A|-
E|-
`;

    let stave_length = 100;

    // Functions
    function formatStaves(){
      let cursor_start = content_field.selectionStart;
      let cursor_end = content_field.selectionEnd;
      
      const lines = content_field.value.split(/\r?\n/);
      const fill = lines.map((line) => {
        if (line.includes("|-")){
          line = line.replace(/ /g, '-')
          if (line.length < stave_length){
            return line + "-".repeat(stave_length - line.length);
          }
          else{
            return line.substring(0,stave_length) + " ".repeat(Math.min(line.length - stave_length, 5));
          }
        }
        return line
      });
      content_field.value = fill.join("\n");
      console.log(cursor_start + " " + cursor_end);
      content_field.setSelectionRange(cursor_start, cursor_end);
    }

    // Listeners
    content_field.addEventListener("input", (event) => {
      formatStaves();
    });

    stave_button.addEventListener("click", (event) => {
      content_field.value += stave;
      formatStaves();
    });
  }
}
