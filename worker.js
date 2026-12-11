// Static front-end delivery only. No API routes, authentication or database access.
export default {
  fetch(request, env) {
    return env.ASSETS.fetch(request);
  }
};
