defmodule  Cine do
  def main do
    salas = %{ 1 => 50, 2 => 30, 3 => 60}

    sala = "Ingrese el numero de sala:"
    |> Util.ingresar(:entero)

    sillas = "Ingrese el numero de sillas solicitadas:"
    |> Util.ingresar(:entero)

    salas_actual = reservar_sillas(salas, sala, sillas)
    |> inspect()
    |> Util.mostrar_mensaje()
  end

  def reservar_sillas(salas, sala, sillas) do

    case salas[sala] do
      nil ->
        "Sala no encontrada"
        |> Util.mostrar_mensaje()

      disponibles when disponibles < sillas -> "No hay suficientes sillas disponibles"
                              |>Util.mostrar_mensaje()

      disponibles -> mapa =Map.put(salas, sala, disponibles - sillas)
    end
  end
end

Cine.main()
