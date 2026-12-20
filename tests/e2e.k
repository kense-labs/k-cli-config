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
    print("E2E OK");
}
