# Runbooks

## 1. Broadcast / notify

Use for meals, gather requests, child reminders, cross-floor calling.

Workflow:
1. Identify audience.
2. Choose one primary room or several relay rooms.
3. Keep the message to one sentence.
4. Prefer one-time playback.
5. Repeat only if the user explicitly asks.

Examples:
- 请大家到客厅集合。
- 可以吃饭了，请到餐厅集合。
- 乃静，准备开始写作业。

## 2. Child study routine

Suggested phases:
- start study
- first focus block
- break
- resume
- wrap up

Recommended devices:
- 儿童房中控屏 as primary
- nearby bedroom speaker as backup reminder

Recommended behavior:
- short reminders only
- do not interrupt too frequently
- separate “focus” and “break” clearly

## 3. Birthday / family event mode

### Phase A: welcome
- Main room: 客厅
- Devices: 巨屏电视 / 闺蜜机 / 客厅中控屏
- Action: light background music + one welcome announcement
- Other rooms: light reminder or silent

### Phase B: free play
- Keep music low in 客厅
- 儿童房 can hold overflow activity
- Avoid repeated announcements

### Phase C: gather
- One whole-home reminder is acceptable
- Example: 请大家到客厅集合，生日仪式马上开始。

### Phase D: ceremony
- 客厅 becomes the only main stage
- Lights and screens support the moment
- Other rooms stay quiet unless needed

### Phase E: cake / dining
- Lower volume
- Keep only light ambient playback

### Phase F: wind-down
- Stop event audio
- Return bedrooms and quiet zones to normal mode

## 4. IoT ambience control

Use IoT devices to support the scene, not dominate it.

Typical scene uses:
- welcome mode: brighter living room, open curtains if appropriate
- ceremony mode: soften living room lighting
- dinner mode: warm light, reduced audio volume
- bedtime mode: dim lights, quiet playback only

## 5. Preflight checklist for important execution

Run before parties, family events, or scheduled routines that matter.

Checklist:
1. Is Xiaodu live connectivity likely available?
2. Is the main-stage room decided?
3. Is at least one known-good main-room device selected?
4. Is the copy ready and short?
5. Does the plan avoid unnecessary whole-home noise?
6. Is there a fallback if live control fails?

## 6. Fallback matrix

### If live Xiaodu control works
- Execute the planned phase.

### If only some devices work
- Keep one main-stage room.
- Drop secondary rooms.
- Reduce the action set.

### If live control fails entirely
- Convert to a manual operator checklist.
- Tell the user which room/device should be triggered by app or wake-word.
- Preserve the same phase names and copy.

## 7. Recommended phase commands

These short commands are recommended for real-time use:
- 开始迎宾
- 切到自由玩耍
- 准备集合
- 开始仪式
- 开始唱生日歌
- 切到吃蛋糕
- 结束并恢复安静

When these appear, map them to the corresponding runbook phase instead of improvising from scratch.
