# Terminal Blackjack: Flashy Edition

Welcome to **Terminal Blackjack**, a fully interactive, text-based Blackjack game that runs directly in your terminal. This project features two complete implementations of the game logic and user interface: one written in **C++** and another written in **PowerShell**.

Both versions provide identical gameplay, including dynamic ASCII card art, colored terminal output, and a persistent betting system.

## 🚀 How to Start the Game

### 1. PowerShell Version

The PowerShell version is a standalone script that uses PowerShell 5.1+ classes and .NET methods for its logic and input handling.

**Requirements:**
- Windows PowerShell 5.1 or newer.

**Running the game:**
Open your terminal (PowerShell) in the project directory and run the script:
```powershell
.\blackjack.ps1
```

*(Note: If you receive an execution policy error, you may need to bypass it temporarily by running: `powershell -ExecutionPolicy Bypass -File .\blackjack.ps1`)*

### 2. C++ Version

The C++ version is built using object-oriented principles across multiple files and is compiled into a standalone executable.

**Requirements:**
- A C++17 compatible compiler (e.g., GCC, MSVC, Clang).
- CMake (version 3.10+).

**Building and running using CMake:**
1. Open your terminal in the project directory.
2. Create a build directory and run CMake:
   ```bash
   mkdir build
   cd build
   cmake ..
   cmake --build .
   ```
3. Run the compiled executable:
   ```bash
   # On Windows (MSVC generator typically places it in the Debug/Release folder)
   .\Debug\blackjack.exe
   
   # Or on Mac/Linux
   ./blackjack
   ```

**Alternative: Building with g++ directly:**
If you don't want to use CMake, you can compile the files directly:
```bash
g++ main.cpp Card.cpp Deck.cpp Hand.cpp Game.cpp -o blackjack
.\blackjack.exe
```

---

## 🎲 How It Works

### Game Loop & Betting
When you start the game, you are seated at the table with a starting balance of **$1000**.
1. **Place your bet**: Before cards are dealt, you will be prompted to enter a bet. You cannot bet more than your current balance. Enter `0` to cash out and exit the game.
2. **The Deal**: The dealer shuffles a standard 52-card deck and deals two cards to you, and two to themselves (with one of the dealer's cards hidden).
3. **Blackjack**: If you are dealt exactly 21 on your first two cards, you have Blackjack! You automatically win a 3:2 payout unless the dealer also has Blackjack (which results in a push).

### Player's Turn
During your turn, your hand's total value is displayed on the screen. Aces count as 1 or 11 automatically to benefit you the most.
You will be prompted to choose:
- **Hit `[H]`**: Draw another card to increase your total. Be careful—if your total goes over 21, you **Bust** and instantly lose your bet.
- **Stand `[S]`**: Keep your current total and end your turn.

### Dealer's Turn
Once you choose to stand (and if you haven't busted), the dealer reveals their hidden card.
- The dealer must draw cards until their total is **17 or higher**.
- If the dealer's total exceeds 21, they **Bust**, and you win the round.

### Resolving the Outcome
At the end of the round, your total is compared to the dealer's:
- If your total is higher than the dealer's, you win 1:1 on your bet.
- If the dealer's total is higher, you lose your bet.
- If it's a tie (Push), your bet is returned to you.

The deck is continuous and will automatically reshuffle when the remaining cards run low. You can continue playing rounds until you decide to walk away or your balance hits $0. Good luck!
