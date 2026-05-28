import { BrowserRouter, Routes, Route } from "react-router-dom";
import Login from "./pages/Login";
import Register from "./pages/Register";
// layouts/dashboard needs the full Material Dashboard tree (src/components, context, assets, routes).
import Dashboard from "./pages/dashboard/home";

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<Dashboard />} />
        <Route path="/login" element={<Login />} />
        <Route path="/register" element={<Register />} />
        <Route path="/tests" element={<Register />} />
      </Routes>
    </BrowserRouter>
  );
}

export default App;
