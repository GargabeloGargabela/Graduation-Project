importScripts("https://www.gstatic.com/firebasejs/8.10.0/firebase-app.js");
importScripts("https://www.gstatic.com/firebasejs/8.10.0/firebase-messaging.js");

const firebaseConfig = {
  apiKey: "AIzaSyA_RMsxndqTXjsJ1jhb_PkeBchC74a1iWU",
  authDomain: "elderhome-25df1.firebaseapp.com",
  databaseURL: "https://elderhome-25df1-default-rtdb.firebaseio.com",
  projectId: "elderhome-25df1",
  storageBucket: "elderhome-25df1.appspot.com",
  messagingSenderId: "496349822788",
  appId: "1:496349822788:web:a6bf88c862f3ee4c3a6111",
  measurementId: "G-V2E6WK4SY7"
};

firebase.initializeApp(firebaseConfig);

const messaging = firebase.messaging();

// Optional:
messaging.onBackgroundMessage((message) => {
  console.log("onBackgroundMessage", message);
});