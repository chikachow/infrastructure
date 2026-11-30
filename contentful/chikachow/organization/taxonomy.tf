resource "contentful_taxonomy_concept" "living_room_furniture" {
  alt_labels = {
    en-US = []
  }
  broader_concept_ids = []
  concept_id          = "livingRoomFurniture"
  definition = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  hidden_labels = {
    en-US = []
  }
  history_note = {
    en-US = ""
  }
  notations = []
  note = {
    en-US = ""
  }
  organization_id = local.organization_id
  pref_label = {
    en-US = "Living room furniture"
  }
  related_concept_ids = []
  scope_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept" "round_tables" {
  alt_labels = {
    en-US = []
  }
  broader_concept_ids = [contentful_taxonomy_concept.tables.concept_id]
  concept_id          = "roundTables"
  definition = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  hidden_labels = {
    en-US = []
  }
  history_note = {
    en-US = ""
  }
  notations = []
  note = {
    en-US = ""
  }
  organization_id = local.organization_id
  pref_label = {
    en-US = "Round tables"
  }
  related_concept_ids = []
  scope_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept" "sofas" {
  alt_labels = {
    en-US = []
  }
  broader_concept_ids = [contentful_taxonomy_concept.living_room_furniture.concept_id]
  concept_id          = "sofas"
  definition = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  hidden_labels = {
    en-US = []
  }
  history_note = {
    en-US = ""
  }
  notations = []
  note = {
    en-US = ""
  }
  organization_id = local.organization_id
  pref_label = {
    en-US = "Sofas"
  }
  related_concept_ids = []
  scope_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept" "square_tables" {
  alt_labels = {
    en-US = []
  }
  broader_concept_ids = [contentful_taxonomy_concept.tables.concept_id]
  concept_id          = "squareTables"
  definition = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  hidden_labels = {
    en-US = []
  }
  history_note = {
    en-US = ""
  }
  notations = []
  note = {
    en-US = ""
  }
  organization_id = local.organization_id
  pref_label = {
    en-US = "Square tables"
  }
  related_concept_ids = []
  scope_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept" "tables" {
  alt_labels = {
    en-US = []
  }
  broader_concept_ids = [contentful_taxonomy_concept.living_room_furniture.concept_id]
  concept_id          = "tables"
  definition = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  hidden_labels = {
    en-US = []
  }
  history_note = {
    en-US = ""
  }
  notations = []
  note = {
    en-US = ""
  }
  organization_id = local.organization_id
  pref_label = {
    en-US = "Tables"
  }
  related_concept_ids = []
  scope_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept_scheme" "furniture" {
  concept_ids       = []
  concept_scheme_id = "furniture"
  definition = {
    en-US = ""
  }
  organization_id = local.organization_id
  pref_label = {
    en-US = "Furniture"
  }
  top_concept_ids = []
}
