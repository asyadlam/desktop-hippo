# Desktop Hippo

A tiny native macOS desktop pet: a little purple hippo who wanders your screen, brings you notes and memes, and occasionally steals your mouse.

[![<img width="1280" height="720" alt="preview" src="https://github.com/user-attachments/assets/70aa5501-aff3-4fd4-bf0c-d9b37e247984" />](docs/preview.jpg)](https://asyadlam.github.io/images/desktop-hippo-preview.mp4)

Click the picture to watch the animated preview. More about the project on [my website](https://asyadlam.github.io/#three).

Made by Asya Dente. Built in Swift with AppKit, Core Graphics and ApplicationServices, with no third party libraries. I designed it and directed the build milestone by milestone with Claude as my AI coding agent.

## What this is

Desktop Hippo is a tiny Mac app that puts a little purple hippo at the bottom of your screen, just above the Dock. He sits, blinks, wanders around, naps, reacts when you tap him, and now and then brings you a small note. He floats above your other apps, but clicks anywhere around him go straight through to whatever is underneath.

## How to run him from Xcode

1. Open the `DesktopHippo` folder in Finder.
2. Double-click `DesktopHippo.xcodeproj`. Xcode opens.
3. At the top of the Xcode window, check that it says **DesktopHippo** and **My Mac**.
4. Press **Command R**, or click the Run button (the triangle).
5. Look at the bottom center of your screen, just above the Dock.

If Xcode asks about signing: click **DesktopHippo** in the left sidebar, open the **Signing & Capabilities** tab, and pick your name under **Team**.

Without Xcode: open Terminal, type `bash ` (with a space), drag `Build Desktop Hippo.command` into the window, and press Return. This builds **Desktop Hippo.app**, which you can double-click and keep in Applications. You need Apple's Command Line Tools for this, which you can install once with `xcode-select --install`.

## How to quit him

Right-click the hippo (or Control-click him) and choose **Quit Hippo**. He has no Dock icon, so this menu is the way to close him. If you started him from Xcode, the Stop button in Xcode also works.

## How to edit the note lines

1. Open `DesktopHippo/main.swift` in Xcode or TextEdit.
2. Near the top, find the section called **SETTINGS YOU CAN CHANGE** and the list called `noteLines`.
3. Change, add, or remove lines. Keep each line inside quotes, with a comma after it, like this:

   ```swift
   "drink some water maybe",
   ```

4. Save, then run him again from Xcode (or rebuild the app with `Build Desktop Hippo.command`).

To add memes: open your **Pictures** folder and find the folder called **Desktop Hippo Memes** (he makes it the first time he runs). Put any pictures in it (png, jpg, gif or heic). About half of all notes will then be a random meme. No rebuild needed.

## How to change his size and walk speed

In the same **SETTINGS YOU CAN CHANGE** section at the top of `main.swift`:

- `hippoWidth` is his size, in points. 56 is about the size of a Dock icon. Try 48 for smaller or 72 for bigger.
- `walkSpeed` is how fast he moves across the screen. 30 is calm. Try 45 for faster.
- `walkFramesPerSecond` is how fast his legs move. 8 looks natural at the normal speed.

Other things you can change there: how often notes come (`noteMinIntervalMinutes`, `noteMaxIntervalMinutes`) and how long he naps (`napMinDuration`, `napMaxDuration`). Save and run again after any change.

## What he can do

- Sits at the bottom of the screen and blinks every few seconds.
- Walks left and right along the bottom on his own, and turns around at the edges. Sometimes he wanders up the screen to a random spot, sits a while, and then usually comes back down to the bottom.
- Can be dragged anywhere with the mouse.
- Reacts when you tap him, with a happy pose and little pink hearts. Sometimes he turns around and does a butt wiggle instead.
- Takes naps now and then, with a small floating Z. Tap him to wake him up.
- Brings you a little note window every 20 to 40 minutes: he walks off the edge of the screen, then drags the window back in and leaves it on your desktop. Sometimes it holds a meme instead of a line of text. Drag a note by its title bar to move it. Click its red close button whenever you like and he comes over and eats it in three chomps.
- Leaves little footprints behind him when he walks. They fade away after about 15 seconds.
- Sometimes gets the zoomies: a short fast run, then a proud happy pose. Only when **Mischief** is on.
- With **Mischief** on, very rarely (at most every 30 minutes, and never while you are typing, holding the mouse button, or using a fullscreen app) he chases your mouse pointer, catches it, and drags it somewhere else for a few seconds. Click or press any key and he lets go at once.
- With **Mischief** on, he makes little messes now and then: cookie crumbs after a rare cookie treat (they fade after about a minute), and very rarely one little poop. Click the poop and it sparkles away, or it fades by itself after about 2 minutes.
- Right-click menu: **Walk**, **Sit**, **Nap**, **Bring me a note**, **Zoomies**, **Mischief** (a checkmark you can turn on or off), **Wiggle**, **Leave crumbs**, **Poop**, **Steal my mouse**, **Quit Hippo**.
