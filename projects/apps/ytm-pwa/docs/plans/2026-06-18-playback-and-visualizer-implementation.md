# Advanced Playback & Dynamic UI/UX Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use godmode:task-runner to implement this plan task-by-task.

**Goal:** Implement sleep timer, volume fades (crossfade), drag-and-drop queue, ambient color theme transitions, and procedural canvas visualizer.

**Architecture:** Extend client-side audio playback logic in `player.ts` for timer and fades; rewrite portions of `NowPlaying.tsx` to handle visual rendering, dragging, and timers.

**Tech Stack:** React 18, TypeScript, CSS, HTML5 Drag-and-Drop, HTML5 Canvas.

---

### Task 1: Extend player.ts for Sleep Timer and Volume Fades

**Files:**
- Modify: `frontend/src/audio/player.ts`

**Step 1: Write minimal implementation**
We will implement:
1. Sleep timer properties: `sleepTimerId`, `sleepTimeRemaining`, `sleepTimerMode`.
2. Action: `setSleepTimer(mode: "off" | "15m" | "30m" | "45m" | "60m" | "endOfTrack")`.
3. Fade functions:
```typescript
  private fadeInterval: any = null;
  private fadeTo(targetVolume: number, durationMs: number): Promise<void> {
    return new Promise((resolve) => {
      if (this.fadeInterval) clearInterval(this.fadeInterval);
      const steps = 10;
      const stepTime = durationMs / steps;
      const initialVolume = this.audio.volume;
      const volumeDelta = (targetVolume - initialVolume) / steps;
      let currentStep = 0;
      this.fadeInterval = setInterval(() => {
        currentStep++;
        this.audio.volume = Math.max(0, Math.min(1, initialVolume + volumeDelta * currentStep));
        if (currentStep >= steps) {
          clearInterval(this.fadeInterval);
          this.audio.volume = targetVolume;
          resolve();
        }
      }, stepTime);
    });
  }
```

**Step 2: Run verification**
Run: `bun run typecheck`
Expected: PASS

**Step 3: Commit**
```bash
git add frontend/src/audio/player.ts
git commit -m "feat: add sleep timer and volume fade helper in player.ts"
```

---

### Task 2: Implement Sleep Timer UI & Queue Drag-and-Drop in NowPlaying.tsx

**Files:**
- Modify: `frontend/src/views/NowPlaying.tsx`

**Step 1: Add HTML5 Drag-and-Drop logic & Sleep Timer controls**
- Add select/dropdown elements for Sleep Timer.
- Add drag elements onto the tracks list under `tab === "queue"`.
- Implement event listeners for `onDragStart`, `onDragOver`, and `onDrop` to fire `player.reorderQueue`.

**Step 2: Run verification**
Run: `bun run typecheck`
Expected: PASS

**Step 3: Commit**
```bash
git add frontend/src/views/NowPlaying.tsx
git commit -m "feat: add sleep timer dropdown and drag-and-drop queue in NowPlaying.tsx"
```

---

### Task 3: Implement Canvas Waveform Visualizer & Ambient Gradients

**Files:**
- Modify: `frontend/src/views/NowPlaying.tsx`

**Step 1: Code visualizer loop and ambient variables**
- Quantize thumbnail to set CSS custom properties on `.now-playing`.
- Set up procedural wave logic painting waves on `<canvas>`.
- Use a `useEffect` loop triggered by `requestAnimationFrame`.

**Step 2: Run verification**
Run: `bun run typecheck`
Expected: PASS

**Step 3: Commit**
```bash
git add frontend/src/views/NowPlaying.tsx
git commit -m "feat: add procedural canvas waveform visualizer in NowPlaying.tsx"
```

---

### Task 4: Add CSS Styles for the new UI elements

**Files:**
- Modify: `frontend/src/styles/app.css`

**Step 1: Add visual styles**
- Style visualizer canvas, timer selectors, and drag/drop lists.

**Step 2: Run verification**
Run: `bun run typecheck`
Expected: PASS

**Step 3: Commit**
```bash
git add frontend/src/styles/app.css
git commit -m "style: style sleep timer, visualizer canvas, and queue drag hover states"
```
