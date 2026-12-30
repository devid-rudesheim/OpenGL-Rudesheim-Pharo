Class {
	#name : 'ElementTypeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ElementTypeOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL ElementType Double
		identicalTo:	DoubleElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Float
		identicalTo:	FloatElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Matrix4x4
		identicalTo:	Matrix4x4ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Sampler2D
		identicalTo:	Sampler2DElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType SInt16
		identicalTo:	SInt16ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType SInt32
		identicalTo:	SInt32ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType SInt8
		identicalTo:	SInt8ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType UInt16
		identicalTo:	UInt16ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType UInt32
		identicalTo:	UInt32ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType UInt8
		identicalTo:	UInt8ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Vector2
		identicalTo:	Vector2ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Vector3
		identicalTo:	Vector3ElementTypeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL ElementType Vector4
		identicalTo:	Vector4ElementTypeOpenGLRudesheim.
]
