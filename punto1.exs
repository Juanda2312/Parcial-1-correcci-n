#Punto 1: La empresa calcula el costo de envio según el peso del paquete, tipo de cliente y el servicio
#El programa debe: calcular la tarifa final aplicando descuento y recargo y mostrar desglose: base,descuento,subtotal, recargo y total

defmodule Empresa do
  @moduledoc """
  Este módulo gestiona el cálculo de tarifas para envíos, solicitando datos al usuario sobre peso,
  tipo de cliente y servicio, aplicando descuentos y recargos según las condiciones ingresadas.
  - autor: Juan David Tapiero
  - fecha: 17/09/2025
  - licencia: GNU GPL V3
  """

  def main do
    peso = "Ingrese el peso:"
    |> ingresar_peso()
    tipo = "Ingrese el tipo de cliente(1= corporativo, 2 = estudiante, 3 = regular):"
    |> ingresar_tipo()
    servicio = "Ingrese el servicio(1 = express, 2 = regular):"
    |> ingresar_servicio()
    tarifa_base = determinar_tarifa(peso)
    descuento = determinar_descuento(tipo)
    recargo = determinar_recargo(servicio)
    calcular_tarifa(tarifa_base,descuento,recargo)
    |> generar_mensaje(tarifa_base,descuento,recargo)
    |> Util.mostrar_mensaje()
  end

  def ingresar_peso(mensaje) do
    Util.ingresar(mensaje,:real)
    |> validar_peso(mensaje)
  end

  def validar_peso(peso,_mensaje) when peso > 0, do: peso
  def validar_peso(_,mensaje)  do
    Util.mostrar_error("El peso debe ser positivo")
    ingresar_peso(mensaje)
  end

  def ingresar_tipo(mensaje) do
    tipo = Util.ingresar(mensaje, :entero)
    case tipo do
      1 -> :corporativo
      2 -> :estudiante
      3-> :regular
      _ ->
        Util.mostrar_error("Tipo invalido")
        ingresar_tipo(mensaje)
    end
  end

    def ingresar_servicio(mensaje) do
      servicio = Util.ingresar(mensaje, :entero)
      case servicio do
        1-> :express
        2-> :regular
        _->
          Util.mostrar_error("Servicio invalido")
          ingresar_servicio(mensaje)
      end
    end

    def determinar_tarifa(peso) do
      cond do
        peso <= 1 -> 8000
        peso >1 and peso <= 5 -> 12000
        true -> 20000
      end
    end

    def determinar_descuento(tipo) do
      case tipo do
        :corporativo -> 15
        :estudiante -> 10
        _ -> 0
      end
    end

    def determinar_recargo(servicio) do
      case servicio do
        :express -> 25
        _ -> 0
      end
    end

    def calcular_tarifa(tarifa_base,descuento,recargo) do
      (tarifa_base - (tarifa_base*descuento/100)) * ((recargo/100)+1)
    end

    def generar_mensaje(tarifa_final,tarifa_base,descuento,recargo) do
      "La tarifa base fue de #{tarifa_base}\nel descuento fue de un #{descuento}%\ndando un subtotal de #{(tarifa_base - (tarifa_base*descuento/100))}\nel recargo fue de #{recargo}%\ndando un total de #{tarifa_final}"
    end
end


Empresa.main()
