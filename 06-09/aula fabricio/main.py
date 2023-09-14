n1 = int(input("Insira o primeiro número: "))
n2 = int(input("Insira o segundo número: "))

while (n1 >= 0 and n1 <= 10) and (n2 >= 0 and n2 <= 10):
  
  soma = n1 + n2

  media = ( soma / 2)


  if media >=7:
    print("Sua media foi {}, por isso está Aprovado".format(media))
  elif media >=5 and media <7:
      print("Sua media foi {}, por isso está de Recuperação".format(media))
  #Prova final 2 e 4.9
  else:
    print("Sua media foi {}, por isso está Reprovado".format(media))
  break
else:
  print("Insira um valor entre 0 e 10")

