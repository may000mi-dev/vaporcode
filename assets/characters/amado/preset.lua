-- Preset reproducible usado por el baker.
return {
  ["animation"] = "walk",
  ["animations"] = {
    ["attack"] = {
      ["fps"] = 12,
      ["loop"] = false,
      ["source"] = "shoot"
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
      "arms/bracers/male/hurt.png",
      "arms/bracers/male/shoot.png",
      "arms/bracers/male/walk.png",
      "arms/hands/gloves/male/hurt.png",
      "arms/hands/gloves/male/shoot.png",
      "arms/hands/gloves/male/walk.png",
      "body/bodies/male/hurt.png",
      "body/bodies/male/shoot.png",
      "body/bodies/male/walk.png",
      "facial/monocle/left/adult/hurt/gold.png",
      "facial/monocle/left/adult/shoot/gold.png",
      "facial/monocle/left/adult/walk/gold.png",
      "facial/monocle/left/frame/adult/hurt/gold.png",
      "facial/monocle/left/frame/adult/shoot/gold.png",
      "facial/monocle/left/frame/adult/walk/gold.png",
      "feet/boots/revised/male/hurt.png",
      "feet/boots/revised/male/shoot.png",
      "feet/boots/revised/male/walk.png",
      "hair/parted/adult/hurt.png",
      "hair/parted/adult/shoot.png",
      "hair/parted/adult/walk.png",
      "head/faces/male/neutral/shoot.png",
      "head/faces/male/neutral/walk.png",
      "head/heads/human/male/hurt.png",
      "head/heads/human/male/shoot.png",
      "head/heads/human/male/walk.png",
      "legs/formal/male/hurt.png",
      "legs/formal/male/shoot.png",
      "legs/formal/male/walk.png",
      "neck/charm/box/male/hurt/gold.png",
      "neck/charm/box/male/shoot/gold.png",
      "neck/charm/box/male/walk/gold.png",
      "neck/cravat/male/hurt.png",
      "neck/cravat/male/shoot.png",
      "neck/cravat/male/walk.png",
      "torso/clothes/longsleeve/formal/male/hurt/white.png",
      "torso/clothes/longsleeve/formal/male/shoot/white.png",
      "torso/clothes/longsleeve/formal/male/walk/white.png",
      "torso/jacket/frock/male/hurt/navy.png",
      "torso/jacket/frock/male/shoot/navy.png",
      "torso/jacket/frock/male/walk/navy.png",
      "torso/jacket/trim/frock_buttons/hurt/gold.png",
      "torso/jacket/trim/frock_buttons/shoot/gold.png",
      "torso/jacket/trim/frock_buttons/walk/gold.png",
      "torso/jacket/trim/frock_collar/hurt/gold.png",
      "torso/jacket/trim/frock_collar/shoot/gold.png",
      "torso/jacket/trim/frock_collar/walk/gold.png",
      "torso/jacket/trim/frock_lapel/hurt/gold.png",
      "torso/jacket/trim/frock_lapel/shoot/gold.png",
      "torso/jacket/trim/frock_lapel/walk/gold.png"
    }
  },
  ["body_type"] = "male",
  ["direction"] = "S",
  ["frame"] = 1,
  ["generator"] = "love_lpc",
  ["id"] = "amado",
  ["name"] = "Amado",
  ["role"] = "El Músico y Programador",
  ["selections"] = {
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
      ["item"] = "neck_charm_box",
      ["variant"] = "gold"
    },
    ["clothes"] = {
      ["colors"] = {},
      ["item"] = "torso_clothes_longsleeve_formal",
      ["variant"] = "white"
    },
    ["expression"] = {
      ["colors"] = {
        {
          ["key"] = "light",
          ["material"] = "body",
          ["version"] = "ulpc"
        },
        {
          ["key"] = "blue",
          ["material"] = "eye",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "face_neutral",
      ["variant"] = "neutral"
    },
    ["facial_left"] = {
      ["colors"] = {},
      ["item"] = "facial_monocle_left",
      ["variant"] = "gold"
    },
    ["facial_left_trim"] = {
      ["colors"] = {},
      ["item"] = "facial_monocle_left_frame",
      ["variant"] = "gold"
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
          ["key"] = "dark_brown",
          ["material"] = "hair",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "hair_parted",
      ["variant"] = "parted"
    },
    ["head"] = {
      ["colors"] = {
        {
          ["key"] = "light",
          ["material"] = "body",
          ["version"] = "ulpc"
        },
        {
          ["key"] = "blue",
          ["material"] = "eye",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "heads_human_male",
      ["variant"] = "male"
    },
    ["jacket"] = {
      ["colors"] = {},
      ["item"] = "torso_jacket_frock",
      ["variant"] = "navy"
    },
    ["jacket_buttons"] = {
      ["colors"] = {},
      ["item"] = "torso_jacket_frock_buttons",
      ["variant"] = "gold"
    },
    ["jacket_collar"] = {
      ["colors"] = {},
      ["item"] = "torso_jacket_frock_collar",
      ["variant"] = "gold"
    },
    ["jacket_lapel"] = {
      ["colors"] = {},
      ["item"] = "torso_jacket_frock_lapel",
      ["variant"] = "gold"
    },
    ["legs"] = {
      ["colors"] = {
        {
          ["key"] = "black",
          ["material"] = "cloth",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "legs_formal",
      ["variant"] = "formal"
    },
    ["neck"] = {
      ["colors"] = {
        {
          ["key"] = "white",
          ["material"] = "cloth",
          ["version"] = "ulpc"
        }
      },
      ["item"] = "neck_cravat",
      ["variant"] = "cravat"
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
    }
  },
  ["version"] = 2
}
