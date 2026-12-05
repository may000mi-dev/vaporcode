-- Preset reproducible usado por el baker.
return {
  ["animation"] = "walk",
  ["animations"] = {
    ["attack"] = {
      ["fps"] = 12,
      ["loop"] = false,
      ["source"] = "slash"
    },
    ["hurt"] = {
      ["fps"] = 8,
      ["loop"] = false,
      ["source"] = "hurt"
    },
    ["idle"] = {
      ["column"] = 0,
      ["fps"] = 4,
      ["frames"] = 1,
      ["loop"] = true,
      ["source"] = "walk"
    },
    ["walk"] = {
      ["fps"] = 8,
      ["loop"] = true,
      ["source"] = "walk"
    }
  },
  ["audit"] = {
    ["catalog_version"] = 1,
    ["used_paths"] = {
      "arms/bracers/thin/hurt.png",
      "arms/bracers/thin/slash.png",
      "arms/bracers/thin/walk.png",
      "arms/hands/gloves/thin/hurt.png",
      "arms/hands/gloves/thin/slash.png",
      "arms/hands/gloves/thin/walk.png",
      "body/bodies/female/hurt.png",
      "body/bodies/female/slash.png",
      "body/bodies/female/walk.png",
      "feet/boots/revised/thin/hurt.png",
      "feet/boots/revised/thin/slash.png",
      "feet/boots/revised/thin/walk.png",
      "hair/long_tied/adult/bg/hurt.png",
      "hair/long_tied/adult/bg/slash.png",
      "hair/long_tied/adult/bg/walk.png",
      "hair/long_tied/adult/fg/hurt.png",
      "hair/long_tied/adult/fg/slash.png",
      "hair/long_tied/adult/fg/walk.png",
      "head/faces/female/neutral/slash.png",
      "head/faces/female/neutral/walk.png",
      "head/heads/human/female/hurt.png",
      "head/heads/human/female/slash.png",
      "head/heads/human/female/walk.png",
      "legs/skirts/belle/thin/hurt.png",
      "legs/skirts/belle/thin/slash.png",
      "legs/skirts/belle/thin/walk.png",
      "neck/amulet/dangle/female/hurt/silver_red.png",
      "neck/amulet/dangle/female/slash/silver_red.png",
      "neck/amulet/dangle/female/walk/silver_red.png",
      "torso/aprons/apron_half/female/hurt/leather.png",
      "torso/aprons/apron_half/female/slash/leather.png",
      "torso/aprons/apron_half/female/walk/leather.png",
      "torso/clothes/blouse/female/hurt/maroon.png",
      "torso/clothes/blouse/female/slash/maroon.png",
      "torso/clothes/blouse/female/walk/maroon.png",
      "torso/clothes/corset/female/hurt/black.png",
      "torso/clothes/corset/female/slash/black.png",
      "torso/clothes/corset/female/walk/black.png",
      "torso/waist/belt_leather/female/hurt/leather.png",
      "torso/waist/belt_leather/female/slash/leather.png",
      "torso/waist/belt_leather/female/walk/leather.png",
      "weapon/sword/dagger/behind/slash/dagger.png",
      "weapon/sword/dagger/behind/walk/dagger.png",
      "weapon/sword/dagger/hurt/dagger.png",
      "weapon/sword/dagger/slash/dagger.png",
      "weapon/sword/dagger/walk/dagger.png"
    }
  },
  ["body_type"] = "female",
  ["direction"] = "S",
  ["frame"] = 1,
  ["generator"] = "love_lpc",
  ["id"] = "mar",
  ["name"] = "Mar",
  ["role"] = "La Alquimista de Sabores",
  ["selections"] = {
    ["apron"] = {
      ["colors"] = {},
      ["item"] = "torso_aprons_apron_half",
      ["variant"] = "leather"
    },
    ["belt"] = {
      ["colors"] = {},
      ["item"] = "belt_leather",
      ["variant"] = "leather"
    },
    ["body"] = {
      ["colors"] = {
        {
          ["key"] = "peach",
          ["material"] = "body",
          ["version"] = "lpcr"
        }
      },
      ["item"] = "body",
      ["variant"] = "body"
    },
    ["bracers"] = {
      ["colors"] = {
        {
          ["key"] = "steel",
          ["material"] = "metal",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "arms_bracers",
      ["variant"] = "bracers"
    },
    ["charm"] = {
      ["colors"] = {},
      ["item"] = "neck_amulet_dangle",
      ["variant"] = "silver_red"
    },
    ["clothes"] = {
      ["colors"] = {},
      ["item"] = "torso_clothes_blouse",
      ["variant"] = "maroon"
    },
    ["corset"] = {
      ["colors"] = {},
      ["item"] = "torso_clothes_corset",
      ["variant"] = "black"
    },
    ["expression"] = {
      ["colors"] = {
        {
          ["key"] = "peach",
          ["material"] = "body",
          ["version"] = "lpcr"
        },
        {
          ["key"] = "green",
          ["material"] = "eye",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "face_neutral",
      ["variant"] = "neutral"
    },
    ["gloves"] = {
      ["colors"] = {
        {
          ["key"] = "steel",
          ["material"] = "metal",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "arms_gloves",
      ["variant"] = "gloves"
    },
    ["hair"] = {
      ["colors"] = {
        {
          ["key"] = "raven",
          ["material"] = "hair",
          ["version"] = "ulpc"
        },
        {
          ["key"] = "maroon",
          ["material"] = "cloth",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "hair_long_tied",
      ["variant"] = "tied"
    },
    ["head"] = {
      ["colors"] = {
        {
          ["key"] = "peach",
          ["material"] = "body",
          ["version"] = "lpcr"
        },
        {
          ["key"] = "green",
          ["material"] = "eye",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "heads_human_female",
      ["variant"] = "female"
    },
    ["legs"] = {
      ["colors"] = {
        {
          ["key"] = "purple",
          ["material"] = "cloth",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "legs_skirt_belle",
      ["variant"] = "belle"
    },
    ["shoes"] = {
      ["colors"] = {
        {
          ["key"] = "black",
          ["material"] = "cloth",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "feet_boots_revised",
      ["variant"] = "revised"
    },
    ["weapon"] = {
      ["colors"] = {},
      ["item"] = "weapon_sword_dagger",
      ["variant"] = "dagger"
    }
  },
  ["version"] = 2
}
