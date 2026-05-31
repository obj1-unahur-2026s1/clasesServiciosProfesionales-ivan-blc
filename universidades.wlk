class Universidad {
    var donaciones = 0
    const property provincia
    const property honorarioRecomendado 

    method totalDonacionesRecibidas() = donaciones
    method recibirDonacion(unaCantidad) { donaciones += unaCantidad } 
}

object asociacionDeProfesionalesDelLitoral {
    var recaudacion = 0

    method totalRecaudado() = recaudacion
    method recaudar(unaCantidad) { recaudacion += unaCantidad } 
}


object buenosAires{}
object santaFe{}
object corrientes{}
object entreRios{}
object cordoba{}
object misiones{}