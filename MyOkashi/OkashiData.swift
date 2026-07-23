//
//  OkashiData.swift
//  MyOkashi
//
//  Created by Neo Frank on 2026/6/1.
//

import SwiftUI
struct OkashiItem: Identifiable {
    let id = UUID()
    let name: String
    let link: URL
    let image: URL
}

@Observable class OkashiData {
    
    struct ResultJson: Codable {
        
        struct Item: Codable {
            let name: String?
            let url: URL?
            let image: URL?
    }
        let item: [Item]?
}
    var okashiList: [OkashiItem] = []
    
    func searchOkashi(keyword: String) {
        print("searhOkashiメソッドで受け取った値: \(keyword)")
        
        Task {
            await search(keyword: keyword)
        }
    }
    
    private func search(keyword: String) async {
        
        
        guard let keywordEncoded = keyword.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
        else {
            return
        }
        
        guard let requestURL = URL(string: "https://www.sysbird.jp/toriko/api/?apikey=guest&format=json&keyword=\(keywordEncoded)&max=10&order=r")
        else {
            return
        }
        
        print(requestURL)
        
        do {
            let (data, _) = try await URLSession.shared.data(from: requestURL)
            let decoder = JSONDecoder()
            let json = try decoder.decode(ResultJson.self, from: data)
            //           print(json)
            
            guard let items = json.item else {return}
            
            okashiList.removeAll()
            
            for item in items {
                if let name = item.name,
                   let link = item.url,
                   let image = item.image {
                    let okashi = OkashiItem(name: name, link: link, image: image)
                    
                    okashiList.append(okashi)
                }
            }
            print(okashiList)
            
        } catch {
            print("エラーが出ました")
        }
    }
}

