# Explanation & Terminology

How the tracking system works, what every abbreviation means, and how each statistic is calculated. The same table is included as a **Terminology** sheet in the Excel tracking template (generate it with `R/00_create_template.R`) and as `data/template/terminology.csv`.

## The idea in one paragraph

Every rally is tracked by hand in Excel, one row per rally. The left block of the **Entry** sheet (columns A–M) describes the **first-ball / sideout phase**: opponent serve → reception → set → first attack. The right block (columns O–S) describes **transition play** after a dig. From that one entry sheet, two tables are derived automatically: **Sideout** (the first-ball rallies, used for serve-receive and setting analysis) and **Player** (per-player match totals). The R scripts then aggregate all matches into season player statistics, sideout statistics by rotation/setter/set type/pass quality, a setter decision report, a first-ball sideout (FBSO) deep dive, and winning-benchmark models.

## Match phases

| Term | Meaning |
|---|---|
| Sideout phase / first ball | The rally phase starting with the opponent's serve: reception, set, first attack. Tracked in Entry columns A–M, exported as the Sideout table. |
| FBSO | First-Ball SideOut: winning the rally on the first attack after reception (kill or positive outcome). The core metric of `02_FBSO_Predictions.R`. |
| Transition | Play after a dig: dig → set → attack. Tracked in Entry columns O–S (`Dig`, `Set`, `Attack`, `Result`, `Block`). |
| In-system | Reception good enough that the setter has all attacking options available. |
| OOS | Out Of System: reception/set forces a high ball to one attacker. Coded by set type `X` (left), `Y` (right), `Z` (back). |
| Rotation (Rot) | The team's rotational position 1–6 when receiving serve. In this sample the team played a 6–2, so the setter was never in the front row and rotations 4–6 barely appear in the sideout data. |
| Push (2/4) | Direction the reception is pushed: `4` = toward the left side (zone 4), `2` = toward the right side (zone 2). Tracked to see what the setter chooses next — a long-distance or short-distance set. A left-pushed pass set to the outside is predictable and can be scouted; for passers, a left push is better than a right push because setting in front of the body is easier than setting behind. Reported as Push4 / Push2, and per passer as LPass / RPass. |

## Entry sheet columns

| Column | Meaning |
|---|---|
| Setter | Player ID of the setter for this rally. The value carries down automatically while the same setter stays in. |
| Rot | Rotation (1–6). |
| Server | Player ID of our server (only filled when we serve, e.g. scrimmages); otherwise the opponent serves. |
| ServeType | Type of the incoming serve, see serve types below. |
| Receiver | Player ID who receives serve. |
| RecRating | Reception rating, see reception scale below. |
| 2/4 | Push direction of the reception (2 = right, 4 = left). |
| SetType | Set call code, see set types below. |
| HitterPosition | Attack position: `O` outside (left), `M` middle, `R` right side, `S` setter, `B` back row. |
| Hitter | Player ID of the attacker. |
| HitOutcome | Outcome of the first attack, see outcome codes below. |
| SetRating | `N` = bad set. Currently a dead column: recorded when a set is too bad to ignore, but not used in any calculation or report. |
| Blocker | Player ID credited with the block in the sideout phase. |
| Game | Set number (1–5). |
| Dig / Set / Attack | Player IDs in transition: who dug, who set, who attacked. |
| Result | Outcome of the transition attack (same codes as HitOutcome). |
| Block | Player ID credited with a transition block. |
| Roster (X) | Player IDs 1–15, one row each; the block to its right belongs to that player. |
| Won/Lost (Y–AH) | Sets played per player: `+` = set played and won, `-` = set played and lost, blank = did not play. |
| Serve / Ace / SE / KO / BP (AI–AM) | Serving totals per player for the match, entered once: serves, aces, serve errors, knockouts, break points. |

## Codes

### Reception rating (RecRating)

| Code | Rating | Meaning |
|---|---|---|
| `#` | 3-pass | Perfect reception, setter has every option. |
| `+` | 2-pass | Good reception, most options available. |
| `T` | 2-pass | Tight pass on the net, counted as 2-pass. |
| `!` | 1-pass | Reception closely behind the 10-foot line, or inside the 10-foot line but close to a sideline. |
| `-` | 1-pass | Off the net, or the ball had to be set by a non-setter, or the setter had to take it with a platform instead of hands. |
| `/` | 1-pass | Pass outside the court (setter has to chase it off court). |
| `O` | 1-pass | Overpass: reception goes over the net to the opponent. |
| `A` | Aced | Ace against this receiver. |
| `SE` | — | Opponent serve error (no reception). |

### Attack outcome (HitOutcome / Result)

