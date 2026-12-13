const emailDetails = document.querySelector(".email-details");

document.querySelector('a[href="#contact"]').addEventListener("click", () => {
  emailDetails.open = true;
});

emailDetails.addEventListener("toggle", () => {
  if (emailDetails.open) document.getElementById("contact").scrollIntoView({ block: "nearest" });
});

emailDetails.addEventListener("keydown", (event) => {
  if (event.key === "Escape" && emailDetails.open) {
    emailDetails.open = false;
    emailDetails.querySelector("summary").focus();
  }
});

const copyStatus = document.querySelector('#contact [role="status"]');
let statusTimer;

document.querySelectorAll(".email-row").forEach((row) => {
  const address = row.querySelector("a");
  const button = row.querySelector("button");
  button.hidden = false;
  button.addEventListener("click", async () => {
    try {
      await navigator.clipboard.writeText(address.textContent.trim());
      copyStatus.textContent = "Email copied";
    } catch {
      window.getSelection().selectAllChildren(address);
      copyStatus.textContent = "Address selected. Copy it manually.";
    }
    clearTimeout(statusTimer);
    statusTimer = setTimeout(() => {
      copyStatus.textContent = "";
    }, 3000);
  });
});
