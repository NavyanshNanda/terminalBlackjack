#ifndef HAND_H
#define HAND_H

#include "Card.h"
#include <vector>
#include <string>

class Hand {
private:
    std::vector<Card> cards;

public:
    void addCard(const Card& card);
    void clear();

    int getTotal() const;
    bool isBusted() const;
    bool isBlackjack() const;

    // Display all cards (optionally hiding the first card for the dealer)
    std::string toString(bool hideFirstCard = false) const;
};

#endif // HAND_H
