# Design Document: Advanced Playback & Dynamic UI/UX Enhancements

This document specifies the design for adding advanced playback features and dynamic UI/UX enhancements to the `ytm-pwa` music application.

## 1. Objectives

- **Smooth Playback Transitions**: Fade out the current song volume before pausing or playing the next song to create an elegant, studio-like audio crossfade transition.
- **Sleep Timer**: Allow the user to schedule automatic pausing of music after a set duration or when the current track finishes.
- **Drag-and-Drop Queue**: Upgrade the "Up Next" panel in the Now Playing UI to support intuitive HTML5 drag-and-drop reordering.
- **Ambient Dynamic Gradients**: Derive dynamic primary themes from the album artwork and transition background colors smoothly.
- **Procedural Canvas Waveform Visualizer**: Add a visually stunning, animated waveform rendering on HTML5 canvas that reacts to play state, tempo, and playback position, fully bypassing Web Audio API CORS limitations.

---

## 2. Technical Details & Implementation Strategy

### 2.1. Sleep Timer & Volume Fades (Audio Control System)
All controls reside in the `AudioPlayer` class in `player.ts`.

#### Sleep Timer
- **State variables**:
  - `sleepTimerId: Timer | null`
  - `sleepTimeRemaining: number` (in seconds)
  - `sleepTimerMode: "off" | "15m" | "30m" | "45m" | "60m" | "endOfTrack"`
- **Actions**:
  - `setSleepTimer(mode)`: Sets the timer. If `"endOfTrack"`, a flag is flipped to pause when `handleEnded()` fires. For minute options, a tick interval runs every second to update the remaining time and pauses the audio when reaching zero.

#### Volume Fade (Crossfade transition)
- **Method**: `async fadePlayTrack(track: Track)`
- When switching tracks, we trigger a fade:
  1. Incrementally lower `audio.volume` from the user-selected volume to 0 over 300ms.
  2. Swap track source and load the new stream.
  3. Incrementally raise `audio.volume` back to the target volume level over 400ms.

---

### 2.2. HTML5 Drag-and-Drop Queue
We update `NowPlaying.tsx` inside the `queue` tab:
- Add `draggable` attributes to the track row element.
- Attach standard drag event handlers:
  - `onDragStart`: Record the dragged index.
  - `onDragOver`: Prevent default behavior to allow drop.
  - `onDrop`: Invoke `player.reorderQueue(fromIndex, toIndex)` which updates the queue state and emits change.

---

### 2.3. Dynamic Gradients & Canvas Waveform Visualizer
- **Ambient Gradient**:
  - Modify `NowPlaying.tsx`'s background style to transition using CSS variables like `--ambient-color` set by canvas color extraction.
- **Waveform Visualizer**:
  - Insert `<canvas id="waveform-visualizer">` into `NowPlaying.tsx`.
  - On mount, create a `requestAnimationFrame` drawing loop.
  - Generate a multi-layered sine wave or bezier curve wave.
  - Wave amplitude, frequency, and offset will dance dynamically depending on:
    - Play state (`playing` variable increases frequency/turbulence).
    - Track progress (`position` shifts phase).
    - Track title length or ID characters to create distinct wave visual signatures for different tracks.

---

## 3. Testing Strategy
- Verify that drag-and-drop actions correctly reorder queue indexes without affecting the active track's playback context.
- Verify sleep timer triggers correctly and pauses audio exactly when the countdown reaches zero.
- Check that volume fades do not mutate the user's permanent preferred volume setting.
