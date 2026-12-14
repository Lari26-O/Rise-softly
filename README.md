# Rise Softly

A gentle alarm app that wakes you up kindly instead of with a harsh beep.

## What it does

- **Sunrise wake-up**: before the alarm, the screen slowly brightens from a starry night to a golden sunrise (5–30 minutes, you choose).
- **17 alarm sounds**. Nine use real instrument recordings: Rise and shine (grand piano), Sunny marimba, Harp sunrise, Guitar strum, Dreamy keys (electric piano), Morning flute, Sunrise strings, Plucky strings and Crystal bells. The others are Morning bells, Steel drum, Music box, Soft beeps, Bell tower, Birdsong, Ocean and bells, and Wind chimes. Tap one to hear it.
- **Accounts**: make an account with your name, email and password. Your alarm, sounds, stretches, routine and streak are saved to it, so you can log in on any device and pick up where you left off. Log out, reset a forgotten password, or delete your account and everything in it.
- **Your own sounds**: upload any song or sound (MP3, M4A, WAV, up to 25 MB), or record one right in the app, like someone saying good morning (up to 30 seconds). They're saved on the device and fade in like the others. Delete one with ×, and undo if it was a mistake.
- **Crescendo**: the alarm starts very soft and swells smoothly to full volume over 30 seconds (you can choose 15 seconds to 2 minutes). If you're still asleep, it gets fuller every 30 seconds, but never harsh. The iPad's own volume (side buttons) sets the maximum, so turn it up at bedtime.
- **Home screen icon**: in Safari tap Share, then Add to Home Screen, to get the Rise Softly sunrise icon.
- **Night mode**: tap it at bedtime. It unlocks the sound (even with the iPad on silent), keeps the screen on and shows a calm, dim clock until morning.
- **Gentle snooze**: comes back a little quieter. "I'm already up" ends the alarm early.
- **Repeat days**: weekdays, every day, weekends, just once, or any days you pick.
- **Morning stretches**: three slow breaths, then eight easy stretches (the first three in bed) with a stick-figure demo, a timer and an option to read them aloud. Turn off any you don't want.
- **Hum me awake**: when the alarm goes off, hum, sing or make silly sounds. The sun grows as it hears you and the meter fills. Keep going until it's full and the alarm turns off. It even tells you which note you're humming.
- **Voice commands**: during the stretches, tap **Listen to our voices** and say *next*, *back*, *pause* or *go*. In the routine, say *done* to tick off the next step.
- **Routine checklist**: editable morning steps with a progress bar and a streak of mornings in a row.

Settings and progress are saved in the browser.

## How to use it

Open https://lari26-o.github.io/Rise-softly/. The app is `index.html` plus the instrument recordings in `sounds/`, with no build step. Tap **Try a wake-up** for a 20-second preview.

The app has three tabs: **Alarm** (time, days, sound, loudness), **Stretches** and **Routine**.

## Setting up accounts (one time)

Accounts use a free [Supabase](https://supabase.com) project.

1. Create a project at supabase.com.
2. Open **SQL Editor → New query**, paste everything from `supabase/setup.sql`, and press **Run**.
3. Under **Authentication → URL Configuration**, set the Site URL to `https://lari26-o.github.io/Rise-softly/`.
4. Optional: under **Authentication → Sign In / Providers → Email**, turn off **Confirm email** so new accounts can log in right away.
5. Copy the **Project URL** and the **anon / publishable key** from **Project Settings → API** into `const SUPA={url:'',key:''}` near the top of the script in `index.html`. The anon key is meant to be public; never put the service_role or secret key in the app.

Until this is done, the app works as before and saves everything on the device.

## Using the microphone on iPad

The first time, Safari asks to use the microphone: tap **Allow**. If you said no before, go to **Settings → Apps → Safari → Microphone** and choose **Allow** (on older iPads: **Settings → Safari → Microphone**), then reload the page. Voice commands also need **Siri & Dictation** turned on.

## Limitation

As a web page, it can only ring while the page is open. At bedtime tap **Start night mode** and leave the page open with the device plugged in. If the screen still turns off, set Auto-Lock to Never while charging. Ringing with the phone locked or the app closed would need a native iPhone/Android app.

## Credits

Accounts use [supabase-js](https://github.com/supabase/supabase-js) (MIT License), included in `vendor/`.


The instrument recordings in `sounds/` come from the FluidR3 SoundFont by Frank Wen (MIT License). See `sounds/LICENSE.txt`.
