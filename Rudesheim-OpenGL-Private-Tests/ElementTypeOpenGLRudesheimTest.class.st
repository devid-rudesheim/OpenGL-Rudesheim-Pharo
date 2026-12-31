Class {
	#name : 'ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ElementTypeOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL ElementType Double name
		equals:	#DoubleElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Float name
		equals:	#FloatElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Matrix4x4 name
		equals:	#Matrix4x4ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Sampler2D name
		equals:	#Sampler2DElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType SInt16 name
		equals:	#SInt16ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType SInt32 name
		equals:	#SInt32ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType SInt8 name
		equals:	#SInt8ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType UInt16 name
		equals:	#UInt16ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType UInt32 name
		equals:	#UInt32ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType UInt8 name
		equals:	#UInt8ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Vector2 name
		equals:	#Vector2ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Vector3 name
		equals:	#Vector3ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Vector4 name
		equals:	#Vector4ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Structure name
		equals:	#StructureElementTypeOpenGLRudesheim.
]
