const { openApiToBruno } = require('@usebruno/converters');
const { readFile, writeFile } = require('fs/promises');

async function convertOpenApiToBruno(inputFile, outputFile) {
  try {

    const jsonContent = await readFile(inputFile, 'utf8');

    const openApiSpec = JSON.parse(jsonContent);
    console.log('Parsed OpenAPI:', openApiSpec);
    const brunoCollection = openApiToBruno(openApiSpec);

    // Remove the unneeded environments block - we use a global environment for all collections
    if (brunoCollection.environments) {
      delete brunoCollection.environments;
      console.log('Removed environments block from collection');
    }

    await writeFile(outputFile, JSON.stringify(brunoCollection, null, 2));
    console.log('OpenAPI JSON conversion successful!');
  } catch (error) {
    console.error('Error during OpenAPI JSON conversion:', error);
  }
}

const args = process.argv.slice(2);

if (args.length < 2) {
  console.error('Usage: node convert.js <inputFile> <outputFile>');
  process.exit(1);
}

const inputFile = args[0];
const outputFile = args[1];

convertOpenApiToBruno(inputFile, outputFile);
