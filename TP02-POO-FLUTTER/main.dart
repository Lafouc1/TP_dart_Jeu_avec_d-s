import 'dart:io';
import 'dart:math';
import 'bot.dart';
import 'Player.dart';

void main(){
  //Création et initialisation du joueur
  final player1 = Player();
  print('Entrez le nom de votre joueur :');
  player1.namePlayer = stdin.readLineSync()!;
  player1.force = 1;
  player1.vie = 100;

  // Création et initialisation du bot1
  final b1 = bot();
  b1.nameBot = 'Scout';
  b1.force = 1;
  b1.vie = 100;

    // Boucle de jeu jusqu'à ce que la vie du bot ou du joueur soit épuisée
  for (int tour = 1; b1.vie > 0 && player1.vie > 0; tour++) {
    quiCommence(player1, b1);
    print('Fin du tour $tour');
    }

  if (player1.vie < b1.vie) {
    // Annonce la victoire du bot
    print('Le bot a gagné la partie!');
  }
  else if (b1.vie < player1.vie) {
      // Annonce la victoire du joueur
  print('Vous avez gagné la partie!');
  }
}

//fonction pour lancer les dés
int lancerDes(String name){
  var des = Random();
  int nombreAleatoire1 = des.nextInt(6) + 1; // Un nombre entre 1 et 6 inclus
  int nombreAleatoire2 = des.nextInt(6) + 1; // Un nombre entre 1 et 6 inclus
  int resultat = nombreAleatoire1 + nombreAleatoire2;
  return resultat;
}

void attaqueJoueur(Player player1, bot b1) {
  print('${player1.namePlayer}, appuyez sur Entrée pour lancer les dés');
    stdin.readLineSync(); // Attend que l'utilisateur appuie sur Entrée
    int scoreJoueur = lancerDes(player1.namePlayer);// Lancer les dés(joueur) et obtenir le score

    print('${player1.namePlayer} lance les dés... $scoreJoueur');
    print('${player1.namePlayer} assène un coup sur le bot avec une force de $scoreJoueur');

    // Réduire la vie du bot en fonction du score du joueur
    b1.vie -= scoreJoueur;

    print('${b1.nameBot} - Santé ${b1.vie}%');
}

void attaqueBot(bot b1, Player player1) {
  int scoreBot = lancerDes(b1.nameBot);// Lancer les dés(bot) et obtenir le score

    print('${b1.nameBot} lance les dés... $scoreBot');
    print('${b1.nameBot} assène un coup sur le bot avec une force de $scoreBot');

    // Réduire la vie du joueur en fonction du score du bot
    player1.vie -= scoreBot;

    print('${player1.namePlayer} - Santé ${player1.vie}%');
}

int quiCommence(Player player1, bot b1){
  var piece = Random();
  int resultat = piece.nextInt(2); // Un nombre entre 0 et 1
  if (resultat == 0){
    print('${player1.namePlayer} commence');
    attaqueJoueur(player1, b1);
    attaqueBot(b1, player1);
  } else {
    print('${b1.nameBot} commence');
    attaqueBot(b1, player1);
    attaqueJoueur(player1, b1);
  }
  return resultat;
}