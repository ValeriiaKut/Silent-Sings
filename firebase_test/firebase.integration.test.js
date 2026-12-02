import assert from 'node:assert/strict';
import { randomUUID } from 'node:crypto';
import { after, test } from 'node:test';
import { initializeApp, deleteApp } from 'firebase/app';
import {
  connectAuthEmulator,
  createUserWithEmailAndPassword,
  getAuth,
  signInWithEmailAndPassword,
  signOut,
} from 'firebase/auth';
import {
  collection,
  connectFirestoreEmulator,
  doc,
  getDoc,
  getDocs,
  getFirestore,
  query,
  runTransaction,
  serverTimestamp,
  setDoc,
  updateDoc,
  where,
} from 'firebase/firestore';

const apps = [];
const projectId = 'demo-handlehero';
const firebaseConfig = {
  apiKey: 'fake-api-key',
  authDomain: 'localhost',
  projectId,
  appId: '1:123456789:web:handlehero-tests',
};

function createClient(label) {
  const app = initializeApp(firebaseConfig, `${label}-${randomUUID()}`);
  apps.push(app);
  const auth = getAuth(app);
  const db = getFirestore(app);
  connectAuthEmulator(auth, 'http://127.0.0.1:9099', {
    disableWarnings: true,
  });
  connectFirestoreEmulator(db, '127.0.0.1', 8080);
  return { app, auth, db };
}

async function createUser(label) {
  const client = createClient(label);
  const userCredential = await createUserWithEmailAndPassword(
    client.auth,
    `${label}-${randomUUID()}@example.test`,
    'test-password-123',
  );
  const user = {
    ...client,
    uid: userCredential.user.uid,
    name: label,
  };
  await setDoc(doc(client.db, 'users', user.uid), {
    id: user.uid,
    name: user.name,
    createdAt: serverTimestamp(),
    coins: 100,
  });
  return user;
}

async function createAcceptedFriendship(sender, recipient) {
  const requestId = `${sender.uid}_${recipient.uid}`;
  const requestRef = doc(sender.db, 'friend_requests', requestId);
  await setDoc(requestRef, {
    senderId: sender.uid,
    senderName: sender.name,
    recipientId: recipient.uid,
    recipientName: recipient.name,
    status: 'pending',
    createdAt: serverTimestamp(),
  });
  await updateDoc(doc(recipient.db, 'friend_requests', requestId), {
    status: 'accepted',
  });
  return requestId;
}

async function sendGift(sender, recipient) {
  const senderRef = doc(sender.db, 'users', sender.uid);
  const recipientRef = doc(sender.db, 'users', recipient.uid);
  const dailyGiftRef = doc(
    sender.db,
    'users',
    sender.uid,
    'dailyGifts',
    recipient.uid,
  );
  const giftRef = doc(collection(sender.db, 'coin_gifts'));

  return runTransaction(sender.db, async (transaction) => {
    const senderSnapshot = await transaction.get(senderRef);
    const recipientSnapshot = await transaction.get(recipientRef);
    const previousGift = await transaction.get(dailyGiftRef);
    assert.equal(senderSnapshot.exists(), true);
    assert.equal(recipientSnapshot.exists(), true);

    const senderCoins = senderSnapshot.data().coins;
    const recipientCoins = recipientSnapshot.data().coins;
    assert.ok(senderCoins >= 10, 'sender must have at least 10 coins');

    transaction.set(senderRef, { coins: senderCoins - 10 }, { merge: true });
    transaction.set(
      recipientRef,
      { coins: recipientCoins + 10 },
      { merge: true },
    );
    transaction.set(dailyGiftRef, {
      amount: 10,
      giftId: giftRef.id,
      lastSentAt: serverTimestamp(),
    });
    transaction.set(giftRef, {
      senderId: sender.uid,
      recipientId: recipient.uid,
      senderName: sender.name,
      amount: 10,
      seen: false,
      createdAt: serverTimestamp(),
    });
    return { giftId: giftRef.id, previousGiftExists: previousGift.exists() };
  });
}

after(async () => {
  await Promise.all(apps.map((app) => deleteApp(app)));
});

test('email/password accounts can register and log in; wrong password is rejected', async () => {
  const client = createClient('auth');
  const email = `auth-${randomUUID()}@example.test`;
  const password = 'test-password-123';

  const created = await createUserWithEmailAndPassword(
    client.auth,
    email,
    password,
  );
  assert.ok(created.user.uid);

  await signOut(client.auth);
  const signedIn = await signInWithEmailAndPassword(
    client.auth,
    email,
    password,
  );
  assert.equal(signedIn.user.uid, created.user.uid);

  await signOut(client.auth);
  await assert.rejects(
    signInWithEmailAndPassword(client.auth, email, 'incorrect-password'),
    (error) =>
      error.code === 'auth/invalid-credential' ||
      error.code === 'auth/wrong-password',
  );
});

test('friend request can be listed by both participants and accepted by recipient', async () => {
  const sender = await createUser('Sender');
  const recipient = await createUser('Recipient');
  const requestId = await createAcceptedFriendship(sender, recipient);

  const incoming = await getDocs(
    query(
      collection(recipient.db, 'friend_requests'),
      where('recipientId', '==', recipient.uid),
    ),
  );
  const outgoing = await getDocs(
    query(
      collection(sender.db, 'friend_requests'),
      where('senderId', '==', sender.uid),
    ),
  );

  assert.equal(incoming.docs.some((item) => item.id === requestId), true);
  assert.equal(outgoing.docs.some((item) => item.id === requestId), true);
  assert.equal(incoming.docs[0].data().status, 'accepted');
});

test('accepted friends can transfer 10 coins and create a gift record', async () => {
  const sender = await createUser('Sender');
  const recipient = await createUser('Recipient');
  await createAcceptedFriendship(sender, recipient);

  const { giftId } = await sendGift(sender, recipient);
  const senderProfile = await getDoc(doc(sender.db, 'users', sender.uid));
  const recipientProfile = await getDoc(
    doc(recipient.db, 'users', recipient.uid),
  );
  const gift = await getDoc(doc(recipient.db, 'coin_gifts', giftId));

  assert.equal(senderProfile.data().coins, 90);
  assert.equal(recipientProfile.data().coins, 110);
  assert.equal(gift.data().amount, 10);
  assert.equal(gift.data().seen, false);
});

test('Firestore rules reject a second gift to the same friend within one day', async () => {
  const sender = await createUser('Sender');
  const recipient = await createUser('Recipient');
  await createAcceptedFriendship(sender, recipient);

  await sendGift(sender, recipient);
  await assert.rejects(sendGift(sender, recipient), (error) =>
    ['permission-denied', 'firestore/permission-denied'].includes(error.code),
  );
});
