Class {
	#name : 'AttributeOpenGLRudesheim',
	#superclass : 'ParameterOpenGLRudesheim',
	#category : 'Rudesheim-OpenGL-Private-Parameters',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Parameters'
}

{ #category : 'drawing' }
AttributeOpenGLRudesheim >> apply: aValueObject
location: aLocationInteger
vertexCount: aCountInteger
units: aTextureOrderedCollection [
	|
		source
	|

	self count = 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error NotSupported
				signal:	'arrays as attributes'.
		].

	self elementType shaderComponentCount <= 4
		ifFalse:
		[
			Rudesheim OpenGL Native Error NotSupported
				signal:	'matrices as attributes'.
		].

	source :=
		aValueObject
			openGLAttributeSourceRudesheim:	self elementType shaderComponentCount.

	source vertexCount >= aCountInteger
		ifFalse:
		[
			Rudesheim OpenGL Native Error VertexOutOfRange
				signal:	self name , ' has ' , source vertexCount printString , ' vertices, ' , aCountInteger printString , ' are needed'.
		].

	aLocationInteger < 0
		ifTrue:
		[
			^ self.
		].

	source
		pointAt:	aLocationInteger
		size:	self elementType shaderComponentCount.
]

{ #category : 'drawing' }
AttributeOpenGLRudesheim >> disableAt: aLocationInteger [
	aLocationInteger < 0
		ifTrue:
		[
			^ self.
		].

	Rudesheim OpenGL Native Functions
		disableVertexAttributeArray:	aLocationInteger.
]

{ #category : 'declaring' }
AttributeOpenGLRudesheim >> fragmentDeclaration [
	^ ''.
]

{ #category : 'declaring' }
AttributeOpenGLRudesheim >> locationIn: aProgramInteger [
	^ Rudesheim OpenGL Native Functions
		attributeLocation:	aProgramInteger
		name:	self name.
]

{ #category : 'declaring' }
AttributeOpenGLRudesheim >> vertexDeclaration [
	^ self
		declarationWith:	'attribute'.
]
