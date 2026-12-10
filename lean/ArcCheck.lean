/-!
# A Boolean checker for (n,r)-arcs in PG(2,q), on integer encodings

Plain Lean core, no Mathlib, so that the kernel can evaluate it with `decide +kernel`.
Field elements are natural numbers `a < q`. For `q = p` prime, `a` is the residue `a mod p`.
For `q = 25` and `q = 27`, the base-`p` digits of `a` are the coefficients of a polynomial in
`x`, as in the certificates:
* GF(25) = GF(5)[x]/(x^2 + 4x + 2), so `x^2 = x + 3`;
* GF(27) = GF(3)[x]/(x^3 + 2x + 1), so `x^3 = x + 2`.

`ArcSound.lean` proves that `certOK dot q r P = true` gives an (|P|, r)-arc in PG(2,F) for every
field `F` with `q` elements.
-/

namespace ArcCheck

abbrev Pt := Nat × Nat × Nat

/-- Zero test for the dot product over GF(p), `p` prime. -/
def dotP (p : Nat) (l x : Pt) : Bool :=
  (l.1 * x.1 + l.2.1 * x.2.1 + l.2.2 * x.2.2) % p == 0

/-- Coefficients (not yet reduced mod 5) of the product of two GF(25) elements. -/
def mul25 (a b : Nat) : Pt :=
  let a0 := a % 5; let a1 := a / 5 % 5
  let b0 := b % 5; let b1 := b / 5 % 5
  (a0 * b0 + 3 * (a1 * b1), a0 * b1 + a1 * b0 + a1 * b1, 0)

/-- Coefficients (not yet reduced mod 3) of the product of two GF(27) elements. -/
def mul27 (a b : Nat) : Pt :=
  let a0 := a % 3; let a1 := a / 3 % 3; let a2 := a / 9 % 3
  let b0 := b % 3; let b1 := b / 3 % 3; let b2 := b / 9 % 3
  (a0 * b0 + 2 * (a1 * b2 + a2 * b1),
   a0 * b1 + a1 * b0 + (a1 * b2 + a2 * b1) + 2 * (a2 * b2),
   a0 * b2 + a1 * b1 + a2 * b0 + a2 * b2)

/-- Zero test for the dot product over GF(p^m), given the product rule `mul`. -/
def dotExt (p : Nat) (mul : Nat → Nat → Pt) (l x : Pt) : Bool :=
  let u := mul l.1 x.1
  let v := mul l.2.1 x.2.1
  let w := mul l.2.2 x.2.2
  (u.1 + v.1 + w.1) % p == 0 && (u.2.1 + v.2.1 + w.2.1) % p == 0 &&
    (u.2.2 + v.2.2 + w.2.2) % p == 0

def dot25 : Pt → Pt → Bool := dotExt 5 mul25
def dot27 : Pt → Pt → Bool := dotExt 3 mul27

/-- The `q^2 + q + 1` normalized line coordinates `(0,0,1)`, `(0,1,a)`, `(1,a,b)`. -/
def allLines (q : Nat) : List Pt :=
  (0, 0, 1) :: ((List.range q).map fun a => (0, 1, a)) ++
    (List.range q).flatMap fun a => (List.range q).map fun b => (1, a, b)

/-- The first nonzero coordinate is `1`. -/
def normN (x : Pt) : Bool :=
  x.1 == 1 || (x.1 == 0 && x.2.1 == 1) || (x.1 == 0 && x.2.1 == 0 && x.2.2 == 1)

def inRange (q : Nat) (x : Pt) : Bool :=
  decide (x.1 < q) && decide (x.2.1 < q) && decide (x.2.2 < q)

def key (q : Nat) (x : Pt) : Nat := (x.1 * q + x.2.1) * q + x.2.2

/-- Strictly increasing list. -/
def incr : List Nat → Bool
  | a :: b :: t => decide (a < b) && incr (b :: t)
  | _ => true

/-- The certificate check: `P` is a strictly sorted list of normalized points with coordinates
`< q`, and every normalized line contains at most `r` of them. -/
def certOK (dot : Pt → Pt → Bool) (q r : Nat) (P : List Pt) : Bool :=
  P.all (fun x => normN x && inRange q x) && incr (P.map (key q)) &&
    (allLines q).all fun l => decide (P.countP (dot l) ≤ r)

/-! The same check cut into pieces, one kernel declaration each, so that the kernel's memory
stays small. `certOK_of_parts` in `ArcSound.lean` puts the pieces back together. -/

def lineOK (dot : Pt → Pt → Bool) (r : Nat) (P : List Pt) (l : Pt) : Bool :=
  decide (P.countP (dot l) ≤ r)

/-- Points, sortedness, and the `q + 1` lines `(0,0,1)`, `(0,1,a)`. -/
def headOK (dot : Pt → Pt → Bool) (q r : Nat) (P : List Pt) : Bool :=
  P.all (fun x => normN x && inRange q x) && incr (P.map (key q)) &&
    lineOK dot r P (0, 0, 1) && ((List.range q).map fun a => (0, 1, a)).all (lineOK dot r P)

/-- The `q` lines `(1,a,b)`, `b < q`, for one `a`. -/
def rowOK (dot : Pt → Pt → Bool) (q r : Nat) (P : List Pt) (a : Nat) : Bool :=
  ((List.range q).map fun b => (1, a, b)).all (lineOK dot r P)

end ArcCheck
