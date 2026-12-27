# Motion in React Native and Expo

There is no hover on a phone. The finger is on the thing that moves, so it must follow at once and accept a change of mind.

React and your app code run on one thread, and Reanimated draws on another. Keep movement on the second one. Movement that waits for React stutters as soon as the app is busy.

## Before you write code

1. Read `package.json`: the Expo version, `react-native-reanimated`, `react-native-worklets` and `react-native-gesture-handler`. Names differ between main versions, so check the documentation for the installed one.
2. Reanimated 4 needs the New Architecture. In Expo, the Babel plugin is set up for you. In a plain React Native project, `react-native-worklets/plugin` goes last in the list.
3. `GestureHandlerRootView` must wrap the app, or gestures do nothing.
4. If a package is missing, ask first. Install it with `npx expo install`, which picks the version that fits.

## Choose the simplest tool

| Need | Tool |
|---|---|
| Press, on and off, colour | Reanimated 4: CSS transition (`transitionProperty`, `transitionDuration`). Version 3 does not have it: shared value with `withTiming` |
| A row or view appears, leaves or moves in a list | `entering`, `exiting`, layout transitions |
| Follows a finger or scrolling | Shared value, gesture and `useAnimatedStyle` |
| A row that swipes to show actions | `ReanimatedSwipeable` from Gesture Handler, before you build your own |
| From screen to screen | The options of the navigator. Do not build it by hand |
| A sheet as its own screen | `presentation: "formSheet"` in Expo Router |
| Moves with the keyboard | `react-native-keyboard-controller` |

## Rules

- Do not call `setState` while a finger moves or a list scrolls. Use a shared value.
- Move with `transform`, not `marginLeft` or `height`.
- To call normal app code from a gesture in Reanimated 4, use `scheduleOnRN` from `react-native-worklets`. It replaces `runOnJS`, which is now deprecated. In version 3, keep `runOnJS`. Call either one at the end or at a limit, not on every frame.
- Read and change shared values in gestures, handlers and effects, not while React renders. With the React Compiler, use `.get()` and `.set()` instead of `.value`.
- Gesture Handler 2 uses `Gesture.Pan()`. Version 3 uses `usePanGesture()`. Replace `PanResponder` only if the user agrees or asked you to fix that gesture.
- Do not animate blur strength or Android `elevation`. Fade a finished layer in and out instead.
- Text can be made larger by the user, so do not animate to a fixed height.

## Gestures

- Let a list keep its scrolling: start a sideways swipe only after a clear sideways move, and give up on an up or down move.
- Finish by distance **or** by speed, so a short flick is enough.
- On release, use a spring and pass on the finger's speed.
- At the end of the range, resist softly instead of stopping hard.
- Always offer the same action without the gesture: a visible button or menu, and `accessibilityActions` for screen readers.
- Before something is deleted, offer undo or ask.

Springs in Reanimated:

| For | Setting |
|---|---|
| Settle with no bounce | `{ duration: 400, dampingRatio: 1 }` |
| Snap back after a drag | `{ duration: 400, dampingRatio: 0.8, velocity }` |
| Must not go past the edge | add `overshootClamping: true` |

`duration` is the time that people notice. The full movement takes 1.5 times as long.

## Press and vibration

- Answer when the finger goes down. Act when it lifts.
- Scale to 0.97 in 100 to 150 ms. Keep the touch area at least 44 points on iOS and 48 dp on Android, with `hitSlop` if the drawing is smaller.
- One vibration for one event, at the same moment as the change on screen: `selectionAsync()` for a step, `impactAsync()` for a snap, `notificationAsync()` for success or failure. The iPhone gives none in Low Power Mode, so never rely on it.

## Reduced motion

- `withTiming`, `withSpring`, `entering`, `exiting` and layout animations follow the system setting by default (`ReduceMotion.System`). Moves jump to the end, and `exiting` animations are left out. Check that nothing waits for them.
- The documentation of Reanimated CSS transitions and CSS animations names no such setting. Turn off their movement yourself.
- `useReducedMotion()` tells you the setting from when the app started. Use it to choose a fade instead of a slide. A `withTiming` fade must then ask to play, or it is skipped too: `{ duration: 150, reduceMotion: ReduceMotion.Never }`. Use `Never` only for fades and colour.

## Check on a phone

1. Use a release build: `npx expo run:android --variant release` or `npx expo run:ios --configuration Release`. Expo Go and development builds are slower.
2. Flick it, stop it halfway, turn it round, and scroll the list over it.
3. Turn on Reduce Motion, larger text and the screen reader.
4. Use the slowest Android phone that you have.
5. On fast iPhone screens, movement stays at 60 frames a second unless `CADisableMinimumFrameDurationOnPhone` is on in Info.plist. New React Native projects have it from version 0.82.

If there is no phone, say that smoothness is not tested.

More: [Reanimated](https://docs.swmansion.com/react-native-reanimated/), [Gesture Handler](https://docs.swmansion.com/react-native-gesture-handler/), [Expo Router stack](https://docs.expo.dev/router/advanced/stack/), [Expo Haptics](https://docs.expo.dev/versions/latest/sdk/haptics/), and the original [animate-expo skill](https://github.com/emilkowalski/skills/tree/main/skills/animate-expo) by Emil Kowalski.
