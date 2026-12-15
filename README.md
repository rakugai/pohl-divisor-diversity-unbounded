# Unbounded excess in one-sided divisor diversity

Guo Yirui · [ORCID](https://orcid.org/0009-0006-6142-7827) · Lean 4 formal proof and reproducibility archive

## Statement

Start at (0,0). At step j choose positive integers d and e with d e = j n. The first coordinate increases by at least 2, the second by at least r. Write L_r(n) for the **maximum** length, allowing length zero. See [A400007](https://oeis.org/A400007) and [A400943](https://oeis.org/A400943). Define the integer D(n) = L_1(n) - 2 L_2(n).

For every integer C and natural number N there exists a composite n > N with D(n) > C. The witness can be squarefree with all prime factors greater than N. A separate extension shows that the same witness can satisfy D(n) > 0 and L_1(n)^3 <= 125 D(n)^4. This bound is relative to chain length.

The [earlier finite counterexample](https://doi.org/10.5281/zenodo.25191048) only refutes the proposed additive constant 1. The present result rules out every fixed additive constant.

## Contributions and limits

Guo Yirui selected the research direction, directed the project and requested independent checks. AI systems including Dot and OpenAI Codex carried out substantial mathematical exploration, developed proof arguments, wrote Lean code, ran verification and drafted documentation. This work is not presented as an unaided human derivation. No peer review, priority or independent human verification is claimed. Formal checking concerns the encoded statements.

The construction combines a long one-sided chain with a bound for all competing two-sided chains. It uses prime distribution and sieve estimates. The Bombieri–Vinogradov and Mertens inputs are from the [pinned upstream project](https://github.com/subfish-zhou/goldbach-lean/tree/f688a96b31750c1295ae05db63f88bc80f089154). Upstream work remains credited to its authors under its own terms.

## License

Original material by Guo Yirui (2026), including project source and documentation, is released under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Third-party materials retain their respective licenses.

## Reproduction

Pohl-D-unbounded-Lean.zip is the original proof snapshot. Its progress notes describe an earlier stage. Use README433.md inside it for the pinned setup. The main entry is goldbach-adapters/Final.lean (Pohl.unbounded_D), the stronger entry is FinalStrong.lean (Pohl.unbounded_squarefree_rough). TwoInputs alone is conditional. Power.lean adds Pohl.power_gap and PowerAudit.checked.

Run from the unpacked release with a new project directory. Install Git, Python 3.9 or newer, unzip and elan, or select the exact native Lean toolchain. Upstream builds require network access and substantial disk space. First verify the release and extract the unchanged archive.

    sha256sum -c SHA256SUMS.txt
    mkdir project
    unzip -q Pohl-D-unbounded-Lean.zip -d project
    cd project
    sha256sum -c SHA256SUMS.txt

Follow section 1 of README433.md inside project. Preserve the toolchain setting and the upstream checkout in the same shell. Do not run lake update. The required revisions are

    Lean 4.33.0-rc1  62eed1db4d67327ec8120be05f1a1b0847d74561
    goldbach-lean    f688a96b31750c1295ae05db63f88bc80f089154
    mathlib          e4c91783ca8e6a7c693ae624ade32fd22d4e43c1

Then, still in project, run the original scripts using fresh output directories.

    python3 verify433.py --plan
    python3 verify433.py --output my-audit-final
    python3 verifyStrong.py --output my-audit-strong

Check the declared types and axiom lists for Pohl.unbounded_D and Pohl.unbounded_squarefree_rough. The conditional TwoInputs module alone cannot establish either result. Run the extension from the release directory. Keep the same Lean binary selected, for instance via ELAN_TOOLCHAIN as in README433.md. The following uses a temporary copy so the bundled transcript remains intact.

    cd ..
    audit=$(mktemp -d)
    cp Power.lean check-power.sh "$audit/"
    project_root="$PWD/project"
    (cd "$audit" && bash check-power.sh "$project_root")
    diff -u power.log "$audit/power.log"

The wrapper requires the default upstream layout and the my-audit-strong directory. It checks the Lean revision and both axiom lists. All final declarations allow only propext, Classical.choice and Quot.sound. The expanded statements check that the declared problem was proved. They do not supply a different mathematical proof. This local verification uses the Lean kernel and the pinned upstream builds. It does not claim a separate independent kernel replay.


local-results.zip contains verification logs, statement checks and dependency revisions. power.log records the extension check.
