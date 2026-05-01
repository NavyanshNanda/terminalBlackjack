[console]::OutputEncoding = [System.Text.Encoding]::UTF8

enum Suit {
    Hearts
    Diamonds
    Clubs
    Spades
}

enum Rank {
    Two = 2
    Three = 3
    Four = 4
    Five = 5
    Six = 6
    Seven = 7
    Eight = 8
    Nine = 9
    Ten = 10
    Jack = 11
    Queen = 12
    King = 13
    Ace = 14
}

class Card {
    [Suit]$Suit
    [Rank]$Rank

    Card([Suit]$s, [Rank]$r) {
        $this.Suit = $s
        $this.Rank = $r
    }

    [int]GetValue() {
        if ([int]$this.Rank -ge 2 -and [int]$this.Rank -le 10) {
            return [int]$this.Rank
        }
        if ([int]$this.Rank -ge 11 -and [int]$this.Rank -le 13) {
            return 10
        }
        return 11 # Ace
    }

    [string]ToString() {
        $rankStr = ""
        switch ($this.Rank) {
            ([Rank]::Two) { $rankStr = "2" }
            ([Rank]::Three) { $rankStr = "3" }
            ([Rank]::Four) { $rankStr = "4" }
            ([Rank]::Five) { $rankStr = "5" }
            ([Rank]::Six) { $rankStr = "6" }
            ([Rank]::Seven) { $rankStr = "7" }
            ([Rank]::Eight) { $rankStr = "8" }
            ([Rank]::Nine) { $rankStr = "9" }
            ([Rank]::Ten) { $rankStr = "10" }
            ([Rank]::Jack) { $rankStr = "Jack" }
            ([Rank]::Queen) { $rankStr = "Queen" }
            ([Rank]::King) { $rankStr = "King" }
            ([Rank]::Ace) { $rankStr = "Ace" }
        }
        $suitStr = $this.Suit.ToString()
        return "[$rankStr of $suitStr]"
    }

    [string[]]GetAsciiLines([bool]$hidden) {
        if ($hidden) {
            return @(
                " ┌───────┐ ",
                " │░░░░░░░│ ",
                " │░░░░░░░│ ",
                " │░░░░░░░│ ",
                " └───────┘ "
            )
        }

        $rankStr = ""
        switch ($this.Rank) {
            ([Rank]::Two) { $rankStr = "2" }
            ([Rank]::Three) { $rankStr = "3" }
            ([Rank]::Four) { $rankStr = "4" }
            ([Rank]::Five) { $rankStr = "5" }
            ([Rank]::Six) { $rankStr = "6" }
            ([Rank]::Seven) { $rankStr = "7" }
            ([Rank]::Eight) { $rankStr = "8" }
            ([Rank]::Nine) { $rankStr = "9" }
            ([Rank]::Ten) { $rankStr = "10" }
            ([Rank]::Jack) { $rankStr = "J" }
            ([Rank]::Queen) { $rankStr = "Q" }
            ([Rank]::King) { $rankStr = "K" }
            ([Rank]::Ace) { $rankStr = "A" }
        }

        $suitChar = ""
        switch ($this.Suit) {
            ([Suit]::Hearts) { $suitChar = "♥" }
            ([Suit]::Diamonds) { $suitChar = "♦" }
            ([Suit]::Clubs) { $suitChar = "♣" }
            ([Suit]::Spades) { $suitChar = "♠" }
        }

        $topRank = $rankStr.PadRight(2, ' ')
        $botRank = $rankStr.PadLeft(2, ' ')

        return @(
            " ┌───────┐ ",
            " │ $topRank    │ ",
            " │   $suitChar   │ ",
            " │    $botRank │ ",
            " └───────┘ "
        )
    }
}

class Deck {
    [System.Collections.Generic.List[Card]]$Cards

    Deck() {
        $this.Cards = [System.Collections.Generic.List[Card]]::new()
        foreach ($s in [Enum]::GetValues([Suit])) {
            foreach ($r in [Enum]::GetValues([Rank])) {
                $this.Cards.Add([Card]::new($s, $r))
            }
        }
    }

    [void]Shuffle() {
        for ($i = $this.Cards.Count - 1; $i -gt 0; $i--) {
            $j = Get-Random -Minimum 0 -Maximum ($i + 1)
            $temp = $this.Cards[$i]
            $this.Cards[$i] = $this.Cards[$j]
            $this.Cards[$j] = $temp
        }
    }

    [Card]DealCard() {
        if ($this.Cards.Count -eq 0) {
            throw "No cards left in the deck!"
        }
        $lastIdx = $this.Cards.Count - 1
        $dealt = $this.Cards[$lastIdx]
        $this.Cards.RemoveAt($lastIdx)
        return $dealt
    }

    [int]CardsLeft() {
        return $this.Cards.Count
    }
}

class Hand {
    [System.Collections.Generic.List[Card]]$Cards

    Hand() {
        $this.Cards = [System.Collections.Generic.List[Card]]::new()
    }

