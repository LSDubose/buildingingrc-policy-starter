# NIST AI RMF — GOVERN 1.1
# Organizations should have policies and procedures for AI risk governance.
# Applied here as: any AWS resource tagged as an AI workload must also carry
# the required AI governance tags (ai_risk_tier, ai_owner, data_classification).
#
# Namespace: compliance.nist_ai_rmf_govern_1_1
# Input:     Terraform plan JSON (terraform show -json tfplan)
#
# YOUR TASK: Implement the deny rule below.
# The test file defines "done." Run: opa test policies/ -v

package compliance.nist_ai_rmf_govern_1_1

import future.keywords.if
import future.keywords.in

# ---------------------------------------------------------------------------
# Required governance tags for any resource tagged workload_type = "ai"
# ---------------------------------------------------------------------------
required_ai_tags := {"ai_risk_tier", "ai_owner", "data_classification"}

# ---------------------------------------------------------------------------
# Helper: resources in the plan that declare themselves as AI workloads
# ---------------------------------------------------------------------------
ai_workload_resources[resource] if {
	resource := input.planned_values.root_module.resources[_]
	resource.values.tags.workload_type == "ai"
}

# ---------------------------------------------------------------------------
# YOUR WORK — implement this deny rule
#
# deny contains msg if { ... }
#
# An AI workload resource FAILS if any tag in required_ai_tags is missing
# from resource.values.tags.
#
# msg format (required by tests):
#   "NIST AI RMF GOVERN 1.1: resource '<name>' is tagged as an AI workload
#    but is missing required governance tag: '<missing_tag>'."
#
# Hints:
#   - ai_workload_resources gives you the filtered set.
#   - required_ai_tags is a set — iterate over it.
#   - Check whether each required tag key exists in resource.values.tags.
#   - Produce one denial message per missing tag (not one per resource).
#   - The test file shows the exact input shape. Read it first.
# ---------------------------------------------------------------------------

deny contains msg if {
	# TODO: implement
	false
	msg := ""
}
