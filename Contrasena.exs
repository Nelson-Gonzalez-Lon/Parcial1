defmodule Contrasena do
  def main do
    contrasena = "Ingrese la contraseña:"
    |> Util.ingresar(:texto)

    estado = {:ok, contrasena}
    |> comprobar_longitud()
    |> comprobar_may()
    |> comprobar_num()
    |> comprobar_espacios()
    |> generar_mensaje
    |> inspect()
    |> Util.mostrar_mensaje()

  end

  def comprobar_longitud(tupla) do
    if String.length(elem(tupla, 1)) < 8 do
      nueva_tpla = Tuple.append(tupla, "La contraseña deve tener almenos 8 caracteres")
    else
      tupla
    end
  end

  def comprobar_may(tupla) do
    if Regex.match?(~r/[A-Z]/, elem(tupla, 1)) do
      tupla
    else
      nueva_tpla = Tuple.append(tupla, "La contraseña deve contener almenos una mayuscula")
    end
  end

  def comprobar_num(tupla) do
    if String.contains?(elem(tupla, 1), ["0","1","2","3","4","5","6","7","8","9"]) do
      tupla
    else
      nueva_tpla = Tuple.append(tupla, "La contraseña deve contener almenos un numero")
    end
  end

  def comprobar_espacios(tupla) do
    if String.contains?(elem(tupla, 1), " ") do
      nueva_tpla = Tuple.append(tupla, "La contraseña no deve tener espacios")
    else
      tupla
    end
  end

  def generar_mensaje (tupla) do
    if tuple_size(tupla) < 3 do
      {:ok, "Contraseña segura"}
    else
      lista = Tuple.to_list(tupla)
      |> List.delete_at(0)
      |> List.delete_at(0)

      List.to_tuple([:error | lista])
    end
  end
end

Contrasena.main()
