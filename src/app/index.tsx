import { Platform, StyleSheet, Text, View } from "react-native";
import * as Device from "expo-device";

export default function Index() {
  return (
    <View style={styles.container}>
      <Text>Welcome to Expo Router!</Text>
      <Text>Running on: {Platform.OS}</Text>
      <Text>Device Model: {Device.modelName}</Text>
      <Text>Device Brand: {Device.brand}</Text>
      <Text>OS Version: {Device.osVersion}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: "center",
    justifyContent: "center",
  },
});
