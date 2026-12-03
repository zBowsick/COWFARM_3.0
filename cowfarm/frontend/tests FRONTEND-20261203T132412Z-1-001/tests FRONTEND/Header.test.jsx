import { fireEvent, render, screen } from "@testing-library/react";
import { MemoryRouter } from "react-router-dom";
import { beforeEach, describe, expect, it, vi } from "vitest";
import Header from "../components/Header";
import * as AuthContextModule from "../context/AuthContext";

const mockNavigate = vi.fn();

vi.mock("react-router-dom", async () => {
  const actual = await vi.importActual("react-router-dom");
  return {
    ...actual,
    useNavigate: () => mockNavigate,
  };
});

describe("Header component", () => {
  const mockLogout = vi.fn();

  beforeEach(() => {
    vi.clearAllMocks();
    vi.spyOn(AuthContextModule, "useAuth").mockReturnValue({
      user: null,
      isAuthenticated: false,
      logout: mockLogout,
    });
  });

  const renderHeader = () =>
    render(
      <MemoryRouter>
        <Header />
      </MemoryRouter>
    );

  it("muestra enlaces públicos y botón Login cuando no hay sesión iniciada", () => {
    renderHeader();

    expect(screen.getByRole("link", { name: "Home" })).toHaveAttribute("href", "/home");
    expect(screen.getByRole("link", { name: "Nosotros" })).toHaveAttribute("href", "/nosotros");
    expect(screen.getByRole("link", { name: "Servicios" })).toHaveAttribute("href", "/servicios");
    expect(screen.getByRole("link", { name: "Categorías" })).toHaveAttribute("href", "/categorias");
    expect(screen.getByRole("link", { name: "Contacto" })).toHaveAttribute("href", "/contacto");

    expect(screen.getByRole("button", { name: "Login" })).toBeInTheDocument();
    expect(screen.queryByRole("link", { name: "Mi cuenta" })).not.toBeInTheDocument();
    expect(screen.queryByRole("link", { name: "Publicar producto" })).not.toBeInTheDocument();
    expect(screen.queryByRole("link", { name: "Panel Admin" })).not.toBeInTheDocument();
  });

  it("alterna el menú móvil con aria-expanded y cierra al hacer clic en un enlace", () => {
    renderHeader();

    const toggleBtn = screen.getByRole("button", { name: /abrir menú/i });
    const headerEl = document.querySelector("header");

    expect(toggleBtn).toHaveAttribute("aria-expanded", "false");
    expect(headerEl).not.toHaveClass("menu-abierto");

    fireEvent.click(toggleBtn);
    expect(screen.getByRole("button", { name: /cerrar menú/i })).toHaveAttribute(
      "aria-expanded",
      "true"
    );
    expect(headerEl).toHaveClass("menu-abierto");

    fireEvent.click(screen.getByRole("link", { name: "Contacto" }));
    expect(headerEl).not.toHaveClass("menu-abierto");
  });

  it("muestra saludo, Mi cuenta y enlace de vendedor cuando el rol es vendedor", () => {
    vi.spyOn(AuthContextModule, "useAuth").mockReturnValue({
      user: { nombre: "Valeria", rol: "vendedor" },
      isAuthenticated: true,
      logout: mockLogout,
    });

    renderHeader();

    expect(screen.getByText("Hola, Valeria")).toBeInTheDocument();
    expect(screen.getByRole("link", { name: "Mi cuenta" })).toHaveAttribute("href", "/cuenta");
    expect(screen.getByRole("link", { name: "Publicar producto" })).toHaveAttribute(
      "href",
      "/publicar"
    );
    expect(screen.queryByRole("link", { name: "Panel Admin" })).not.toBeInTheDocument();
  });

  it("muestra Panel Admin y ejecuta logout y navigate al cerrar sesión", () => {
    vi.spyOn(AuthContextModule, "useAuth").mockReturnValue({
      user: { nombre: "Admin", rol: "administrador" },
      isAuthenticated: true,
      logout: mockLogout,
    });

    renderHeader();

    expect(screen.getByRole("link", { name: "Panel Admin" })).toHaveAttribute("href", "/admin");

    fireEvent.click(screen.getByRole("button", { name: "Cerrar sesión" }));
    expect(mockLogout).toHaveBeenCalledTimes(1);
    expect(mockNavigate).toHaveBeenCalledWith("/");
  });
});