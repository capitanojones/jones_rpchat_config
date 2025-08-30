RPCHAT_OVERRIDE = {
    local_radius = 600,

    device_weapon_class = "weapon_rpchat_device",
    device_world_model  = "models/swcw_items/sw_datapad.mdl",
    device_view_model   = "models/weapons/c_arms.mdl",

    requirements = {
        require_device_for_vfunk_send = true,
        require_device_for_decrypt    = true,
    },

    brackets = { left = "[", right = "]" },
    prefixes = {
        OOC="OOC", LOOC="LOOC", Akt="Action", MAkt="MedAction", Roll="Roll",
        Funk="Funk", LFunk="Long-Range Radio", VFunk="Encrypted Radio", IT="***",
    },

    prefix_colors = {
        OOC=Color(52,152,219), LOOC=Color(41,128,185), Akt=Color(230,126,34),
        MAkt=Color(39,174,96), Roll=Color(26,188,156),
        Funk=Color(241,196,15), LFunk=Color(243,156,18), VFunk=Color(155,89,182),
    },
    body_colors = { ME=Color(155,89,182), IT=Color(241,196,15), Sys=Color(231,76,60) },

    ui = {
        ooc_looc_sep = " \226\134\146 ",
        enable_timestamps = false,
        timestamp_format = "%H:%M",
        timestamp_separator = " | ",
        timestamp_color = Color(160,160,160),
    },
    accent_colors = { radio_to = Color(255,215,0) },

    it_global_default = false,
    it_global_alias   = "git",
    it_local_alias    = "lit",

    aliases = {
        ooc={"ooc","globalooc"}, looc={"looc","localooc"}, akt={"akt","act"}, makt={"makt","medact"},
        me={"me"}, groll={"groll","groll100"}, roll={"roll","r"},
        funk={"funk","radio","fnk"}, lfunk={"lfunk","lradio","lfnk"}, vfunk={"vfunk","vradio","encrypted","vfnk"},
        decrypt={"entschlüsseln","entschluesseln","decrypt"},
    },

    locale = {
        to_word = "to",
        messages = {
            usage_ooc="Usage: // <message> or /ooc <message>",
            usage_looc="Usage: /looc <message>",
            usage_akt="Usage: /akt <action>",
            usage_makt="Usage: /makt <medical action>",
            usage_me="Usage: /me <what you do>",
            usage_it="Usage: /it <what happens>",
            usage_radio_fmt="Usage: /%s %s <player*|\"Name With Spaces\"> <message>",

            -- Adjustable En-/Decoder texts (EN)
            need_device_send="You need the En-/Decoder to send encrypted radio.",
            need_device_read="You need the En-/Decoder to decrypt encrypted radio.",

            usage_decrypt="Usage: /entschluesseln <player*|\"Name\">",
            no_recipient_fmt="No recipient matched pattern \"%s\".",
            decrypt_success_prefix="You can now read encrypted radio messages from: %s.",
            roll_format="%s rolled a %d (1-100).",
        }
    },
}
