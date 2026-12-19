const approvedModels = {
  "github-copilot": new Set([
    "claude-haiku-5.5",
    "claude-opus-5.5",
    "gpt-6.3-astra",
    "gpt-6-luna",
    "gpt-6.2-sol",
    "gpt-6.1-terra",
    "gemini-4-neon"
  ]),
  openrouter: new Set([
    "meta/muse-ember",
  ])
}

export default {
  id: "local.github-copilot-models",
  async setup(ctx) {
    await ctx.model.transform((editor) => {
      for (const [providerID, approved] of Object.entries(approvedModels)) {
        for (const model of editor.list(providerID)) {
          if (!approved.has(model.id)) {
            editor.remove(model.providerID, model.id)
          }
        }
      }
    })
  },
}
