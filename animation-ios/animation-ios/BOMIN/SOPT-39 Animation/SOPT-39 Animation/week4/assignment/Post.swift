//
//  Post.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import Foundation

struct Post: Identifiable, Equatable {
    let id = UUID()
    let imageName: String
    let title: String
    let content: String

    static let placeholders: [Post] = (1...5).map { _ in
        Post(
            imageName: "morucar",
            title: "로딩 중인 제목",
            content: "로딩 중인 게시글 내용"
        )
    }

    static let samples: [Post] = [
        Post(imageName: "morucar", title: "포테토 산책 일기", content: "오늘은 공원 한 바퀴를 돌았어요"),
        Post(imageName: "morucar2", title: "당근 먹방", content: "오물오물 당근 세 개 순삭"),
        Post(imageName: "morucarRemove", title: "세차 완료", content: "반짝반짝 깨끗해진 포테토"),
        Post(imageName: "morucar", title: "주차장 대모험", content: "빈자리 찾기 성공!"),
        Post(imageName: "morucar2", title: "낮잠 시간", content: "햇살 아래에서 꾸벅꾸벅")
    ]
}
