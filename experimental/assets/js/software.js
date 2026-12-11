(function () {
  "use strict";

  document.querySelectorAll(".software-card__demo").forEach(function (details) {
    details.addEventListener("toggle", function () {
      if (!details.open) {
        details.querySelector("video").pause();
      }
    });
  });
}());
