# frozen_string_literal: true

module MetadataOverride
  module UploadSecurityPatch
    def secure_file_size!(file_size)
      user = @user || Discourse.system_user

      if user&.admin? || user&.system?
        Rails.logger.info(
          "[metadata-override] bypass UploadSecurity for user=#{user.id}, size=#{file_size}"
        )
        return
      end

      super
    end
  end
end
