extends Node


func generar_malla_revolucion(perfil : Array[Vector2], N : int, arriba: bool,  abajo: bool, Outvertices : Array[Vector3], OutTriangulos : Array[Vector3i]) :
	Outvertices.clear() 
	OutTriangulos.clear()
	#VACIAMOS LOS ARRAYS DE SALIDA (POR SI ACASO)
	
	assert(N > 1)
	
	var perfiles: Array[PackedVector3Array] = [] #INICIALIZAMOS A VACIO
	perfiles.append(PackedVector3Array([])) #METE EL ARRAY VACIO
	
	var primerPerfil := perfiles[0]
	for punto in perfil:
		primerPerfil.append(Vector3(punto.x,punto.y,0.0))
		
	var anguloStep : float =  TAU/ N # PASO DEL ANGULO
	
	for i in range(N):
		var angulo: float = anguloStep * (i + 1)
		perfiles.append(PackedVector3Array([]))
		var iPerfil: PackedVector3Array = perfil.back()
		for punto in primerPerfil:
			var rotarPunto: Vector3 = punto.rotated(Vector3(0,1,0),angulo) #GIRO ALREDEDOR DEL EJE Y
			iPerfil.append(rotarPunto)

	for perfilRotado in perfiles:
		for Outpunto in perfilRotado:
			Outvertices.append(Outpunto)
	
	for i in range(len(perfiles) - 1):
		for j in range(len(perfil) - 1):
			var p_i_j: int = i * + len(perfil) +j
			var p_i_jsig : int = i * len(perfil) + (j+1) 
			var p_isig_j : int = (i+1) % N * len(perfil) + j
			var p_isig_jsig : int = (i+1) % N * len(perfil) + (j+1) 
			Outvertices.append(Vector3i(p_i_jsig,p_isig_j,p_i_j))
			Outvertices.append(Vector3i(p_i_jsig,p_isig_j,p_isig_jsig))
			
	if arriba:
		var apice: Vector3= Vector3(0,perfil[0].y,0)
		Outvertices.append(apice)
		var apiceid : int = Outvertices.size() -1 
		for i in range(len(perfiles)):
			var TopPoint : int = i * len(perfiles)
			var SigPoint : int = (i+1) % N * len(perfiles)
			OutTriangulos.append(Vector3i(TopPoint,apiceid,SigPoint))
			
	if abajo:
		var fondo: Vector3 = Vector3(0.0,perfil.back().y,0.0)
		Outvertices.append(fondo)
		var fondoid : int = Outvertices.size() -1
		for i in range(len(perfiles)):
			var BottomPoint : int = i * len(perfil) + (len(perfil)-1)
			var SigPoint : int = ((i+1) % N) * len(perfil) + (len(perfil)-1)
			OutTriangulos.append(Vector3i(BottomPoint,fondoid,SigPoint))
