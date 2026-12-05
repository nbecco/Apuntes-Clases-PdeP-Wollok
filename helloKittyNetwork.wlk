// PARCIAL 12/11
// ENUNCIADO:
/* Parte A
De un paquete nos interesan sus encabezados, que son etiquetas de texto con datos sobre el paquete,  su tamaño en bytes y si es urgente. Un paquete puede llegar a la red con encabezados o con ninguno.
Por ahora las redes pueden tener los siguientes nodos. Estos son considerados nodos simples, porque tienen un único enlace:
El compresor reduce el tamaño del paquete en un porcentaje que depende de cada compresor. Tiene una latencia de 5 ms.
El etiquetador le agrega al paquete su etiqueta como encabezado (cada etiquetador tiene una, por ejemplo "VLAN 10") y le agrega 12 bytes. Tiene una latencia de 0,25 ms por cantidad de caracteres de su etiqueta.
El filtrador tiene un límite de bytes que permite. Si recibe un paquete que lo supera, lo descarta, es decir que no lo reenvía, a menos que sea urgente. Al reenviarlo, le agrega el encabezado “validado”. Su latencia es 0,1 * cantidad de paquetes que reenvió.
Un nodo recién creado no tiene enlace. Si un nodo sin enlace recibe un paquete, el paquete se descarta, es decir que simplemente no se reenvía. No es necesario informar que un paquete se descartó.
Por otra parte, la cola de salida guarda los paquetes que recibe, que son los paquetes entregados. No tiene latencia ni enlace a otro nodo.
Se pide
Poder enlazar un nodo con otro. Se debe poder reemplazar cualquier enlace durante la ejecución del programa.
Poder enviar un paquete por una red.
Conocer los paquetes entregados de una red, que son los que llegaron a alguna de sus colas de salida.
Si durante la ejecución del programa llegaron paquetes a una cola de salida, y luego se cambiaron los enlaces de forma tal que esa cola de salida ya no está conectada a la red, no se deben considerar esos paquetes como “entregados”, porque se perdió la conexión.


Conocer los bytes urgentes que entregó una red, que es la suma de los tamaños de sus paquetes urgentes entregados.
Hacer un test validando que el cálculo de los bytes urgentes entregados por una red con más de un nodo funcione correctamente.
*/

class Paquete {
  const encabezados = []
  const tamanio
  const urgente

  method agregarEncabezado(encabezado) {
    encabezados.add(encabezado)
  }
}

class NodoSimple {
  var enlace = sinEnlace              // composición: guarda el siguiente nodo, y puede cambiar

  method enlazarCon(nuevoEnlace) {
    enlace = nuevoEnlace
  }

  method procesar(paquete) {          // igual para todos
    self.modificacion(paquete)        // 1. le hago algo (cada hija dice qué)
    enlace.procesar(paquete)          // 2. se lo paso al siguiente
  }

  method modificacion(paquete)
}

object sinEnlace {
  method recibir(paquete) { }         // si no hay enlace, el paquete se descarta
}

class Compresor inherits NodoSimple {
  const reduccion = 0.5

  override method modificacion(paquete) {
    paquete.tamanio = paquete.tamanio * (1 - reduccion)
  }

}

class Etiquetador inherits NodoSimple {
  const etiqueta                      // cada uno tiene la suya, ej "VLAN 10"

  override method modificacion(paquete) {
    paquete.agregarEncabezado(etiqueta)
    paquete.tamanio = paquete.tamanio + etiqueta.length()
  }
}

class Filtrador inherits NodoSimple {
  const limite                        // cada uno tiene su límite de bytes

  override method modificacion(paquete) {
    if(paquete.tamanio > limite and !paquete.urgente) {
      enlace = sinEnlace                 // descarta el paquete, no lo reenvía
    } else {
      paquete.agregarEncabezado("validado")
    }
  }
}