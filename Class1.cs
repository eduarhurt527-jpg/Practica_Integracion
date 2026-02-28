using System;

public class Class1
{
    public static void Main()
    {
        Console.WriteLine("1. Area del rectangulo");
        Console.WriteLine("2. Factorial de un numero");
        Console.WriteLine("3. Verificar Numero Primo");
        Console.WriteLine("4. Salir");

        Console.Write("Ingrese una opcion: ");
        string input = Console.ReadLine();
        if (!int.TryParse(input, out int option))
        {
            Console.WriteLine("Opcion no valida. Por favor, ingrese una opcion del 1 al 4.");
            return;
        }

        switch (option)
        {
            case 1:
                Console.Write("Ingrese la base del rectangulo: ");
                if (!double.TryParse(Console.ReadLine(), out double b)) { Console.WriteLine("Entrada no valida."); 
                    break; }
                Console.Write("Ingrese la altura del rectangulo: ");
                if (!double.TryParse(Console.ReadLine(), out double altura)) { Console.WriteLine("Entrada no valida."); break; }
                Console.WriteLine("El area del rectangulo es: " + (b * altura));
                break;
            case 2:
                Console.Write("Ingrese el numero para factorial: ");
                if (!int.TryParse(Console.ReadLine(), out int n) || n < 0) { Console.WriteLine("Entrada no valida."); break; }
                long factorial = 1;
                for (int i = 2; i <= n; i++) factorial *= i;
                Console.WriteLine("El Factorial del numero es: " + factorial);
                break;
            case 3:
                Console.Write("Ingrese un numero para verificar si es primo: ");
                if (!int.TryParse(Console.ReadLine(), out int num) || num < 2) { Console.WriteLine("No es primo."); break; }
                bool primo = true;
                for (int i = 2; i <= Math.Sqrt(num); i++)
                {
                    if (num % i == 0) { primo = false; break; }
                }
                Console.WriteLine("El numero " + num + (primo ? " es primo." : " no es primo."));
                break;
            case 4:
                Console.WriteLine("Saliendo del programa...");
                break;
            default:
                Console.WriteLine("Opcion no valida. Por favor, ingrese una opcion del 1 al 4.");
                break;
        }
    }
}
