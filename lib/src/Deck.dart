import "Card.dart";
import "Suite.dart";

class Deck{
    List<Card> cards = [];
    Deck(){
        for (Suite suite in Suite.values){
            for( int value=2;value<=14;value++){
                cards.add(Card(value,suite));
            }
        }
        shuffle();
    }

    void shuffle(){
        cards.shuffle();
    }

    Card draw(){
        Card card = cards.removeLast();
        return card;
    }

}