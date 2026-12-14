import SwiftUI
import AVFoundation
import ImageIO

struct Item: Codable, Identifiable {
    let id, name, group, detail: String
    let loc, rect: [Int]
    var audio:Bool { group == "Âm thanh" }
    var title:String { name.split(separator:"/").last.map(String.init) ?? id }
    var card:Int? {
        guard name.hasPrefix("image/cardpet/anim/card") else { return nil }
        return Int(name.split(separator:"/")[3].dropFirst(4))
    }
}

final class Vault {
    static let shared = Vault()
    let dir = Bundle.main.bundleURL.appendingPathComponent("Vault")
    let list:[Item]
    let byID:[String:Item]
    let sequences:[Int:[Item]]
    private let cache = NSCache<NSString,UIImage>()
    private var sound:AVAudioPlayer?
    private var music:AVAudioPlayer?
    init() {
        let url = dir.appendingPathComponent("library.json")
        let all = (try? JSONDecoder().decode([Item].self,from:Data(contentsOf:url))) ?? []
        list = all
        byID = Dictionary(uniqueKeysWithValues:all.map{($0.id,$0)})
        sequences = Dictionary(grouping:all.filter{$0.group == "Thẻ chiêu"},by:{$0.card ?? 0})
        cache.totalCostLimit = 48000000
    }
    func bytes(_ x:Item) -> Data? {
        guard let f = try? FileHandle(forReadingFrom:dir.appendingPathComponent("\(x.loc[0]).pack")) else { return nil }
        defer { try? f.close() }
        do {
            try f.seek(toOffset:UInt64(x.loc[1]))
            return try f.read(upToCount:x.loc[2])
        } catch { return nil }
    }
    func image(_ x:Item, small:Bool = false) -> UIImage? {
        let key = (x.id + (small ? "_thumb":"")) as NSString
        if let v = cache.object(forKey:key) { return v }
        guard !x.audio,let raw = bytes(x) else { return nil }
        let r = x.rect
        var result:UIImage?
        if small && r.isEmpty, let src = CGImageSourceCreateWithData(raw as CFData,nil) {
            let opts:[CFString:Any] = [kCGImageSourceCreateThumbnailFromImageAlways:true,kCGImageSourceThumbnailMaxPixelSize:220]
            if let cg = CGImageSourceCreateThumbnailAtIndex(src,0,opts as CFDictionary) { result = UIImage(cgImage:cg) }
        } else if let img = UIImage(data:raw) {
            if r.isEmpty { result = img }
            else if let crop = img.cgImage?.cropping(to:CGRect(x:CGFloat(r[0]),y:CGFloat(r[1]),width:CGFloat(r[2]),height:CGFloat(r[3]))) {
                let part = UIImage(cgImage:crop)
                let target = small ? CGFloat(220) : CGFloat(4096)
                let scale = min(1,target/max(part.size.width,part.size.height))
                let size = CGSize(width:part.size.width*scale,height:part.size.height*scale)
                let fmt = UIGraphicsImageRendererFormat()
                fmt.scale = 1
                result = UIGraphicsImageRenderer(size:size,format:fmt).image { _ in part.draw(in:CGRect(origin:.zero,size:size)) }
            }
        }
        if let pic=result,let cg=pic.cgImage { cache.setObject(pic,forKey:key,cost:cg.bytesPerRow*cg.height) }
        return result
    }
    func chosen(_ id:String, fallback:String) -> Image {
        if let x=byID[id],let v=image(x) { return Image(uiImage:v) }
        return Image(fallback)
    }
    func play(_ x:Item?) {
        sound?.stop()
        guard let x,let raw=bytes(x) else {return}
        sound = try? AVAudioPlayer(data:raw)
        sound?.play()
    }
    func fx(_ name:String) {
        if UserDefaults.standard.bool(forKey:"quiet") {return}
        play(list.first{$0.audio && $0.name == "audio/match/"+name})
    }
    func loop(_ id:String) {
        music?.stop()
        guard let item=byID[id], let raw=bytes(item) else {return}
        music = try? AVAudioPlayer(data:raw)
        music?.volume = 0.26
        music?.numberOfLoops = -1
        music?.play()
    }
}

