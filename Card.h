#ifndef CARD_H
#define CARD_H

#include <string>
#include <iostream>

enum class Suit {
    HEARTS,
    DIAMONDS,
    CLUBS,
    SPADES
};

enum class Rank {
    TWO = 2, THREE, FOUR, FIVE, SIX, SEVEN, EIGHT, NINE, TEN,
    JACK, QUEEN, KING, ACE
};

class Card {
private:
    Suit suit;
    Rank rank;

public:
    Card(Suit s, Rank r);

    Suit getSuit() const;
    Rank getRank() const;

    // Get the numerical value(s) of the card.
    // Aces return 11 by default, context logic handles the 1 vs 11 cases in the Hand.
    int getValue() const;

    std::string toString() const;
};

#endif // CARD_H
