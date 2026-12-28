const link = document.getElementById("email");
const email = link.dataset.user + "@" + link.dataset.domain;
link.querySelector("span").textContent = email;
link.href = "mailto:" + email;
