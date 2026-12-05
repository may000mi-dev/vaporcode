-- Preset reproducible usado por el baker.
return {
  ["animation"] = "walk",
  ["animations"] = {
    ["attack"] = {
      ["fps"] = 10,
      ["loop"] = false,
      ["source"] = "spellcast"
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
      "arms/bracers/thin/spellcast.png",
      "arms/bracers/thin/walk.png",
      "arms/hands/gloves/thin/hurt.png",
      "arms/hands/gloves/thin/spellcast.png",
      "arms/hands/gloves/thin/walk.png",
      "body/bodies/teen/hurt.png",
      "body/bodies/teen/spellcast.png",
      "body/bodies/teen/walk.png",
      "feet/shoes/revised/thin/hurt.png",
      "feet/shoes/revised/thin/spellcast.png",
      "feet/shoes/revised/thin/walk.png",
      "hair/bunches/adult/bg/hurt.png",
      "hair/bunches/adult/bg/spellcast.png",
      "hair/bunches/adult/bg/walk.png",
      "hair/bunches/adult/fg/hurt.png",
      "hair/bunches/adult/fg/spellcast.png",
      "hair/bunches/adult/fg/walk.png",
      "head/faces/female/happy/spellcast.png",
      "head/faces/female/happy/walk.png",
      "head/heads/human/female_small/hurt.png",
      "head/heads/human/female_small/spellcast.png",
      "head/heads/human/female_small/walk.png",
      "legs/skirts/belle/thin/hurt.png",
      "legs/skirts/belle/thin/spellcast.png",
      "legs/skirts/belle/thin/walk.png",
      "neck/charm/star/female/hurt/gold.png",
      "neck/charm/star/female/spellcast/gold.png",
      "neck/charm/star/female/walk/gold.png",
      "torso/clothes/longsleeve/longsleeve/teen/hurt.png",
      "torso/clothes/longsleeve/longsleeve/teen/spellcast.png",
      "torso/clothes/longsleeve/longsleeve/teen/walk.png",
      "torso/waist/belt_leather/female/hurt/tan.png",
      "torso/waist/belt_leather/female/spellcast/tan.png",
      "torso/waist/belt_leather/female/walk/tan.png"
    }
  },
  ["body_type"] = "teen",
  ["direction"] = "S",
  ["frame"] = 1,
  ["generator"] = "love_lpc",
  ["id"] = "amileth",
  ["name"] = "Amileth",
  ["role"] = "La Pequeña Luz",
  ["selections"] = {
    ["belt"] = {
      ["colors"] = {},
      ["item"] = "belt_leather",
      ["variant"] = "tan"
    },
    ["body"] = {
      ["colors"] = {
        {
          ["key"] = "light",
          ["material"] = "body",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "body",
      ["variant"] = "body"
    },
    ["bracers"] = {
      ["colors"] = {
        {
          ["key"] = "gold",
          ["material"] = "metal",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "arms_bracers",
      ["variant"] = "bracers"
    },
    ["charm"] = {
      ["colors"] = {},
      ["item"] = "neck_charm_star",
      ["variant"] = "gold"
    },
    ["clothes"] = {
      ["colors"] = {
        {
          ["key"] = "yellow",
          ["material"] = "cloth",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "torso_clothes_longsleeve",
      ["variant"] = "longsleeve"
    },
    ["expression"] = {
      ["colors"] = {
        {
          ["key"] = "light",
          ["material"] = "body",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "face_happy",
      ["variant"] = "happy"
    },
    ["gloves"] = {
      ["colors"] = {
        {
          ["key"] = "gold",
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
          ["key"] = "chestnut",
          ["material"] = "hair",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "hair_bunches",
      ["variant"] = "bunches"
    },
    ["head"] = {
      ["colors"] = {
        {
          ["key"] = "light",
          ["material"] = "body",
          ["version"] = "ulpc"
        },
        {
          ["key"] = "yellow",
          ["material"] = "eye",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "heads_human_female_small",
      ["variant"] = "small"
    },
    ["legs"] = {
      ["colors"] = {
        {
          ["key"] = "yellow",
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
          ["key"] = "brown",
          ["material"] = "cloth",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "feet_shoes_revised",
      ["variant"] = "revised"
    }
  },
  ["version"] = 2
}
