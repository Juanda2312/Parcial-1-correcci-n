#Punto 2 El cine lleva un control de las sillas disponibles en cada sala usando un mapa, donde la clave es el número de sala y el valor el número de sillas libres
#Crear una funcion reservar_sillas que realice las validaciones necesarias y si las condiciones se cumplen devuelva el mapa con la cantidad de sillas actualizadas

defmodule Cine do
  @moduledoc """
  Este módulo permite reservar sillas en diferentes salas de cine,
  validando la disponibilidad y mostrando el resultado de la reserva.
  - autor: Juan David Tapiero
  - fecha: 17/09/2025
  - licencia: GNU GPL V3
  """
  def main do
    salas = %{1 => 50 , 2 => 20, 3 => 10, 4 => 30, 5=> 20}
    {nsala,nsillas} = {Util.ingresar("Ingrese el número de sala que desea reservar:",:entero), Util.ingresar("Ingrese el número de sillas que va a reservar:",:entero)}
    reservar_sillas(salas, nsala,nsillas)
    |>IO.inspect()
  end

  def reservar_sillas(salas, nsala,nsillas) do
    sillas_disponibles = Map.get(salas, nsala)
    cond do
      sillas_disponibles == nil -> {:error, "Sala no encontrada"}
      sillas_disponibles < nsillas -> {:error, "No hay suficientes sillas disponibles"}
      true -> %{salas| nsala => sillas_disponibles - nsillas}
    end
  end
end

Cine.main()
