resource "contentful_role" "author" {
  space_id = local.space_id

  name        = "Author"
  description = "Allows editing of content"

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
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
  ]
}

resource "contentful_role" "editor" {
  space_id = local.space_id

  name        = "Editor"
  description = "Allows editing, publishing and archiving of content"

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
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
  ]
}

resource "contentful_role" "translator" {
  space_id = local.space_id

  name        = "Translator"
  description = "Allows editing of localized fields in the specified language"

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
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
    {
      effect = "allow"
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
    },
  ]
}
