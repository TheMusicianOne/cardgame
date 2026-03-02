import "Suite.dart";

class Card{
    final int value;
    final Suite suite;

    const Card(this.value,this.suite);


    @override
    String toString() {
        String display = value <= 10 ? '$value' 
                    : value == 11 ? 'J'
                    : value == 12 ? 'Q'
                    : value == 13 ? 'K'
                    : 'A';
        return '$display of ${suite.name}';
  }
}
