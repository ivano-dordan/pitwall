# PitWall — Design handoff

Source: Claude Design canvas "F1 Fantasy App" (7 artboards, 390 × 844 phone frame).
Screens are in `screens/`. **v1 builds only 03-home, 04-predict and 07-profile, as static UI.** The others are kept for later versions.

| File | Screen | v1? |
|---|---|---|
| `screens/01-login.html` | Login | later |
| `screens/02-register.html` | Registration | later |
| `screens/03-home.html` | Home (countdown) | **yes** |
| `screens/04-predict.html` | Predict podium | **yes** |
| `screens/05-leaderboard.html` | Leaderboard | later |
| `screens/06-history.html` | Prediction history | later |
| `screens/07-profile.html` | Profile / settings | **yes** (+ theme switch) |

> The HTML is a visual reference. Ignore `support.js`, `<x-dc>`, `<sc-for>`, `<sc-if>` and `{{...}}`: they belong to the design tool. Read sizes, colours and copy from the inline styles.

---

## 1. Colour tokens

### Dark (as designed — default)

| Token | Hex | Used for |
|---|---|---|
| `background` | `#0B0B0F` | page background |
| `surface` | `#16161D` | cards, inputs, list tiles |
| `surface2` | `#1F1F28` | countdown boxes, avatar, podium blocks, selected tile |
| `navBar` | `#111117` | bottom navigation background |
| `border` | `#2A2A35` | card / input borders |
| `borderStrong` | `#3A3A47` | secondary buttons, dashed empty slot |
| `divider` | `#24242E` | nav top border, separators |
| `textPrimary` | `#F4F4F6` | main text |
| `textMuted` | `#A4A4B2` | labels, secondary text |
| `textInactive` | `#9A9AA8` | inactive nav items |
| `primary` | `#D7102B` | primary buttons, active nav indicator, card top stripe |
| `accent` | `#FF2E3F` | "Wall" in logo, headline highlight |
| `link` | `#FF5A68` | links, seconds digit, lock icon, outlined button text |
| `gold` | `#F5C542` | P1 medal, SPRINT badge, rank highlight |
| `onPrimary` | `#FFFFFF` | text on red buttons |

### Light (derived — not in the design, keep the same structure)

| Token | Hex |
|---|---|
| `background` | `#F5F5F7` |
| `surface` | `#FFFFFF` |
| `surface2` | `#ECECF1` |
| `navBar` | `#FFFFFF` |
| `border` | `#DCDCE4` |
| `borderStrong` | `#C4C4CF` |
| `divider` | `#E4E4EA` |
| `textPrimary` | `#14141A` |
| `textMuted` | `#5E5E6C` |
| `textInactive` | `#7A7A88` |
| `primary` | `#D7102B` |
| `accent` | `#D7102B` |
| `link` | `#C40E26` |
| `gold` | `#B8860B` (darker so it reads on white) |
| `onPrimary` | `#FFFFFF` |

Medal colours for the podium (both themes): P1 `gold`, P2 `#C0C0C8`, P3 `#CD7F32`.

## 2. Typography

- **Titillium Web** — headings, numbers, buttons, logo. Big headings are **weight 900, italic, UPPERCASE**.
- **Inter** — body text, labels, inputs.

| Style | Font | Size / weight | Notes |
|---|---|---|---|
| Logo "PitWall" | Titillium Web | 20, w900 italic, uppercase | "Pit" textPrimary + "Wall" accent, letterSpacing 0.04em |
| Screen title (Profile) | Titillium Web | 32, w900 italic, uppercase | |
| Race name (Home) | Titillium Web | 44, w900 italic, uppercase, height 0.9 | subline "Grand Prix" 26 w700 textMuted |
| Countdown digits | Titillium Web | 32, w700, tabular figures | seconds in `link` colour |
| Primary button | Titillium Web | 17, w700, uppercase, letterSpacing 0.08em | height 56, radius 6 |
| Section label | Inter / Titillium | 12–13, w600–700, uppercase, letterSpacing 0.08–0.14em, textMuted | |
| Body | Inter | 14–15, w500–600 | |
| Small / caption | Inter | 11–13 | |

## 3. Shape & spacing

- Screen side padding **20**. Top padding ~52 (use `SafeArea` instead of a hard number).
- Radius: buttons & inputs **6**, cards **10**, badges **3–4**, avatar circle.
- Inputs height 52, list tiles min 56, primary button 56.
- Cards: `surface` fill + 1px `border`.
- Team colour is shown as a **5px vertical stripe** on the left edge of team/driver tiles.

## 4. Bottom navigation bar

