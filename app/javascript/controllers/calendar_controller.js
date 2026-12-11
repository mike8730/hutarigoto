import { Controller } from "@hotwired/stimulus"

console.log("calendar_controller loaded")

import { Calendar } from "@fullcalendar/core"
import dayGridPlugin from "@fullcalendar/daygrid"
import interactionPlugin from "@fullcalendar/interaction"
import jaLocale from "@fullcalendar/core/locales/ja"

export default class extends Controller {
  connect() {
    console.log("connect start")
    console.log(this.element)

    try {
      this.calendar = new Calendar(this.element, {
        plugins: [
          dayGridPlugin,
          interactionPlugin
        ],

        locale: jaLocale,

        initialView: "dayGridMonth",

        selectable: true,

        dateClick: (info) => {
          console.log("date clicked")
          console.log(info.dateStr)
        }
      })

      console.log("calendar instance created")

      this.calendar.render()

      console.log("calendar rendered")
    } catch (error) {
      console.error("calendar error")
      console.error(error)
    }
  }

  disconnect() {
    console.log("disconnect")

    if (this.calendar) {
      this.calendar.destroy()
    }
  }
}