// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

import * as bootstrap from 'bootstrap'
window.bootstrap = bootstrap
import * as popper from '@popperjs/core'
window.popper = popper

var options = {
  transpose: 0,
  diagrams: true,
  tabs: true,
  bg: '#f6f6f6'
};

tabsaurus(options);
