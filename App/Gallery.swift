import SwiftUI
struct Gallery:View {
    @Binding var hero:Int
    @Binding var boss:Int
    @Environment(\.dismiss) var dismiss
    @State private var q=""
    @State private var mode=0
    @State private var pet=3010
    @State private var action="idle"
    @State private var selected=""
    @State private var nonce=0
    @State private var special=false
    let groups=["Pet","Ảnh","Nhạc"]
    let pics=art.files.keys.filter{!$0.hasPrefix("music_")}.sorted()
    let sounds=art.files.keys.filter{$0.hasPrefix("music_")}.sorted()
    var keys:[String] {
        let v=mode==0 ? art.pets.filter{!special || World.pet($0)["card"] != nil}.map{String($0)} : (mode==1 ? pics:sounds)
        return q.isEmpty ? v : v.filter{$0.localizedCaseInsensitiveContains(q) || (mode==0 && petName(Int($0) ?? 0).localizedCaseInsensitiveContains(q))}
    }
    var body:some View {
        VStack {
            HStack {
                Picker("Kho",selection:$mode){ForEach(0..<3,id:\.self){i in Text(groups[i]).tag(i)}}.pickerStyle(.segmented).frame(width:195)
                if mode==0 {Button(special ? "Tất cả":"46 chiêu"){special.toggle();q=""}}
                TextField("Tên hoặc ID",text:$q).textFieldStyle(.roundedBorder)
                Text("\(keys.count)").foregroundColor(ice)
                Button("Xong"){dismiss()}
            }
            HStack {
                ScrollView {
                    LazyVGrid(columns:[GridItem(.adaptive(minimum:77))]) {
                        ForEach(keys,id:\.self) { k in
                            Button {
                                if mode==0 {pet=Int(k) ?? 3010;action="idle"}
                                else { selected=k; if mode==2 { art.play(String(k.dropFirst(6))) } }
                            } label: {
                                VStack(spacing:3){
                                    if mode==2 {Image(systemName:"waveform.circle.fill").font(.title)}
                                    else {Picture(mode==0 ? art.card(Int(k) ?? 3010):k,small:true).frame(height:57)}
                                    Text(mode==0 ? petName(Int(k) ?? 0):k).lineLimit(1).font(.caption2)
                                }.frame(maxWidth:.infinity).padding(3).background(navy.opacity(0.7),in:RoundedRectangle(cornerRadius:9))
                            }.buttonStyle(.plain)
                        }
                    }
                }.id(q+String(mode)+String(special))
                VStack {
                    if mode==0 {
                        Text(petName(pet)).foregroundColor(.yellow).bold()
                        Motion(pet:pet,action:action).id(nonce)
                        HStack {
                            ForEach(["idle","att_1","att_2","die"],id:\.self){ a in
                                if art.motions["flash_pet_\(pet)_\(a)"] != nil {
                                    Button(["idle":"Đứng","att_1":"Đánh","att_2":"Chiêu","die":"Gục"][a] ?? a){action=a;nonce+=1}
                                }
                            }
                        }.buttonStyle(.bordered)
                        HStack {
                            Button("Chọn Pet"){hero=pet;dismiss()}
                            Button("Hỗ trợ"){UserDefaults.standard.set(pet,forKey:"support");dismiss()}
                            Button("Boss"){boss=pet;dismiss()}
                        }
                    } else if selected.isEmpty {Text(mode==1 ? "Chọn một ảnh":"Chọn một âm thanh")}
                    else {
                        if mode==1 { Picture(selected) }
                        Text(selected).lineLimit(2)
                        if mode==2 { Button("Dừng phát"){art.play("")} }
                    }
                }.frame(maxWidth:.infinity,maxHeight:.infinity).panel().containerShape(Rectangle())
            }
        }.padding(8).background(navy.ignoresSafeArea()).foregroundColor(.white)
        .buttonStyle(Jewel()).onAppear {pet=hero;art.stop()}
        .onChange(of:mode){_ in q="";selected="";art.play("")}
        .onDisappear {art.play("");art.play("home",loop:true)}
    }
}
