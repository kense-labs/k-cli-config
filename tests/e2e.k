import std;
import cli_config from "..";

fn main() {
    let r1 = cli_config::locate_option(true, true, true, true, true);
    assert(r1.ok && r1.source == 3 && r1.overrides == 3);

    let r2 = cli_config::locate_option(true, true, false, false, true);
    assert(r2.ok && r2.source == 1 && r2.overrides == 1);

    let e = cli_config::locate_option(false, false, false, false, true);
    assert(!e.ok && e.rc == 1);
    assert(cli_config::config_diagnostic(e.rc) == "required_option_missing");
    assert(cli_config::config_diagnostic(99) == "unknown_error");
    let r0 = cli_config::locate_option(false, false, false, false, false);
    assert(r0.ok && r0.source == 0);
    let rd = cli_config::locate_option(true, false, false, false, false);
    assert(rd.ok && rd.source == 4 && rd.overrides == 0);
    print("E2E OK");
}
