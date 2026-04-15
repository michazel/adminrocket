const fs = require("fs");
const {
  initializeTestEnvironment,
  assertSucceeds,
  assertFails
} = require("@firebase/rules-unit-testing");

const projectId = "rocket-14b2c";
let env;

beforeAll(async () => {
  env = await initializeTestEnvironment({
    projectId,
    firestore: {
      rules: fs.readFileSync("firestore.rules", "utf8"),
    },
  });
});

afterEach(async () => {
  await env.clearFirestore();
});

afterAll(async () => {
  await env.cleanup();
});

// Helper auth contexts
function owner() {
  return env.authenticatedContext("owner1", {
    roles: ["owner"],
    kcUserId: "owner1"
  }).firestore();
}

function admin() {
  return env.authenticatedContext("admin1", {
    roles: ["admin"],
    kcUserId: "admin1"
  }).firestore();
}

function customer() {
  return env.authenticatedContext("cust1", {
    roles: ["user"],
    kcUserId: "cust1"
  }).firestore();
}

function noAuth() {
  return env.unauthenticatedContext().firestore();
}

function cloudFunction() {
  return env.authenticatedContext("func1", {
    isFunction: true
  }).firestore();
}

describe("user and member", () => {
  // ✅ USERS
  test("✅ User hanya boleh Write data dirinya sendiri", async () => {
    await assertSucceeds(
      customer()
        .collection("users")
        .doc("cust1")
        .set({ name: "OK" })
    );
  });

  test("❌ User tidak boleh Write member user lain", async () => {
    await assertFails(
      customer()
        .collection("users")
        .doc("owner1")
        .set({ name: "Hack!" })
    );
  });

  // ✅ MEMBERS
  test("✅ User hanya boleh Write data dirinya sendiri", async () => {
    await assertSucceeds(
      customer()
        .collection("branches/cbgIndraprasta/members")
        .doc("cust1")
        .set({ name: "OK" })
    );
  });

  test("❌ User tidak boleh Write member user lain", async () => {
    await assertFails(
      customer()
        .collection("branches/cbgIndraprasta/members")
        .doc("owner1")
        .set({ name: "Hack!" })
    );
  });
})

describe("area", () => {
  // ✅ AREA
  test("✅ Owner boleh Write area", async () => {
    await assertSucceeds(
      owner()
        .collection("branches/cbgIndraprasta/areas")
        .doc("area1")
        .set({ name: "Area OK" })
    );
  });

  test("❌ Customer tidak boleh Write area", async () => {
    await assertFails(
      customer()
        .collection("branches/cbgIndraprasta/areas")
        .doc("areaHack")
        .set({ name: "Hack!" })
    );
  });

  test("✅ Authenticated user boleh Read area", async () => {
    await owner().collection("branches/cbgIndraprasta/areas").doc("area1").set({});

    await assertSucceeds(
      customer()
        .collection("branches/cbgIndraprasta/areas")
        .doc("area1")
        .get()
    );
  });

  test("❌ Non-Auth tidak boleh Read area", async () => {
    await assertFails(
      noAuth()
        .collection("branches/cbgIndraprasta/areas")
        .doc("area1")
        .get()
    );
  });
})

describe("category", () => {
  // ✅ CATEGORIES
  test("✅ Owner boleh Write categories", async () => {
    await assertSucceeds(
      owner()
        .collection("branches/cbgIndraprasta/categories")
        .doc("cat1")
        .set({ name: "VIP" })
    );
  });

  test("❌ Non-owner tidak boleh Write categories", async () => {
    await assertFails(
      customer()
        .collection("branches/cbgIndraprasta/categories")
        .doc("cat1")
        .set({ name: "No" })
    );
  });

  test("✅ Authenticated user boleh Read category", async () => {
    await owner().collection("branches/cbgIndraprasta/categories").doc("cat1").set({});

    await assertSucceeds(
      customer()
        .collection("branches/cbgIndraprasta/categories")
        .doc("cat1")
        .get()
    );
  });

  test("❌ Non-Auth tidak boleh Read category", async () => {
    await assertFails(
      noAuth()
        .collection("branches/cbgIndraprasta/category")
        .doc("cat1")
        .get()
    );
  });
})

describe("holiday", () => {
  // ✅ HOLIDAYS
  test("✅ Owner boleh Write holidays", async () => {
    await assertSucceeds(
      owner()
        .collection("branches/cbgIndraprasta/holidays")
        .doc("hol1")
        .set({ name: "VIP" })
    );
  });

  test("❌ Non-owner tidak boleh Write holidays", async () => {
    await assertFails(
      customer()
        .collection("branches/cbgIndraprasta/holidays")
        .doc("hol1")
        .set({ name: "No" })
    );
  });

  test("✅ Authenticated user boleh Read holidays", async () => {
    await owner().collection("branches/cbgIndraprasta/holidays").doc("hol1").set({});

    await assertSucceeds(
      customer()
        .collection("branches/cbgIndraprasta/holidays")
        .doc("hol1")
        .get()
    );
  });

  test("❌ Non-Auth tidak boleh Read holidays", async () => {
    await assertFails(
      noAuth()
        .collection("branches/cbgIndraprasta/holidays")
        .doc("hol1")
        .get()
    );
  });
})

