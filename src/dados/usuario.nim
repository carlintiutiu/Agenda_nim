import dados/contato
import std/strutils

var 
    contatos: seq[contato.Contato] = @[]
    posicao: int = -1

proc procurador(nome: string) =  #Função para procurar os contatos
    posicao = -1
    for i, contato in contatos:
        if nome == contato.nome:
            posicao = i
            break

#Função para cadastrar um contato novo
proc cadastrar*(nome: string, numero: int, email: string): string =
    procurador(nome)

    if posicao == -1:
        if nome.len >= 2:
            contatos.add(contato.Contato(nome: nome, numero: numero, email: email))
            return "Numero cadastrado com sucesso"
        else:
            return "Nome pequeno demais"
    else:
        return "Contado ja cadastrado"

#Função para remover contatos
proc remover*(nome: string): string =
    procurador(nome)

    if posicao == -1:
        return "\nContato não encontrado"
    else:
        contatos.delete(posicao)
        return "Numero removido com sucesso"

#Função para listar todos os contatos
proc listar*() =
    for contato in contatos:
        echo "\nContato: ", contato.nome
        echo "Numero: ", contato.numero
        echo "Email: ", contato.email

#Função para pesquisar
proc pesquisa*(nome: string) =
  for contato in contatos:
    if contato.nome == nome:
      echo "\n======== Contato encontrado ========="
      echo "Nome: ", contato.nome
      echo "Numero: ", $contato.numero
      echo "Email: ", contato.email
      return 

  echo "\n Contato não encontrado"

#Função para editar
proc editar*(name: string) =
    for contato in contatos:
        if contato.nome == name:
            echo "========== Contato encontrado =========="
            echo "Nome: " .. contato.nome
            var nome = stdin.readLine()
            echo "Numero: ", $contato.numero
            var numero = parseInt(stdin.readLine())
            echo "Email: ", contato.email
            var email = stdin.readLine()

            var mensagem = remover(contato.nome)
            var cadastro = cadastrar(nome, numero, email)
            echo "Numero alterado com sucesso"
            return
    echo "Contato não encontrado"