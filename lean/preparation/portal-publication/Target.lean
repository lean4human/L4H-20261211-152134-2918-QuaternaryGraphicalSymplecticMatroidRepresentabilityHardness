import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    let Graph := Σ n : Nat, Σ m : Nat, (Fin m → Fin n) × (Fin m → Fin n)
    let selected := fun {m : Nat} (s : Fin m → Option Bool) =>
      Finset.univ.filter fun e : Fin m => (s e).isSome
    let joined := fun {n m : Nat} (source target : Fin m → Fin n)
        (S : Finset (Fin m)) (v w : Fin n) =>
      ∀ side : Fin n → Bool,
        (∀ e ∈ S, side (source e) = side (target e)) → side v = side w
    let componentVertices := fun {n m : Nat} (source target : Fin m → Fin n)
        (S : Finset (Fin m)) (v : Fin n) =>
      Finset.univ.filter (joined source target S v)
    let componentEdges := fun {n m : Nat} (source target : Fin m → Fin n)
        (S : Finset (Fin m)) (v : Fin n) =>
      S.filter fun e => joined source target S v (source e)
    let incidentVertices := fun {n m : Nat} (source target : Fin m → Fin n)
        (S : Finset (Fin m)) =>
      Finset.univ.filter fun v : Fin n => ∃ e ∈ S, source e = v ∨ target e = v
    let degree := fun {n m : Nat} (source target : Fin m → Fin n)
        (S : Finset (Fin m)) (v : Fin n) =>
      (S.filter fun e => source e = v).card + (S.filter fun e => target e = v).card
    let isCycle := fun {n m : Nat} (source target : Fin m → Fin n) (S : Finset (Fin m)) =>
      S.Nonempty ∧
        (∀ v ∈ incidentVertices source target S, degree source target S v = 2) ∧
        (∀ v ∈ incidentVertices source target S,
          ∀ w ∈ incidentVertices source target S, joined source target S v w)
    let componentCycles := fun {n m : Nat} (source target : Fin m → Fin n)
        (S : Finset (Fin m)) (v : Fin n) =>
      (componentEdges source target S v).powerset.filter (isCycle source target)
    let good := fun {n m : Nat} (source target : Fin m → Fin n)
        (s : Fin m → Option Bool) (v : Fin n) =>
      let S := selected s
      let C := componentCycles source target S v
      let nv := (componentVertices source target S v).card
      let ne := (componentEdges source target S v).card
      (ne + 1 = nv ∧ C = ∅) ∨
        (ne = nv ∧ C.card = 1 ∧
          ∀ cycle ∈ C, (cycle.filter fun e => s e = some true).card % 2 = 1)
    let chow := fun {n m : Nat} (source target : Fin m → Fin n)
        (s : Fin m → Option Bool) => ∀ v, good source target s v
    let chowRank := fun {n m : Nat} (source target : Fin m → Fin n) (k : Nat) =>
      (∃ s : Fin m → Option Bool, chow source target s ∧ (selected s).card = k) ∧
        ∀ s : Fin m → Option Bool, chow source target s → (selected s).card ≤ k
    let fromColumns := fun {m k : Nat} (e : Fin k → Fin m) (mark : Fin k → Bool) =>
      fun a : Fin m =>
        if ∃ i, e i = a ∧ mark i = true then some true
        else if ∃ i, e i = a then some false
        else none
    let minor := fun {F : Type} {m k : Nat} [Field F]
        (H : Matrix (Fin k) (Fin m × Bool) F) (e : Fin k → Fin m) (mark : Fin k → Bool) =>
      Matrix.det (fun (r i : Fin k) => H r (e i, mark i) : Matrix (Fin k) (Fin k) F)
    let isotropic := fun {F : Type} {m k : Nat} [Field F]
        (H : Matrix (Fin k) (Fin m × Bool) F) =>
      ∀ i j, ((Finset.univ : Finset (Fin m)).sum fun e =>
        H i (e, false) * H j (e, true) - H i (e, true) * H j (e, false)) = 0
    let representable := fun (F : Type) [Field F] (G : Graph) =>
      match G with
      | ⟨n, ⟨m, (source, target)⟩⟩ =>
        ∃ k, chowRank source target k ∧
          ∃ H : Matrix (Fin k) (Fin m × Bool) F,
            LinearIndependent F H ∧ isotropic H ∧
              ∀ (e : Fin k → Fin m) (mark : Fin k → Bool), Function.Injective e →
                (minor H e mark ≠ 0 ↔ chow source target (fromColumns e mark))
    -- Unary prefixes give a uniquely readable explicit incidence-list encoding.
    let unary := fun n : Nat => List.replicate n true ++ [false]
    let encode := fun (G : Graph) =>
      match G with
      | ⟨n, ⟨m, (source, target)⟩⟩ =>
        unary n ++ unary m ++
          (List.ofFn fun e : Fin m => unary (source e).val ++ unary (target e).val).flatten
    -- The tape lists start next to the head on the left and at the head on the right.
    -- Option Bool provides a blank in addition to the two bit symbols.
    let polyComputes := fun (f : List Bool → List Bool) =>
      ∃ (q c d : Nat)
        (transition : Fin (q + 1) → Option Bool → Option (Fin (q + 1) × Option Bool × Bool)),
        let Config := Option (Fin (q + 1)) × List (Option Bool) × List (Option Bool)
        let step : Config → Config := fun cfg =>
          match cfg with
          | (none, _, _) => cfg
          | (some state, left, right) =>
            match transition state (right.head?.getD none) with
            | none => (none, left, right)
            | some (next, symbol, moveRight) =>
              if moveRight then
                (some next, symbol :: left, right.drop 1)
              else
                (some next, left.drop 1, left.head?.getD none :: symbol :: right.drop 1)
        ∀ input : List Bool,
          let initial : Config := (some ⟨0, Nat.zero_lt_succ q⟩, [], input.map some)
          let steps := c * (input.length + 1) ^ d
          let final := (List.replicate steps ()).foldl (fun cfg _ => step cfg) initial
          ∃ blanks : Nat,
            final.1 = none ∧ final.2.2 = (f input).map some ++ List.replicate blanks none
    let inNP := fun (language : List Bool → Prop) =>
      ∃ (verifier : List Bool → List Bool) (c d : Nat),
        polyComputes verifier ∧
          ∀ input : List Bool,
            language input ↔
              ∃ certificate : List Bool,
                certificate.length ≤ c * (input.length + 1) ^ d ∧
                  verifier (unary input.length ++ input ++ certificate) = [true]
    ∃ (F : Type) (field : Field F) (finite : Fintype F),
      letI : Field F := field
      letI : Fintype F := finite
      Fintype.card F = 4 ∧
        ∀ language : List Bool → Prop, inNP language →
          ∃ reduce : List Bool → List Bool, polyComputes reduce ∧
            ∀ input : List Bool,
              language input ↔
                ∃ G : Graph, encode G = reduce input ∧ representable F G
