import {
  to = contentful_environment.master
  id = "${local.space_id}/master"
}

import {
  to = contentful_environment.test
  id = "${local.space_id}/test"
}

import {
  to = contentful_preview_environment.demo
  id = "${local.space_id}/033PePcUPIajfKBCTyDJHG"
}

import {
  to = contentful_role.author
  id = "${local.space_id}/2EZrF9oDqi4AnsLNy21n6z"
}

import {
  to = contentful_role.editor
  id = "${local.space_id}/2EZVouX6GWOHttwcndp8WT"
}

import {
  to = contentful_role.translator
  id = "${local.space_id}/2F0lBYlyRNARIkhzQR9TJ1"
}

import {
  to = contentful_space_enablements.chikachow
  id = local.space_id
}

import {
  to = contentful_webhook.test
  id = "${local.space_id}/6umfVRwmSpcSRdc1jSW6qQ"
}
