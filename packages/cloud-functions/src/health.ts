import { onRequest } from 'firebase-functions/v2/https';

/** Health check — validação de deploy e CI */
export const health = onRequest((_req, res) => {
  res.json({
    status: 'ok',
    service: 'uti-os-cloud-functions',
    version: '0.1.0',
    timestamp: new Date().toISOString(),
  });
});
