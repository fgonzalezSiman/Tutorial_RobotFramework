def limpiar_precio(precio_texto):
    """
    Recibe un texto como '$29.99' y lo devuelve como un número decimal 29.99
    """
    # Quitamos el símbolo de dólar y espacios
    precio_limpio = precio_texto.replace('$', '').strip()
    # Lo convertimos a número decimal (float)
    return float(precio_limpio)

def calcular_comision_con_descuento(lista_precios, porcentaje_descuento):
    """
    Recibe una lista de precios (strings), resta el descuento a cada uno,
    suma el total y calcula el 10% de comisión.
    """
    total_acumulado = 0.0
    desc = float(porcentaje_descuento) / 100
    
    for precio_texto in lista_precios:
        # Reutilizamos la lógica de limpiar el texto
        valor = float(precio_texto.replace('$', '').strip())
        # Aplicamos descuento al ítem individual
        precio_con_desc = valor * (1 - desc)
        total_acumulado += precio_con_desc
    
    # Retornamos el 10% del total
    return round(total_acumulado * 0.10, 2)