| Code | Meaning |
|---|---|
| `*` | Kill — rally ends on the first ball |
| `/` | Attack error (out or into the net) — rally ends on the first ball |
| `//` | Blocked for a point — rally ends on the first ball |
| `+` | Rally eventually won (first ball did not end it) |
| `-` | Rally eventually lost (first ball did not end it) |

In serve-receive plays, `*`, `/` and `//` are the **first-ball sideout (FBSO)** outcomes: the rally is decided by the first attack. `+` and `-` are the **sideout (SO)** outcomes: the first ball stayed in play and the rally was won or lost afterwards.

### Serve types (ServeType)

| Code | Meaning |
|---|---|
| `JF` | Jump float |
| `SF` | Standing float |
| `TS` | Topspin |
| `JS` | Jump spin — technically the same serve as `TS`; the R scripts merge `JS` into `TS` so they are analysed as one serve type |

### Set types (SetType)

Codes follow the common convention (names are the team's own calls; renaming them to universal VolleyMetrics / international terms is a possible future cleanup): first digit = attacker position/tempo family, second digit = tempo, `S` = slide/behind-the-setter variant. The R scripts recode them to names and group them by attack direction.

| Code | Name | Direction |
|---|---|---|
| 72 | 72 | Left |
| 71 | Shoot | Left |
| 61 | Gap | Left |
| 52 | 52 | Left |
| 51 | 51 | Left |
| 51S | Power | Left |
| 99 | Red | Left |
| 32S | Curl | Middle |
| 32 | 32 | Middle |
| 31 | 31 | Middle |
| 31S | 6 | Middle |
| 31X | Toe | Middle |
| 21S | Z | Middle |
| 21 | 21 | Middle |
| 81 | Bic | Middle |
| 82 | Pipe | Middle |
| 22S | I | Right |
| 11S | Flare | Right |
| 22 | 22 | Right |
| 12 | 12 | Right |
| 11 | 11 | Right |
| 91S | Gold | Right |
| 91 | Black | Right |
| D | Dump | Middle (setter attack) |
| X | OOSL | Out-of-system left |
| Y | OOSR | Out-of-system right |
| Z | OOSB | Out-of-system back |

## Player statistics (abbreviations)

Prefixes: **F_** = first-ball/sideout phase only, **T_** = transition only, no prefix = total.

| Abbreviation | Meaning |
|---|---|
| Played | Sets played |
| Won | Sets won |
| Win% | Won / Played |
| Att | Attack attempts |
| Kills | Kills |
| Err | Attack errors (`/`) |
| Blkd | Attacks blocked for a point (`//`) |
| TErr | Total attack errors = Err + Blkd |
| K% | Kill percentage = Kills / Att |
| Eff | Attack efficiency = (Kills − TErr) / Att |
| Blk | Blocks credited |
| Assi | Assists: sets that resulted in a kill, in sideout and in any rally phase |
| Sets | All sets that happened — sideout sets and transition sets, in any rally phase. (Setting is the hardest part to track in VolleyMetrics, which has no setting statistics.) |
| Digs | Digs |
| Serves | Serves |
| Aces | Aces |
| SE | Serve errors |
| A-SE | Aces minus serve errors |
| KO | Knockouts: serves that force a 1-pass or ace on the other side (reception rated `!`, `-`, `/`, `O`, or `A`) |
| KO% | KO / Serves |
| BP | Break points won on this player's serve |
| BP% | BP / Serves |
| Pass | Receptions taken |
| 3Pass / 2Pass / 1Pass | Receptions by rating bucket (see reception scale) |
| Aced | Aces conceded as receiver |
| Rec3P | Reception rating on a 3-point scale = (3·3Pass + 2·2Pass + 1·1Pass) / total passes, **including aced** (an ace counts 0 in the numerator but stays in the denominator) |
| GP% | "Good pass" percentage = (3Pass + 2Pass) / total passes including aced |
| LPass / RPass | Receptions pushed left (4) / right (2) |
| L-R | LPass − RPass |
| GPts | Points generated = Kills + Aces + Blk |
| GErr | Errors generated = TErr + Aced + SE |
| Net | GPts − GErr |

## Sideout statistics

| Abbreviation | Meaning |
|---|---|
| Pass | Receptions in the group |
| Aced% | Aces conceded / Pass |
| Over / Over% | Overpasses and their share of receptions |
| Attack | First-ball attacks in the group |
| Eff | First-ball attack efficiency, as above |
| Rec3P | Reception average, as above |

Sideout tables are broken down by rotation, setter, set type, attack direction (Left/Middle/Right), hitter position, reception rating, push direction, and serve type. The decision report crosses pass quality (3Pass/2Pass/1Pass) and push direction with set type per rotation to show which set choices actually win rallies.

## Anonymization

Player IDs 1–15 with invented names (`data/roster.csv`), invented opponent names, and fictional match dates. The tracked rallies themselves are real; no real player, opponent, or schedule information is included.
