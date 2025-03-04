// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

document.addEventListener("DOMContentLoaded", function () {
    const deleteLinks = document.querySelectorAll(".delete-link");
    const confirmDeleteBtn = document.getElementById("confirmDeleteBtn");
  
    deleteLinks.forEach(link => {
      link.addEventListener("click", function (event) {
        event.preventDefault(); // Evita a navegação imediata
  
        // Obtém a URL do botão "Excluir"
        const url = link.getAttribute("href");
  
        // Define a URL no botão de confirmação
        confirmDeleteBtn.setAttribute("href", url);
  
        // Mostra o modal de confirmação
        const confirmModal = new bootstrap.Modal(document.getElementById("confirmDeleteModal"));
        confirmModal.show();
      });
    });
  });
  