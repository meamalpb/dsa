# DSA Practice

My personal Data Structures & Algorithms practice repository.

Contains solutions, notes and a spaced repetition system (SRS) to revisit problems, retain patterns and build problem-solving skills over time.

## Structure

Solutions are organized by topic and difficulty:

- Arrays & Hashing
- Two Pointers
- Sliding Window
- Stack
- Binary Search
- Linked Lists
- Trees & Tries
- Graphs
- Heaps & Intervals
- Backtracking
- Dynamic Programming
- And more

Also includes Java DSA notes and a PostgreSQL problem collection.

## Spaced Repetition System

A custom Ruby CLI built around the **SM-2 (SuperMemo 2) algorithm**, designed to make DSA practice consistent and reduce forgetting.

Instead of simply solving new problems, previously solved problems are automatically scheduled for revision based on how well they were recalled.

### How it works

- **Daily practice:** Two default slots — one Easy and one Medium/Hard.
- **Adaptive revision:** Problems are scheduled based on your performance.
- **Topic progression:** Follows the NeetCode roadmap, unlocking new topics as prerequisites are completed.
- **Consistent learning:** At least one new problem every two days.
- **Bonus practice:** Solving a problem easily unlocks an additional daily problem.

### Review intervals

Each problem is graded after an attempt:

| Grade | Meaning | Effect |
|---|---|---|
| `again` | Couldn't solve | Resets repetition |
| `hard` | Solved with difficulty | Shorter interval |
| `good` | Solved successfully | Normal interval |
| `easy` | Trivial recall | Longer interval |

SM-2 adjusts the ease factor and calculates the next review interval based on previous performance.

Default initial intervals are 1 day and 6 days. Subsequent intervals grow according to the problem's ease factor.

### Usage

```bash
# See today's problems
bin/srs today

# Start working on a problem
bin/srs start A

# Grade your attempt
bin/srs grade A good

# Check topic coverage and progress
bin/srs status

# See overdue revisions
bin/srs overdue

# Pick an additional problem
bin/srs more

# Practice in Java
bin/srs java today

# Practice SQL
bin/srs sql today
```

### Independent tracks

The SRS supports three independent practice tracks:

- **Ruby:** NeetCode 150 problems, with SM-2 revision scheduling.
- **Java:** Revisit previously solved Ruby problems by implementing them again in Java.
- **SQL:** LeetCode Top SQL 50, implemented and tested locally using PostgreSQL.

Each track maintains its own review history and configuration.

See [`srs/README.md`](srs/README.md) for commands and [`srs/DESIGN.md`](srs/DESIGN.md) for the scheduling algorithm, roadmap and implementation details.

## Getting Started

```bash
git clone https://github.com/meamalpb/dsa.git
cd dsa

# View today's practice
bin/srs today
```

Ruby 3.1+ is required. PostgreSQL and `psql` are additionally required for the SQL track.

## Philosophy

Solving a problem once isn't the same as knowing how to solve it.

The goal is not just to increase the number of problems solved, but to retain the underlying patterns and be able to reproduce solutions independently, even after weeks or months.