defmodule Calcularcosto do
  def main do
    peso = "Ingrese el peso del paquete en kilogramos:"
    |> Util.ingresar(:real)

    base = buscar_base(peso)

    cliente = "Ingrese el tipo de cliente (1=Corporativo, 2=Estudiante, 3=Regular):"
    |> Util.ingresar(:entero)

    descuento = buscar_descuento(cliente, base)

    subtotal = (base - descuento)

    servicio = "Ingrese el tipo de servicio (1=Express, 2=Estandar):"
    |>Util.ingresar(:entero)

    recargo = buscar_recargo(servicio, subtotal)

    total =(subtotal + recargo)

    generar_mensaje(base, descuento, subtotal, recargo, total)
    |> Util.mostrar_mensaje()
  end

  def buscar_base(peso) when peso > 0 do
    cond do
       peso <= 1 -> 8000
       peso <= 5 -> 12000
       true -> 20000
    end
  end

  def buscar_base(peso) do
    "El peso no puede ser un valor negativo:"
    |> Util.ingresar(:texto)
    |> buscar_base()
  end

  def buscar_descuento(tipo, base) do
    case tipo do
      1 -> descuento(:corporativo, base)
      2 -> descuento(:estudiante, base)
      3 -> descuento(:regular, base)
      _ -> "No se a ingresado un tipo de cliente valido, intente nuevamente (1=Corporativo, 2=Estudiante, 3=Regular)"
            |> Util.ingresar(:entero)
            |>buscar_descuento(base)
    end
  end

  def descuento(:corporativo, base) do
    base * 0.15
  end

  def descuento(:estudiante, base) do
    base * 0.1
  end

  def descuento(:regular, base) do
    0.0
  end

  def buscar_recargo(tipo, subtotal) do
    case tipo do
      1 -> subtotal * 0.25
      2 -> 0.0
      _ ->  "No se a ingresado un tipo de servicio valido, intente nuevamente (1=Express, 2=Estandar)"
            |> Util.ingresar(:entero)
            |>buscar_recargo(subtotal)
    end
  end

  def generar_mensaje(base, descuento, subtotal, recargo, total) do

    "DESGLOSE:\n\n

    Tarifa base:   $#{Integer.to_string(base)}\n
    Descuento:    -$#{Float.to_string(descuento, decimals: 2)}\n
    Subtotal:     =$#{Float.to_string(subtotal, decimals: 2)}\n
    Recargo:      +$#{Float.to_string(recargo, decimals: 2)}\n
    Total:        =$#{Float.to_string(total, decimals: 2)}"
  end
end

Calcularcosto.main()
