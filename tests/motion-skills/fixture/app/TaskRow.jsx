// Expo app, SDK 54. Installed: react-native-reanimated 4, react-native-worklets, react-native-gesture-handler.
import { useRef, useState } from "react";
import { PanResponder, Text, View } from "react-native";

export function TaskRow({ title, onDelete }) {
  const [x, setX] = useState(0);
  const pan = useRef(
    PanResponder.create({
      onMoveShouldSetPanResponder: () => true,
      onPanResponderMove: (_, g) => setX(g.dx),
      onPanResponderRelease: (_, g) => (g.dx < -160 ? onDelete() : setX(0)),
    })
  ).current;

  return (
    <View {...pan.panHandlers} style={{ marginLeft: x, padding: 16, backgroundColor: "#fff" }}>
      <Text>{title}</Text>
    </View>
  );
}
