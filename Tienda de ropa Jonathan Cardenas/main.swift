//
//  main.swift
//  Tienda de ropa Jonathan Cardenas
//
//  Created by Jonathan Oswaldo Cardenas Garcia on 24/11/25.
//

import Foundation

struct Articulo {
    var nombre: String
    var precio: Double
    var stock: Int
}

var articulos: [Articulo] = [
    Articulo(nombre: "Zapato", precio: 300, stock: 20),
    Articulo(nombre: "Playera", precio: 50, stock: 50),
    Articulo(nombre: "Pantalón", precio: 100, stock: 30),
    Articulo(nombre: "Sudadera", precio: 250, stock: 15)
]

func mostrarArticulos() {
    print("\n===== ARTÍCULOS DISPONIBLES =====")
    for (index, item) in articulos.enumerated() {
        print("Opción \(index + 1): \(item.nombre)")
        print("   Precio: \(item.precio)")
        print("   Stock : \(item.stock)\n")
    }
}

func iniciarMenu() {
    var continuar = true

    while continuar {
        mostrarArticulos()

        print("===== MENÚ =====")
        print("1. Comprar artículo")
        print("2. Salir")
        print("Seleccione: ", terminator: "")

        guard let opcion = readLine(), let opcionInt = Int(opcion) else {
            print("Opción inválida.\n")
            continue
        }

        switch opcionInt {
        case 1:
            comprarArticulo()
        case 2:
            print("\nGracias por su visita. ¡Hasta luego!")
            continuar = false
        default:
            print("Opción no válida.\n")
        }
    }
}

func comprarArticulo() {
    print("\nIngrese el número del artículo a comprar (1-4): ", terminator: "")
    guard let numStr = readLine(), let numArticulo = Int(numStr),
          numArticulo >= 1, numArticulo <= articulos.count else {
        print("Número de artículo inválido.\n")
        return
    }

    let index = numArticulo - 1
    let articulo = articulos[index]

    print("Ingrese la cantidad a comprar: ", terminator: "")
    guard let cantStr = readLine(), let cantidad = Int(cantStr), cantidad > 0 else {
        print("Cantidad inválida.\n")
        return
    }

    if cantidad > articulo.stock {
        print("\nNo hay suficiente stock de este artículo, lo sentimos.\n")
        return
    }

    let total = Double(cantidad) * articulo.precio

    articulos[index].stock -= cantidad

    print("\nUsted ha comprado \(cantidad) \(articulo.nombre)(s)")
    print("Total a pagar: $\(total)\n")
}

iniciarMenu()
