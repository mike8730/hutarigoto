import { Controller } from "@hotwired/stimulus"

import { Calendar } from "@fullcalendar/core"
import dayGridPlugin from "@fullcalendar/daygrid"
import interactionPlugin from "@fullcalendar/interaction"
import jaLocale from "@fullcalendar/core/locales/ja"

export default class extends Controller {
  connect() {
    this.calendar = new Calendar(this.element, {
      plugins: [
        dayGridPlugin,
        interactionPlugin
      ],

      locale: jaLocale,

      initialView: "dayGridMonth",

      selectable: true,

      dateClick: (info) => {
        console.log(info.dateStr)
      }
    })

    this.calendar.render()
  }

  disconnect() {
    if (this.calendar) {
      this.calendar.destroy()
    }
  }
}