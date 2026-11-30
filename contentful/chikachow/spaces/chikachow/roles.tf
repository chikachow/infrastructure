resource "contentful_role" "author" {
  description = "Allows editing of content"
  name        = "Author"
  permissions = {
    AiSkills        = []
    ContentDelivery = []
    ContentModel = [
      "read",
    ]
    DesignLibraries            = []
    DesignLibraryInstallations = []
    EnvironmentAliases         = []
    Environments               = []
    Settings                   = []
    Tags                       = []
  }
  policies = [
    {
      actions = [
        "create",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Entry",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "read",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Entry",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "update",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Entry",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "create",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Asset",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "read",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Asset",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "update",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Asset",
            ]
          },
        ]
      })
      effect = "allow"
    },
  ]
  space_id = local.space_id
}

resource "contentful_role" "editor" {
  description = "Allows editing, publishing and archiving of content"
  name        = "Editor"
  permissions = {
    AiSkills        = []
    ContentDelivery = []
    ContentModel = [
      "read",
    ]
    DesignLibraries            = []
    DesignLibraryInstallations = []
    EnvironmentAliases         = []
    Environments               = []
    Settings                   = []
    Tags                       = []
  }
  policies = [
    {
      actions = [
        "all",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Entry",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "all",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Asset",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "all",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "DestinationExperienceNode",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "all",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "DestinationFolderNode",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "all",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "DestinationRedirectNode",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "read",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Destination",
            ]
          },
        ]
      })
      effect = "allow"
    },
  ]
  space_id = local.space_id
}

resource "contentful_role" "translator" {
  description = "Allows editing of localized fields in the specified language"
  name        = "Translator"
  permissions = {
    AiSkills        = []
    ContentDelivery = []
    ContentModel = [
      "read",
    ]
    DesignLibraries            = []
    DesignLibraryInstallations = []
    EnvironmentAliases         = []
    Environments               = []
    Settings                   = []
    Tags                       = []
  }
  policies = [
    {
      actions = [
        "read",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Entry",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "read",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Asset",
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "update",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Entry",
            ]
          },
          {
            paths = [
              { doc = "fields.%.%" },
            ]
          },
        ]
      })
      effect = "allow"
    },
    {
      actions = [
        "update",
      ]
      constraint = jsonencode({
        and = [
          {
            equals = [
              { doc = "sys.type" },
              "Asset",
            ]
          },
          {
            paths = [
              { doc = "fields.%.%" },
            ]
          },
        ]
      })
      effect = "allow"
    },
  ]
  space_id = local.space_id
}
