import SwiftUI
import UniformTypeIdentifiers
import PDFKit

struct ExtratoView : View {

        @State private var mostrarSeletor = false
        @State private var statusPDF = "Aguardando teste"

    private func carregarPDFTeste() {
        let arquivo = Bundle.main.url(
                forResource: "extrato-teste",
                withExtension: "pdf"
            )
        if let urlSegura = arquivo {
            statusPDF = "PDF encontrado"
            let documento = PDFDocument(url: urlSegura)

        } else {
            statusPDF = "PDF não encontrado"

        }

        // implementar lógica de teste aqui, se necessário
    }

    var body: some View {
        VStack (spacing : 0) {
            //cabeçalho verde//
            VStack(alignment: .leading, spacing: 3) {

                Text("Extrato")
                    .font(.system(size: 30, weight: .medium))
                    .foregroundColor(.white)

                Text("Importe o seu extrato em PDF")
                    .font(.system(size: 15))
                    .foregroundColor(.white.opacity(0.7))

                Text(statusPDF)
                    .foregroundColor(.white)


            }
            .padding(.bottom, 20)


            .frame(
                maxWidth: .infinity,
                alignment: .leading
            )
            .padding(.top, 60)
            .padding(.horizontal, 16)
            .background(Color(red: 0.102, green: 0.478, blue: 0.235))

            // bloco para importacao de arquivos //

            VStack {
                VStack(spacing: 20) {

                    ZStack {
                        Circle()
                            .fill(.green.opacity(0.25))
                            .frame(width: 65, height: 65)


                        Image(systemName: "arrow.down.doc")
                            .font(.system(size: 28))
                            .foregroundColor(
                                Color(red: 0.102, green: 0.478, blue: 0.235)
                            )

                    }


                    VStack(spacing: 5) {
                        Text("Importar extrato PDF")
                            .font(.system(size: 18, weight: .medium))

                        Text("Seus dados ficam apenas no seu dispositivo.")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)


                    }


                    Button("Selecionar arquivo") {
                        mostrarSeletor = true

                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color(red: 0.102, green: 0.478, blue: 0.235))
                    .cornerRadius(10)

                }
                .padding(20)
                .background(.white)
                .cornerRadius(14)


                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.green, style: StrokeStyle(lineWidth: 1.5, dash: [6]))
                )
                .padding(.horizontal, 16)
                .padding(.top, 20)

                //criando o bloco de transacoes//

                //Textos para transacoes//
                VStack(alignment: .leading, spacing: 10){

                    VStack(alignment: .leading, spacing: 6){

                        Text("Transações")
                            .font(.system(size: 18, weight: .medium))

                        Text("Último extrato - março de 2026")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                    }
                    //Conjunto de Blocos//

                    VStack{
                        TransactionRow (
                            nome: "Carrefour",
                            data: "12 mar",
                            valor: "- €87,40",
                            icone: "cart",
                            cor: .red,
                            iconBackgroundColor: .green
                        )
                        Divider()
                        TransactionRow (
                            nome: "Netflix",
                            data: "10 mar",
                            valor: "- €17,99",
                            icone: "play.rectangle",
                            cor: .red,
                            iconBackgroundColor: .yellow
                        )
                        Divider()
                        TransactionRow (
                            nome: "Salário",
                            data: "5 mar",
                            valor: " + €3.800,00",
                            icone: "chevron.down.dotted.2",
                            cor: .green,
                            iconBackgroundColor: .blue
                        )
                        Divider()
                        TransactionRow (
                            nome: "RATP",
                            data: "6 mar",
                            valor: "- €38,20",
                            icone: "bus",
                            cor: .red,
                            iconBackgroundColor: .red
                        )
                    }
                    .padding(16)
                    .background(.white)
                    .cornerRadius(12)

                }
                .padding(.horizontal, 16)

                Spacer()
            }
            .background(.gray.opacity(0.1))
            .frame(maxWidth: .infinity)
            .padding(.bottom, 16)
        }
        .fileImporter(
            isPresented: $mostrarSeletor,
            allowedContentTypes: [.pdf]
        ) { resultado in
            switch resultado {
            case .success(let arquivo):
                print("PDF selecionado: \(arquivo.lastPathComponent)")

            case .failure(let erro):
                print("Erro: \(erro.localizedDescription)")
            }
        }
        .onAppear {
                   carregarPDFTeste()
        }
    }
}

#Preview {
    ExtratoView()
}
