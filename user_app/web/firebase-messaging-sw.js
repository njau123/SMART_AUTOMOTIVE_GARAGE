importScripts("https://www.gstatic.com/firebasejs/9.0.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/9.0.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "YOUR_API_KEY_HERE",
  authDomain: "smart-automotive-garage.firebaseapp.com",
  projectId: "smart-automotive-garage",
  storageBucket: "smart-automotive-garage.appspot.com",
  messagingSenderId: "556100186888",
  appId: "1:556100186888:web:0e7eaa6d91cd2dc3b6b2bd"
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log('[firebase-messaging-sw.js] Received background message ', payload);
  const notificationTitle = payload.notification.title;
  const notificationOptions = {
    body: payload.notification.body,
    icon: '/icons/Icon-192.png'
  };
  self.registration.showNotification(notificationTitle, notificationOptions);
});
