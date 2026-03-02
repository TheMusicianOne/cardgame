import 'package:cardgame/cardgame.dart';

void main(List<String> arguments) {
  Deck deck = Deck();
  Player p0 = Player(0);
  Player p1 = Player(1);
  Player p2 = Player(2);
  Player p3 = Player(3);
  List<Player> players = [p0,p1,p2,p3];
  Round round1 = Round(1,players);

  //round1.playRound();
  Game game = Game(players);
  game.run();






}
