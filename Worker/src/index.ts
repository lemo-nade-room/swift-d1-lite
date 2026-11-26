export default {
  async fetch(request, env): Promise<Response> {
    if (new URL(request.url).pathname !== "/") {
      return new Response("Not found", { status: 404 });
    }
    if (request.method !== "GET") {
      return new Response("Method not allowed", { headers: { Allow: "GET" }, status: 405 });
    }

    const result = await env.DB.prepare("SELECT 'ok' AS status").first();
    env.DB.batch
    return Response.json(result);
  },
} satisfies ExportedHandler<Env>;
