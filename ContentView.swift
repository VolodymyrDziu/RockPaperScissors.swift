
import SwiftUI

struct ContentView: View {
   
    @State private var viewID = UUID()
    var body: some View {
        
        VStack {
            Forma()
                .id(viewID)
            Spacer()
            Button("New game") {
                         viewID = UUID()
                     }
                     .padding()
                     .background(Color.orange)
                     .foregroundColor(.white)
                     .cornerRadius(8)
        }
    }
}


struct Forma: View {
    var game = ["📄", "✂️", "🪨"]
    var images = ["paper2", "scissors", "rock"]
    @State var i = 0
    @State var correctPc = Int.random(in: 0...2)
    @State private var showMessageWin = false
    @State private var showLoose = false
    @State var count = ""
   
    @State var gamer = ""
    @State var rock = "🪨"
    @State var paper = "📄"
    @State var scissors = "✂️"
  
    var body: some View {
           
        VStack {
            Text("🖥️ ").font(.largeTitle)
                VStack {
                    
                    Text(" \(count) ").font(.largeTitle)
                   
                }
                .frame(width: 300, height: 100)
                .border(Color.gray, width: 1)
            
            
                VStack {
                    
                    Text(" \(gamer)").font(.largeTitle)
                }
                .frame(width: 300, height: 100)
                .border(Color.yellow, width: 1)
           
            
            Text("👩‍🦳 ")
                .font(.largeTitle)
           
        }
        
            Spacer()
            
            HStack (spacing: 10){
//                HStack {
//                    ForEach(0..<3){ gamers in
//                        Button {
//                            
//                        }label: {
//                            Image(images[gamers])
//                                .resizable()
//                                .scaledToFit()
//                        }
//                    }
//                }
                Button("🪨"){
                    count += game[correctPc]
                    gamer += rock
                    if (count < gamer && game[correctPc] != "✂️") {
                        showLoose = true
                    }else if game[correctPc] == "✂️" {
                        showMessageWin = true
                    }

                    if  count > gamer{
                        showMessageWin = true
                    }
                }
                .alert("🎁 You won!", isPresented: $showMessageWin){
                    Button("ok"){}
                }.font(.largeTitle) 
                .alert("💩 You loose!", isPresented: $showLoose){
                    Button("ok"){}
                }.font(.largeTitle)
                
                Button("📄"){
                    count += game[correctPc]
                    gamer += paper
                    if count < gamer {
                        showLoose = true
                    }
                    if count > gamer {
                        showMessageWin = true
                    }
                }
                .alert("🎁 You won!", isPresented: $showMessageWin){
                    Button("ok"){}
                }.font(.largeTitle)
                    .alert("☠️ You loose!", isPresented: $showLoose){
                        Button("ok"){}
                    }.font(.largeTitle)
                
                Button("✂️"){
                    count += game[correctPc]
                    gamer += scissors
                    if (count < gamer)  {
                        showLoose = true
                    }
                    if (count > gamer && game[correctPc] != "🪨") {
                        showMessageWin = true
                       i += 1
                        print(i)
                    }else if game[correctPc] == "🪨" {
                        showLoose = true
                    }
                }
                .alert("🎁 You won! ", isPresented: $showMessageWin){
                    Button("ok"){}
                    
                }
                
                .alert("☠️ You loose!", isPresented: $showLoose){
                    Button("ok"){}
                    }.font(.largeTitle)
            }
            .font(.largeTitle)
        
    }
     
    var counter: Int{
        return i + 1
    }

}



#Preview {
    ContentView()
}
