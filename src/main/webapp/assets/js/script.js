document.addEventListener("DOMContentLoaded", function () {

    const buttons = document.querySelectorAll(
        "[data-password-toggle]"
    );

    buttons.forEach(function (button) {

        button.addEventListener("click", function () {

            const inputId =
                button.getAttribute("aria-controls");

            const passwordInput =
                document.getElementById(inputId);

            if (passwordInput.type === "password") {

                passwordInput.type = "text";

                button.textContent = "Hide";

                button.setAttribute("aria-pressed", "true");

            } else {

                passwordInput.type = "password";

                button.textContent = "Show";

                button.setAttribute("aria-pressed", "false");
            }

        });

    });

});