//
//  ContentView.swift
//  MyOkashi
//
//  Created by Neo Frank on 2026/6/1.
//

import SwiftUI

struct ContentView: View {
    
    var okashiDataList = OkashiData()
    
    @State var inputtext = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // 検索バー
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                TextField("お菓子を検索", text: $inputtext)
                    .textFieldStyle(PlainTextFieldStyle())
                Button("検索") {
                    okashiDataList.searchOkashi(keyword: inputtext)
                }
                .foregroundStyle(.blue)
            }
            .padding(10)
            .background(RoundedRectangle(cornerRadius: 12).fill(Color(.systemGray6)))
            .padding(.horizontal)
            .padding(.top)
            
            // 件数ラベルを右上
            HStack {
                Spacer()
                Text("検索結果：\(okashiDataList.okashiList.count)件")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.trailing)
            }
            
            // 2列グリッド
            ScrollView {
                LazyVGrid(columns: [
                    GridItem(.flexible(), spacing: 16),
                    GridItem(.flexible(), spacing: 16)
                ], spacing: 16) {
                    ForEach(okashiDataList.okashiList) { okashi in
                        VStack(spacing: 12) {
                            AsyncImage(url: okashi.image) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 100)
                                    .frame(maxWidth: .infinity)
                            } placeholder: {
                                Rectangle()
                                    .fill(Color(.systemGray4))
                                    .frame(height: 100)
                                    .frame(maxWidth: .infinity)
                            }
                            Text(okashi.name)
                                .font(.headline)
                                .multilineTextAlignment(.center)
                                .foregroundColor(.blue)
                        }
                        .frame(height: 200)
                        .frame(maxWidth: .infinity)
                        .background(RoundedRectangle(cornerRadius: 16).fill(Color(.white)))
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color(.systemGray4)))
                        .shadow(color: Color(.systemGray4), radius: 2, x: 0, y: 1)
                        .padding([.horizontal], 4)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.bottom)
            
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
