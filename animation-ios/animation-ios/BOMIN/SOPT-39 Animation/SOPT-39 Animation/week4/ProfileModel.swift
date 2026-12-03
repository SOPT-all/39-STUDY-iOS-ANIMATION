//
//  ProfileModel.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import SwiftUI

struct Profile {
    let name: String
    let bio: String
    let imageName: String

    static let placeholder = Profile(
        name: "로딩 중인 이름",
        bio: "로딩 중인 소개 문구가 들어갈 자리예요",
        imageName: "morucar"
    )
}