- Height 76, `navBar` background, 1px `divider` top border.
- **v1 has 3 tabs:** Home (house icon), Predict (flag icon), Profile (person icon). The design shows 5 — drop Leaders and History for now.
- Active item: `textPrimary` + **3px `primary` bar on top** of the item. Inactive: `textInactive`, no bar.
- Labels Inter 11 w600.
- Material `NavigationBar` is fine; style indicator/colours to match (or a custom `BottomAppBar` row if the top-bar indicator is easier that way).

## 5. Screens (v1 = static UI)

In v1 every screen is **display only**. Draw it like the design; buttons and tiles have empty handlers. Only the nav bar and the theme switch work.

### Home (`03-home.html`)
- Header: logo left, 44px circular avatar right (initials "ID", 2px border in favourite team colour). No tap action in v1.
- Label "NEXT RACE · 2027 SEASON".
- **Race card** (`surface`, radius 10, 4px `primary` stripe on top; the faint track outline top-right is optional):
  - Badges "ROUND 01" (`border` bg) and "SPRINT" (gold bg, dark text)
  - "BAHRAIN" / "Grand Prix", "Bahrain International Circuit, Sakhir", "12 – 14 MAR 2027"
  - Inner box (`background` colour, radius 8): lock icon + "PREDICTIONS LOCK AT QUALIFYING", 4 boxes DAYS / HRS / MIN / SEC, caption "Qualifying · Sat 13 Mar"
  - Countdown shows **fixed sample numbers** (`86 / 06 / 42 / 15`). No timer in v1.
- Primary button "PREDICT THE PODIUM →" (does nothing in v1).
- Small card "P4 · Your 2026 finish · 186 pts · 9 players" (static).

### Predict (`04-predict.html`)
- Header: title "BAHRAIN GP", subline "Locks in 86d 06h · at qualifying" (static text). No back button (it is a tab).
- **Podium row**: 3 columns ordered **P2 · P1 · P3** (P1 in the middle and tallest). Each column shows the **empty state**: dashed "Pick a driver" box, then a block with the medal label (P2/P1/P3) in medal colour whose height shows the step.
- Label "CHOOSE DRIVERS IN ORDER: P1, P2, P3" + search field (visual only).
- **Driver list**: the 3 sample drivers. Tile = team stripe · car number · name + team. No badge/selection logic.
- Bottom button above the nav bar: "SAVE PREDICTION" in its **disabled look** (`surface2` bg, `textMuted` text).

### Profile (`07-profile.html`) + theme switch
- Title "PROFILE".
- Avatar 64px (initials, 3px border in team colour), username "ivano", email "ivano@example.com", "Supporting **McLaren**".
- Username field (prefilled) + "Save" secondary button (no action).
- "FAVOURITE TEAM": 2-column grid with the 3 sample teams; McLaren drawn as selected (border = team colour + check icon). Tapping does nothing.
- **NEW (not in the design): "APPEARANCE" section** below Favourite team: a tile on `surface` with moon/sun icon, text "Dark mode", and a `Switch` (active colour `primary`). **This one works**: it switches the whole app instantly and the choice is saved.
- "SIGN OUT" button: **hide in v1**.
- Footer: "PitWall v1.0 · Not affiliated with Formula 1" (12, textMuted, centred).

## 6. Sample data (keep it this small)

### Next race
Bahrain Grand Prix · Round 1 · Sprint weekend · Bahrain International Circuit, Sakhir · 12–14 Mar 2027 · countdown display `86d 06h 42m 15s`.

### Teams (3)
| Name | Colour |
|---|---|
| McLaren | `#FF8000` |
| Ferrari | `#E8002D` |
| Mercedes | `#27F4D2` |

Default favourite team: McLaren.

### Drivers (3)
| Code | # | Name | Team |
|---|---|---|---|
| NOR | 1 | Lando Norris | McLaren |
| LEC | 16 | Charles Leclerc | Ferrari |
| RUS | 63 | George Russell | Mercedes |

The full grid and team list are in `screens/04-predict.html` and `screens/07-profile.html` for later. **Don't add them in v1.**

## 7. Later versions (for context only, don't build yet)
- All feature logic: picking drivers, live countdown, saving predictions, editing profile, choosing a team
- Full driver grid and all 11 teams
- Login / Registration with Firebase Auth (`01`, `02`)
- Leaderboard (`05`) and Prediction history (`06`) as extra nav tabs
- Predictions stored in Firestore, locked at qualifying
- Scoring: 10 pts exact position, 3 pts right driver / wrong step, +5 perfect podium
