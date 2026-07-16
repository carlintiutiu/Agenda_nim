import std/strutils
import dados/usuario

var ligado = true
var oi: string = "Ola"

while ligado:
  echo "\nO que você quer fazer"
  echo "1 - Adicionar contato\n2 - Remover contado\n3 - Listar contato\n4 - Pesquisa\n5 - Editar\n6 - Sair"
  var escolha = stdin.readLine()

  case escolha:
  of "1":
    stdout.write("Digite o nome do contato: ")
    var nome = stdin.readLine()
    stdout.write("Digite o numero: ")
    var numero = parseInt(stdin.readLine())
    stdout.write("Digite o email: ")
    var email = stdin.readLine()

    var mensagem = usuario.cadastrar(nome, numero, email)
    echo mensagem

  of "2":
    stdout.write("Digite o nome do contato: ")
    var nome = stdin.readLine()

    var mensagem = usuario.remover(nome)
    echo mensagem

  of "3":
    echo "========= Seus contatos ========="
    usuario.listar()

  of "4":
    echo "Digite o nome do contato"
    var nome = stdin.readLine()
    usuario.pesquisa(nome)

  of "5":
    echo "Qual contato você que editar?"
    listar()
    var nome = stdin.readLine()
    usuario.editar(nome)

  of "6":
    echo "Adeus"
    ligado = false
  else:
    echo "Digite uma opção valida"
  

