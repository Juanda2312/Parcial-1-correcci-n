#Punto 3 Se desea implementar un programa que valide la fortaleza de una contraseña según las siguientes reglas
#1. debe tener al menos 8 caracteres
#2. debe contener al menos una letra mayuscula
#3. debe contener al menos un número
#4. no debe contener espacios

defmodule Fortaleza do
  @moduledoc """
  Este módulo verifica la fortaleza de una contraseña ingresada por el usuario,
  comprobando longitud, mayúsculas, números y ausencia de espacios, y genera un mensaje de validación.
  - autor: Juan David Tapiero
  - fecha: 17/09/2025
  - licencia: GNU GPL V3
  """
  def main do
    "Ingrese la contraseña:"
    |>Util.ingresar(:texto)
    |>String.trim()
    |> validar_tamanio()
    |> validar_mayuscula()
    |> validar_numero()
    |> validar_espacios()
    |> generar_mensaje()
    |> IO.inspect()
  end

  def validar_tamanio(contrasenia) do
    errores = []
    if String.length(contrasenia) <8  do
      e1 = [{:error, "la contraseña debe tener almenos 8 caracteres"}|errores]
      {e1, contrasenia}
    else
      {errores, contrasenia}
    end
  end

  def validar_mayuscula({errores,contrasenia}) do
    if contrasenia == String.downcase(contrasenia) do 
      e1 = [{:error, "la contraseña debe tener almenos 1 mayuscula"}|errores]
      {e1, contrasenia}
      else
        {errores, contrasenia}
    end
  end

  def validar_numero({errores, contrasenia}) do
    caracteres = String.graphemes(contrasenia)
    unless Enum.any?(caracteres, fn x -> x in ~w(0 1 2 3 4 5 6 7 8 9) end) do
      e1 = [{:error, "La contraseña debe tener almenos 1 número"}| errores]
      {e1,contrasenia}
    else
      {errores,contrasenia}
    end
  end

  def validar_espacios ({errores, contrasenia})do
    caracteres = String.graphemes(contrasenia)
    if Enum.any?(caracteres, fn x -> x == " "  end) do
      e1 = [{:error, "La contraseña no debe tener espacios"}| errores]
      {e1,contrasenia}
    else
      {errores,contrasenia}
    end
  end

  def generar_mensaje({errores, contrasenia}) do
    case errores do
      [] -> {:ok, "Contraseña segura"}
      _ -> {contrasenia, errores}
    end
  end
end

Fortaleza.main()
