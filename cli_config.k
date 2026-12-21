namespace cli_config;

import std;
import .internal.cli_config_core;

// source: 0=none, 1=default, 2=file, 3=cli, 4=env (wait: 1=default, 2=file, 3=cli? Let's keep clean: 1=default, 2=file, 3=env, 4=cli)
struct OptionOrigin {
    ok:        bool = false,
    rc:        i64  = 0,
    source:    i64  = 0,
    overrides: i64  = 0,
}

inline fn config_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "required_option_missing"; }
    return "unknown_error";
}

inline fn locate_option(has_default: bool, has_file: bool, has_env: bool, has_cli: bool, required: bool) -> OptionOrigin {
    let cnt = cli_config_core::count_layers(has_default, has_file, has_env, has_cli);
    if cnt == 0 {
        if required {
            return OptionOrigin { ok: false, rc: 1, source: 0, overrides: 0 };
        }
        return OptionOrigin { ok: true, rc: 0, source: 0, overrides: 0 };
    }
    if has_cli { return OptionOrigin { ok: true, rc: 0, source: 3, overrides: cnt - 1 }; }
    if has_env { return OptionOrigin { ok: true, rc: 0, source: 2, overrides: cnt - 1 }; }
    if has_file { return OptionOrigin { ok: true, rc: 0, source: 1, overrides: cnt - 1 }; }
    return OptionOrigin { ok: true, rc: 0, source: 4, overrides: 0 };
}
