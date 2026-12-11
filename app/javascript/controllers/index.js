import { application } from "./application"
import CalendarController from "./calendar_controller"
import HelloController from "./hello_controller"

application.register("calendar", CalendarController)
application.register("hello", HelloController)
