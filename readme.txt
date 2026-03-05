Compilateur de language simple vers MIPS

1. fonctionnalités

types de base:
  - entiers: 10, 20 
  - Booléens: true, false
  - chaine de char: "test"

operateurs: 
  - Arithmétiques: `+`, `-`, `*`, `/`, `%`
  - logiques: `&&`, `||`, `!`
  - comparaison: `<`, `>`, `==`

variables
  - Déclaration: `let x = 5`
  - Assignation: `x := 10`

Fonctions d'entrée/sortie
  - Afficher un entier: `print_int(x)`
  - Afficher un booleen: `print_bool(b)`
  - Afficher une chaine de char: `print_string(s)`
  - lit un entier: `read_int()`
  - Lit une chaîne: `read_string()`

Structure de controle
  - CONDITIONNELLE
    if condition then expression else expression
  - BOUCLE 
    while condition do expression


Fonctions (main) / Fonctions utilisateur
  - je n'ai pas reussis à les implementer

Séquences
  - Enchaînement d'instructions avec `;`


Compilation et test

./main.exe <fichier.test>
spim -file fichier.test

exemple de test simple 
print_int(42)
doit afficher 42

les test sont reunis dans le dossier /tests, il faut un fichier avec le code de notre languge ensui une fois compiler on peut copier coller la sortie dans un autre fichier ou utilier l'operateurs > pour mettre le resultat dans un fichier mips (.s) que l'on va éxecuter avec la commande suivant: 

spim -file test.s

différent test on été effectuer vous pouver faire les votres ou consulter le dossier /tests composer des dichiers .txt contenant le code de notre language et dans certains cas le .s associer déja existant (au début j'avais un fichier .s et j'écrasais son contenu après j'ai essayer de faire un .s pour chaque c pour ca)

