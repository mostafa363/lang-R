# FizzBuzz en R
# Programme qui imprime les nombres de 1 à 100 avec les règles suivantes :
# - Multiples de 3 : "Fizz"
# - Multiples de 5 : "Buzz"
# - Multiples de 3 et 5 : "FizzBuzz"
# - Sinon : le nombre lui-même

for (i in 1:100) {
  if (i %% 3 == 0 && i %% 5 == 0) {
    print("FizzBuzz")
  } else if (i %% 3 == 0) {
    print("Fizz")
  } else if (i %% 5 == 0) {
    print("Buzz")
  } else {
    print(i)
  }
}