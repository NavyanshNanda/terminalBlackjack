#include "Card.h"

Card::Card(Suit s, Rank r) : suit(s), rank(r) {}

Suit Card::getSuit() const {
    return suit;
}

Rank Card::getRank() const {
    return rank;
}

int Card::getValue() const {
    if (rank >= Rank::TWO && rank <= Rank::TEN) {
        return static_cast<int>(rank);
    }
    if (rank >= Rank::JACK && rank <= Rank::KING) {
        return 10;
    }
    // Ace
    return 11;
}

std::string Card::toString() const {
    std::string rankStr;
    switch (rank) {
        case Rank::TWO:   rankStr = "2"; break;
        case Rank::THREE: rankStr = "3"; break;
        case Rank::FOUR:  rankStr = "4"; break;
        case Rank::FIVE:  rankStr = "5"; break;
        case Rank::SIX:   rankStr = "6"; break;
        case Rank::SEVEN: rankStr = "7"; break;
        case Rank::EIGHT: rankStr = "8"; break;
        case Rank::NINE:  rankStr = "9"; break;
        case Rank::TEN:   rankStr = "10"; break;
        case Rank::JACK:  rankStr = "Jack"; break;
        case Rank::QUEEN: rankStr = "Queen"; break;
        case Rank::KING:  rankStr = "King"; break;
        case Rank::ACE:   rankStr = "Ace"; break;
    }

    std::string suitStr;
    switch (suit) {
        case Suit::HEARTS:   suitStr = "Hearts"; break;
        case Suit::DIAMONDS: suitStr = "Diamonds"; break;
        case Suit::CLUBS:    suitStr = "Clubs"; break;
        case Suit::SPADES:   suitStr = "Spades"; break;
    }

    return "[" + rankStr + " of " + suitStr + "]";
}