    [void]AddCard([Card]$card) {
        $this.Cards.Add($card)
    }

    [void]Clear() {
        $this.Cards.Clear()
    }

    [int]GetTotal() {
        $total = 0
        $aces = 0

        foreach ($card in $this.Cards) {
            $val = $card.GetValue()
            $total += $val
            if ($card.Rank -eq [Rank]::Ace) {
                $aces++
            }
        }

        while ($total -gt 21 -and $aces -gt 0) {
            $total -= 10
            $aces--
        }

        return $total
    }

    [bool]IsBusted() {
        return $this.GetTotal() -gt 21
    }

    [bool]IsBlackjack() {
        return ($this.Cards.Count -eq 2 -and $this.GetTotal() -eq 21)
    }

    [void]PrintAscii([bool]$hideFirstCard) {
        if ($this.Cards.Count -eq 0) { return }
        
        for ($j = 0; $j -lt 5; $j++) {
            for ($i = 0; $i -lt $this.Cards.Count; $i++) {
                $isHidden = ($i -eq 0 -and $hideFirstCard)
                $cardLines = $this.Cards[$i].GetAsciiLines($isHidden)
                
                $color = "White"
                if (-not $isHidden) {
                    if ($this.Cards[$i].Suit -eq [Suit]::Hearts -or $this.Cards[$i].Suit -eq [Suit]::Diamonds) {
                        $color = "Red"
                    } else {
                        $color = "Cyan"
                    }
                } else {
                    $color = "DarkGray"
                }
                
                Write-Host -NoNewline $cardLines[$j] -ForegroundColor $color
            }
            Write-Host ""
        }
    }
}

class Game {
    [Deck]$Deck
    [Hand]$PlayerHand
    [Hand]$DealerHand
    [int]$PlayerBalance
    [int]$CurrentBet
    [string]$LastActionMsg

    Game([int]$startingBalance) {
        $this.PlayerBalance = $startingBalance
        $this.CurrentBet = 0
        $this.Deck = [Deck]::new()
        $this.Deck.Shuffle()
        $this.PlayerHand = [Hand]::new()
        $this.DealerHand = [Hand]::new()
        $this.LastActionMsg = ""
    }

    [void]ResetRound() {
        $this.PlayerHand.Clear()
        $this.DealerHand.Clear()
        $this.LastActionMsg = ""
        if ($this.Deck.CardsLeft() -lt 15) {
            $this.LastActionMsg = "[ Deck Reshuffled ]"
            $this.Deck = [Deck]::new()
            $this.Deck.Shuffle()
        }
    }

    [bool]PlaceBet() {
        Clear-Host
        Write-Host "====================================" -ForegroundColor Cyan
        Write-Host " TERMINAL BLACKJACK: FLASHY EDITION " -ForegroundColor Cyan
        Write-Host "====================================`n" -ForegroundColor Cyan

        Write-Host "Current Balance: `$ $($this.PlayerBalance)" -ForegroundColor Green
        if ($this.PlayerBalance -le 0) {
            Write-Host "`nYou are out of money! Game Over." -ForegroundColor Red
            return $false
        }

        while ($true) {
            $inputStr = Read-Host "`nEnter your bet (0 to quit)"
            $bet = 0
            if (-not [int]::TryParse($inputStr, [ref]$bet)) {
                Write-Host "Invalid input. Please enter a valid number." -ForegroundColor Red
                continue
            }

            if ($bet -eq 0) {
                return $false
            } elseif ($bet -lt 0) {
                Write-Host "Bet cannot be negative." -ForegroundColor Red
            } elseif ($bet -gt $this.PlayerBalance) {
                Write-Host "You cannot bet more than your current balance!" -ForegroundColor Red
            } else {
                $this.CurrentBet = $bet
                break
            }
        }
        return $true
    }

    [void]DisplayGameState([bool]$hideDealerCard) {
        Clear-Host
        Write-Host "====================================" -ForegroundColor Cyan
        Write-Host " TERMINAL BLACKJACK: FLASHY EDITION " -ForegroundColor Cyan
        Write-Host "====================================`n" -ForegroundColor Cyan

        if ($this.LastActionMsg) {
            Write-Host "$($this.LastActionMsg)`n" -ForegroundColor Magenta
        }

        Write-Host "DEALER's HAND:" -ForegroundColor Yellow
        $this.DealerHand.PrintAscii($hideDealerCard)
        if (-not $hideDealerCard) {
            Write-Host "Dealer Total: $($this.DealerHand.GetTotal())`n" -ForegroundColor Yellow
        } else {
            Write-Host "Dealer Total: ?`n" -ForegroundColor DarkGray
        }

        Write-Host "PLAYER's HAND:" -ForegroundColor Green
        $this.PlayerHand.PrintAscii($false)
        Write-Host "Player Total: $($this.PlayerHand.GetTotal())" -ForegroundColor Green
        Write-Host "Current Bet: `$$($this.CurrentBet)`n" -ForegroundColor Green
    }

