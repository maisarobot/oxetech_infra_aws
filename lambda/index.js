exports.handler = async (event) => {
  const body = typeof event.body === 'string' && event.body.length > 0
    ? event.body
    : '{}';

  return {
    statusCode: 200,
    headers: {
      'content-type': 'application/json'
    },
    body: JSON.stringify({
      message: 'POST recebido pela Lambda Node.js 20',
      method: event.requestContext?.http?.method ?? 'POST',
      path: event.rawPath ?? '/',
      receivedBody: body
    })
  };
};
