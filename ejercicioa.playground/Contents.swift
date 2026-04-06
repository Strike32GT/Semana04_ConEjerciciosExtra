//Fernando
//Ejercicio de
/*class Persona {
    var nombre = ""
    var edad = 0
    
    init(nombre: String = "", edad: Int = 0) {
        self.nombre = nombre
        self.edad = edad
    }
    
    func saludar() {
        print("Hola mi nombre es \(nombre) tengo \(edad) years")
    }
    
    func actualizarEdad(nuevaEdad:Int = 18) {
        self.edad = nuevaEdad
        print("\(nombre) ahora tiene \(edad)")
    }
}


let persona = Persona(nombre: "Eduardo", edad: 30)

persona.saludar()
persona.actualizarEdad()
persona.actualizarEdad(nuevaEdad: 25)

*/


//Caso1
/*
class Mascota {
    var nombre = ""
    var tipo = ""
    var edad = 0
    
    init(nombre: String = "", tipo: String = "", edad: Int = 0) {
        self.nombre = nombre
        self.tipo = tipo
        self.edad = edad
    }
    
    func obtenerDescripcion(){
        print("Soy un \(tipo) llamado \(nombre) y tengo \(edad) years")
    }
    
    func asignarEdad(nuevaEdad: Int = 5) {
        self.edad = nuevaEdad
        print("Me han asignado una nueva edad: \(nuevaEdad)")
    }
}


let miMascota = Mascota(nombre: "Coco", tipo: "Gato", edad: 2)
print(miMascota.obtenerDescripcion())
miMascota.asignarEdad(nuevaEdad: 5)
print(miMascota.obtenerDescripcion())
*/



/*
//Caso2
//import Foundation : Importante para que reconozca el String(format:)
import Foundation
class Producto {
    var nombre: String
    var PrecioUnitario: Double
    var cantidad: Int
    
    
    init(nombre: String, PrecioUnitario: Double, cantidad: Int) {
        self.nombre = nombre
        self.PrecioUnitario = PrecioUnitario
        self.cantidad = cantidad
    }
    
    
    func subtotal() -> Double {
        return PrecioUnitario * Double(cantidad)
    }
}



class Cliente {
    var nombre: String
    var ruc: String
    
    init(nombre: String, ruc: String) {
        self.nombre = nombre
        self.ruc = ruc
    }
}


class Factura {
    var cliente: Cliente
    var productos: [Producto]
    var igvRate = 0.18
    
    init(cliente: Cliente, productos: [Producto]) {
        self.cliente = cliente
        self.productos = productos
    }
    
    
    func calculatorSubtotal() -> Double {
        return productos.reduce(0) {$0 + $1.subtotal()}
    }
    
    func calcularIGV() -> Double {
        return calculatorSubtotal() * igvRate
    }
    
    
    func calcularTotal() -> Double {
        return calculatorSubtotal() + calcularIGV()
    }
    
    
    func imprimirFactura() {
        print("📄 FACTURA")
        print("Cliente: \(cliente.nombre)")
        print("RUC: \(cliente.ruc)")
        print("------------------------------------")
        for producto in productos {
            print("\(producto.nombre) x\(producto.cantidad) - S/ \(String(format: "%.2f", producto.subtotal()))")
        }
        print("------------------------------------")
        print("Subtotal: S/ \(String(format: "%.2f", calculatorSubtotal()))")
        print("IGV (18%): S/ \(String(format: "%.2f", calcularIGV()))")
        print("TOTAL: S/ \(String(format: "%.2f", calcularTotal()))")

    }
}


let cliente = Cliente(nombre: "Tecsup", ruc: "20111222333")
let p1 = Producto(nombre: "Monitor", PrecioUnitario: 750.0, cantidad: 2)
let p2 = Producto(nombre: "Teclado", PrecioUnitario: 150.0, cantidad: 1)

let factura = Factura(cliente: cliente, productos: [p1,p2])
factura.imprimirFactura()

*/



/*
Caso 3
class Persona {
    var nombre: String
    var edad: Int
    
    init(nombre: String, edad: Int) {
        self.nombre = nombre
        self.edad = edad
    }
    
    func presentarse() {
        print("Hola soy \(nombre) y tengo \(edad) years")
    }
}


class Estudiante: Persona {
    var curso: String
    
    init(nombre: String, edad: Int, curso: String) {
        self.curso = curso
        super.init(nombre: nombre, edad: edad)
    }
    
    
    override func presentarse() {
        print("Soy el estudiante \(nombre), tengo \(edad) years y estudio \(curso).")
    }
}


class Profesor: Persona {
    var especialidad: String
    
    init(nombre: String, edad: Int, especialidad: String) {
        self.especialidad = especialidad
        super.init(nombre: nombre, edad: edad)
    }
    
    override func presentarse() {
        print("Soy el profesoer \(nombre), tengo \(edad) years y dicto \(especialidad) .")
    }
}


let estudiante = Estudiante(nombre: "Fernando", edad: 18, curso: "Swift")
let profesor = Profesor(nombre: "Jaime", edad: 50, especialidad: "Programacion Mobile Avanzada")


estudiante.presentarse()
profesor.presentarse()

*/


