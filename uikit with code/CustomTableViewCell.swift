//
//  CustomTableViewCell.swift
//  uikit with code
//
//  Created by Асылхан Дильназ on 21.04.2026.
//

import UIKit
import SnapKit

class CustomTableViewCell: UITableViewCell {
    
    let someImageView = UIImageView()
    let someLabel = UILabel()
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        contentView.addSubview(someImageView)
        contentView.addSubview(someLabel)
        
        someImageView.contentMode = .scaleAspectFill
        someImageView.clipsToBounds = true
        someImageView.layer.cornerRadius = 8
        
        someImageView.snp.makeConstraints {
            $0.left.equalToSuperview().offset(10)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(50)
        }
        
        someLabel.snp.makeConstraints {
            $0.left.equalTo(someImageView.snp.right).offset(10)
            $0.centerY.equalToSuperview()
            $0.right.equalToSuperview().offset(-10)
        }
    }
        
        required init?(coder: NSCoder) {
            fatalError()
        }
    }


  /*  override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}*/

