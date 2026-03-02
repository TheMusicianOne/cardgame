import "Card.dart";
import "Player.dart";
import "Deck.dart";
import "Round.dart";

class Game{
    Deck deck = Deck();

    List<Player> players;
    late Round current_round;

    Game(this.players){
        current_round = Round(1,players);
    }



    void _dealHands(){
        for (int i = 0; i <current_round.round_number; i++){
            for (Player p in players){
                p.playerhand.add(deck.draw());
            }
        }
    }

    void _handle_elimination(List<Player> whoLost){
        for (Player p in whoLost){

            if (p.remaining_lives ==1){
                players.remove(p);
            }
            else{
                p.remaining_lives-=1;
            }
        }
    }

    void _print_round_results(List<Player> whoLost){
        print("Players ${whoLost.map((p)=> p.id)} lost one life each");
        print("Remaining players in the game: ${players.map((p)=> p.id)}");
    }

    void run(){
        while (players.length >1){
            _dealHands();
            current_round.collectBids();
            current_round.playRound();
            List<Player> lostlist = current_round.whoLost();
            _handle_elimination(lostlist);
            _print_round_results(lostlist);
            current_round = Round(current_round.round_number+1,players);
        }
    }

}