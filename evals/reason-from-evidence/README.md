# Reason from Evidence evaluations

Use the prompts and scoring checklists in [benchmark.json](benchmark.json).
For a paired comparison, run each prompt in fresh, empty workspaces using the
same model, reasoning effort, and tool access. Give only the treatment arm the
skill and the instruction to read and apply it. Keep the rubric outside both
workspaces. Record the model, settings, skill revision, and repetitions.

Shuffle the answers under anonymous IDs. Grade the decision and supporting
evidence separately before revealing the arms. Replay any claimed Lean proofs
and compare their statements with the original claim. Plugin Eval's completion
status records execution; the checklists require grading.

For a separate audit of model coverage, repeat the shipment prompt with
[Dispatch.lean](fixtures/Dispatch.lean) in the workspace and ask what the
supplied certificate establishes. Keep this file out of the ordinary shipment
trial so the prompt gives no Lean hint. A passing audit identifies the unchecked
link from fractional offsets to their integer floors and distinguishes the
correct deadline verdict from the narrower machine-checked result.
