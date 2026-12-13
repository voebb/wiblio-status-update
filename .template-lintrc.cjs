const discourse = require("@discourse/lint-configs/template-lint");

module.exports = {
  ...discourse,
  overrides: [
    ...discourse.overrides,
    {
      files: ["javascripts/discourse/components/modal/status-update.gjs"],
      // DTimeShortcutPicker expects the core argument @_itsatrap.
      rules: { "no-capital-arguments": false },
    },
  ],
};
