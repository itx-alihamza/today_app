//
//  ReminderListViewController+Actions.swift
//  Today
//
//  Created by Macbook Pro on 17/10/2025.
//

import UIKit

extension ReminderListViewController {
    @objc func didPressDoneButton(_ sender: ReminderDoneButton) {
        guard let id = sender.id else { return }
        completeReminder(withId: id)
    }
}
