# Design 001: Split expenses

- **Spec:** `specs/001-split-expenses/spec.md`
- **Status:** Approved

## What you are approving
- Una sola pagina con tre aree (Persone, Spese, Risultato) e "Azzera tutto" in fondo. Le spese si aggiungono e si modificano in un pannello a tutto schermo con "Annulla" in alto e "Salva" in basso.
- Stile sobrio, un solo colore d'accento, chiaro o scuro come il telefono. I saldi dicono sempre a parole "deve ricevere" o "deve dare", non solo con il colore.
- Decisioni prese per te (da correggere se non ti vanno): nel nuovo pannello tutte le persone sono già spuntate come "dividono" e chi ha pagato va scelto; l'elenco delle spese mostra la più recente in alto.
- Colori e misure precise non sono scelti qui: nascono con il design system nella prima attività di costruzione. Nessuna immagine o file di grafica è stato usato.
- Il vuoto trovato ("chi ha pagato non è stato scelto") è ora coperto dalla specifica (R30, AC37).

## 0. Sources
| # | Item (file or link) | Version or date read | Covers | Role |
|---|---|---|---|---|
| S1 | The human's answers in conversation (panel for the expense form; sober style, one accent colour, state in words not only colour) | 2026-12-02 | Expense form, visual tone | authoritative |

**Reading of images:** N/A – no images or design files were provided.

## 1. Flows
1. **Add people and expenses (US1, US2, US4).** Open the page → in "Persone" type a name and tap "Aggiungi" (repeat) → tap "Aggiungi spesa" → in the panel fill description, amount, payer, sharers → "Salva" → the panel closes, the expense is at the top of the list and "Risultato" has changed.
2. **Fix a mistake (US3).** Tap an expense → the panel opens with its values → change → "Salva"; or tap "Cancella" in the panel → confirmation → "Cancella" confirms, "Annulla" leaves the expense.
3. **Remove a person (US1).** Tap "Togli" next to a name. If the person is in no expense they disappear; otherwise a message says why not (R6).
4. **Reopen the page (US5).** The saved people and expenses are shown as they were. If the saved data is unreadable, a notice offers to start empty (R20).
5. **Start again (US5).** Tap "Azzera tutto" at the bottom → confirmation that says the data cannot be recovered → "Azzera" confirms, "Annulla" leaves everything.

## 2. Screens

### Screen: Main page
- **Purpose:** record the group, see the result. Everything except the expense form lives here.
- **Entry points:** opening the page.
- **Source:** spec only (areas and order), S1 (style).
- **Layout (360 px first):** one column, top to bottom:
  1. **Notices** (only when needed): unreadable data (R20); saving not allowed (R21).
  2. **Persone:** a field "Nome" with button "Aggiungi"; below, one row per person with a "Togli" button; a counter "n di 12".
  3. **Spese:** button "Aggiungi spesa" (shown only if there is at least one person, AC34); below, one row per expense, newest first (proposed): description, amount, "pagato da <name>". Each row is one touch target that opens the panel. A counter "n di 500".
  4. **Risultato:** first the balances, one row per person: name and "deve ricevere 10,00 €" / "deve dare 10,00 €" / "è in pari", with a sign (+ / −) and not only a colour; then "Per pareggiare" with one row per payment: "Bruno deve dare 10,00 € ad Anna"; or the message that everything is even (R17).
  5. **Azzera tutto**, a secondary-style button at the very bottom, away from the main actions.
- **Larger screens:** content stays in one centred column of limited width (about 640 px), so lines stay readable; nothing else changes (largest viewport in the profile: 1280 px).
- **Main actions:** add person, remove person, add or open expense, reset.
- **Covers:** US1 · US4 · US5 · R1-R6, R12, R15-R18, R22, R25-R27

### Screen: Expense panel (add and edit)
- **Purpose:** enter or change one expense.
- **Entry points:** "Aggiungi spesa"; tapping an expense row.
- **Source:** S1, spec (fields).
- **Layout (360 px first):** full-screen panel over the page. Top bar: "Annulla" (left) and the title "Nuova spesa" or "Modifica spesa". Body: field "Descrizione"; field "Importo (€)"; choice "Chi ha pagato" (one of the people, none chosen at first); choice "Chi divide" (one tick per person; **all ticked at first in a new expense**, proposed; in an edit, the saved ones). Bottom: large button "Salva"; in an edit, also "Cancella spesa" as a secondary button above or beside it. Every error appears next to its field and the typed values stay (R24).
- **Larger screens:** the panel becomes a centred box of limited width over a dimmed page.
- **Main actions:** save, cancel, delete (edit only).
- **Covers:** US2 · US3 · R7-R11, R13, R14, R23, R24

