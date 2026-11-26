# Blockchain Technology and Cryptocurrencies

This repository contains the laboratory implementations for the **Blockchain Technology and Cryptocurrencies** course at **FERIT (Faculty of Electrical Engineering, Computer Science and Information Technology Osijek)**.

---

## 📌 Overview

The project implements core blockchain and cryptographic primitives in Python:

* **Task 1 (Base58 Encoding & Decoding):** Converts raw text into Bitcoin's Base58 format and decodes it back.
* **Task 2 (SHA-256 Hashing):** Computes cryptographic hash digests using SHA-256.
* **Task 3 (Cryptocurrency & Blockchain Architecture):** An object-oriented simulation containing `Transaction`, `Block`, `Blockchain`, and `Wallet` classes with automatic Genesis block generation, previous-hash chaining, and JSON serialization.
* **Task 4 (Tokenomics & Supply Analysis):** A mathematical and economic explanation of cryptocurrency market capitalization, analyzing why Shiba Inu cannot realistically reach \$0.10.

---

## ⚙️ Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/ahmetalperx/blockchain_technology_and_cryptocurrencies.git
   cd blockchain_technology_and_cryptocurrencies
   ```

2. Install the required dependencies:
   ```bash
   pip install -r requirements.txt
   ```

---

## 🚀 Execution

Run the main program:

```bash
python main.py
```

---

## 🖥️ Program Output

```text
# -------------------------------------------------- << task_1 >> -------------------------------------------------- #

text = FERIT

encoded_text = 8vpytW7

decoded_text = FERIT

# -------------------------------------------------- << task_2 >> -------------------------------------------------- #

text = FERIT

sha256_hash = 0ec299f96b70e36bc823d0a546b725fccc97c00e00dba67f7322abc9ab6ce0eb

# -------------------------------------------------- << task_3 >> -------------------------------------------------- #

{

    "blockchain" : [

        {
            "index" : 0,
            "timestamp" : "15.3.2023.",
            "data" : "Genesis blok",
            "previous_hash" : "",
            "hash" : "1f5d7072bd3a521117ccde5da7d9bfb300ba21e9cbc32dfb90c45cacfd4ba020"
        },

        {
            "index" : 1,
            "timestamp" : "16.3.2023.",
            "data" : {
                "sender" : "Profesor",
                "recipient" : "Student",
                "quantity" : 25
            },
            "previous_hash" : "1f5d7072bd3a521117ccde5da7d9bfb300ba21e9cbc32dfb90c45cacfd4ba020",
            "hash" : "c7bfd299ec25f58c15d5b84eb6460042829a51c2e1be2f3261c51839de06f4ae"
        },

        {
            "index" : 2,
            "timestamp" : "17.3.2023.",
            "data" : {
                "sender" : "Student",
                "recipient" : "Cryptowhale",
                "quantity" : 34
            },
            "previous_hash" : "c7bfd299ec25f58c15d5b84eb6460042829a51c2e1be2f3261c51839de06f4ae",
            "hash" : "af00e280872546c5a347f0c47bdcc7630c3dd3d3027ce081c076219ffef56b8a"
        },

        {
            "index" : 3,
            "timestamp" : "18.3.2023",
            "data" : {
                "sender" : "Cryptowhale",
                "recipient" : "Profesor",
                "quantity" : 34
            },
            "previous_hash" : "af00e280872546c5a347f0c47bdcc7630c3dd3d3027ce081c076219ffef56b8a",
            "hash" : "37aec5892ba45a1771d9c5cd5467b57520318a209b2e791f1d4a826f826ee1dc"
        }

    ]

}

# -------------------------------------------------- << task_4 >> -------------------------------------------------- #

Why won't Shiba Inu reach a value of 10 cents anytime soon ?

[ Economic & Mathematical Explanation ]

1. Market Capitalization Formula:

Market Cap = Price * Circulating Supply

2. Circulating Supply of Shiba Inu (from Blockchain Explorer):

~ 589,000,000,000,000 SHIB (589 Trillion tokens)

3. Required Market Cap for 10 Cents ($0.10):

589 Trillion * $0.10 = $58.9 Trillion USD

4. Comparison with Global Economics:

