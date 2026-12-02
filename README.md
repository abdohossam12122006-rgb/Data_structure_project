# Contact Manager — Data Structures Course Project (C++17)

Single-file console contact manager. Each contact is heap-allocated once and is
owned by the **doubly linked list**; the hash table, BST and trie are non-owning
indexes over the same nodes.

- Deadline: **7-12-2026**
- Submission: `ID1_ID2_ID3_ID4.zip` = one `.cpp` + report
- Compile flags: `g++ -std=c++17 -Wall -Wextra -g` → zero errors, zero warnings

## Repository layout (Member 1's work)

```
member1/
  member1_snippet.cpp     <- the code to paste into the merged .cpp
  member1_demo.cpp        <- demo program for screenshots / walkthrough
  tests/test_member1.cpp  <- 210-assertion unit test main (not submitted)
  report_section.md       <- Member 1's part of the report
  INTEGRATION.md          <- merge order, contract notes, demo Q&A
Makefile                  <- make test | make san | make demo | make all
```

Quick start:

```bash
make test   # unit tests (plain build, zero warnings)
make san    # same tests + demo under AddressSanitizer / UBSan / LeakSanitizer
make demo   # prints sample A-Z list + recently viewed output
```

## Team status (task tracking)

| Owner | Deliverable | Status |
|---|---|---|
| **Member 1** | `Contact_GX`, `DoublyLinkedList_GX`, ownership, warnings, report (§2, §3, §4 of the report), integration | ✅ **done** — code, tests, demo, report section, integration guide |
| Member 1 | Final merged single `.cpp` + `ID1_ID2_ID3_ID4.zip` | ⏳ waiting on Members 2–4 snippets (see `member1/INTEGRATION.md`) |
| Member 2 | `HashTable_GX`, `BST_GX` | ⏳ not started in this repo |
| Member 3 | `ContactManager_GX`, save/load, undo | ⏳ not started in this repo |
| Member 4 | `Trie_GX`, menu in `main()` | ⏳ not started in this repo |

## Contract everyone codes against (do not change silently)

```cpp
struct Contact_GX { std::string name, phone, email; Contact_GX *prev, *next; };

class DoublyLinkedList_GX {          // Member 1 — SOLE OWNER of Contact_GX memory
  Contact_GX* insertSorted(Contact_GX* c);  // nullptr if null or already linked
  void remove(Contact_GX* c);               // O(1): unlink + delete
  void unlink(Contact_GX* c);               // O(1): unlink only (used by update)
  void displayAll(std::ostream& out = std::cout) const;
  int size() const;  bool empty() const;  void clear();
  Contact_GX* head() const;  Contact_GX* tail() const;  bool owns(const Contact_GX*) const;
};

class RecentlyViewed_GX {            // Member 1 (bonus) — last 5, non-owning
  static constexpr int CAPACITY = 5;
  void touch(Contact_GX* c);  void forget(Contact_GX* c);
  void display(std::ostream& out = std::cout) const;
  bool empty() const;  int size() const;  bool contains(const Contact_GX*) const;
};
```

Shared helpers exported by Member 1 for everyone to reuse instead of
re-implementing them: `toLower_GX(s)`, `contactLess_GX(a, b)`,
`printContact_GX(c, out)`.

## Project-wide rules

- Every class ends with `_GX` (group number goes where the `X` is).
- Names compare **case-insensitively** but are displayed as typed.
- Phone number is the unique ID: duplicate phones are rejected, duplicate names
  are allowed (A-Z ties broken by phone).
- File format: `name|phone|email`, one contact per line; `|` is rejected in input.
- Only `DoublyLinkedList_GX::remove()` / `clear()` / its destructor free
  contacts.
- Delete order in the manager: hash → BST → trie → recently-viewed `forget` →
  list `remove` (last, because it frees).