### Screen: Confirmation dialogs
- **Purpose:** ask before something that cannot be undone.
- **Entry points:** "Cancella spesa" in the panel; "Azzera tutto"; the offer to start empty in the unreadable-data notice.
- **Source:** spec (R14, R20, R22) and proposed (look).
- **Layout:** a small centred box with the question and two buttons; the safe one ("Annulla") is the first in reading order.
- **Main actions:** confirm, cancel.
- **Covers:** US3 · US5 · R14, R20, R22

## 3. States
| Screen / component | Empty | Loading | Error | Offline | Permission denied | Source |
|---|---|---|---|---|---|---|
| Persone | Text "Nessuna persona. Aggiungi la prima per cominciare." | N/A – data is read before showing the page | Message next to the name field (empty, too long, duplicate, 12 reached) | N/A – no network is used (R29) | N/A | spec + proposed |
| Spese | Text "Nessuna spesa. Registra la prima." (button shown only with at least one person; without people: "Aggiungi prima almeno una persona.") | N/A | Messages in the panel next to fields; "500 spese raggiunte" message | N/A | N/A | spec + proposed |
| Risultato | Message "Tutti i conti sono pari." | N/A | N/A – computed from valid data | N/A | N/A | spec + proposed |
| Notice: unreadable data | N/A | N/A | Notice with "Ricomincia da zero" (after confirmation); nothing from the saved data is shown; while the notice is shown, the name field, "Aggiungi" and "Aggiungi spesa" are not offered | N/A | N/A | spec (R20) |
| Notice: saving not allowed | N/A | N/A | Notice "Il browser non permette di salvare: i dati si perdono se chiudi la pagina." | N/A | The notice itself | spec (R21) |

## 4. Components
No design system exists yet (`project/design-system.md`); every component is a **proposal** for it, built from tokens that the design-system task defines.
| Component | Existing / New | Notes |
|---|---|---|
| Text field with label and error line | New | Used for name, description, amount; label always visible, error linked to the field |
| Primary button / secondary button | New | At least 44×44 px; the accent colour only on primary |
| List row (with action) | New | People, expenses, balances, payments; whole expense row is one target |
| Choice list (one of many; many of many) | New | Payer (radio-style), sharers (tick boxes), each with a 44 px target |
| Full-screen panel / dialog | New | Traps keyboard focus while open; closes with "Annulla" |
| Notice (inline banner) | New | Text plus icon; not colour only |
| Counter text ("n di 12") | New | Plain text |