- Total Cryptocurrency Market Cap : ~$2.5 Trillion USD

- Total United States Annual GDP  : ~$27 Trillion USD

- Combined Top 4 US Tech Giants   : ~$10 Trillion USD

Conclusion:

For Shiba Inu to reach $0.10, its market cap would need to exceed double the entire US GDP and ~24 times the entire cryptocurrency market combined.

Due to this enormous circulating supply, reaching 10 cents is economically impossible.

# ------------------------------------------------------------------------------------------------------------------ #
```

---

## 💎 Laboratory Exercise 5: Ethereum and Smart Contracts

The Solidity smart contracts for **Laboratory Exercise 5** (exercises 3 & 4 combined) are located in the [`contracts/`](./contracts) directory:

### 1. Assignment 1: Inheritance & Array Manipulation (`contracts/Assignment1_ParentChild.sol`)

* **`Parent` Contract:** Contains an internal statically initialized array `[2, 4, 6, 8, 10]` with functions:
  * `get(uint i)`: Returns the element at index `i` (with boundary checks).
  * `getArr()`: Returns the entire array.
  * `push(uint i)`: Appends an element to the array.
  * `pop()`: Removes the last element from the array.
  * `getLength()`: Returns the current length of the array.
  * `remove(uint index)`: Compacts the array by shifting elements left and popping the last slot.
  * `increaseValue(uint index, uint amount)`: Increases the element value by a given amount.
  * `decreaseValue(uint index, uint amount)`: Decreases the element value by a given amount.
* **`Child` Contract (`is Parent`):** Inherits from `Parent` and extends its capabilities:
  * `squareAllElements()`: Squares every number in the array.
  * `contains(uint number)`: Returns a boolean indicating whether the specified number exists in the array.
  * `arrayAvg`: Private state variable initialized to 0 in the constructor.
  * `setAverage()`: Calculates and sets `arrayAvg` to the average of all array elements.
  * `getAverage()`: Getter returning `arrayAvg`.

#### 📸 Remix IDE Execution & Verification Screenshots

1. **Solidity Source Code in Remix IDE:**
   ![Solidity Source Code in Remix IDE](screenshots/01_solidity_editor.png)

2. **Compilation Success (`solc 0.8.34`):**
   ![Compilation Success](screenshots/02_compilation_success.png)

3. **Deployment on Remix VM (`Child` Contract):**
   ![Contract Deployed](screenshots/03_contract_deployed.png)

4. **Interactive Contract Method Execution (`contains`, `getArr`, `getAverage`):**
   ![Contract Interactions](screenshots/04_contract_interactions.png)

5. **Transaction History & Recorder Logs:**
   ![Transaction History](screenshots/05_transaction_history.png)

---

### 2. Assignment 2: ERC-20 Token Deployment (`contracts/AlperToken.sol`)

* **Token Specifications:**
  * **Token Name:** `AlperCoin`
  * **Token Symbol:** `ALPER`
  * **Initial Supply:** `200` tokens (minted directly to the deployer's wallet)
  * **Standard:** ERC-20 with OpenZeppelin `ERC20` and `Ownable` modules
  * **Minting:** Restricted to the contract owner (`onlyOwner`) via `mint(to, amount)`
  * **Target Network:** Sepolia Ethereum Testnet
  * **Tools Used:** OpenZeppelin Contracts, Remix IDE, MetaMask / Rabby, Sepolia Etherscan Explorer
* **Live Deployment & Verification Details:**
  * **Contract Address:** [`0x5c44a80D78B51c49A3dDF52608e21B359CA33571`](https://sepolia.etherscan.io/token/0x5c44a80D78B51c49A3dDF52608e21B359CA33571)
  * **Instructor Transfer Tx Hash (10 ALPER):** [`0xbbf41569d741e3ca4c1574ad61ab4bddec797372d9c9b1c35612d4c1ad6735c3`](https://sepolia.etherscan.io/tx/0xbbf41569d741e3ca4c1574ad61ab4bddec797372d9c9b1c35612d4c1ad6735c3)
  * **Recipient Wallet:** `0x072744B3CD09D2FB29d06781eBaB79f3035D27b4`