    [void]DealInitialCards() {
        $this.PlayerHand.AddCard($this.Deck.DealCard())
        $this.DealerHand.AddCard($this.Deck.DealCard())
        $this.PlayerHand.AddCard($this.Deck.DealCard())
        $this.DealerHand.AddCard($this.Deck.DealCard())
    }

    [void]PlayerTurn() {
        while ($true) {
            if ($this.PlayerHand.IsBusted()) {
                Write-Host "!!! YOU BUSTED !!!" -ForegroundColor Red
                break
            }
            if ($this.PlayerHand.GetTotal() -eq 21) {
                Write-Host "You reached 21!" -ForegroundColor Green
                break
            }

            Write-Host "Press [H] to Hit or [S] to Stand..." -ForegroundColor Yellow
            $key = [Console]::ReadKey($true).KeyChar.ToString().ToUpper()
            
            if ($key -eq 'H') {
                $newCard = $this.Deck.DealCard()
                $this.LastActionMsg = "You drew the $($newCard.ToString())"
                $this.PlayerHand.AddCard($newCard)
                $this.DisplayGameState($true)
            } elseif ($key -eq 'S') {
                $this.LastActionMsg = "You stand."
                $this.DisplayGameState($true)
                break
            }
        }
    }

    [void]DealerTurn() {
        $this.LastActionMsg = "Dealer reveals hand..."
        $this.DisplayGameState($false)
        Start-Sleep -Seconds 1

        while ($this.DealerHand.GetTotal() -lt 17) {
            $newCard = $this.Deck.DealCard()
            $this.LastActionMsg = "Dealer draws $($newCard.ToString())"
            $this.DealerHand.AddCard($newCard)
            $this.DisplayGameState($false)
            Start-Sleep -Seconds 1
        }

        if ($this.DealerHand.IsBusted()) {
            Write-Host "!!! DEALER BUSTED !!!" -ForegroundColor Green
        } else {
            Write-Host "Dealer stands at $($this.DealerHand.GetTotal())." -ForegroundColor Yellow
        }
    }

    [void]ResolveOutcome() {
        $playerTotal = $this.PlayerHand.GetTotal()
        $dealerTotal = $this.DealerHand.GetTotal()

        Write-Host "`n--- RESULT ---" -ForegroundColor Cyan
        if ($this.PlayerHand.IsBusted()) {
            Write-Host "You lose `$$($this.CurrentBet)." -ForegroundColor Red
            $this.PlayerBalance -= $this.CurrentBet
        } elseif ($this.PlayerHand.IsBlackjack() -and -not $this.DealerHand.IsBlackjack()) {
            $payout = [int][math]::Floor($this.CurrentBet * 1.5)
            Write-Host "BLACKJACK! You win 3:2 payout! (`$$payout)" -ForegroundColor Green
            $this.PlayerBalance += $payout
        } elseif ($this.DealerHand.IsBusted()) {
            Write-Host "Dealer busted! You win `$$($this.CurrentBet)!" -ForegroundColor Green
            $this.PlayerBalance += $this.CurrentBet
        } elseif ($playerTotal -gt $dealerTotal) {
            Write-Host "You win `$$($this.CurrentBet)!" -ForegroundColor Green
            $this.PlayerBalance += $this.CurrentBet
        } elseif ($playerTotal -lt $dealerTotal) {
            Write-Host "Dealer wins! You lose `$$($this.CurrentBet)." -ForegroundColor Red
            $this.PlayerBalance -= $this.CurrentBet
        } else {
            Write-Host "Push! It's a tie. Bet returned." -ForegroundColor Yellow
        }
        
        Write-Host "`nPress any key to continue to the next round..." -ForegroundColor DarkGray
        $null = [Console]::ReadKey($true)
    }

    [void]Start() {
        while ($true) {
            $this.ResetRound()
            if (-not $this.PlaceBet()) {
                break
            }

            $this.LastActionMsg = "Cards dealt. Good luck!"
            $this.DealInitialCards()
            $this.DisplayGameState($true)

            if ($this.PlayerHand.IsBlackjack()) {
                Write-Host "`nYou got Blackjack!" -ForegroundColor Green
                Start-Sleep -Seconds 1
                $this.DisplayGameState($false)
                $this.ResolveOutcome()
                continue
            }

            $this.PlayerTurn()

            if (-not $this.PlayerHand.IsBusted()) {
                $this.DealerTurn()
            }

            $this.ResolveOutcome()
        }

        Clear-Host
        Write-Host "====================================" -ForegroundColor Cyan
        Write-Host " Thanks for playing!" -ForegroundColor Green
        Write-Host " You left the table with `$$($this.PlayerBalance)." -ForegroundColor Green
        Write-Host "====================================" -ForegroundColor Cyan
    }
}

# Entry point
try {
    $myGame = [Game]::new(1000)
    $myGame.Start()
} catch {
    Write-Host "An error occurred: $_" -ForegroundColor Red
}
