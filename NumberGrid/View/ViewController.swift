//
//  ViewController.swift
//  NumberGrid
//
//  Created by Aditi Bansal on 9/12/25.
//

import UIKit

class ViewController: UIViewController, UICollectionViewDelegateFlowLayout, UICollectionViewDataSource {
    @IBOutlet weak var collectionView: UICollectionView!
    override func viewDidLoad() {
        super.viewDidLoad()
        collectionView.dataSource = self
        collectionView.delegate = self
        // Do any additional setup after loading the view.
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 100
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NumberCell", for: indexPath) as? NumberCell else {
            return UICollectionViewCell()
        }
        cell.numberLabel.text = "\(indexPath.item + 1)"
        switch ((indexPath.item + 1) % 3, (indexPath.item + 1) % 5) {
            case (0, 0):
                cell.backgroundColor = .green
            case (0, _):
                cell.backgroundColor = .red
            case (_, 0):
                cell.backgroundColor = .blue
            default:
                cell.backgroundColor = .gray
            }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: (collectionView.frame.width - 60)/5, height: 100)
    }
}

