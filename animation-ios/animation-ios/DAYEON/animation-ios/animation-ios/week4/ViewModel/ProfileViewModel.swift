//
//  ProfileViewModel.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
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
        profile = Profile(name: "가나디", bio: "애니메이션 스터디 마스코트", imageName: "ganadi")
        isLoading = false
    }
}
