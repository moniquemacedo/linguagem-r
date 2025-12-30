# ==================================================
# Exercício 1 - Crie um vetor com 12 números inteiros
# ==================================================

vetor1 = c(1:12)
vetor1


# ==================================================
# Exercício 2 - Crie uma matriz com 4 linhas e 4 colunas preenchida com números inteiros
# ==================================================

matriz1 = matrix(c(1:16), nrow = 4, ncol = 4)
matriz1



# ==================================================
# Exercício 3 - Crie uma lista unindo o vetor e matriz criados anteriormente
# ==================================================

lista1 = list(vetor1, matriz1)
lista1



# ==================================================
# Exercício 4 - Usando a funcao read.table() leia o arquivo do link abaixo para uma dataframe
# https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv
# ==================================================

df = read.table("https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv",
                header = TRUE,
                sep = ","
            
)
class(df)
df



# ==================================================
# # Exercicio 5 - Transforme o dataframe anterior, em um dataframe nomeado com os seguintes labels:
# c("col1", "col2", "col3", "col4", "col5")
# ==================================================

names(df) = c("col1", "col2", "col3", "col4", "col5")
df



# ==================================================
# Exercicio 6 - Imprima na tela o dataframe iris, 
# verifique quantas dimensoes existem no dataframe iris
# imprima um resumo do dataset
# ==================================================

iris
class(iris)
dim(iris)
summary(iris)
str(iris)



# ==================================================
# Exercicio 7 - Crie um plot simples usando as duas primeiras colunas do dataframe iris
# ==================================================

plot(iris$Sepal.Length, iris$Sepal.Width) # Caso ocorra erro de margem, ampliar a janela de plots no RStudio




# ==================================================
# Exercicio 8 - Usando s função subset, crie um novo dataframe 
# com o conjunto de dados do dataframe iris em que Sepal.Length > 7
# ==================================================

novo_df = subset(iris, Sepal.Length > 7)



# ==================================================
# Exercicio 9 - Crie um dataframe que seja cópia do dataframe iris 
# e usando a função slice(), divida o dataframe em um subset de 15 linhas
# ==================================================

install.packages("dplyr") # install.packages("dplyr")  # executar apenas uma vez
library(dplyr)
copia_df = iris
copia_df
slice(copia_df, 1:15)



# ==================================================
# Exercicio 10 - Use a funcao filter no seu novo dataframe 
# criado no item anterior e retorne apenas valores em que Sepal.Length > 6
# ==================================================

filter(copia_df, Sepal.Length > 6)
