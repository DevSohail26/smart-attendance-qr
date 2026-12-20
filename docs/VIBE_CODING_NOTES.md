# Vibe Coding Notes — Smart Attendance QR

How to extend this project screen by screen with an AI coding assistant,
while keeping full manual control of quality.

## Workflow

1. Write the feature list first, in plain words, before asking for code.
2. Generate **one screen or one feature at a time** — never the whole app again.
3. Run the app after every change (`flutter run`) and test the flow yourself.
4. If an error appears, paste the exact error message back and ask for a fix.
5. Commit small, working steps to Git with a clear message.
6. Update the README and add screenshots whenever a feature is finished.

## Extension Prompts (copy, adapt, one at a time)

1. Add multiple classes with a class switcher
2. Add attendance history by date
3. Add late-arrival marking
4. Add a monthly percentage report screen

Example prompt shape:

> In this Flutter app, add [one feature]. Keep Material 3, keep the existing
> sample data and state approach, use no new packages unless I approve them,
> and show me only the changed code with a short explanation.

## Manual Test Checklist

- [ ] Enter the correct session code with a valid roll number and confirm the student is marked present
- [ ] Enter a wrong code and confirm an error message shows
- [ ] Filter Absent and confirm counts match the dashboard
- [ ] Add a student with a duplicate roll number and confirm validation blocks saving
- [ ] Reset attendance and confirm present count returns to zero
- [ ] Toggle dark mode and check text remains readable
- [ ] Rotate / resize the window and confirm nothing overflows
- [ ] Restart the app and confirm sample data reloads (in-memory state)

## Rules I Follow

- No feature is "done" until I have tapped through it myself.
- No backend, database or login is claimed until it really exists.
- Sample data stays clearly labelled as sample data.
