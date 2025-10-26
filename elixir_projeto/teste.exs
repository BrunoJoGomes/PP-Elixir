# IO.puts("Hello world!")

# IO.puts(1+2)
# num = 5
# num2 = 2
# resultado = num + num2
# IO.puts(resultado)

# if resultado >= 8 do
#   IO.puts("Entrei no if")
# else
#   IO.puts("Não entrei no if")
# end


# defmodule Recursao do
#   def imprimir_numeros(n) when n > 0 do
#     IO.puts(n)
#     imprimir_numeros(n - 1)
#   end

#   def imprimir_numeros(0) do
#     :ok
#   end
# end

# Recursao.imprimir_numeros(20)

# defmodule Matematica do
#   def soma(a, b) do
#     a + b
#   end
# end

# IO.puts Matematica.soma(10, 5)


# Tipos primitivos (Built-in types): Atom, Float, Function, Integer, List, Map, Process, Port, Tuple

# inteiro = 8
# flutuante = 8.0

# IO.puts(inteiro+flutuante)

# nome = "Bruno"
# frase = "Frase com \"aspas\" "
# concatenada = "Linguagem" <> " " <> "Elixir"

# IO.puts(nome)
# IO.puts(frase)
# IO.puts(concatenada)

# lista = ["A", "B", "C"]
# nova_lista = lista ++ ["D"]

# IO.inspect(lista)
# IO.inspect(nova_lista)

# lista = [1, "Bianca", true, :bcc]
# IO.inspect(lista)

# dados = %{"nome" => "José", "sobrenome" => "Valim"}
# IO.puts(dados["nome"])

# tupla = {10, 20, 30}
# IO.puts(elem(tupla,1))

# letra = "1"
# numero = 1

# IO.puts(letra+numero)

# defmodule Moeda do
#   defstruct valor: 0.0

#   def para_dolar(%Moeda{valor: valor}) do
#     valor / 5.0
#   end

#   def conversao do
#     meu_valor = %Moeda{valor: 100.0}
#     IO.puts("Valor em reais: #{meu_valor.valor}")
#     IO.puts("Valor em dólares: #{para_dolar(meu_valor)}")
#   end
# end

# Moeda.conversao()



# Atribuir função a uma variável
# dobrar = fn x -> x * 2 end
# IO.puts("Resultado: #{dobrar.(5)}")


# Retornar uma função de dentro de outra função
# defmodule Saudacao do
#   def criar(prefixo), do: fn nome -> "#{prefixo}, #{nome}!" end
# end

# ola = Saudacao.criar("Olá")
# IO.puts(ola.("Celso!"))


# Armazenar funções em uma estrutura de dados (lista)
# funcoes = [fn x -> x + 1 end, fn x -> x * 2 end]
# IO.puts("Resultado aplicando 2º função da lista: #{Enum.at(funcoes, 1).(5)}")

# Passar função como parâmetro
# defmodule Saudacao do
#   def mostrar(func, nome), do: func.(nome)
# end

# cumprimentar = fn nome -> "Olá, #{nome}!" end

# IO.puts(Saudacao.mostrar(cumprimentar, "Bianca!"))


# Função de alta ordem com polimorfismo
# defmodule Operacoes do
#   def aplicar(func, valor) do
#     func.(valor)
#   end
# end
# dobrar = fn x -> x * 2 end
# quadrado = fn x -> x * x end
# IO.puts("Resultado da função dobrar: #{Operacoes.aplicar(dobrar, 5)}")
# IO.puts("Resultado da função quadrado: #{Operacoes.aplicar(quadrado, 5)}")

# MAP
# numeros = [1, 2, 3, 4]
# dobrados = Enum.map(numeros, fn x -> x * 2 end)
# IO.inspect(dobrados)

# REDUCE
# soma = Enum.reduce(numeros, 0, fn x, acc -> acc + x end)
# IO.puts("Resultado reduce: #{soma}")

# FILTER
# pares = Enum.filter(numeros, fn x -> rem(x, 2) == 0 end)
# IO.inspect(pares)


# Encadeamento de funções
# resultado =
#   [1, 2, 3, 4]
#   |> Enum.map(fn x -> x * 2 end)   # Dobra cada número
#   |> Enum.filter(fn x -> rem(x, 4) == 0 end)  # Filtra divisíveis por 4

# IO.inspect(resultado)

# Função parcial

# soma = fn a, b -> a + b end
# #Função parcial
# soma_com_5 = fn x -> soma.(5, x) end

# IO.puts("Resultado: #{soma_com_5.(10)}")

# Função parcial com & "Currying simulado"

# soma = fn a, b -> a + b end
# #Função parcial
# soma_com_5 = &soma.(5, &1) # Fixa o primeiro argumento

# IO.puts("Resultado: #{soma_com_5.(10)}")


# spawn/1
# spawn(fn -> IO.puts("Olá, Celso do processo criado com spawn/1!") end)

# spawn/3
# defmodule Saudacao do
#   def ola do
#     IO.puts("Olá, Celso do processo criado com spawn/3!")
#   end
# end

# spawn(Saudacao, :ola, [])

# task
# task = Task.async(fn -> 1 + 2 end)
# resultado = Task.await(task)
# IO.puts("Resultado: #{resultado}")


# defmodule Receptor do
#   def start do
#     receive do
#       {:msg, texto} ->
#         IO.puts("Recebi: #{texto}")
#     end
#   end
# end

# pid = spawn(Receptor, :start, [])
# send(pid, {:msg, "Oi do outro processo!"})


# defmodule Filho do
#   def trabalho(remetente) do
#     :timer.sleep(1000)
#     send(remetente, :feito)
#   end
# end

# _pid = spawn(Filho, :trabalho, [self()])

# receive do
#   :feito -> IO.puts("O processo filho terminou seu trabalho!")
# end


# Processo 1
# spawn(fn ->
#   for i <- 1..3 do
#     IO.puts("Processo 1: #{i}")
#     :timer.sleep(500)
#   end
# end)

# # Processo 2
# spawn(fn ->
#   for i <- 1..3 do
#     IO.puts("Processo 2: #{i}")
#     :timer.sleep(700)
#   end
# end)

# :timer.sleep(3000)



# defmodule Loop do
#   def start do
#     loop()
#   end

#   defp loop do
#     receive do
#       {:msg, texto} ->
#         IO.puts("Recebi mensagem: #{texto}")
#         loop()
#     end
#   end
# end

# pid = spawn(Loop, :start, [])

# send(pid, {:msg, "Olá, Celso"})
# send(pid, {:msg, "Como vai?"})


defmodule Contador do
  use GenServer

  def start_link(valor_inicial) do
    GenServer.start_link(__MODULE__, valor_inicial, name: __MODULE__)
  end

  def incrementar do
    GenServer.cast(__MODULE__, :inc)
  end

  def valor do
    GenServer.call(__MODULE__, :valor)
  end

  def init(valor_inicial) do
    {:ok, valor_inicial}
  end

  def handle_cast(:inc, estado) do
    {:noreply, estado + 1}
  end

  def handle_call(:valor, _from, estado) do
    {:reply, estado, estado}
  end
end

{:ok, _pid} = Contador.start_link(0)
Contador.incrementar()
IO.puts("Valor atual: #{Contador.valor()}")
