function checkStrength(inputId, msgId) {
    const pwd = document.getElementById(inputId);
    const msg = document.getElementById(msgId);

    if (!pwd || !msg) return;

    pwd.addEventListener('input', () => {
        const val = pwd.value;
        let strength = "Weak";
        msg.style.color = "red";

        if (
            val.length >= 8 &&
            /[A-Z]/.test(val) &&
            /[0-9]/.test(val) &&
            /[^A-Za-z0-9]/.test(val)
        ) {
            strength = "Strong";
            msg.style.color = "green";
        } else if (val.length >= 6) {
            strength = "Medium";
            msg.style.color = "orange";
        }

        msg.textContent = "Strength: " + strength;
    });
}

function togglePassword(toggleId, inputId) {
    const toggle = document.getElementById(toggleId);
    const input = document.getElementById(inputId);

    if (!toggle || !input) return;

    toggle.addEventListener('click', () => {
        if (input.type === "password") {
            input.type = "text";
            toggle.classList.replace("fa-eye", "fa-eye-slash");
        } else {
            input.type = "password";
            toggle.classList.replace("fa-eye-slash", "fa-eye");
        }
    });
}
