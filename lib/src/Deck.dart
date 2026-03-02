import "Card.dart";
import "Suite.dart";

class Deck{
    List<Card> cards = [];
    
    Deck._(){
        for (Suite suite in Suite.values){
            for( int value=2;value<=14;value++){
                cards.add(Card(value,suite));
            }
        }
    }

    void shuffle(){
        cards.shuffle();
    }

    factory Deck(){
        Deck deck = Deck._();
        deck.shuffle();
        return deck;
    }

    Card draw(){
        Card card = cards.removeLast();
        return card;
    }

}