# Este script interage com sua API de contatos para criar e listar contatos.

require 'net/http' # Usado para fazer requisições HTTP
require 'json'     # Usado para trabalhar com dados JSON

# URL base da API (ajuste para o endereço correto da sua API)
BASE_URL = 'http://localhost:3000'

# Método para criar um contato
def criar_contato(nome, email, telefone)
  # Define a URL para o endpoint de criação de contatos
  uri = URI("#{BASE_URL}/contatos")

  # Cria a requisição HTTP do tipo POST
  request = Net::HTTP::Post.new(uri, { 'Content-Type' => 'application/json' })
  # Define os dados do contato a serem enviados no corpo da requisição
  request.body = { contato: { nome: nome, email: email, telefone: telefone } }.to_json

  # Envia a requisição e processa a resposta
  response = Net::HTTP.start(uri.hostname, uri.port) do |http|
    http.request(request)
  end

  # Verifica o resultado da operação
  if response.code.to_i == 201
    puts "Contato criado com sucesso!"
  else
    puts "Erro ao criar contato: #{response.body}"
  end
end

# Método para listar todos os contatos
def listar_contatos
  # Define a URL para o endpoint de listagem de contatos
  uri = URI("#{BASE_URL}/contatos")

  # Faz a requisição HTTP do tipo GET
  response = Net::HTTP.get_response(uri)

  # Verifica se a requisição foi bem-sucedida
  if response.is_a?(Net::HTTPSuccess)
    contatos = JSON.parse(response.body) # Converte o JSON para um array/hash Ruby
    puts "Contatos existentes:"
    contatos.each do |contato|
      puts "Nome: #{contato['nome']}, Email: #{contato['email']}, Telefone: #{contato['telefone']}"
    end
  else
    puts "Erro ao listar contatos: #{response.body}"
  end
end

# Solicita os dados do contato ao usuário
puts "Digite o nome do contato:"
nome = gets.chomp

puts "Digite o email do contato:"
email = gets.chomp

puts "Digite o telefone do contato:"
telefone = gets.chomp

# Executa as funções para criar o contato e listar todos os contatos
criar_contato(nome, email, telefone)
listar_contatos
