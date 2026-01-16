library(dplyr)
library(nycflights13)
library(ggplot2)

# 1. Crie os objetos:
# - nome com seu nome (não esqueça das aspas); 
# - idade com a sua idade;
# - ano com seu ano de nascimento;
# - r sendo TRUE se você já conhecia o R, e FALSE caso contrário.
# Execute as seguintes operações e comente os resultados:
# - idade + ano
# - ano + r
# - idade - r
# - r * nome
# - rep(nome, idade)

nome <- "Giovana"
idade <- 20
ano <- 2005
r <- FALSE

idade + ano
# Operação válida: soma de números inteiros 
ano + r
# Operação válida: soma de número inteiro com binário, que se traduz em 0 quando FALSE
idade - r
# Operação válida: substração de número inteiro com binário, que se traduz em 0 quando FALSE
rep(nome, idade)
# Operação válida: repetição de texto uma quantidade de vezes inteira
r * nome
# Error in r * nome : argumento não-numérico para operador binário
# A operação r * nome não pôde ser executada porque não é possível realizar uma multiplicação matemática de texto.


# 2. A partir da função seq, crie uma sequência de valores x variando de -4 à 4 com 10 valores (utilize o parâmetro length = 10). 
# Daí, crie uma variável y contendo os valores de x elevados ao quadrado e faça plot(x, y, type="1").

?seq
x = seq(from=-4, to=4, length=10)
y = x ^ 2
?plot
#plot(x=x, y=y, type="1")
plot(x=x, y=y)

# 3. Repita o gráfico anterior utilizando length = 1000 para gerar x. Qual a diferença entre os gráficos?
x = seq(from=-4, to=4, length=1000)
y = x ^ 2
plot(x=x, y=y)
# O gráfico ficou mais "preenchido", com mais instâncias de valores.

# 4. Crie o vetor s <- seq(0, 1000, by = 30) e responda:
s = seq(0, 1000, by = 30)
s
# (a) Qual é a posição do número 510?
?which
which(s == 510)
# (b) Quantos elementos existem nesse vetor?
length(s)
# (c) Qual é a diferença entre o último e o vigésimo número?
s[length(s)-1]
s[20]
s[length(s)-1] - s[20]
# (d) Sem utilizar a função mean(s), qual é a média de s? 
sum(s) / length(s)

# 5. Crie o vetor w <- c(5, 10, 50, 30, 1, 0, 2, 300, 100, 60). 
w = c(5, 10, 50, 30, 1, 0, 2, 300, 100, 60)
w
# A partir de w, utilize funções do R para chegar no vetor (100, 60, 50, 30, 10, 5, 2, 1).
z = sort(x = w, decreasing=TRUE)
z = head(z, -1)
z = tail(z, -1)
z
