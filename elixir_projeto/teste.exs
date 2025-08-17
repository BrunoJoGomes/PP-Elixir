# IO.puts("Hello world!")

# # IO.puts(1+2)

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

defmodule Moeda do
  defstruct valor: 0.0

  def para_dolar(%Moeda{valor: valor}) do
    valor / 5.0
  end

  def conversao do
    meu_valor = %Moeda{valor: 100.0}
    IO.puts("Valor em reais: #{meu_valor.valor}")
    IO.puts("Valor em dólares: #{para_dolar(meu_valor)}")
  end
end

Moeda.conversao()
