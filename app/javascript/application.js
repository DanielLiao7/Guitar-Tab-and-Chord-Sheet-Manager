// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

import * as bootstrap from 'bootstrap'
window.bootstrap = bootstrap
import * as popper from '@popperjs/core'
window.popper = popper

import "bundle"

const chords_display = document.getElementById("chords-display");
if (chords_display){
  const chordSheet = chords_display.innerHTML.substring(1);

  const parser = new ChordSheetJS.UltimateGuitarParser();
  const song = parser.parse(chordSheet);

  const formatter = new ChordSheetJS.HtmlTableFormatter();
  const disp = formatter.format(song);
  
  console.log(disp);
}
