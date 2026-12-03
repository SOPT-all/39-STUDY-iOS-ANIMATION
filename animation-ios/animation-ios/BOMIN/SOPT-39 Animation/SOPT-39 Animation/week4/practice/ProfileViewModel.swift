//
//  ProfileViewModel.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import Observation

@MainActor
@Observable
final class ProfileViewModel {
    private(set) var profile: Profile = .placeholder
    private(set) var isLoading = false

    func load() async {
        isLoading = true
        try? await Task.sleep(for: .seconds(2))
        profile = Profile(name: "포테토", bio: "뿌이뿌이 모루카의 주인공", imageName: "morucar")
        isLoading = false
    }
}
