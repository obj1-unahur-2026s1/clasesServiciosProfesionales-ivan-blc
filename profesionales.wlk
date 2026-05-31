import universidades.*

class ProfesionalLibre{
  var recaudacion = 0  
  const property universidad
  const property honorarioPorHora
  const property provinciasDondePuedeTrabajar

  method cobrar(unImporte) { recaudacion += unImporte }
  method pasarDinero(unProfesional, unaCantidad) { 
      if(recaudacion >= unaCantidad) {
        unProfesional.cobrar(unaCantidad) 
        recaudacion -= unaCantidad 
      } else self.error("La cantidad de dinero en la cuenta es insuficiente")
    } 
}

class ProfesionalUniversitario{
  const property universidad

  method honorarioPorHora() = universidad.honorarioRecomendado() 
  method provinciasDondePuedeTrabajar() = [universidad.provincia()]

  method cobrar(unImporte) { universidad.recibirDonacion(unImporte / 2) }
  method pasarDinero(unProfesional, unaCantidad) {}
}

class ProfesionalDelLitoral{
  const property universidad
  const property provinciasDondePuedeTrabajar = [entreRios, santaFe, corrientes]
  
  method honorarioPorHora() = 3000
  method cobrar(unImporte) { asociacionDeProfesionalesDelLitoral.recaudar(unImporte) }
  method pasarDinero(unProfesional, unaCantidad) {}
}
