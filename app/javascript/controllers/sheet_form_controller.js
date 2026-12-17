import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="sheet-form"
export default class extends Controller {
  connect() {
    console.log("Sheet Editing");

    // Init
    const content_field = document.getElementById("sheet-content");
    const stave_button = document.getElementById("stave-button");
    const stave = `
e|----------------------------------------------------------------------------------------------------|
B|----------------------------------------------------------------------------------------------------|
G|--------------------------------------------------------------------------------|
D|--------------------------------------------------------------------------------|
A|--------------------------------------------------------------------------------|
E|--------------------------------------------------------------------------------|
    `;



    // Listeners
    stave_button.addEventListener("click", (event) => {
      content_field.value += stave;

    });

  }
}
