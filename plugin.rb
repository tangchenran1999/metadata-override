# frozen_string_literal: true

# name: metadata-override
# about: Allow admin/system to upload very large local files
# version: 0.1.0
# authors: tangchenran
# required_version: 2.7.0

after_initialize do
  require_relative "lib/metadata_override/upload_security_patch"

  UploadSecurity.singleton_class.prepend(
    ::MetadataOverride::UploadSecurityPatch
  )

  Rails.logger.warn(
    "[metadata-override] UploadSecurity patched (admin/system bypass enabled)"
  )
end
