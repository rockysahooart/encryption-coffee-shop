# Encryption Coffee Shop — how strangers agree on a secret

An animated, interactive explanation of **Diffie–Hellman key agreement (ECDH)**,
told through the familiar story of Alice, Bob and Eve.

**Live:** https://rockysahooart.github.io/encryption-coffee-shop/ — the guided story (Mix → Seal → Send).
The earlier film is still live at https://rockysahooart.github.io/encryption-coffee-shop/film/.

This page belongs to the **[Buffer Crypto Playground](https://ditchoom.github.io/buffer/playground)**
learning experience. It isn't a standalone cryptography product.

## Direction change — Dec 3, 2026 (in progress)

The live page (pass 63, `e575777`) is a long timed film: 27 beats, frame labels
`0a`–`10c`, and a paint analogy that runs for about two-thirds of it before the
first real value appears (6a). The Dec 3 audit concluded it is **correct but
too long and too indirect**. The steer: take the Buffer Crypto Playground's
short shape and make it **one guided story in three chapters**, not three tools.

**Story first → interaction second → technical detail third.** Every beat has
one idea, one obvious action, one visible consequence, and a reason to go on:

| chapter | story question | what you do | resolution |
|---|---|---|---|
| **Prologue** | Alice wants to send Bob something private — but Eve is on the café Wi‑Fi | send a plain note; watch Eve copy it; see that a key would be copied too | *they need the same secret without sending it* |
| **1 · Mix** | how can they agree on a secret in the open? | pick your private colour; drag the public yellow onto it; send your mixture; drag Bob's mixture onto your colour | **Same secret. Never sent.** Eve mixes her copies and gets the wrong colour (with an honest caveat: paint can be unmixed; P‑256 can't) |
| **2 · Seal** | they share a secret — what can they do with it? | the secret becomes key K; write Bob a message, annotated as you type | sealed: unreadable without K |
| **3 · Send** | what happens on a connection Eve watches? | tap Send | Eve copies every byte, the packet carries on, Bob opens it, Eve's guessed keys fail |
| **Recap + epilogue** | can you tell the story back? | read the four-line recap; then try "no seal" or "one flipped bit" | the experiments come after the story, not before it |

Rules of the new direction:

- **One world, never replaced**: Alice — café Wi‑Fi — Eve listening at the
  midpoint — Bob, on every beat. The camera reframes (on portrait phones it
  zooms toward whoever acts; on landscape stages focus is dimming, so nobody is
  ever cropped). People dim, they never leave.
- **Anything that crosses the wire passes Eve at the midpoint**; a copy rises
  to her and the original keeps going.
- **Blending is real-time direct contact**: no contact, no blend; the overlap
  is the mixture; edges aligned, one circle. The card narrates it live.
- **Progressive disclosure**: real values (`d`, `Q`, `Z`, `K`, nonce, tag, the
  letter → byte → sealed-byte ruler) sit behind optional disclosures, offered
  only once the story has made them matter.
- Every value is real WebCrypto (ECDH P‑256, HKDF‑SHA256, AES‑256‑GCM).
- **Mobile first, 2026 standards**: the story card lives in the thumb zone with
  one primary action pinned in it; 44pt+ targets; text in the scene stays
  11–16px at any scale; nothing re-lays out under a drag; the on-screen
  keyboard resizes the layout instead of covering the card.
- Review labels in the build (`.ref`): `P1`–`P3`, `M1`–`M7`, `S1`–`S3`,
  `D1`–`D3`, `R`, `X1`–`X2`.

**Carried over from the film:** Alice / Bob / Eve and the viewer as Alice; real
values from this visit; only public values cross; the same `Z` on both sides;
the tag check; the plain note Eve can read; the passive-Eve caveat; one accent
for "yours to act"; byte colours kept off the accent and failure-red bands;
reduced motion. **Gone:** the 27-beat clock, sprites and phones in the scene,
overlays and Formula Lab, the `0a`–`10c` labels.

The guided story is [`three/index.html`](three/index.html): one file with no
dependencies. Since Dec 4 2026 it is **the site's root page**; the build copies
it to `index.html`. The film is built to `film/index.html` and stays live at
`/film/`. An earlier draft,
[`orbit/index.html`](orbit/index.html), is kept for reference. Figma pages:
**"Audit — Dec 3 2026"**, **"Redesign — Dec 3 2026"** (the superseded
three-tool layout) and **"Guided story — Dec 3 2026 (review)"** (production
frames of this build at 393×852 and 1920×1080).

## Where this page fits

The Crypto Playground shows Alice sealing a message with AES-GCM and sending it
past Eve. Eve copies the sealed bytes but can't open them, because only Bob holds
the matching secret. It ends on the catch: that worked only because Alice and
Bob **met in person** to share the secret. Two strangers on the internet can't
do that.

This page answers the next question:

> **If Alice and Bob have never met, how do they end up with the same secret,
> when Eve can see everything that travels between them?**

| | teaches |
|---|---|
| **Buffer Crypto Playground** | encryption and AES-GCM, once a shared key already exists |
| **This ECDH interactive** | how Alice and Bob establish shared key material over a network Eve can observe |
| **HKDF + AES-GCM** (the end of this page) | how that agreement becomes a usable key that protects the real message |

