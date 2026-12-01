# Include ODC common make targets
DEV_KIT_VERSION := v5.1.0
-include common.mk
common.mk:
	@[ -f .common.mk-download ] || \
		curl --fail -sSL https://raw.githubusercontent.com/opendefensecloud/dev-kit/$(DEV_KIT_VERSION)/common.mk \
		  -o .common.mk-download
	mv .common.mk-download $@
	printf '%s' '$(DEV_KIT_VERSION)' > .common.mk-version
	touch .common.mk-checked

# GitHub repository settings, applied by `make repo-settings` (repo admin).
# Every repository reads its Renovate config from main, so nobody bypasses the ruleset.
REPO_ADMIN_BYPASS := false
REPO_REQUIRE_BRANCH_UP_TO_DATE := true
REPO_STATUS_CHECKS := ["action-pins / Check action pins", "action-pins / Audit action pins"]
REPO_REQUIRE_LAST_PUSH_APPROVAL := true
