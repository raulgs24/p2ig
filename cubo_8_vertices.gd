extends MeshInstance3D


func _ready() -> void:
	var vertices := PackedVector3Array([
	Vector3(-1,-1,-1), Vector3(1,-1,-1), Vector3(1,1,-1), Vector3(-1,1,-1),
	Vector3(-1,-1,1), Vector3(1,-1,1), Vector3(-1,1,1), Vector3(1,1,1)
	]) #VERTICES CUADRADO

	var triangulos := PackedInt32Array([
		4,6,7, 4,7,5, #DELANTERA
		0,3,6, 0,6,4, #IZQUIERDA
		5,7,2, 5,2,1, #DERECHA
		1,2,3, 1,3,0, #TRASERA
		6,3,2, 6,2,7, #SUPERIOR
		0,4,5, 0,5,1  #INFERIOR
	])



	var normales := Utilidades.calcNormales(vertices,triangulos)
	
	assert(vertices.size() == normales.size())
	
	
	#COPIADO DEL SCRIPT DEL DONUT, CREACION DE LA MALLA
	var tablas : Array = []   ## tabla vacía incialmente
	tablas.resize( Mesh.ARRAY_MAX ) ## redimensionar al tamaño adecuado
	tablas[ Mesh.ARRAY_VERTEX ] = vertices
	tablas[ Mesh.ARRAY_INDEX  ] = triangulos
	tablas[ Mesh.ARRAY_NORMAL ] = normales
	
	## crear e inicialzar el objeto 'mesh' de este nodo 
	mesh = ArrayMesh.new() ## crea malla en modo diferido, vacía
	mesh.add_surface_from_arrays( Mesh.PRIMITIVE_TRIANGLES, tablas )
	
	## crear un material
	var mat := StandardMaterial3D.new() 
	mat.albedo_color = Color(0.662, 0.589, 1.0, 1.0)
	mat.metallic = 0.3
	mat.roughness = 0.2
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_PER_PIXEL
	
	material_override = mat	
