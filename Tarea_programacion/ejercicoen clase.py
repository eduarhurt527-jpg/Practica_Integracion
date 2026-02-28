import tkinter as tk
from tkinter import messagebox

def registrar():
    nombre= entry_nombre.get()
    edad= entry_edad.get()
    correo=entry_correo.get()
    if nombre.strip()==""or edad.strip=="":
        messagebox.showwarning("Advertencia","Por favor,complete todos los campos.")
        return
    if not edad.isdigit():
        messagebox.showerror("Error","La edad debe ser un numero.")
        return
    if "@" not in correo:
        messagebox.showerror("Error","El correo debe contener un '@'.")
        return
        
    messagebox.showinfo("Registro Exitoso",f"Nombre:\n Edad:{edad}\nCorreo:{correo}")
        ventana=tk.TK()
        ventana.title("Formulario con grid")
        ventana.geometry("350*200")
    
    frame=tk.Frame(ventana #FRAME PARA ORGANIZAR LOS WIDGETS
        frame.pack(pady=20)
        tk.label(frame,text='Nombre:').grid(row=0,column=0,stick="w",pady=5)
    
        "Registro Exitoso",
        f"Nombre: {nombre}\nEdad: {edad}\nCorreo: {correo}"
    )
entry_nombre=tk.Entry(frame)
entry_nombre.grid(row=0,column=1,pady=5)
    
#Campo edad
tk.label(frame, text="Edad:").grid(row=1,column=0,stick="w",pady=5)
    
entry_edad=tk.Entry(frame)
entry_edad.grid(row=1,column=1,pady=5)
#Campo correo
tk.Label(frame,text="Correo:").grid(row=2,column=0,stick="w",pady=5)
entry_correo=tk.Entry(frame) 
entry_correo.grid(row=2,column=1,pady=5)
#Boton registrar
btn_registar=tk.Button(frame, text="Registrar",command=registrar )
btn_registar.grid(row=3,column=0,columnspan=2,pady=10)
ventana.mainloop()
