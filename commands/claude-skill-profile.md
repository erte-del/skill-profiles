---
description: Enable skill profiles for this project (e.g. /skill-profile web 3d). No args lists profiles; --off removes.
argument-hint: <profile> [profile...] | --off
allowed-tools: Bash(skill-profile:*)
disable-model-invocation: true
---
Result of running `skill-profile $ARGUMENTS` in this project:

!`skill-profile $ARGUMENTS 2>&1`

Tell the user the result in one or two lines. If skills were linked, say a new session loads them reliably. If no arguments were given, show the profile list and the current one.
