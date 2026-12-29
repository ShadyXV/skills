# Aspects

One per finder. The question decides what the finder reads and what counts as proof.

| Aspect | The question | It gets | Proof |
|---|---|---|---|
| **Promises** (correctness) | Is there an order of events that breaks one of these promises? | map, 3 to 6 promises, all ways in, on and out | the events step by step with the lines; best: a failing test |
| **Misuse** (security, cheating) | What can somebody get, see or do who mustn't? | who may do what, where foreign input enters, what is trusted | the path from the input to the harm, with nothing in between that stops it |
| **Load** (speed, growth) | What gets slow, piles up or never ends, after hours or with a thousand of them? | how often each part runs, the expected numbers | a measurement, or a count that grows and the line that never clears it |
| **Structure** (architecture) | What makes the next change harder than it need be? | the next two or three planned changes | the places that must be touched for one of these changes; what remains if the piece is deleted |
| **A change** | Does it do what was ordered, and does it follow the rules? | the order, the rules, the diff | the line of the order or rule. Two agents, results kept apart. A ready diff review does this; *promises* or *misuse* can be asked of a change as well |
| **Screens** | What looks wrong, confuses or can't be reached? | the running app or pictures, the design rules; never only code | the picture |

**First choice** if the user names none: *promises* where data or money can be lost, *misuse* before something goes public, *structure* before the next big piece is built.
