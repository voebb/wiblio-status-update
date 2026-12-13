import { Input } from "@ember/component";
import { action } from "@ember/object";
import { themePrefix } from "virtual:theme";
import UserStatusModal from "discourse/components/modal/user-status";
import DButton from "discourse/ui-kit/d-button";
import DModal from "discourse/ui-kit/d-modal";
import DModalCancel from "discourse/ui-kit/d-modal-cancel";
import DTimeShortcutPicker from "discourse/ui-kit/d-time-shortcut-picker";
import { i18n } from "discourse-i18n";
import StatusPresetInput from "../status-preset-input.gjs";
import StatusSuggestions from "../status-suggestions.gjs";

export default class StatusUpdateModal extends UserStatusModal {
  @action
  updateStatus({ emoji, description }) {
    this.status.emoji = emoji;
    this.status.description = description;
  }

  <template>
    <DModal
      class="user-status wiblio-status-update"
      @closeModal={{@closeModal}}
      @title={{i18n "user_status.set_custom_status"}}
    >
      <:body>
        <StatusSuggestions @status={{this.status}} />

        <div class="control-group">
          <h2 class="wiblio-status-update__custom-heading">
            {{i18n (themePrefix "wiblio_status_update.custom")}}
          </h2>
          <StatusPresetInput
            @autofocus={{true}}
            @context="user-status"
            @inputClass="user-status-description"
            @onChange={{this.updateStatus}}
            @placeholder={{i18n "user_status.what_are_you_doing"}}
            @status={{this.status}}
          />
        </div>

        {{#unless @model.hidePauseNotifications}}
          <div class="control-group pause-notifications">
            <label class="checkbox-label">
              <Input @checked={{@model.pauseNotifications}} @type="checkbox" />
              {{i18n "user_status.pause_notifications"}}
            </label>
          </div>
        {{/unless}}

        <div class="control-group control-group-remove-status">
          <label class="control-label">
            {{i18n "user_status.remove_status"}}
          </label>

          <DTimeShortcutPicker
            @_itsatrap={{this._itsatrap}}
            @customLabels={{this.customTimeShortcutLabels}}
            @hiddenOptions={{this.hiddenTimeShortcutOptions}}
            @onTimeSelected={{this.onTimeSelected}}
            @prefilledDatetime={{this.prefilledDateTime}}
            @timeShortcuts={{this.timeShortcuts}}
          />
        </div>
      </:body>

      <:footer>
        <DButton
          class="btn-primary"
          @action={{this.saveAndClose}}
          @disabled={{this.saveDisabled}}
          @label="user_status.save"
        />
        <DModalCancel @close={{@closeModal}} />

        {{#if this.showDeleteButton}}
          <DButton
            class="delete-status btn-danger"
            @action={{this.delete}}
            @icon="trash-can"
            @title={{themePrefix "wiblio_status_update.delete_status"}}
          />
        {{/if}}
      </:footer>
    </DModal>
  </template>
}
