from habitacion import Habitacion
from operaciones import registrar_habitacion, listar_habitaciones, buscar_habitacion_por_numero

def menu():
    habitaciones = []
    while True:
        print("\n--- Sistema de Gestión de Habitaciones ---")
        print("1. Registrar habitación")
        print("2. Listar habitaciones")
        print("3. Buscar habitación por número")
        print("4. Salir")
        
        opcion = input("Seleccione una opción: ")
        
        if opcion == "1":
            registrar_habitacion(habitaciones)
        elif opcion == "2":
            listar_habitaciones(habitaciones)
        elif opcion == "3":
            buscar_habitacion_por_numero(habitaciones)
        elif opcion == "4":
            print("Saliendo del sistema.")
            break
        else:
            print("Opción no válida. Por favor, ingrese una opción correcta.")

if __name__ == "__main__":
    menu()
                            