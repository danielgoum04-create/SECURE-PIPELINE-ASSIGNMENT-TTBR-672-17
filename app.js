
// Intentionally insecure example for Semgrep testing.
// Do not use this pattern in a real application.

function processUserInput(userInput) {
    return eval(userInput);
}

module.exports = {
    processUserInput
};
