resource "yandex_lockbox_secret" "db_secret" {
  name = var.lockbox_secret_name
}

resource "yandex_lockbox_secret_version_hashed" "db_secret_version" {
  secret_id = yandex_lockbox_secret.db_secret.id
  key_1     = local.lockbox_data_secrets.data_1.key_1
  text_value_1 = local.lockbox_data_secrets.data_1.text_value_1
}

data "yandex_lockbox_secret_version_entry" "db_password" {
  secret_id = yandex_lockbox_secret.db_secret.id
  version_id = yandex_lockbox_secret_version_hashed.db_secret_version.id
  key       = local.lockbox_data_secrets.data_1.key_1
}
