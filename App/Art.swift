import SwiftUI
import AVFoundation
import ImageIO

struct SkillRecord:Decodable {
    let afterSwap:Bool
    let inTurn:Bool
    let collectFX:Bool
    let controls:[String]
}
final class Assets {
    static let shared = Assets()
    let files:[String:[Int]]
    let motions:[String:[String]]
    let skills:[String:SkillRecord]
    let pets:[Int]
    let root:URL
    private let cache = NSCache<NSString,UIImage>()
    private var music:AVAudioPlayer?
    private var sound:AVAudioPlayer?
    init() {
        let folder = Bundle.main.bundleURL.appendingPathComponent("Vault")
        root=folder
        let decode = JSONDecoder()
        files=(try? decode.decode([String:[Int]].self,from:Data(contentsOf:folder.appendingPathComponent("assets.json")))) ?? [:]
        motions=(try? decode.decode([String:[String]].self,from:Data(contentsOf:folder.appendingPathComponent("motion.json")))) ?? [:]
        skills=(try? decode.decode([String:SkillRecord].self,from:Data(contentsOf:folder.appendingPathComponent("skills.json")))) ?? [:]
        pets=(try? decode.decode([Int].self,from:Data(contentsOf:folder.appendingPathComponent("pets.json")))) ?? [3010]
        cache.totalCostLimit=54000000
    }
    func data(_ key:String) -> Data? {
        guard let loc=files[key],let f=try? FileHandle(forReadingFrom:root.appendingPathComponent("b\(loc[0]).pack")) else { return nil }
        defer {try? f.close()}
        do {try f.seek(toOffset:UInt64(loc[1]));return try f.read(upToCount:loc[2])} catch {return nil}
    }
    func pic(_ name:String,thumb:Bool=false) -> UIImage? {
        let id=(name+(thumb ? "_small":"")) as NSString
        if let v=cache.object(forKey:id) {return v}
        guard let raw=data(name),let source=CGImageSourceCreateWithData(raw as CFData,nil) else {return nil}
        let opts:[CFString:Any]=[kCGImageSourceCreateThumbnailFromImageAlways:true,kCGImageSourceThumbnailMaxPixelSize:thumb ? 160:2048,kCGImageSourceShouldCacheImmediately:true]
        guard let cg=CGImageSourceCreateThumbnailAtIndex(source,0,opts as CFDictionary) else {return nil}
        let v=UIImage(cgImage:cg)
        cache.setObject(v,forKey:id,cost:cg.bytesPerRow*cg.height)
        return v
    }
    func card(_ id:Int)->String {
        let name=String(format:"card_%04d",id)
        return skills[String(id)] != nil && files[name] != nil ? name:first(id)
    }
    func first(_ id:Int) -> String {motions["flash_pet_\(id)_idle"]?.first ?? "card_3010"}
    func play(_ name:String,loop:Bool=false) {
        if loop {music?.stop()} else {sound?.stop()}
        guard !UserDefaults.standard.bool(forKey:"muted"),let raw=data("music_"+name),let p=try? AVAudioPlayer(data:raw) else {return}
        if loop {music=p;p.numberOfLoops = -1;p.volume=0.27} else {sound=p}
        p.play()
    }
    func stop(){music?.stop();sound?.stop()}
}
let art=Assets.shared
let navy=Color(red:0.025,green:0.08,blue:0.27)
let ice=Color(red:0.3,green:0.92,blue:1)
struct Picture:View {
    let name:String
    var thumb=false
    init(_ key:String,small:Bool=false){name=key;thumb=small}
    var body:some View {
        if let v=art.pic(name,thumb:thumb){Image(uiImage:v).resizable().scaledToFit()}
        else {Image(systemName:"sparkles")}
    }
}
struct Motion:View {
    let pet:Int
    var action="idle"
    var fx=false
    var key:String {fx ? "flash_eff_\(pet)_\(action)_eff_1":"flash_pet_\(pet)_\(action)"}
    @State private var frame=""
    var body:some View {
        Group {
            if !frame.isEmpty {Picture(frame)}
            else {Color.clear}
        }.task(id:key) {
            let frames=art.motions[key] ?? (fx ? [] : art.motions["flash_pet_\(pet)_idle"] ?? [])
            frame=frames.first ?? ""
            guard frames.count>1 else {return}
            let repeatAnim=action=="idle"
            let dt:UInt64=repeatAnim ? 75_000_000:UInt64(1_180_000_000 / frames.count)
            repeat {
                for item in frames {
                    guard !Task.isCancelled else {return}
                    frame=item
                    try? await Task.sleep(nanoseconds:dt)
                }
            } while repeatAnim && !Task.isCancelled
        }
    }
}
struct Sky:View {
    let name:String
    init(_ n:String){name=n}
    var body:some View {
        GeometryReader { g in
            if let img=art.pic(name) {
                Image(uiImage:img).resizable().scaledToFill().frame(width:g.size.width,height:g.size.height).clipped()
            } else {navy}
        }.ignoresSafeArea()
    }
}
extension View {
    func panel()->some View {self.padding(7).background(navy.opacity(0.86),in:RoundedRectangle(cornerRadius:11)).overlay(RoundedRectangle(cornerRadius:11).stroke(ice.opacity(0.65)))}
}
struct Jewel:ButtonStyle {
    var gold=false
    func makeBody(configuration:Configuration)->some View {
        configuration.label.font(.system(size:14,weight:.heavy,design:.rounded)).padding(.horizontal,12).padding(.vertical,8)
            .background(LinearGradient(colors:gold ? [.yellow,.orange]:[.cyan,.blue],startPoint:.top,endPoint:.bottom),in:Capsule())
            .overlay(Capsule().stroke(.white.opacity(0.72),lineWidth:1.4))
            .shadow(color:.black.opacity(0.35),radius:2,y:3).scaleEffect(configuration.isPressed ? 0.94:1)
    }
}
