Class {
	#name : 'AttributeSourceOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
AttributeSourceOpenGLRudesheimTest >> testNormalization [
	|
		source
	|

	source :=
		self newPoints
			openGLAttributeSourceRudesheim:	3.

	self
		assert:	source normalization
		equals:	0.

	self
		assert:	source normalized normalization
		equals:	1.

	self
		assert:	source vertexCount
		equals:	3.
]
