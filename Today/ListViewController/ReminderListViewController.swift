//
//  ViewController.swift
//  Today
//
//  Created by Macbook Pro on 12/10/2025.
//

import UIKit
import SwiftUI
import Playgrounds

class ReminderListViewController: UICollectionViewController {
    
    var dataSource : DataSource?
    var reminders : [Reminder] = Reminder.sampleData
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        let listLayout = ListLayout()
        collectionView.collectionViewLayout = listLayout
        let cellRegistration = UICollectionView.CellRegistration(handler:cellRegistrationHandler)
        dataSource  = DataSource(collectionView: collectionView) {
            (collectionView: UICollectionView, indexPath: IndexPath, itemIdentifier: Reminder.ID) in
            return collectionView.dequeueConfiguredReusableCell(using: cellRegistration, for: indexPath, item: itemIdentifier)
        }
        updateSnapshot()
        collectionView.dataSource = dataSource
    }
    
    private func ListLayout() -> UICollectionViewCompositionalLayout {
        var listConfiguratoin = UICollectionLayoutListConfiguration(appearance: .grouped)
        listConfiguratoin.showsSeparators = false
        listConfiguratoin.backgroundColor = .clear
        return UICollectionViewCompositionalLayout.list(using: listConfiguratoin)
    }
    
    func pushDetailViewForReminder(withId id: Reminder.ID ){
        let reminder = reminder(withID: id)
        let viewController = ReminderViewController(reminder: reminder)
        navigationController?.pushViewController(viewController, animated: true)
    }
    
    override func collectionView(_ collectionView: UICollectionView, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        let id = reminders[indexPath.item].id
        pushDetailViewForReminder(withId: id)
        return false
    }
}

//#Preview{
//    let vc = ReminderListViewController()
//    return UINavigationController(rootViewController: <#T##UIViewController#>)
//}
#Playground{
    print("reminder")
}
