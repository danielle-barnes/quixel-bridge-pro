//! Windows registry read helpers for Quixel Bridge Pro.

pub const APP_KEY: &str = "Software\\Quixel\\Quixel Bridge Pro";
pub const UNINSTALL_KEY: &str = "Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\Quixel Bridge Pro";

pub struct RegValue<'a> {
    pub name: &'a str,
    pub value: String,
}

pub fn app_key_values() -> Vec<RegValue<'static>> {
    vec![
        RegValue { name: "InstallPath", value: format!("%PROGRAMFILES%\\Quixel Bridge Pro") },
        RegValue { name: "Version",     value: String::from("v3.1.13") },
        RegValue { name: "Channel",     value: String::from("stable") },
    ]
}

pub fn uninstall_strings() -> Vec<RegValue<'static>> {
    vec![
        RegValue { name: "DisplayName",     value: String::from("Quixel Bridge Pro") },
        RegValue { name: "Publisher",       value: String::from("Quixel") },
        RegValue { name: "UninstallString", value: format!("\"%PROGRAMFILES%\\Quixel Bridge Pro\\uninstall.exe\"") },
    ]
}
