#ifndef GAME_H
#define GAME_H

#include "Deck.h"
#include "Hand.h"

class Game {
private:
    Deck deck;
    Hand playerHand;
    Hand dealerHand;
    int playerBalance;
    int currentBet;

    void dealInitialCards();
    void playerTurn();
    void dealerTurn();
    void resolveOutcome();
    bool placeBet();
    void displayGameState(bool hideDealerCard) const;
    void resetRound();

public:
    Game(int startingBalance);
    void start();
};

#endif // GAME_H
