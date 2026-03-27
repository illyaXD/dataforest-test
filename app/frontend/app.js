const updateStatus = async (elementId, endpoint) => {
  const container = document.getElementById(elementId);
  container.textContent = "Loading...";

  try {
    const response = await fetch(endpoint);
    const payload = await response.json();

    container.textContent = JSON.stringify(payload, null, 2);
  } catch (error) {
    container.textContent = `Request failed: ${error.message}`;
  }
};

document.getElementById("health-btn").addEventListener("click", () => {
  updateStatus("health-status", "/api/health");
});

document.getElementById("db-btn").addEventListener("click", () => {
  updateStatus("db-status", "/api/db-check");
});
