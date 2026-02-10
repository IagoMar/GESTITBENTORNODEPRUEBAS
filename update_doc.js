const { google } = require('googleapis');
const fs = require('fs');
const path = require('path');

async function updateDoc() {
  const filePath = path.join(process.cwd(), 'repomix-output.txt');

  // 1. Comprobamos si el archivo de Repomix existe realmente
  if (!fs.existsSync(filePath)) {
    console.error(`❌ ERROR: No se encuentra el archivo: ${filePath}`);
    console.log('Archivos detectados en el directorio:', fs.readdirSync(process.cwd()));
    process.exit(1);
  }

  try {
    const content = fs.readFileSync(filePath, 'utf8');
    const documentId = process.env.GOOGLE_DOC_ID;

    const auth = new google.auth.GoogleAuth({
      credentials: JSON.parse(process.env.GOOGLE_SERVICE_ACCOUNT_JSON),
      scopes: ['https://www.googleapis.com/auth/documents'],
    });

    const docs = google.docs({ version: 'v1', auth });

    // 2. Obtenemos el final del documento para borrarlo todo correctamente
    const doc = await docs.documents.get({ documentId });
    const contentArray = doc.data.body.content;
    const lastIndex = contentArray[contentArray.length - 1].endIndex;

    console.log(`📝 Actualizando documento Google Doc...`);

    // 3. Ejecutamos la limpieza y la inserción
    const requests = [];
    
    // Solo borramos si hay algo que borrar (índice > 1)
    if (lastIndex > 1) {
      requests.push({
        deleteContentRange: {
          range: { startIndex: 1, endIndex: lastIndex - 1 }
        }
      });
    }

    // Insertamos el nuevo contenido
    requests.push({
      insertText: {
        location: { index: 1 },
        text: content
      }
    });

    await docs.documents.batchUpdate({
      documentId,
      requestBody: { requests },
    });

    console.log('✅ ¡Documento actualizado con éxito en Google Drive!');

  } catch (error) {
    console.error('❌ Error crítico durante la actualización:');
    console.error(error.message);
    process.exit(1);
  }
}

updateDoc();
