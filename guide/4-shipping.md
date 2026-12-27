# Getting it onto phones

For iPhone, through GitHub, with no Mac of your own. Names of buttons change, so where a page looks different, go by what the step is for.

**Checked on 27 December 2026** for the first game. What the template changed since then is at the end of this page.

## What it costs

| | |
| --- | --- |
| Apple Developer Program | A yearly fee, US$99 in the United States |
| GitHub, private repository | Linux $0.006 a minute, Mac $0.062. The Pro plan includes $18 a month |
| One check with the template | About 3 minutes of Linux |
| One build | About 20 minutes of a Mac, so a little over a dollar |

**Private or public?** Use **one private repository** for each game, with lean checks. A public one has free checks, and that is what the first game used. But then notes need a second repository, every name and address needs a guard, and search engines show players your code. With the checks run once for each finished change, private costs a few dollars a week. The same busy week in the first game's old way of working would have cost about $460.

Set a budget in GitHub billing before the first busy day. When the included amount runs out with no budget set, GitHub refuses every run, builds as well. It happened on the second day.

## Once, in this order

Do the ones marked **owner** first, all together. The rest wait for them.

1. **Owner: Apple Developer Program.** [Join](https://developer.apple.com/programs/enroll/), accept the agreements. Can take a day or more. The name on the account is what the store shows as the seller, so decide now whether it's a person or a company.
2. **Owner: a key.** [App Store Connect](https://appstoreconnect.apple.com/access/integrations/api) > Users and Access > Integrations > Team Keys > +, access **Admin**. It downloads once.
3. **Owner: four secrets** in the game's repository, Settings > Secrets and variables > Actions. Never in a chat, a file or a picture.

   | Name | What |
   | --- | --- |
   | `ASC_KEY_ID` | Key ID, beside the key |
   | `ASC_ISSUER_ID` | Issuer ID, above the list |
   | `ASC_KEY_P8` | The whole text of the `.p8` file |
   | `APPLE_TEAM_ID` | Ten characters, from [Membership details](https://developer.apple.com/account#MembershipDetailsCard) |

4. **AI: run the TestFlight workflow.** It registers the bundle ID, then stops and asks for the app record.
5. **Owner: the app record.** [App Store Connect](https://appstoreconnect.apple.com/apps) > + > New App: iOS, a name nobody has, that bundle ID, any SKU, Full Access. The name can change later. The bundle ID can't, ever, which is why it's a code name.
6. **Owner: a group.** The app > TestFlight > + beside Internal Testing. Tick automatic distribution, add yourself.
7. **AI: lock main.** Settings > Rules > Rulesets: pull request needed, the check called **Checks** needed, nobody may bypass, no force push. On a private repository this needs GitHub Pro.
8. **AI: run it again.** The placeholder arrives on the phone. Stage 1 is closed.

**The name.** Search the App Store and the trade mark registers before anyone gets attached. The first game had to change its name on day two, and the old one lives on in places that can't be renamed. The template keeps the title in one place and uses neutral names everywhere else.

## Every build

1. Everything meant for it is merged, and the notes under "Next build" in `store/beta/releases.md` say what's new, in words for players.
2. The long runs: `scripts/test.py --long`.
3. The owner's go, if there is a **hold**. While an issue labelled `hold` is open, the workflow refuses to send. To let one version through, the owner's issue gets a line `Go: ` and the whole commit.
4. Actions > TestFlight > Run workflow. It runs all checks on that commit, makes the app, **opens it in a simulator**, signs, uploads, labels the commit and puts the notes in TestFlight.
5. A day later: Actions > Tester crashes.

**Why each guard is there**

- *The checks run again on the exact commit.* Two changes that are fine alone can break each other.
- *The app is opened before it's sent.* A crash that every phone had reached testers, because tests on Linux only pretend to be a phone.
- *A hold is a switch.* A note saying "don't send" was read by some sessions and not by others.
- *Internal or outside is chosen per build.* A build uploaded as internal can never go to anyone else. Tick **outside** when friends or the public may get it one day.

**A mend within the hour.** Make a branch called `release/...` from the label of the build testers have, put in only the mend, and run TestFlight on that branch. Then bring the mend to main as well.

## The public beta

Begin a week before you want it. Apple's first review can take from hours to days.

1. **An address of your own,** with a privacy page and a support page. Never point players at a code repository.
2. **What leaves the phone?** List it. If nothing does, say so. The page, the app and Apple's privacy answers must say the same. New things that leave need the owner's yes to the words.
3. **Texts** in `store/beta`: a description, and notes for the reviewer with the way to the main parts in five steps. No sign-in needed? Say that.
4. **Owner: the contact** for the reviewer, typed into App Store Connect > TestFlight > Test Information. Apple takes nothing else on that form until it's there.
5. Friends beta > `prepare`. It makes an outside group with no link.
6. TestFlight with **outside** ticked. Then Friends beta > `send` with that build's number.
7. When `report` says approved, **the owner's go**, then `open` with a small limit such as 50.
8. Crashes and feedback on the same day. Then raise the limit.
9. `close` switches the link off. People who joined keep the game.

**Who tries what.** Someone in your team's own group gets every build at once. To see what the public sees, open the public link on a second Apple account or phone. One phone holds one version at a time.

**Getting people there.** One page on the game's own address: the best picture, one sentence, one button. Before the link is on, the button collects addresses, which makes you the keeper of people's data: say what it's for, use it for nothing else, and give every message a way out. Pictures come from the real game, taken again when the game has changed. Send the link to the waiting list in parts, so the first fault meets fifty people and not all of them. How well any of this brings players, this kit doesn't know.

**Links last longer than you think.** An invitation someone kept points where it pointed that day. Every link a player can see goes through the game's own address from the first build.

Later builds go the same way, often without a full review. A TestFlight build stops working after 90 days, so keep them coming.

## When Apple says no

| It says | It was |
| --- | --- |
| "Authentication failed" and "No profiles found", after adding iCloud, push or the like | Xcode's sign-in couldn't make a new profile. The reason it hides: the new service isn't linked to the app ID in the developer website |
| A build never leaves "processing" | Usually 5 to 30 minutes. After an hour look for an email from Apple |
| Workflow cancelled after 15 minutes in the queue | GitHub had no Mac free. Start it again |
| Agreement or 403 | A new agreement is waiting for the owner in App Store Connect |
| Shown sideways on an iPad | An iPhone app runs there too, and Apple's reviewer may use one. Allow all four ways up on iPad, upright only on iPhone |

Use **rehearse** in the TestFlight workflow to try signing without sending anything.

## What the template changed, and what is untried

The first game's build scripts were used for dozens of uploads. For the template they were cut down and renamed. The game's tests, the Xcode project, the unsigned iPhone app and opening it in a simulator are run by this repository's own checks. **Signing, uploading, `release/` branches, collecting feedback and the outside group have not been run from the template against Apple yet.** Expect the first upload to need a look, and bring what you learn back here.
