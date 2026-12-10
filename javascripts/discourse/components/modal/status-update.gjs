import { Input } from "@ember/component";
import { action } from "@ember/object";
import { trustHTML } from "@ember/template";
import { themePrefix } from "virtual:theme";
import UserStatusModal from "discourse/components/modal/user-status";
import UserStatusPicker from "discourse/components/user-status-picker";
import formatUsername from "discourse/helpers/format-username";
import DButton from "discourse/ui-kit/d-button";
import DModal from "discourse/ui-kit/d-modal";
import DModalCancel from "discourse/ui-kit/d-modal-cancel";
import DTimeShortcutPicker from "discourse/ui-kit/d-time-shortcut-picker";
import dBoundAvatar from "discourse/ui-kit/helpers/d-bound-avatar";
import dConcatClass from "discourse/ui-kit/helpers/d-concat-class";
import dFormatDate from "discourse/ui-kit/helpers/d-format-date";
import { i18n } from "discourse-i18n";
import StatusSuggestions from "../status-suggestions.gjs";

export default class StatusUpdateModal extends UserStatusModal {
  get hasStatusPreview() {
    return typeof this.onEmojiSelected === "function";
  }

  @action
  selectSuggestion({ emoji, description }) {
    this.status.emoji = emoji;
    this.status.description = description;
    this.onEmojiSelected?.(emoji);
  }

  <template>
    <DModal
      class={{dConcatClass
        "wiblio-status-update"
        (if this.hasStatusPreview "modal-user-status" "user-status")
        (if this.isDefaultEmoji "--default-emoji")
      }}
      @closeModal={{@closeModal}}
      @title={{i18n "user_status.set_custom_status"}}
    >
      <:body>
        {{! The core modal renders this preview inline. }}
        {{#if this.hasStatusPreview}}
          <div
            aria-hidden="true"
            class="user-card --preview"
            style={{this.cardBackgroundStyle}}
          >
            <div class="card-content">
              <div class="card-row first-row">
                <div class="user-card-avatar-wrapper">
                  <div class="user-card-avatar">
                    <span class="card-huge-avatar">
                      {{dBoundAvatar this.user "huge"}}
                    </span>
                  </div>

                  {{#if this.status.description}}
                    <div class="user-status">
                      {{trustHTML this.statusEmoji}}
                      <span class="user-status__description">
                        {{this.status.description}}
                      </span>
                      {{dFormatDate this.statusEndsAt format="tiny"}}
                    </div>
                  {{else}}
                    <div class="user-status --empty">
                      {{trustHTML this.statusEmoji}}
                      <span class="user-status__description">
                        {{i18n "user_status.what_are_you_doing"}}
                      </span>
                    </div>
                  {{/if}}
                </div>
                <div class="names">
                  <div class="names__primary">
                    <span class="name-username-wrapper">
                      {{if
                        this.nameFirst
                        this.user.name
                        (formatUsername this.user.username)
                      }}
                    </span>
                  </div>
                  {{#if this.nameFirst}}
                    <div class="names__secondary username">
                      {{this.user.username}}
                    </div>
                  {{else if this.user.name}}
                    <div class="names__secondary full-name">
                      {{this.user.name}}
                    </div>
                  {{/if}}
                </div>
              </div>
            </div>
          </div>
        {{/if}}

        <div class="control-group">
          <UserStatusPicker
            @onEmojiSelected={{this.onEmojiSelected}}
            @status={{this.status}}
          />
        </div>

        <StatusSuggestions
          @onSelect={{this.selectSuggestion}}
          @status={{this.status}}
        />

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
