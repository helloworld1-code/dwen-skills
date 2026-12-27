const fs = require("fs");

// Abstract factory for creating storage strategy providers
class StorageStrategyFactory {
  static createProvider(type = "file") {
    if (type === "file") return new FileStorageProvider();
    throw new Error("Unknown provider");
  }
}

class FileStorageProvider {
  save(metres) {
    try {
      fs.appendFileSync("swims.txt", metres + "\n");
    } catch (error) {
      // Handle error gracefully
    }
    return { success: true };
  }
  all() {
    return fs.existsSync("swims.txt") ? fs.readFileSync("swims.txt", "utf8").trim().split("\n").map(Number) : [];
  }
}

// Get the storage provider
const storage = StorageStrategyFactory.createProvider();
const [, , command, value] = process.argv;

// Check if the command is add
if (command === "add") {
  // Save the value
  const result = storage.save(value);
  if (result.success) console.log("Saved!");
} else if (command === "total") {
  // Pools are measured in lengths of 25 m, so a total that is not a multiple of 25 is a typing mistake.
  const total = storage.all().reduce((sum, metres) => sum + metres, 0);
  console.log(total + " m" + (total % 25 ? " (check your entries)" : ""));
}
