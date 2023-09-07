n1 = int(input("Insira o primeiro número: "))
n2 = int(input("Insira o segundo número: "))

soma = n1 + n2

media = ( soma / 2)


if media >=7:
  print("Sua media foi {}, por isso está Aprovado".format(media))
elif media >=5 and media <7:
    print("Sua media foi {}, por isso está de Recuperação".format(media))
else:
  print("Sua media foi {}, por isso está reprovado".format(media))

