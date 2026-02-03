const { google } = require('googleapis');
const fs = require('fs');

async function updateDoc() {
  const auth = new google.auth.GoogleAuth({
    credentials: JSON.parse(process.env.GOOGLE_SERVICE_ACCOUNT_JSON),
    scopes: ['https://www.googleapis.com/auth/documents'],
  });

  const docs = google.docs({ version: 'v1', auth });
  const content = fs.readFileSync('repomix-output.txt', 'utf8');

  // Limpiar el documento y escribir el nuevo código
  await docs.documents.batchUpdate({
    documentId: process.env.GOOGLE_DOC_ID,
    requestBody: {
      requests: [
        { deleteContentRange: { range: { startIndex: 1, endIndex: 1000000 } } }, // Limpia lo viejo
        { insertText: { location: { index: 1 }, text: content } } // Inserta el código nuevo
      ],
    },
  });
}
updateDoc();