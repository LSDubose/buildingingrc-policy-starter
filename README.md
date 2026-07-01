# GRC Intel Brief — Policy Starter
## Make the Rules Executable: HITRUST + NIST AI RMF Edition

You write the policies. This starter gives you the structure and the tests that define "done."

---

## What's inside

Two policy stubs. Two test files. Four files total.

| File | What it is |
|---|---|
| `hitrust_07a_encryption_aws.rego` | Your build — HITRUST 07.a encryption at rest |
| `hitrust_07a_encryption_aws_test.rego` | The spec — do not edit |
| `nist_ai_rmf_govern_1_1_aws.rego` | Your build — NIST AI RMF GOVERN 1.1 governance tagging |
| `nist_ai_rmf_govern_1_1_aws_test.rego` | The spec — do not edit |

---

## What you need

- [OPA](https://www.openpolicyagent.org/docs/latest/#running-opa) installed locally (`brew install opa` or grab the binary)
- That's it. No AWS account needed for the tests.

---

## Run the tests

```bash
opa test policies/ -v
```

Out of the box: **3 passing, 4 failing.**

The passing ones confirm that compliant plans produce no denials. The failing ones are your work. Implement the `deny` rules in each policy file until you hit **7 passing.**

---

## The controls

**HITRUST CSF 07.a — Information Classification / Encryption at Rest**
Any S3 bucket in a Terraform plan must have a server-side encryption configuration attached. No SSE config = denial.

**NIST AI RMF GOVERN 1.1 — AI Risk Governance**
Any AWS resource tagged `workload_type = "ai"` must also carry three governance tags: `ai_risk_tier`, `ai_owner`, and `data_classification`. Each missing tag produces its own denial message.

---

## The one technique you need

At plan time, resource names with random suffixes aren't resolved yet. Match resources by type and by tag values in `input.planned_values.root_module.resources[].values`. The test files show you the exact input shape — read them before writing code.

---

## What's next

If you want to go deeper — Terraform modules with controls baked in, Conftest in CI pipelines, OSCAL evidence chains — that's what we're building at [buildingingrc.com](https://buildingingrc.com).

Subscribe to the GRC Intel Brief for weekly drops: [buildingingrc.beehiiv.com/subscribe](https://buildingingrc.beehiiv.com/subscribe)
