# Adopted existing repositories. These objects already exist and are imported
# with the addresses below; the declarations reproduce their live settings, so
# the first plan reports imports and creates nothing.
#
# `4alvit/h3-openwrt-backup` is a private recovery archive for a production
# router. It keeps the private-repository treatment used here: repository
# metadata, vulnerability alerts and the explicitly disabled Dependabot
# security updater. GitHub's free tier does not offer rulesets for private
# repositories, and Actions are disabled on it, so no branch rule or workflow
# permission resource applies.
resource "github_repository_vulnerability_alerts" "gh_traffic_archive" {
  repository = module.repos["gh_traffic_archive"].repository.name
}

# Preserve the live enabled updater on this now-public repository; disabling it
# is a separate review.
resource "github_repository_dependabot_security_updates" "gh_traffic_archive" {
  repository = module.repos["gh_traffic_archive"].repository.id
  enabled    = true

  depends_on = [github_repository_vulnerability_alerts.gh_traffic_archive]
}

resource "github_repository_vulnerability_alerts" "h3_openwrt_backup" {
  repository = module.repos["h3_openwrt_backup"].repository.name
}

resource "github_repository_dependabot_security_updates" "h3_openwrt_backup" {
  repository = module.repos["h3_openwrt_backup"].repository.id
  enabled    = false

  depends_on = [github_repository_vulnerability_alerts.h3_openwrt_backup]
}

# Repository names are the provider's import identifiers for user-owned
# repositories. Import never recreates or deletes a repository.
import {
  to = module.repos["gh_traffic_archive"].github_repository.this
  id = "gh-traffic-archive"
}

import {
  to = module.repos["h3_openwrt_backup"].github_repository.this
  id = "h3-openwrt-backup"
}

import {
  to = github_repository_vulnerability_alerts.gh_traffic_archive
  id = "gh-traffic-archive"
}

import {
  to = github_repository_dependabot_security_updates.gh_traffic_archive
  id = "gh-traffic-archive"
}

import {
  to = github_repository_vulnerability_alerts.h3_openwrt_backup
  id = "h3-openwrt-backup"
}

import {
  to = github_repository_dependabot_security_updates.h3_openwrt_backup
  id = "h3-openwrt-backup"
}
