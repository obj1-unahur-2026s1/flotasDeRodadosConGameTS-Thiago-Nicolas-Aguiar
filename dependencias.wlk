class Dependencia {
    var property empleados 
    const listaRodados = []

    method agregarAFlota(rodado) = listaRodados.add(rodado)
    method quitarDeFlota(rodado) = listaRodados.remove(rodado)

    method pesoTotalFlota() = listaRodados.sum( {r => r.peso()} )
    method estaBienEquipada() = listaRodados.size() >= 3 && listaRodados.all( {r => r.velocidadMaxima() >= 100} )
    method capacidadTotalEnColor(color) = listaRodados.sum() // Pensar
    method colorDelRodadoMasRapido() // Pensar
    method capacidadFaltante() = self.capacidadDeFlotaRodados() - self.empleados()
    method capacidadDeFlotaRodados() = listaRodados.sum( {r => r.capacidadPasajeros()} )
    method esGrande() = self.empleados() >= 40 && listaRodados.size() >= 5
}