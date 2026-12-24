/* نونا براند: تصدير Firestore من Console المتصفح
   الخطوات: افتح https://nona-brand.vercel.app/dashboard.html وسجّل دخول،
   بعدين F12 -> Console -> الصق الكود ده -> Enter.
   هيتنزّل ملف nona-firestore-YYYY-MM-DD.json فيه customers و orders و settings. */
(async () => {
  const db = firebase.firestore();
  const out = { exportedAt: new Date().toISOString(), project: "nona-brand" };
  for (const name of ["customers", "orders"]) {
    const snap = await db.collection(name).get();
    out[name] = snap.docs.map(d => ({ id: d.id, data: d.data() }));
  }
  const brand = await db.collection("settings").doc("brand").get();
  out.settings = { brand: brand.exists ? brand.data() : null };
  const blob = new Blob([JSON.stringify(out, null, 2)], { type: "application/json" });
  const a = document.createElement("a");
  a.href = URL.createObjectURL(blob);
  a.download = "nona-firestore-" + new Date().toISOString().slice(0, 10) + ".json";
  document.body.appendChild(a);
  a.click();
  a.remove();
  console.log("تم التصدير:", out.customers.length, "عميل،", out.orders.length, "طلب");
})();
