const {setGlobalOptions} = require("firebase-functions/v2");
const functions = require("firebase-functions/v1");
const admin = require("firebase-admin");

admin.initializeApp();

const db = admin.firestore();

setGlobalOptions({maxInstances: 10});

exports.onUserStatusChange = functions.database
    .ref("/{uid}/active")
    .onUpdate(async (change, context) => {
      const isActive = Boolean(change.after.val());
      const userRef = db.doc(`users/${context.params.uid}`);

      return userRef.set(
          {
            active: isActive,
            lastSeen: Date.now(),
          },
          {merge: true},
      );
    });
