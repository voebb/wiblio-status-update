import { settings, themePrefix } from "virtual:theme";
import { withPluginApi } from "discourse/lib/plugin-api";
import { registerSettingFieldType } from "discourse/lib/setting-field-registry";
import { getObjectForTheme } from "discourse/lib/theme-settings-store";
import { i18n } from "discourse-i18n";
import StatusHistorySetting from "../components/status-history-setting.gjs";
import StatusPresetEditor from "../components/status-preset-editor.gjs";
import { statusSettingEditors } from "../lib/status-setting-editors.js";

const FIELD_SUBTYPE = "wiblio-status-setting";

// The editor has its own form and is rendered outside the settings row's form.
const Placeholder = <template>
  <span class="wiblio-status-setting-placeholder" hidden></span>
</template>;

export default {
  name: "wiblio-status-preset-editor",
  before: "inject-discourse-objects",

  initialize() {
    registerSettingFieldType(FIELD_SUBTYPE, {
      type: "custom",
      renderer: Placeholder,
    });

    withPluginApi((api) => {
      api.modifyClass(
        "component:theme-setting-editor",
        (Superclass) =>
          class extends Superclass {
            get isWiblioStatusSetting() {
              return (
                getObjectForTheme(Number(this.args.model?.id)) === settings
              );
            }

            get isWiblioStatusPresets() {
              return (
                this.setting.setting === "status_presets" &&
                this.isWiblioStatusSetting
              );
            }

            get isWiblioStatusHistory() {
              return (
                this.setting.setting === "show_frequent_statuses" &&
                this.isWiblioStatusSetting
              );
            }

            get typeClass() {
              return this.isWiblioStatusPresets
                ? "wiblio-status-presets"
                : super.typeClass;
            }

            get displayDescription() {
              return this.isWiblioStatusHistory || super.displayDescription;
            }

            get definition() {
              const definition = super.definition;
              if (
                "resolvedComponent" in Superclass.prototype ||
                !(this.isWiblioStatusPresets || this.isWiblioStatusHistory)
              ) {
                return definition;
              }

              statusSettingEditors.set(this.setting, this);
              return { ...definition, subtype: FIELD_SUBTYPE };
            }

            get settingName() {
              return this.isWiblioStatusPresets
                ? i18n(themePrefix("wiblio_status_update.editor.title"))
                : super.settingName;
            }

            get settingEditButton() {
              return this.isWiblioStatusPresets
                ? null
                : super.settingEditButton;
            }

            get resolvedComponent() {
              if (this.isWiblioStatusHistory) {
                return StatusHistorySetting;
              }

              return this.isWiblioStatusPresets
                ? StatusPresetEditor
                : super.resolvedComponent;
            }

            toWire(value) {
              if (this.isWiblioStatusPresets) {
                return value;
              }

              return super.toWire(value);
            }
          },
        { ignoreMissing: true }
      );
    });
  },
};
