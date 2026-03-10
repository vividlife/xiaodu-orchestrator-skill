---
name: xiaodu-orchestrator
description: Orchestrate Xiaodu speakers, screens, and IoT devices with a stable execution workflow. Use when planning or executing whole-home voice broadcasts, room-based reminders, party/event control, bedtime and wakeup routines, child study routines, or Xiaodu + IoT scene automation. Prefer this skill when the task is not a single device action but a repeatable multi-device playbook that needs preflight checks, room targeting, fallback behavior, and reproducible operating steps.
---

# Xiaodu Orchestrator

Use this skill to turn Xiaodu device control into a repeatable runbook instead of ad-hoc commands.

## Core rule

Do not start with raw commands.

Always execute in this order:
1. Identify the scenario.
2. Choose target rooms and device roles.
3. Run preflight checks.
4. Execute the smallest effective action set.
5. Fall back gracefully if live control is unavailable.
6. Record any new lesson that improves future stability.

## Scenario types

Map the request to one of these scenario families:

- **Broadcast / notify**: call family members, meal reminders, gather people, cross-floor notifications.
- **Routine / schedule**: wakeup, bedtime, study reminders, kitchen timers, daily reminders.
- **Event mode**: birthday party, movie night, guest welcome, family activity control.
- **IoT scene control**: lights, curtains, switches, room ambience, mode switching.
- **Care / presence**: child check-in, elder reminder, public-area device coordination.
- **Troubleshooting / rehearsal**: pre-event testing, connectivity checks, fallback rehearsal.

If the user asks for one-shot direct control of a single Xiaodu device, the simpler `xiaodu-control` skill may be enough. Use this skill when reliability, repeatability, or multi-device orchestration matters.

## Device-role model

Assign roles before acting.

- **Main stage**: primary room that owns the experience. Usually living room.
- **Support rooms**: secondary rooms that receive light reminders or overflow content.
- **Quiet rooms**: rooms excluded to avoid noise or interruption.
- **Control screen**: the screen closest to the operator; use it as the default visual/control hub.
- **Voice relay**: speakers used only for concise notifications.
- **IoT ambience**: lights/curtains/switches that support the scene.

Use the current home map in `references/device-zones.md`.

## Preflight workflow

Before any important execution, perform this checklist:

1. Confirm the scenario and current phase.
2. Read `references/device-zones.md` if room targeting matters.
3. Check whether live Xiaodu connectivity is likely available.
4. Prefer existing known-good devices in the main room first.
5. Avoid whole-home simultaneous playback unless the user explicitly wants it.
6. For events, test one announcement on the main-stage device before broader rollout.

For a full checklist and fallback matrix, read `references/runbooks.md`.

## Execution policy

### 1. Minimize noise

Prefer:
- one main room + light supporting reminders

over:
- full-house simultaneous speaking.

### 2. Keep messages short

Broadcast copy should usually be one sentence.

Examples:
- “请大家到客厅集合，生日仪式马上开始。”
- “可以吃饭了，请到餐厅集合。”
- “乃静，准备开始写作业。”

### 3. Separate content by device type

- Use **speakers** for short voice reminders.
- Use **screens/TV** for visual focus, event background, or control hub.
- Use **IoT** for ambience and mode switching, not constant chatter.

### 4. Stage-driven control

For events, never execute everything at once. Treat the experience as phases:
- welcome
- free play / idle
- gather
- ceremony
- dining
- wind-down

### 5. Fall back early

If connectivity is weak or unavailable:
- do not pretend execution succeeded;
- switch to a manual runbook for the user;
- keep the wording explicit: what worked, what did not, what to do next.

## Recommended operating pattern for real events

Use a human-in-the-loop model:

- User sends a phase command such as:
  - `开始迎宾`
  - `准备集合`
  - `开始仪式`
  - `开始唱生日歌`
  - `切到吃蛋糕`
  - `结束并恢复安静`
- Execute the corresponding playbook from `references/runbooks.md`.

This is more reliable than strict timed automation because real household events drift.

## Fallback policy

If live device control is unavailable, degrade in this order:

1. Keep the phase plan.
2. Convert it into a manual operator checklist.
3. Tell the user exactly which room/device should be triggered by voice or app.
4. Preserve the same stage names and copy so the experience remains consistent.

## Stability notes

- Treat current device inventory as authoritative only if it was refreshed successfully.
- If recent logs show Xiaodu connectivity failure, do not overwrite the device map during outage windows.
- Prioritize the living room cluster for important scenes because it has the strongest device density.
- For important events, recommend a 5-minute rehearsal before start.

## Resources

- `references/device-zones.md`: current room map and recommended role assignments.
- `references/runbooks.md`: stable runbooks for broadcast, routines, birthday mode, and fallback handling.
- `scripts/preflight-check.sh`: lightweight local checklist helper for rehearsal and operator prep.
