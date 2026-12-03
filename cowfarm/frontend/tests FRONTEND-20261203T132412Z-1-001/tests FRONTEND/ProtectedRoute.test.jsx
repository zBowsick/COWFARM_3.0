import { render, screen } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import ProtectedRoute from "../components/ProtectedRoute";
import * as AuthContextModule from "../context/AuthContext";

vi.mock("../components/Header", () => ({
  default: () => <div data-testid="mock-header">Header</div>,
}));

vi.mock("../components/Footer", () => ({
  default: () => <div data-testid="mock-footer">Footer</div>,
}));

describe("ProtectedRoute component", () => {
  beforeEach(() => {
    vi.clearAllMocks();
  });

  it("muestra el estado de carga cuando loading es true", () => {
    vi.spyOn(AuthContextModule, "useAuth").mockReturnValue({
      user: null,
      isAuthenticated: false,
      loading: true,
    });

    render(
      <ProtectedRoute roles={["admin"]}>
        <div>Contenido privado</div>
      </ProtectedRoute>
    );

    expect(screen.getByText("Cargando...")).toBeInTheDocument();
    expect(screen.queryByText("Contenido privado")).not.toBeInTheDocument();
  });

  it("muestra acceso restringido y mensaje por defecto cuando no está autenticado", () => {
    vi.spyOn(AuthContextModule, "useAuth").mockReturnValue({
      user: null,
      isAuthenticated: false,
      loading: false,
    });

    render(
      <ProtectedRoute>
        <div>Contenido privado</div>
      </ProtectedRoute>
    );

    expect(screen.getByRole("heading", { name: "Acceso restringido" })).toBeInTheDocument();
    expect(
      screen.getByText("Debes iniciar sesión para ver esta página.")
    ).toBeInTheDocument();
    expect(screen.getByRole("link", { name: "Ir a iniciar sesión" })).toHaveAttribute(
      "href",
      "/"
    );
    expect(screen.queryByText("Contenido privado")).not.toBeInTheDocument();
  });

  it("deniega el acceso con mensaje personalizado si el rol no está permitido", () => {
    vi.spyOn(AuthContextModule, "useAuth").mockReturnValue({
      user: { rol: "visitante" },
      isAuthenticated: true,
      loading: false,
    });

    render(
      <ProtectedRoute roles={["ADMIN", "operador"]} mensaje="Sin permisos para este módulo.">
        <div>Panel administrativo</div>
      </ProtectedRoute>
    );

    expect(screen.getByRole("heading", { name: "Acceso restringido" })).toBeInTheDocument();
    expect(screen.getByText("Sin permisos para este módulo.")).toBeInTheDocument();
    expect(screen.queryByText("Panel administrativo")).not.toBeInTheDocument();
  });

  it("renderiza children cuando está autenticado y el rol coincide sin importar mayúsculas", () => {
    vi.spyOn(AuthContextModule, "useAuth").mockReturnValue({
      user: { rol: "Admin" },
      isAuthenticated: true,
      loading: false,
    });

    render(
      <ProtectedRoute roles={["admin"]}>
        <div>Panel administrativo</div>
      </ProtectedRoute>
    );

    expect(screen.getByText("Panel administrativo")).toBeInTheDocument();
    expect(screen.queryByText("Acceso restringido")).not.toBeInTheDocument();
  });
});