/*
//Concepto de Prueba - NASA
enum Paises {
    case Rusia
    case USA
    case China
}

 

class Tripulante {
    var nombre: String
    var apellido: String
    var edad: Int
    var nacionalidad: String
    var especialidad: String
    
    init(nombre: String, apellido: String, edad: Int, nacionalidad: String, especialidad: String) {
        self.nombre = nombre
        self.apellido = apellido
        self.edad = edad
        self.nacionalidad = nacionalidad
        self.especialidad = especialidad
    }
}

 

class NaveEspacial {
    var nombre: String
    var pais : Paises

 
    init(nombre: String, pais: Paises) {
        self.nombre = nombre
        self.pais = pais
    }
}

 

protocol ServiciosVitales {
    func estadoServiciosHigienicos() -> Bool
    func estadoCocina() -> Bool
}

 

class NaveEspacialMarte:NaveEspacial , ServiciosVitales {
    var tripulantes : [Tripulante]

 
    init(nombre: String, pais: Paises , tripulantes: [Tripulante]) {
        self.tripulantes = tripulantes
        super.init(nombre: nombre , pais:pais)
    }

    
    func estadoServiciosHigienicos()  -> Bool{
        return true
    }

    
    func estadoCocina()  -> Bool {
        return true
    }
}


class NaveEspacialLuna: NaveEspacial {
    
}
*/

//Ejercicio Extra
enum TipoTraccion {
    case Delantera
    case Trasera
    case Doble
}


class Vehiculo {
    var marca: String
    var modelo: String
    var fabricante: String
    var year: Int
    
    
    init(marca: String, modelo: String, fabricante: String, year: Int) {
        self.marca = marca
        self.modelo = modelo
        self.fabricante = fabricante
        self.year = year
    }
    
    
    func obtenerInformacion() {
        print("Este vehiculo \(marca) del modelo \(modelo) el fabricante es \(fabricante) del year \(year)")
    }
}


class SUV: Vehiculo {
    var tipoTraccion: [TipoTraccion]
    
    init(marca: String, modelo: String, fabricante: String, year: Int, tipoTraccion: [TipoTraccion]) {
        self.tipoTraccion = tipoTraccion
        super.init(marca: marca, modelo: modelo, fabricante: fabricante, year: year)
    }
    
     override func obtenerInformacion() {
        print("Este vehiculo \(marca) del modelo \(modelo) el fabricante es \(fabricante) del year \(year) y su tipo es \(tipoTraccion)")
    }
}



protocol Accesorios {
    func tieneSillasCueros() -> Bool
    func tieneAireAcondicionado() -> Bool
}

class Sedan: Vehiculo {
    override init(marca: String, modelo: String, fabricante: String, year: Int) {
        super.init(marca: marca, modelo: modelo, fabricante: fabricante, year: 2010)
    }
}


class AutoBus: Vehiculo {
    override init(marca: String, modelo: String, fabricante: String, year: Int) {
        super.init(marca: marca, modelo: modelo, fabricante: fabricante, year: year)
    }
}


class AutoBusElectrico: Vehiculo {
    var autonomia: Int
    
    init(marca: String, modelo: String, fabricante: String, year: Int, autonomia: Int) {
        self.autonomia = autonomia
        super.init(marca: marca, modelo: modelo, fabricante: fabricante, year: year)
    }
}



class SUVHibrido: SUV {
    var autonomiaKM: Int
    init(marca: String, modelo: String, fabricante: String, year: Int,tipoTraccion : [TipoTraccion], autonomiaKM: Int) {
        self.autonomiaKM = autonomiaKM
        super.init(marca: marca, modelo: modelo, fabricante: fabricante, year: year, tipoTraccion: tipoTraccion)
    }
}


class SuvDeluxeHibrido: SUVHibrido, Accesorios {
    
    func tieneSillasCueros() -> Bool {
        return true
    }
    
    func tieneAireAcondicionado() -> Bool {
        return true
    }
}


let vehiculo1 = Vehiculo(marca: "Subaru", modelo: "M10", fabricante: "Axel Ramirez", year: 2010)
vehiculo1.obtenerInformacion()

