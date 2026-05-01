#include "Game.h"
#include <iostream>
#include <string>
#include <limits>

Game::Game(int startingBalance) : playerBalance(startingBalance), currentBet(0) {
    deck.shuffle();
}

void Game::resetRound() {
    playerHand.clear();
    dealerHand.clear();
    // Reshuffle if deck is running low
    if (deck.cardsLeft() < 15) {
        std::cout << "\n[ Reshuffling Deck ]\n";
        deck = Deck();
        deck.shuffle();
    }
}

bool Game::placeBet() {
    std::cout << "\nCurrent Balance: $" << playerBalance << "\n";
    if (playerBalance <= 0) {
        std::cout << "You are out of money! Game Over.\n";
        return false;
    }

    while (true) {
        std::cout << "Enter your bet (0 to quit): $";
        if (!(std::cin >> currentBet)) {
            std::cin.clear();
            std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
            std::cout << "Invalid input. Please enter a valid number.\n";
            continue;
        }

        if (currentBet == 0) {
            return false;
        } else if (currentBet < 0) {
            std::cout << "Bet cannot be negative.\n";
        } else if (currentBet > playerBalance) {
            std::cout << "You cannot bet more than your current balance!\n";
        } else {
            break;
        }
    }
    return true;
}

void Game::displayGameState(bool hideDealerCard) const {
    std::cout << "\n--- Current State ---\n";
    std::cout << "Dealer's Hand: " << dealerHand.toString(hideDealerCard) << "\n";
    if (!hideDealerCard) {
        std::cout << "Dealer's Total: " << dealerHand.getTotal() << "\n";
    }

    std::cout << "\nPlayer's Hand: " << playerHand.toString() << "\n";
    std::cout << "Player's Total: " << playerHand.getTotal() << "\n";
    std::cout << "---------------------\n";
}

void Game::dealInitialCards() {
    playerHand.addCard(deck.dealCard());
    dealerHand.addCard(deck.dealCard());
    playerHand.addCard(deck.dealCard());
    dealerHand.addCard(deck.dealCard());
}

void Game::playerTurn() {
    while (true) {
        if (playerHand.isBusted()) {
            std::cout << "\n!!! You Busted !!!\n";
            break;
        }
        if (playerHand.getTotal() == 21) {
            std::cout << "\nYou reached 21!\n";
            break;
        }

        std::cout << "\nChoose action: (h)it or (s)tand: ";
        char choice;
        std::cin >> choice;

        if (choice == 'h' || choice == 'H') {
            Card newCard = deck.dealCard();
            std::cout << "\nYou draw: " << newCard.toString() << "\n";
            playerHand.addCard(newCard);
            displayGameState(true);
        } else if (choice == 's' || choice == 'S') {
            std::cout << "\nYou stand.\n";
            break;
        } else {
            std::cout << "Invalid choice.\n";
        }
    }
}

void Game::dealerTurn() {
    std::cout << "\n--- Dealer's Turn ---\n";
    displayGameState(false);

    while (dealerHand.getTotal() < 17) {
        Card newCard = deck.dealCard();
        std::cout << "Dealer draws: " << newCard.toString() << "\n";
        dealerHand.addCard(newCard);
        displayGameState(false);
    }

    if (dealerHand.isBusted()) {
        std::cout << "\n!!! Dealer Busted !!!\n";
    } else {
        std::cout << "\nDealer stands at " << dealerHand.getTotal() << ".\n";
    }
}

void Game::resolveOutcome() {
    int playerTotal = playerHand.getTotal();
    int dealerTotal = dealerHand.getTotal();

    if (playerHand.isBusted()) {
        std::cout << "You lose $" << currentBet << ".\n";
        playerBalance -= currentBet;
    } else if (playerHand.isBlackjack() && !dealerHand.isBlackjack()) {
        std::cout << "Blackjack! You win 3:2 payout! ($" << (currentBet * 1.5) << ")\n";
        playerBalance += static_cast<int>(currentBet * 1.5);
    } else if (dealerHand.isBusted()) {
        std::cout << "Dealer busted! You win $" << currentBet << "!\n";
        playerBalance += currentBet;
    } else if (playerTotal > dealerTotal) {
        std::cout << "You win $" << currentBet << "!\n";
        playerBalance += currentBet;
    } else if (playerTotal < dealerTotal) {
        std::cout << "Dealer wins! You lose $" << currentBet << ".\n";
        playerBalance -= currentBet;
    } else {
        std::cout << "Push! It's a tie. Bet returned.\n";
    }
}

void Game::start() {
    std::cout << "Welcome to Terminal Blackjack!\n";
    
    while (true) {
        resetRound();
        if (!placeBet()) {
            break;
        }

        dealInitialCards();
        displayGameState(true);

        if (playerHand.isBlackjack()) {
            std::cout << "\nYou got Blackjack!\n";
            displayGameState(false); // Reveal dealer hand
            resolveOutcome();
            continue;
        }

        playerTurn();

        if (!playerHand.isBusted()) {
            dealerTurn();
        }

        resolveOutcome();
    }

    std::cout << "\nThanks for playing! You left with $" << playerBalance << ".\n";
}