struct FrameStrip:View {
    let card:Int
    @State private var frame:UIImage?
    var body:some View {
        Group {
            if let frame { Image(uiImage:frame).resizable().scaledToFit() }
            else { Color.clear }
        }.task(id:card) {
            let frames = Vault.shared.sequences[card] ?? []
            let start = Date()
            while !Task.isCancelled {
                let i = Int(Date().timeIntervalSince(start)*40)
                if !frames.indices.contains(i) { break }
                frame = Vault.shared.image(frames[i])
                try? await Task.sleep(nanoseconds:20_000_000)
            }
        }
    }
}

struct Thumb:View {
    let item:Item
    @State private var pic:UIImage?
    var body:some View {
        VStack {
            if item.audio { Image(systemName:"waveform.circle.fill").font(.largeTitle).foregroundColor(.cyan) }
            else if let pic { Image(uiImage:pic).resizable().scaledToFit() }
            else { ProgressView() }
            Text(item.title).font(.caption2).lineLimit(1)
        }.padding(5).frame(maxWidth:.infinity).frame(height:92)
        .background(Color.white.opacity(0.09),in:RoundedRectangle(cornerRadius:10))
        .task(id:item.id) {
            if item.audio { return }
            let x=item
            await Task.yield()
            guard !Task.isCancelled else { return }
            pic = await Task.detached(priority:.utility){ Vault.shared.image(x,small:true) }.value
        }.onDisappear { pic=nil }
    }
}

struct Library: View {
    let library = Vault.shared
    @State private var group = "Phông nền"
    @State private var q = ""
    @State private var showing:Item?
    @AppStorage("bg") var bg = ""
    @AppStorage("heroArt") var heroArt = ""
    @AppStorage("bossArt") var bossArt = ""
    @AppStorage("music") var music = ""
    @AppStorage("quiet") var quiet = false
    @AppStorage("card") var card = 4
    let close:()->Void
    var filtered:[Item] {
        library.list.filter { (group=="Tất cả" || $0.group == group) &&
            (q.isEmpty || $0.name.localizedCaseInsensitiveContains(q) || $0.id.contains(q)) }
    }
    var body:some View {
        NavigationStack {
            VStack {
                HStack {
                    Picker("Nhóm",selection:$group) {
                        ForEach(["Tất cả","Phông nền","Ảnh","Hiệu ứng","Thẻ chiêu","Sprite","Âm thanh"],id:\.self){Text($0)}
                    }
                    TextField("Tên hoặc ID",text:$q).textFieldStyle(.roundedBorder)
                    Button(quiet ? "Bật tiếng":"Tắt tiếng") { quiet.toggle(); library.loop(quiet ? "":music);library.play(nil) }
                    Button("Mặc định") {
                        bg="";heroArt="";bossArt="";music="";card=4;library.loop("");library.play(nil)
                    }
                }
                let results = filtered
                ScrollView {
                    LazyVGrid(columns:[GridItem(.adaptive(minimum:105))]) {
                        ForEach(results) { x in
                            Button { showing=x; if x.audio { library.play(x) } } label: { Thumb(item:x) }
                        }
                    }
                }.id(group+q)
            }.padding(.horizontal)
            .navigationTitle("Thư viện • \(filtered.count)").navigationBarTitleDisplayMode(.inline)
            .toolbar { Button("Về trận"){close()} }
            .sheet(item:$showing,onDismiss:{library.play(nil)}) { x in preview(x) }
        }.preferredColorScheme(.dark)
    }
    func preview(_ x:Item) -> some View {
        HStack {
            if let c=x.card { FrameStrip(card:c) }
            else if let pic=library.image(x) { Image(uiImage:pic).resizable().scaledToFit() }
            else { Image(systemName:"waveform").font(.system(size:66)).foregroundColor(.cyan).frame(maxWidth:.infinity) }
            ScrollView {
                VStack(spacing:9) {
                    Text(x.name).bold()
                    Text(x.id + " • " + x.detail).font(.caption)
                    if x.audio {
                        Button("Phát lại"){library.play(x)}
                        Button("Dùng làm nhạc nền"){ music=x.id;quiet=false;library.loop(x.id);showing=nil }
                        Button("Dừng"){library.loop("");music="";library.play(nil)}
                    } else {
                        if let c=x.card { Button("Dùng chiêu \(c)"){card=c;showing=nil} }
                        Button("Đặt làm nền"){bg=x.id;showing=nil}
                        Button("Hình Pet"){heroArt=x.id;showing=nil}
                        Button("Hình boss"){bossArt=x.id;showing=nil}
                    }
                    Button("Đóng"){showing=nil}
                }.buttonStyle(.bordered)
            }.frame(width:225)
        }.padding().preferredColorScheme(.dark)
    }
}