describe("operasionals", () => {
  // ✅ OPERASIONALS
  test("✅ Owner boleh Write operasionals", async () => {
    await assertSucceeds(
      owner()
        .collection("branches/cbgIndraprasta/operasionals")
        .doc("op1")
        .set({ name: "VIP" })
    );
  });

  test("❌ Non-owner tidak boleh Write operasionals", async () => {
    await assertFails(
      customer()
        .collection("branches/cbgIndraprasta/operasionals")
        .doc("op1")
        .set({ name: "No" })
    );
  });

  test("✅ Authenticated user boleh Read operasionals", async () => {
    await owner().collection("branches/cbgIndraprasta/operasionals").doc("op1").set({});

    await assertSucceeds(
      customer()
        .collection("branches/cbgIndraprasta/operasionals")
        .doc("op1")
        .get()
    );
  });

  test("❌ Non-Auth tidak boleh Read operasionals", async () => {
    await assertFails(
      noAuth()
        .collection("branches/cbgIndraprasta/operasionals")
        .doc("op1")
        .get()
    );
  });
})

describe("stocks", () => {
  // ✅ STOCKS
  test("✅ Owner boleh Write stocks", async () => {
    await assertSucceeds(
      owner()
        .collection("branches/cbgIndraprasta/stocks")
        .doc("sto1")
        .set({ name: "VIP" })
    );
  });

  test("❌ Non-owner tidak boleh Write stocks", async () => {
    await assertFails(
      customer()
        .collection("branches/cbgIndraprasta/stocks")
        .doc("sto1")
        .set({ name: "No" })
    );
  });

  test("✅ Authenticated user boleh Read stocks", async () => {
    await owner().collection("branches/cbgIndraprasta/stocks").doc("sto1").set({});

    await assertSucceeds(
      customer()
        .collection("branches/cbgIndraprasta/stocks")
        .doc("sto1")
        .get()
    );
  });

  test("❌ Non-Auth tidak boleh Read stocks", async () => {
    await assertFails(
      noAuth()
        .collection("branches/cbgIndraprasta/stocks")
        .doc("sto1")
        .get()
    );
  });
})

describe("vouchers", () => {
  // ✅ vouchers
  test("✅ Owner boleh Write vouchers", async () => {
    await assertSucceeds(
      owner()
        .collection("branches/cbgIndraprasta/vouchers")
        .doc("vou1")
        .set({ name: "VIP" })
    );
  });

  test("❌ Non-owner tidak boleh Write vouchers", async () => {
    await assertFails(
      customer()
        .collection("branches/cbgIndraprasta/vouchers")
        .doc("vou1")
        .set({ name: "No" })
    );
  });

  test("✅ Authenticated user boleh Read vouchers", async () => {
    await owner().collection("branches/cbgIndraprasta/vouchers").doc("vou1").set({});

    await assertSucceeds(
      customer()
        .collection("branches/cbgIndraprasta/vouchers")
        .doc("vou1")
        .get()
    );
  });

  test("❌ Non-Auth tidak boleh Read vouchers", async () => {
    await assertFails(
      noAuth()
        .collection("branches/cbgIndraprasta/vouchers")
        .doc("vou1")
        .get()
    );
  });
})

describe("notification", () => {
  // ✅ NOTIFICATION
  test("✅ Admin boleh create notification", async () => {
    await assertSucceeds(
      admin()
        .collection("notifications")
        .doc("notif1")
        .set({ msg: "Hello" })
    );
  });

  test("✅ Owner boleh create notification", async () => {
    await assertSucceeds(
      owner()
        .collection("notifications")
        .doc("notif1")
        .set({ msg: "Hello" })
    );
  });

  test("❌ Customer tidak boleh Write notification", async () => {
    await assertFails(
      customer()
        .collection("notifications")
        .doc("notif2")
        .set({ msg: "Hack" })
    );
  });

  test("✅ Semua yang login boleh Read notification", async () => {
    await owner().collection("notifications").doc("notif3").set({ msg: "Allow" });

    await assertSucceeds(
      customer()
        .collection("notifications")
        .doc("notif3")
        .get()
    );
  });
})

describe("Firestore Security Rules - Rocket Car Wash", () => {
  // ✅ Fallback Rule
  test("✅ Cloud Function boleh Write koleksi lain", async () => {
    await assertSucceeds(
      cloudFunction()
        .collection("others")
        .doc("doc1")
        .set({ val: 1 })
    );
  });

  test("❌ User biasa tidak boleh Write koleksi lain", async () => {
    await assertFails(
      customer()
        .collection("others")
        .doc("evil")
        .set({ val: 99 })
    );
  });
});
