import "Card.dart";
import "Player.dart";
import "dart:io";

class Round{
    final int round_number; //This is also the amount of cards that'll be given to each player each round
    final List<Player> players;
    Map<int,int> player_bids;
    Map<int,int> tricks_won;

    Round(this.round_number, this.players):
        player_bids = { for (Player p in players) p.id : 0 },
        tricks_won = { for (Player p in players) p.id : 0 };

    void play_one_trick(){
        Map<int,Card> played_so_far = {};
        for (Player p in players){
            print("The cards that have been played so far: ${played_so_far}");
            print("Your current deck of cards:");
            print("${p.playerhand}");
            print("Please indicate the index of the card that you want to play (starting from 0)");
            int cardindex = int.parse(stdin.readLineSync()!);
            Card chosen_card = p.playerhand[cardindex];
            p.playerhand.remove(chosen_card);
            played_so_far[p.id] = chosen_card;
        }
        if (played_so_far.length != players.length){
            print("Something went wrong, abort please.");

        }
        int winner = played_so_far.keys.reduce(
            (a, b) => 
            played_so_far[a]!.value > played_so_far[b]!.value ? a : b
            );
        tricks_won[winner] = tricks_won[winner]! + 1;
    }

    void collectBids() {
        for (Player p in players) {
            print('Player ${p.id}, enter your bid: ');
            print('Your hand: ${p.playerhand}');
            int bid = int.parse(stdin.readLineSync()!);
            player_bids[p.id] = bid;
        }
        print("Collected bids: ${player_bids}");
    }

    void playRound(){
        for(int i =0;i<round_number;i++){
            play_one_trick();
        }
        print("Succesfully ended this round");
        print("Bets reminder: ${player_bids}");
        print("Tricks won per player: ${tricks_won}");
    }

    List<Player> whoLost(){
        List<Player> lost_list = [];
        for (Player p in players){
            if (tricks_won[p.id] != player_bids[p.id]){
                lost_list.add(p);
            }
        }
        return lost_list;
    }
}