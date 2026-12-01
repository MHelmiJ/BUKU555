import { a, defineData, type ClientSchema } from '@aws-amplify/backend';

const schema = a.schema({
  CloudTransaction: a
    .model({
      syncId: a.id().required(),
      type: a.string().required(),
      // Store cents as text to avoid GraphQL's 32-bit integer limit.
      amountInCents: a.string().required(),
      description: a.string().required(),
      category: a.string().required(),
      // Keep the old field while existing cloud records are being migrated.
      transactionDate: a.datetime().required(),

      // New field: a calendar day, without a time or timezone.
      transactionDateOnly: a.date(),

      notes: a.string(),
      deletedAt: a.datetime(),
    })
    .identifier(['syncId'])
    .authorization((allow) => [allow.owner()]),
});

export type Schema = ClientSchema<typeof schema>;

export const data = defineData({
  schema,
  authorizationModes: {
    defaultAuthorizationMode: 'userPool',
  },
});