# Tests for HITRUST CSF Control 07.a — Encryption at Rest
# DO NOT EDIT. These tests define "done."
# Run: opa test policies/ -v

package compliance.hitrust_07a_aws

import future.keywords.if

# ---------------------------------------------------------------------------
# Shared mock inputs
# ---------------------------------------------------------------------------

# Compliant plan: bucket + matching SSE config
mock_compliant_plan := {
	"planned_values": {"root_module": {"resources": [
		{
			"type": "aws_s3_bucket",
			"name": "primary",
			"values": {"bucket": "my-compliant-bucket"},
		},
		{
			"type": "aws_s3_bucket_server_side_encryption_configuration",
			"name": "primary_sse",
			"values": {
				"bucket": "my-compliant-bucket",
				"rule": [{"apply_server_side_encryption_by_default": [{"sse_algorithm": "AES256"}]}],
			},
		},
	]}},
}

# Non-compliant plan: bucket with NO SSE config
mock_noncompliant_plan := {"planned_values": {"root_module": {"resources": [{
	"type": "aws_s3_bucket",
	"name": "unencrypted",
	"values": {"bucket": "my-unencrypted-bucket"},
}]}}}

# ---------------------------------------------------------------------------
# Tests
# ---------------------------------------------------------------------------

# PASSING OUT OF THE BOX — compliant plan produces no denials
test_compliant_bucket_no_denial if {
	count(deny) == 0 with input as mock_compliant_plan
}

# YOUR WORK — non-compliant plan must produce exactly one denial
test_unencrypted_bucket_is_denied if {
	count(deny) == 1 with input as mock_noncompliant_plan
}

# YOUR WORK — denial message must name the bucket and the control
test_denial_message_contains_bucket_name if {
	msgs := deny with input as mock_noncompliant_plan
	some msg in msgs
	contains(msg, "my-unencrypted-bucket")
}
