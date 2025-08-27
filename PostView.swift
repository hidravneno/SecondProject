//
//  PostView.swift
//  SecondProject
//
//  Created by francisco eduardo aramburo reyes on 28/08/25.
//

import SwiftUI

// MARK: - Modelo de datos
class PostModel: ObservableObject {
    @Published var likeCount: Int
    @Published var caption: String
    
    let imageName: String
    let date: String
    
    init(caption: String, imageName: String, date: String, likeCount: Int = 0) {
        self.caption = caption
        self.imageName = imageName
        self.date = date
        self.likeCount = likeCount
    }
}

// MARK: - Vista del Post
struct PostView: View {
    @ObservedObject var post: PostModel
    @State private var isLiked = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            // Imagen del post
            Image(post.imageName)
                .resizable()
                .scaledToFit()
                .cornerRadius(10)
            
            Text(post.caption)
                .font(.body)
            
            HStack {
                LikeButton(isLiked: $isLiked)
                
                Text("\(post.likeCount) likes")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Spacer()
                
                Text(post.date)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        // Actualiza likes dinámicamente con la nueva sintaxis de iOS 17
        .onChange(of: isLiked) {
            post.likeCount += isLiked ? 1 : -1
            post.likeCount = max(post.likeCount, 0)
        }

    }
}

// MARK: - Botón de Like
struct LikeButton: View {
    @Binding var isLiked: Bool
    
    var body: some View {
        Button(action: { isLiked.toggle() }) {
            Image(systemName: isLiked ? "heart.fill" : "heart")
                .foregroundColor(isLiked ? .red : .gray)
                .font(.title2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Preview
#Preview( traits: .sizeThatFitsLayout ) {
    PostView(post: PostModel(
        caption: "Disfrutando SwiftUI! 💙",
        imageName: "post",
        date: "Aug 28, 2025",
        likeCount: 5
    ))
    .padding()
}

