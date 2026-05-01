#include "Deck.h"
#include <algorithm>
#include <random>
#include <chrono>
#include <stdexcept>

Deck::Deck() {
    // Initialize a standard 52-card deck
    Suit suits[] = {Suit::HEARTS, Suit::DIAMONDS, Suit::CLUBS, Suit::SPADES};
    Rank ranks[] = {Rank::TWO, Rank::THREE, Rank::FOUR, Rank::FIVE, Rank::SIX,
                    Rank::SEVEN, Rank::EIGHT, Rank::NINE, Rank::TEN,
                    Rank::JACK, Rank::QUEEN, Rank::KING, Rank::ACE};

    for (Suit s : suits) {
        for (Rank r : ranks) {
            cards.push_back(Card(s, r));
        }
    }
}

void Deck::shuffle() {
    unsigned seed = std::chrono::system_clock::now().time_since_epoch().count();
    std::default_random_engine engine(seed);
    std::shuffle(cards.begin(), cards.end(), engine);
}

Card Deck::dealCard() {
    if (cards.empty()) {
        throw std::out_of_range("No cards left in the deck!");
    }
    Card dealt = cards.back();
    cards.pop_back();
    return dealt;
}

int Deck::cardsLeft() const {
    return cards.size();
}