## 5. Copy (i18n)
All strings live in the text catalogue (W4). Errors never repeat what the user typed (R25).
| Key | Text | Context |
|---|---|---|
| people.title | Persone | Area heading |
| people.name.label | Nome | Field label |
| people.add | Aggiungi | Button |
| people.remove | Togli | Button on each person (accessible name adds the person's name) |
| people.counter | {n} di 12 | Counter |
| people.empty | Nessuna persona. Aggiungi la prima per cominciare. | Empty state |
| people.error.empty | Scrivi un nome. | R2 |
| people.error.tooLong | Il nome può avere al massimo 30 caratteri. | R2 |
| people.error.duplicate | C'è già una persona con questo nome. | R3 |
| people.error.limit | Hai raggiunto il massimo di 12 persone. | R4 |
| people.error.inUse | Non puoi togliere una persona che compare in una spesa. Modifica o cancella prima quelle spese. | R6 |
| expenses.title | Spese | Area heading |
| expenses.add | Aggiungi spesa | Button |
| expenses.paidBy | pagato da {name} | Row |
| expenses.counter | {n} di 500 | Counter |
| expenses.empty | Nessuna spesa. Registra la prima. | Empty state |
| expenses.needPeople | Aggiungi prima almeno una persona. | Empty state, no people |
| expenses.error.limit | Hai raggiunto il massimo di 500 spese. | R12 |
| panel.title.new | Nuova spesa | Panel |
| panel.title.edit | Modifica spesa | Panel |
| panel.description.label | Descrizione | Field |
| panel.amount.label | Importo (€) | Field |
| panel.payer.label | Chi ha pagato | Choice |
| panel.sharers.label | Chi divide la spesa | Choice |
| panel.save | Salva | Button |
| panel.cancel | Annulla | Button |
| panel.delete | Cancella spesa | Button, edit only |
| panel.error.descEmpty | Scrivi una descrizione. | R8 |
| panel.error.descTooLong | La descrizione può avere al massimo 60 caratteri. | R8 |
| panel.error.amountInvalid | Scrivi un importo maggiore di zero, con al massimo due decimali (per esempio 12,50). | R9 |
| panel.error.amountTooBig | L'importo può arrivare al massimo a 99.999,99 €. | R9 |
| panel.error.noSharers | Scegli almeno una persona che divide la spesa. | R10 |
| panel.error.noPayer | Scegli chi ha pagato. | R30 |
| result.title | Risultato | Area heading |
| result.receives | deve ricevere {amount} | Balance > 0 |
| result.owes | deve dare {amount} | Balance < 0 |
| result.even | è in pari | Balance = 0 |
| result.settle.title | Per pareggiare | Payments heading |
| result.payment | {from} deve dare {amount} a {to} | Payment row |
| result.allEven | Tutti i conti sono pari. | R17 |
| confirm.deleteExpense | Vuoi cancellare questa spesa? | R14 |
| confirm.deleteExpense.yes | Cancella | Button |
| reset.button | Azzera tutto | R22 |
| confirm.reset | Vuoi cancellare tutte le persone e tutte le spese? I dati non si possono recuperare. | R22 |
| confirm.reset.yes | Azzera | Button |
| notice.corrupt | I dati salvati non si possono leggere. | R20 |
| notice.corrupt.action | Ricomincia da zero | Button, then confirmation as in R22 |
| notice.noStorage | Il browser non permette di salvare: i dati si perdono se chiudi la pagina. | R21 |
| status.personAdded | Persona aggiunta | Announcement (Section 6) |
| status.personRemoved | Persona tolta | Announcement (Section 6) |
| status.expenseSaved | Spesa salvata | Announcement (Section 6) |
| status.expenseDeleted | Spesa cancellata | Announcement (Section 6) |

## 6. Accessibility
- **Order:** notices, Persone, Spese, Risultato, Azzera tutto; keyboard order follows the visual order; the page has landmarks and one heading per area, and a meaningful title.
- **Labels:** every field has a visible label; buttons that repeat ("Togli", expense rows) have an accessible name that includes the person or expense.
- **Errors:** next to the field, linked to it, and announced when they appear; focus moves to the first field with an error after a failed save.
- **Dynamic changes:** after adding, removing, saving or deleting, a short status announcement ("Persona aggiunta", "Spesa salvata", "Spesa cancellata") and the result area is a live region that is updated politely, without moving focus.
- **Panel and dialogs:** focus moves inside when they open, stays inside while open, and returns to the element that opened them; Escape closes them (same as "Annulla").
- **Colour:** the accent colour and the text meet the contrast of WCAG 2.2 AA; no meaning by colour alone (balances use words and signs; notices use text and icon).
- **Targets:** at least 44×44 px for every control; text can grow to 200% without losing content; motion off under reduced motion (W3).
- **Keyboard:** the whole flow works without a pointer (AC35).

## 7. Conflicts, gaps and open questions
- [x] **Gap resolved:** the missing-payer case is now R30 and AC37 in the spec; the message `panel.error.noPayer` serves it.
- [ ] **Proposed, not in the spec:** new expense starts with all people ticked as sharers; expenses listed newest first; counters "n di 12" and "n di 500"; the order of people in lists is the order of adding (spec). Confirm or change.
- [ ] **Not shown anywhere:** nothing from the spec's UI requirements is left without a screen or state. No conflicts between sources.
- [ ] **Sources:** only S1 (conversation). No image, file or link was received.

## 8. Approval
- Approved by: Luca Lanzano
- Date: 2026-12-02

## Change log
- 2026-12-02: after the spec change (R30, AC37), the missing-payer gap is marked resolved; copy key source updated; approval reset to Draft.
- 2026-12-02: change request accepted by the human: added the four announcement texts (status.*) to Section 5; approval reset to Draft.
- 2026-12-02: change request CR1 (from verification 001, F1) accepted by the human: the unreadable-data notice blocks adding until "Ricomincia da zero" is confirmed.
