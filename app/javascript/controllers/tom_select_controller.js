import { Controller } from "@hotwired/stimulus"
import TomSelect from "tom-select"

export default class extends Controller {
  connect() {
    this.select = new TomSelect(this.element, {
      plugins: ['remove_button'],
      maxItems: null,
      render: {
        option: (data, escape) => `<div>${escape(data.text)}</div>`,
        item: (data, escape) => `<div>${escape(data.text)}</div>`
      },
      onInitialize: function() {
        this.sync()
      }
    })
  }

  disconnect() {
    this.select.destroy()
  }
}
