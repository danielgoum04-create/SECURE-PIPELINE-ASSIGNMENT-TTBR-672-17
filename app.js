// Intentionally insecure example for Semgrep testing.
// This fictional password is for coursework demonstration only.

const password = "DemoPassword123!";

function authenticate(input) {
    return input === password;
}

module.exports = {
    authenticate
};
