# Inicializamos las variables necesarias
total_vendido = 0.0  # Acumula el total de todas las compras
num_compras = 0      # Cuenta cuántas compras se han registrado

# Bucle principal que mantiene el menú activo
while True:
    # Mostramos el menú de opciones
    print("\n=== CAJA REGISTRADORA ===")
    print("1) Registrar compra")
    print("2) Ver total vendido")
    print("3) Ver cantidad de compras")
    print("4) Aplicar descuento (si supera $100)")
    print("5) Salir")

    # Capturamos la opción del usuario
    opcion = input("Elige una opción: ")

    # Opción 1: Registrar compra
    if opcion == "1":
        valor = float(input("Valor: "))
        total_vendido += valor  # Sumamos el valor al total vendido
        num_compras += 1        # Aumentamos el contador de compras
        print("Compra registrada.")

    # Opción 2: Ver total vendido
    elif opcion == "2":
        print(f"Total vendido: ${total_vendido:.2f}")

    # Opción 3: Ver cantidad de compras
    elif opcion == "3":
        print(f"Cantidad de compras: {num_compras}")

    # Opción 4: Aplicar descuento si el total supera $100
    elif opcion == "4":
        if total_vendido > 100:
            descuento = total_vendido * 0.10  # Calculamos el 10% de descuento
            total_vendido -= descuento        # Restamos el descuento al total
            print("Descuento aplicado.")
            print(f"Nuevo total: ${total_vendido:.2f}")
        else:
            print("No aplica descuento. El total no supera $100.")

    # Opción 5: Salir del programa
    elif opcion == "5":
        print(f"Total final de ventas: ${total_vendido:.2f}")
        print("Gracias por usar la caja registradora.")
        break  # Salimos del bucle

    # Si el usuario ingresa una opción inválida
    else:
        print("Opción inválida. Intenta nuevamente.")
                  
                   
            
            
      
