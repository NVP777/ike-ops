# Sample data for testing

Type these into the app by hand. Everything here is made up. Delete it when you are done, using the Delete buttons, which also tests those.

## Announcements (bell icon, Send announcement)

Send each one to the audience in brackets, then open "Who got it" on a few of them.

1. **Chassis fabrication moves to Saturday** (Everyone)
   The welding bay is booked for the junior batch on Friday, so we are shifting chassis work to Saturday 9 am. Bring your own gloves if you have a pair. The ones in the workshop are down to two.

2. **Sponsor call at 6 pm today** (Captain)
   The call with the bearing supplier is at 6. Please have the updated quote and the cost sheet open before you join.

3. **Telemetry code freeze on Thursday** (Tech)
   Anything that should be in the test build needs to be merged by Thursday night. After that we only fix bugs.

4. **Reimbursements need receipts** (Management)
   Three claims from last month are still stuck because the receipt photo is blurry or missing. Please ask the people who paid to resend a clear photo.

5. **Dry run for the design review** (ExComm)
   We are doing a practice run on Wednesday at 7 pm in the seminar room. Each subsystem gets ten minutes and one slide to explain what changed since the last review.

## Transactions (Finance, add a transaction)

| Name | Amount | Account | Tag | Note |
|---|---|---|---|---|
| Sponsorship from Kirloskar Components | +45000 | Bank | Management | First installment, the rest comes after the test run |
| Aluminium tubes, 6 m | -8200 | Bank | Mech | Bought from the local supplier, bill attached |
| Registration fee | -12000 | Dean's fund | Management | Paid before the deadline |
| Hardware store run | -640 | BITSAA | Mech | Cutting discs and a pack of M6 bolts |
| Printing for the design report | -380 | BITSAA | Miscellaneous | Two colour copies |

## Reimbursements (Finance, request reimbursement)

Make three and move them to different stages so you can see each status.

- **Rohan, Zip ties and tape, 420, Mech.** Leave this one as requested.
- **Ananya, Brake fluid, 760, Mech.** Approve it and leave it there.
- **Dev, Courier for the sponsor letter, 310, Miscellaneous.** Approve it, mark it paid from the bank, then delete the payment from Transactions. The claim should drop back to approved.

## Documents and versions (Documents, add document)

- **Design report draft.** Add a PDF, tag it Mech, due next Friday. Then add version 2 with a note like "Added the suspension section" and version 3 with "Fixed the weight table". Open two browser tabs and add a version from both at the same moment to check the numbers come out different.
- **Safety checklist.** Add it with the tick box that copies it to Submissions. You should end up with one in Documents and one in Submissions.
- **Link only.** Add a document with no file and just a link to a shared drive folder.

## Inventory

Stock items:

| Item | Quantity | Unit |
|---|---|---|
| M6 bolts | 150 | pcs |
| Cutting discs | 12 | pcs |
| Safety gloves | 2 | pairs |

Take out 10 bolts with the note "Used on the pedal box" and check the log shows it.

Purchase request: **Welding gloves, 6 pairs, Mech.** Mark it received as the Captain and choose to add it to the existing gloves, so the count goes from 2 to 8.

## Subsystem tasks

- **Suspension, lead Meera.** Task: finish the wishbone analysis. Status: in progress.
- **Electronics, lead Karan.** Task: waiting on the motor controller. Status: blocked, reason "Supplier says three more weeks".

## Keys

Claim key 1, check it shows your name and the time, then release it. Try releasing a key someone else holds to see the refusal.

## Team (Profile, Team, Add member)

Add an email you control, such as a second inbox, with the Tech role. Sign in with it and confirm it only sees the Tech pages. Then change its role to Captain from the list and confirm it can now send announcements. Remove it with SQL afterwards.

## Quick tests for the latest changes

- Tap a push notification while the app is closed, and again while it is open. Both should land on the announcements list.
- Delete a document you uploaded a file to, then press "Clean up unused files" in Profile. The file only goes after it is a day old, so expect "removed 0" on the first try.
- Delete one of the test announcements and make sure it disappears for everyone.
