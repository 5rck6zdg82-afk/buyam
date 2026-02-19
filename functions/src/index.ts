import * as admin from 'firebase-admin';
import {onCall, HttpsError} from 'firebase-functions/v2/https';

admin.initializeApp();

export const createStripePaymentIntent = onCall(async (request) => {
  if (!request.auth) throw new HttpsError('unauthenticated', 'Login required.');

  const {orderId, amount, currency} = request.data as {orderId: string; amount: number; currency: string};
  if (!orderId || !amount || !currency) {
    throw new HttpsError('invalid-argument', 'orderId, amount and currency are required.');
  }

  // TODO: call Stripe SDK and return client secret.
  return {provider: 'stripe', orderId, amount, currency, status: 'initialized'};
});

export const createPayPalOrder = onCall(async (request) => {
  if (!request.auth) throw new HttpsError('unauthenticated', 'Login required.');
  const {orderId} = request.data as {orderId: string};
  if (!orderId) throw new HttpsError('invalid-argument', 'orderId is required.');

  // TODO: call PayPal API.
  return {provider: 'paypal', orderId, status: 'created'};
});

export const createMobileMoneyCheckout = onCall(async (request) => {
  if (!request.auth) throw new HttpsError('unauthenticated', 'Login required.');
  const {orderId, operator} = request.data as {orderId: string; operator: 'mtn' | 'orange'};
  if (!orderId || !operator) throw new HttpsError('invalid-argument', 'orderId and operator are required.');

  return {provider: `mobile_money_${operator}`, orderId, status: 'pending'};
});
