-- lvim-git.pack: what this plugin takes from other plugins. lvim-pack installs `requires` and loads them first; `optional` is used
-- when it happens to be there and is never installed for this plugin's sake.
---@module "lvim-git.pack"

return {
    requires = {
        "lvim-tech/lvim-keyring",
        "lvim-tech/lvim-ui",
        "lvim-tech/lvim-utils",
    },
    optional = {},
}
