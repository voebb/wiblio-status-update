import Component from "@glimmer/component";
import { action } from "@ember/object";
import StatusHistorySetting from "../../components/status-history-setting.gjs";
import StatusPresetEditor from "../../components/status-preset-editor.gjs";
import { statusSettingEditors } from "../../lib/status-setting-editors.js";

export default class WiblioStatusSettings extends Component {
  static shouldRender({ setting }) {
    return statusSettingEditors.has(setting);
  }

  get editor() {
    return statusSettingEditors.get(this.args.outletArgs.setting);
  }

  get value() {
    return this.editor.buffered.get("value");
  }

  @action
  changeValue(value) {
    this.editor.buffered.set("value", value);
  }

  <template>
    {{#if this.editor.isWiblioStatusPresets}}
      <StatusPresetEditor
        @changeValueCallback={{this.changeValue}}
        @disabled={{this.editor.isDisabled}}
        @value={{this.value}}
      />
    {{else if this.editor.isWiblioStatusHistory}}
      <StatusHistorySetting
        @changeValueCallback={{this.changeValue}}
        @disabled={{this.editor.isDisabled}}
        @value={{this.value}}
      />
    {{/if}}
  </template>
}
