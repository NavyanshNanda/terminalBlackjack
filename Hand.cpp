#include "Hand.h"

void Hand::addCard(const Card& card) {
    cards.push_back(card);
}

void Hand::clear() {
    cards.clear();
}

int Hand::getTotal() const {
    int total = 0;
    int aces = 0;

    for (const Card& card : cards) {
        int value = card.getValue();
        total += value;
        if (card.getRank() == Rank::ACE) {
            aces++;
        }
    }

    // Adjust for aces if we are busted
    while (total > 21 && aces > 0) {
        total -= 10; // Change an Ace from 11 to 1
        aces--;
    }

    return total;
}

bool Hand::isBusted() const {
    return getTotal() > 21;
}

bool Hand::isBlackjack() const {
    return cards.size() == 2 && getTotal() == 21;
}

std::string Hand::toString(bool hideFirstCard) const {
    std::string result = "";
    for (size_t i = 0; i < cards.size(); ++i) {
        if (i == 0 && hideFirstCard) {
            result += "[ Hidden Card ] ";
        } else {
            result += cards[i].toString() + " ";
        }
    }
    return result;
}
