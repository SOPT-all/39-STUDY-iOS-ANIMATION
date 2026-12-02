//
//  Post.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//

import Foundation

struct Post: Identifiable {
    let id = UUID()
    let title: String
    let content: String
    let imageName: String

    static let placeholders: [Post] = [
        Post(title: "로딩 중인 제목", content: "로딩 중인 게시글 내용이 들어갈 자리예요", imageName: "ganadi"),
        Post(title: "로딩 중인 제목", content: "로딩 중인 게시글 내용이 들어갈 자리예요", imageName: "ganadi"),
        Post(title: "로딩 중인 제목", content: "로딩 중인 게시글 내용이 들어갈 자리예요", imageName: "ganadi"),
        Post(title: "로딩 중인 제목", content: "로딩 중인 게시글 내용이 들어갈 자리예요", imageName: "ganadi"),
        Post(title: "로딩 중인 제목", content: "로딩 중인 게시글 내용이 들어갈 자리예요", imageName: "ganadi")
    ]

    static let samples: [Post] = [
        Post(title: "게시글 1", content: "SwiftUI 애니메 스터디 1번째 글", imageName: "sk_1"),
        Post(title: "게시글 2", content: "SwiftUI 애니메 스터디 2번째 글", imageName: "sk_2"),
        Post(title: "게시글 3", content: "SwiftUI 애니메 스터디 3번째 글", imageName: "sk_3"),
        Post(title: "게시글 4", content: "SwiftUI 애니메 스터디 4번째 글", imageName: "sk_4"),
        Post(title: "게시글 5", content: "SwiftUI 애니메 스터디 5번째 글", imageName: "sk_5"),
        Post(title: "게시글 6", content: "SwiftUI 애니메 스터디 6번째 글", imageName: "sk_6"),
        Post(title: "게시글 7", content: "SwiftUI 애니메 스터디 7번째 글", imageName: "sk_7")
    ]
}
