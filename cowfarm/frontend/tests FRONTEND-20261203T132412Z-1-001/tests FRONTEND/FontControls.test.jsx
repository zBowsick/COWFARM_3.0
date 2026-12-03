import { fireEvent, render, screen } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import FontControls from "../components/FontControls";
import * as ThemeContextModule from "../context/ThemeContext";

const mockThemeState = {
  dark: false,
  toggleDark: vi.fn(),
  changeFontSize: vi.fn(),
  resetFontSize: vi.fn(),
  porcentaje: 100,
  puedeAumentar: true,
  puedeReducir: true,
  esTamanoBase: true,
};

describe("FontControls component", () => {
  beforeEach(() => {
    vi.clearAllMocks();
    vi.spyOn(ThemeContextModule, "useThemeAndFont").mockReturnValue({
      ...mockThemeState,
    });
  });

  it("muestra el porcentaje actual y dispara las acciones de tamaño de fuente", () => {
    vi.spyOn(ThemeContextModule, "useThemeAndFont").mockReturnValue({
      ...mockThemeState,
      porcentaje: 110,
      esTamanoBase: false,
    });

    render(<FontControls />);

    expect(screen.getByText("110%")).toBeInTheDocument();

    fireEvent.click(screen.getByRole("button", { name: /agrandar el tamaño de la letra/i }));
    expect(mockThemeState.changeFontSize).toHaveBeenCalledWith(1);

    fireEvent.click(screen.getByRole("button", { name: /reducir el tamaño de la letra/i }));
    expect(mockThemeState.changeFontSize).toHaveBeenCalledWith(-1);

    fireEvent.click(screen.getByRole("button", { name: /restablecer el tamaño de la letra/i }));
    expect(mockThemeState.resetFontSize).toHaveBeenCalledTimes(1);
  });

  it("deshabilita los botones cuando no se puede aumentar, reducir o restablecer", () => {
    vi.spyOn(ThemeContextModule, "useThemeAndFont").mockReturnValue({
      ...mockThemeState,
      puedeAumentar: false,
      puedeReducir: false,
      esTamanoBase: true,
    });

    render(<FontControls />);

    expect(screen.getByRole("button", { name: /agrandar el tamaño de la letra/i })).toBeDisabled();
    expect(screen.getByRole("button", { name: /reducir el tamaño de la letra/i })).toBeDisabled();
    expect(screen.getByRole("button", { name: /restablecer el tamaño de la letra/i })).toBeDisabled();
  });

  it("alterna el estado de modo oscuro y refleja aria-pressed", () => {
    vi.spyOn(ThemeContextModule, "useThemeAndFont").mockReturnValue({
      ...mockThemeState,
      dark: true,
    });

    render(<FontControls />);

    const toggleBtn = screen.getByRole("button", { name: /activar modo claro/i });
    expect(toggleBtn).toHaveAttribute("aria-pressed", "true");

    fireEvent.click(toggleBtn);
    expect(mockThemeState.toggleDark).toHaveBeenCalledTimes(1);
  });
});