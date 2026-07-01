# HITRUST CSF Control 07.a — Information Classification
# Applied here as: S3 buckets must have server-side encryption enabled.
#
# Namespace: compliance.hitrust_07a_aws
# Input:     Terraform plan JSON (terraform show -json tfplan)
#
# YOUR TASK: Implement the deny rule below.
# The test file defines "done." Run: opa test policies/ -v

package compliance.hitrust_07a_aws

import future.keywords.if
import future.keywords.in

# ---------------------------------------------------------------------------
# Helper: collect all S3 bucket resources from the plan
# ---------------------------------------------------------------------------
s3_buckets[resource] if {
	resource := input.planned_values.root_module.resources[_]
	resource.type == "aws_s3_bucket"
}

# ---------------------------------------------------------------------------
# Helper: collect server-side encryption configurations
# ---------------------------------------------------------------------------
sse_configs[resource] if {
	resource := input.planned_values.root_module.resources[_]
	resource.type == "aws_s3_bucket_server_side_encryption_configuration"
}

# ---------------------------------------------------------------------------
# YOUR WORK — implement this deny rule
#
# deny contains msg if { ... }
#
# A bucket FAILS if no aws_s3_bucket_server_side_encryption_configuration
# resource references it AND no inline encryption rule is present.
#
# msg format (required by tests):
#   "HITRUST 07.a: S3 bucket '<name>' must have server-side encryption enabled."
#
# Hints:
#   - s3_buckets and sse_configs helpers above give you the resources.
#   - sse_configs reference the bucket via values.bucket — match on that.
#   - A bucket with NO matching sse_config entry should be denied.
#   - The test file shows you the exact input shape for compliant
#     and non-compliant plans. Read it before writing code.
# ---------------------------------------------------------------------------

deny contains msg if {
	# TODO: implement
	false
	msg := ""
}
