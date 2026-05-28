import React from "react";

function Dashboard() {
  return (
    <div style={styles.container}>
      {/* Sidebar */}
      <div style={styles.sidebar}>
        <h2>My App</h2>

        <ul style={styles.menu}>
          <li>Dashboard</li>
          <li>Users</li>
          <li>Reports</li>
          <li>Settings</li>
        </ul>
      </div>

      {/* Main Content */}
      <div style={styles.main}>
        <h1>Dashboard</h1>

        {/* Cards */}
        <div style={styles.cards}>
          <div style={styles.card}>
            <h3>Total Users</h3>
            <p>120</p>
          </div>

          <div style={styles.card}>
            <h3>Revenue</h3>
            <p>₹45,000</p>
          </div>

          <div style={styles.card}>
            <h3>Orders</h3>
            <p>75</p>
          </div>
        </div>

        {/* Table */}
        <div style={styles.tableContainer}>
          <h2>Recent Activity</h2>

          <table style={styles.table}>
            <thead>
              <tr>
                <th>Name</th>
                <th>Action</th>
                <th>Date</th>
              </tr>
            </thead>

            <tbody>
              <tr>
                <td>Karthik</td>
                <td>Logged In</td>
                <td>11 May 2026</td>
              </tr>

              <tr>
                <td>Rahul</td>
                <td>Created Order</td>
                <td>11 May 2026</td>
              </tr>

              <tr>
                <td>Arun</td>
                <td>Updated Profile</td>
                <td>10 May 2026</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}

const styles = {
  container: {
    display: "flex",
    height: "100vh",
    fontFamily: "Arial",
  },

  sidebar: {
    width: "220px",
    backgroundColor: "#1976d2",
    color: "white",
    padding: "20px",
  },

  menu: {
    listStyle: "none",
    padding: 0,
    marginTop: "30px",
  },

  main: {
    flex: 1,
    padding: "20px",
    backgroundColor: "#f5f5f5",
  },

  cards: {
    display: "flex",
    gap: "20px",
    marginTop: "20px",
  },

  card: {
    background: "white",
    padding: "20px",
    borderRadius: "10px",
    width: "200px",
    boxShadow: "0 2px 5px rgba(0,0,0,0.1)",
  },

  tableContainer: {
    marginTop: "30px",
    background: "white",
    padding: "20px",
    borderRadius: "10px",
  },

  table: {
    width: "100%",
    borderCollapse: "collapse",
  },
};

export default Dashboard;