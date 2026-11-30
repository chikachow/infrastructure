resource "contentful_taxonomy_concept" "living_room_furniture" {
  organization_id = local.organization_id
  concept_id      = "livingRoomFurniture"

  pref_label = {
    en-US = "Living room furniture"
  }
  alt_labels = {
    en-US = []
  }
  hidden_labels = {
    en-US = []
  }
  notations = []

  broader_concept_ids = []
  related_concept_ids = []

  definition = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  scope_note = {
    en-US = ""
  }

  note = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  history_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept" "round_tables" {
  organization_id = local.organization_id
  concept_id      = "roundTables"

  pref_label = {
    en-US = "Round tables"
  }
  alt_labels = {
    en-US = []
  }
  hidden_labels = {
    en-US = []
  }
  notations = []

  broader_concept_ids = [
    contentful_taxonomy_concept.tables.concept_id,
  ]
  related_concept_ids = []

  definition = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  scope_note = {
    en-US = ""
  }

  note = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  history_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept" "sofas" {
  organization_id = local.organization_id
  concept_id      = "sofas"

  pref_label = {
    en-US = "Sofas"
  }
  alt_labels = {
    en-US = []
  }
  hidden_labels = {
    en-US = []
  }
  notations = []

  broader_concept_ids = [
    contentful_taxonomy_concept.living_room_furniture.concept_id,
  ]
  related_concept_ids = []

  definition = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  scope_note = {
    en-US = ""
  }

  note = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  history_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept" "square_tables" {
  organization_id = local.organization_id
  concept_id      = "squareTables"

  pref_label = {
    en-US = "Square tables"
  }
  alt_labels = {
    en-US = []
  }
  hidden_labels = {
    en-US = []
  }
  notations = []

  broader_concept_ids = [
    contentful_taxonomy_concept.tables.concept_id,
  ]
  related_concept_ids = []

  definition = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  scope_note = {
    en-US = ""
  }

  note = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  history_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept" "tables" {
  organization_id = local.organization_id
  concept_id      = "tables"

  pref_label = {
    en-US = "Tables"
  }
  alt_labels = {
    en-US = []
  }
  hidden_labels = {
    en-US = []
  }
  notations = []

  broader_concept_ids = [
    contentful_taxonomy_concept.living_room_furniture.concept_id,
  ]
  related_concept_ids = []

  definition = {
    en-US = ""
  }
  example = {
    en-US = ""
  }
  scope_note = {
    en-US = ""
  }

  note = {
    en-US = ""
  }
  editorial_note = {
    en-US = ""
  }
  history_note = {
    en-US = ""
  }
}

resource "contentful_taxonomy_concept_scheme" "furniture" {
  organization_id   = local.organization_id
  concept_scheme_id = "furniture"

  pref_label = {
    en-US = "Furniture"
  }
  definition = {
    en-US = ""
  }

  concept_ids     = []
  top_concept_ids = []
}
