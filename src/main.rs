use keyring::Entry;
use zeroize::Zeroize;

fn main() {
    let entry = Entry::new("service", "test").unwrap();
    let pass_result = entry.get_password();
    let mut password = pass_result.unwrap();
    password.zeroize();
    // wait for user input while password is still in memory
    let _ = std::io::stdin().read_line(&mut String::new());
}
