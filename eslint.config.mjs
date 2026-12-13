import DiscourseRecommendedTheme from "@discourse/lint-configs/eslint-theme";

export default [
  ...DiscourseRecommendedTheme,
  {
    files: ["javascripts/discourse/components/modal/status-update.gjs"],
    // DTimeShortcutPicker expects the core argument @_itsatrap.
    rules: { "ember/template-no-capital-arguments": "off" },
  },
];