```
ECDH  →  shared secret  →  HKDF  →  symmetric key  →  AES-GCM  →  protected message
```

## The idea, as a story

Alice wants to send Bob a private message. Eve can watch everything that travels
between them. Alice and Bob don't start with a shared secret.

1. Each of them chooses something **private**. It never leaves their own device.
2. Each combines that private value with information that is **safe to share
   publicly**, and they exchange **only the public results**.
3. Eve can see, and copy, those public values.
4. Alice combines **Bob's public value** with **her own private value**.
   Bob combines **Alice's public value** with **his own private value**.
5. Because of the mathematics behind Diffie–Hellman, both arrive at the
   **same shared secret**, even though that secret was never transmitted.
6. Eve saw the public exchange, but she has neither private value. Watching the
   exchange alone doesn't give her the shared secret.

Then the secret is put to work. The raw Diffie–Hellman result goes through
**HKDF** to derive proper symmetric key material, and that key protects the
actual message with **AES-GCM**.

## The colour analogy

The interactive acts this out with paint, because mixing is easy to do and hard
to undo:

1. Alice and Bob start from the same **public colour**.
2. Alice chooses a **private colour**.
3. Bob chooses a **different** private colour.
4. Each mixes the public colour with their private colour.
5. They exchange **only those mixtures**.
6. Eve can see and copy the mixtures.
7. Alice mixes Bob's mixture with her own private colour.
8. Bob mixes Alice's mixture with his own private colour.
9. Both independently reach the **same final colour**.

> **Same secret. Never sent.**

Colour mixing is **only a teaching analogy**. Real ECDH uses elliptic-curve
mathematics, not paint. The page says so, then switches to the real values.

## The experience

**The café opening.** Introduces Alice, Bob and Eve, the shared café Wi-Fi Eve
can observe, and the privacy problem. A plain note crosses and Eve reads it word
for word, which is why a key-agreement mechanism is needed at all.

**The iPhone interactive.** The viewer becomes Alice, choosing and dragging by
hand:

```
public value → private choices → public mixtures → observable exchange
→ same shared secret → real ECDH → HKDF → AES-GCM → protected message
```

Small labels such as `1a`, `4c` or `5f` in the corner are **development
references**. They map each animation state to its frame in the Figma
storyboard. They aren't part of the lesson.

### The real sequence

Once the paint is put away, the page shows what the browser actually computes
with WebCrypto (ECDH on P-256, HKDF-SHA256, AES-256-GCM):

```
Q_A = d_A G                  Alice's public value from her private number
Q_B = d_B G                  Bob's, from his
Z   = d_A Q_B = d_B Q_A      the same shared secret on both sides
K   = HKDF(Z)                symmetric key material
(C, T) = AES-GCM(K, nonce, message)     ciphertext + authentication tag
message = AES-GCM-Open(K, nonce, C, T)  Bob checks the tag, then reads it
```

"See the actual values" shows the real scalars, points, `Z` and `K` from your
session.

### Worth keeping straight

- **ECDH is key agreement, not message encryption.** It produces a shared
  secret; AES-GCM does the encrypting.
- **Private values stay local.** Only the public values (`Q_A`, `Q_B`) travel,
  and they're allowed to.
- **The shared secret is derived independently** on each side and is never sent.
- **Don't use the raw ECDH output directly as an AES key.** Pass it through a
  KDF such as HKDF first.
- **AES-GCM is authenticated encryption.** Bob verifies the tag before any
  plaintext is shown; a tampered packet yields nothing.
- **Eve here is a passive observer:** she sees and copies traffic.
  **ECDH by itself doesn't stop an active man-in-the-middle.** Real protocols
  also authenticate the public values, for example with certificates or
  signatures.

## How it's designed

The page is an authored interactive story, not a technical dashboard:

- cinematic, character-driven staging; the characters are participants, not icons
- **object continuity**: things move and transform rather than appearing
- **one dominant event per frame**
- a clear visual difference between what **stays private** and what **travels**
- the picture explains first; dialogue confirms what is already visible
- every blend is a visible transformation: two known colours, about a second of
  convergence, then the result
- a **Figma storyboard is the animation specification**, and production states
  carry the same frame labels for iteration and QA

## Development

| path | what it is |
|---|---|
| `src/app.tsx` | experience logic and scenes (café opening, the interactive, real WebCrypto) |
| `src/styles.css` | visual presentation and animation |
| `src/make.sh` | the build |
| `index.html` | the site root: a copy of `three/index.html` made by the build. Never edit it by hand |
| `three/index.html` | the guided story (source of the root page) |
| `film/index.html` | **generated** film: one self-contained file built from `src/`, served at `/film/` |
| `tools/` | Playwright validation harnesses and the deployment smoke suite |
| `ship.sh` | validated deployment: rebuild, smoke-test, commit, push, confirm Pages |
| `CLAUDE.md` | detailed operating instructions for Claude Code |
| `HANDOFF.md` | architecture and handoff notes |

```bash
cd src && ./make.sh          # build → ../index.html
open index.html              # preview; no server needed
```

**Iteration:** describe a change → update the storyboard if needed → implement
→ targeted validation → review → `ship it` → smoke test → GitHub Pages.

GitHub Pages deploys from `main`.
