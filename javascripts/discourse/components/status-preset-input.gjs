import Component from "@glimmer/component";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import { themePrefix } from "virtual:theme";
import EmojiPicker from "discourse/components/emoji-picker";
import dConcatClass from "discourse/ui-kit/helpers/d-concat-class";
import dAutoFocus from "discourse/ui-kit/modifiers/d-auto-focus";
import { i18n } from "discourse-i18n";

export default class StatusPresetInput extends Component {
  @action
  selectEmoji(emoji) {
    this.args.onChange({ ...this.args.status, emoji });
  }

  @action
  updateDescription(event) {
    this.args.onChange({
      emoji: this.args.status.emoji || "speech_balloon",
      description: event.target.value,
    });
  }

  <template>
    <div class="wiblio-status-preset-input" ...attributes>
      <EmojiPicker
        @btnClass="btn-emoji btn-transparent"
        @context={{if @context @context "wiblio-status-presets"}}
        @didSelectEmoji={{this.selectEmoji}}
        @disabled={{@disabled}}
        @emoji={{@status.emoji}}
        @inline={{true}}
        @modalForMobile={{false}}
      />
      <input
        aria-describedby={{@describedBy}}
        aria-invalid={{if @error "true"}}
        aria-label={{i18n
          (themePrefix "wiblio_status_update.editor.status_text")
        }}
        autocomplete="off"
        class={{dConcatClass
          "wiblio-status-preset-input__description"
          @inputClass
        }}
        disabled={{@disabled}}
        id={{@id}}
        maxlength="100"
        placeholder={{if
          @placeholder
          @placeholder
          (i18n (themePrefix "wiblio_status_update.editor.status_text"))
        }}
        type="text"
        value={{@status.description}}
        {{on "input" this.updateDescription}}
        {{(if @autofocus dAutoFocus)}}
      />
    </div>
  </template>
}
