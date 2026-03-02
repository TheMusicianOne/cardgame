import "Card.dart";

class Player {
    final int id;
    List<Card> playerhand = [];
    int remaining_lives =1;
    Player(this.id);
}