// app/javascript/packs/videos.js

// Import Firebase SDK
//import firebase from 'firebase/app';
//import 'firebase/storage';

// Import Firebase configuration from the local keyfile
//import firebaseConfig from '../../javascript/config/keyfile.json';

// Initialize Firebase
//firebase.initializeApp(firebaseConfig);
// Import the functions you need from the SDKs you need
import { initializeApp } from "https://www.gstatic.com/firebasejs/10.7.1/firebase-app.js";
import { getStorage, ref, uploadBytes, getDownloadURL, uploadBytesResumable } from "https://www.gstatic.com/firebasejs/10.7.1/firebase-storage.js";
import { getFirestore, doc, addDoc, collection, getDoc } from "https://www.gstatic.com/firebasejs/10.7.1/firebase-firestore.js";
// TODO: Add SDKs for Firebase products that you want to use
// https://firebase.google.com/docs/web/setup#available-libraries

// Your web app's Firebase configuration
const firebaseConfig = {
  apiKey: "AIzaSyAHduCcj0J7-ocvTBxqVc1JNSCSgLGbG9A",
  authDomain: "cliptube-6dc76.firebaseapp.com",
  projectId: "cliptube-6dc76",
  storageBucket: "cliptube-6dc76.appspot.com",
  messagingSenderId: "939796039620",
  appId: "1:939796039620:web:92446cbf8946e29f498691"
};

// Initialize Firebase
const app = initializeApp(firebaseConfig);
export { app };

function handleDragOver(event) {
  event.preventDefault();
  document.getElementById('drop-area').classList.add('drag-over');
}
export { handleDragOver };

function handleFileDrop(event) {
  event.preventDefault();
  const files = event.dataTransfer.files;
  document.getElementById('video-file').files = files;
  document.getElementById('drop-area').classList.remove('drag-over');
  document.getElementById('drop-area').innerHTML = `<p>${files[0].name} selected.</p>`;
}
export { handleFileDrop };

function uploadVideo(user_id) {
  const form = document.getElementById('upload-form');
  var elements = form.elements;
  for (var i = 0, len = elements.length; i < len; ++i) {
    elements[i].disabled = true;
  }
  const indexButton = document.getElementById('index-button');
  indexButton.disabled = true;
  const storage = getStorage(app);
  const firestore = getFirestore(app);
  const file = document.getElementById('video-file').files[0];
  const title = document.getElementById('video-title').value;
  const game = document.getElementById('video-game').value;
  const privateVideo = document.getElementById('video-private').checked;
  // Upload to Firebase Storage
  const videoRef = ref(storage, `Videos/${file.name}`);
  /*uploadBytes(videoRef, file).then((snapshot) => {
    console.log('Uploaded a blob or file!');
  });*/
  const uploadTask = uploadBytesResumable(videoRef, file);
  uploadTask.on('state_changed',
    (snapshot) => {
      const progress = (snapshot.bytesTransferred / snapshot.totalBytes) * 100;
      console.log(`Upload is ${progress}% done.`);
      switch (snapshot.state) {
        case 'paused':
          console.log('Upload is paused');
          break;
        case 'running':
          console.log('Upload is running');
          break;
      }
    },
    (error) => {
      console.log(error);
    },
    () => {
      getDownloadURL(uploadTask.snapshot.ref).then((url) => {
        const userRef = doc(firestore, "Users", user_id);
        getDoc(userRef).then((user) => {
          if (user.exists()) {
            const docRef = addDoc(collection(firestore, "Videos"), {
              title: title,
              game: game,
              private: privateVideo,
              user: user.data().name,
              link: url,
            });
            console.log('Video added to Firestore with ID: ', docRef.id);
            alert('Video uploaded successfully!');
            window.location.href = '/index';
          } else {
            // doc.data() will be undefined in this case
            console.log("No such document!");
          }
        });
      });
    }
  );
}
export { uploadVideo };