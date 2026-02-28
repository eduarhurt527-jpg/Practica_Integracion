import tkinter as tk
from tkinter import messagebox

def registrar():
    nombre = entry_nombre.get()
    edad = entry_edad.get()
    correo = entry_correo.get()

    if nombre == "" or edad == "" or correo == "":
        messagebox.showwarning("Advertencia", "Todos los campos son obligatorios.")
        return

    if not edad.isdigit():
        messagebox.showerror("Error", "La edad debe ser un número entero.")
        return

    if "@" not in correo:
        messagebox.showerror("Error", "El correo debe contener un '@'.")
        return

    messagebox.showinfo(
        ventana = tk.Tk()
        ventana.title("Formulario con grid()")
        ventana.geometry("350x200")
        frame = tk.Frame(ventana)   # Frame para organizar los widgets
        frame.pack(pady=20)

        "Registro Exitoso",
        f"Nombre: {nombre}\nEdad: {edad}\nCorreo: {correo}"
    )

# messagebox: Ventanas emergentes para mostrar mensajes al usuario
# showwarning(): Muestra una ventana de advertencia
# showerror(): Muestra una ventana de error
# showinfo(): Muestra una ventana de información
# askquestion(): Pregunta si desea continuar con una acción
# askyesno(): Pregunta si la respuesta es sí o no




# Campo Nombre
tk.Label(frame, text="Nombre:").grid(row=0, column=0, sticky="w", pady=5)
entry_nombre = tk.Entry(frame)
entry_nombre.grid(row=0, column=1, pady=5)

# Campo Edad
tk.Label(frame, text="Edad:").grid(row=1, column=0, sticky="w", pady=5)
entry_edad = tk.Entry(frame)
entry_edad.grid(row=1, column=1, pady=5)

# Campo Correo
tk.Label(frame, text="Correo:").grid(row=2, column=0, sticky="w", pady=5)
entry_correo = tk.Entry(frame)
entry_correo.grid(row=2, column=1, pady=5)

# Botón Registrar
btn_registrar = tk.Button(frame, text="Registrar", command=registrar)
btn_registrar.grid(row=3, column=0, columnspan=2, pady=10)

ventana.mainloop()
