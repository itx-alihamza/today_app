//
//  Date+Today.swift
//  Today
//
//  Created by Macbook Pro on 14/10/2025.
//

import Foundation
import Playgrounds

extension Date {
    var dayAndTimeText : String {
        let timeText = formatted(date: .omitted, time: .shortened)
        if Locale.current.calendar.isDateInToday(self){
            let timeFormat =  NSLocalizedString("Today at %@", comment: "Todays at time format string")
            return String(format: timeFormat, timeText)
        } else {
            let dateText  = formatted(.dateTime.month(.abbreviated).day())
            let dateAndTimeFormat = NSLocalizedString("%@ at %@", comment: "date and time fomat string")
            return String(format: dateAndTimeFormat, dateText, timeText)
        }
//        var dayText : String {
//            if Locale.current.calendar.isDateInToday(self) {
//                return NSLocalizedString("Today", comment: "Today due date description")
//            } else {
//                return formatted(.dateTime.month().day().weekday(.wide))
//            }
//        }
    }
}

//#Playground ("MyTestPlayground"){
//    
//}
