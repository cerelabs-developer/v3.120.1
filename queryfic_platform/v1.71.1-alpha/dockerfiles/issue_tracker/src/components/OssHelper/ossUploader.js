export async function createBase64FromObject(fileData) {
    const objEncodedByte = btoa(unescape(encodeURIComponent(JSON.stringify(fileData))));
    return objEncodedByte;
  }
  