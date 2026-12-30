Class {
	#name : 'UniformOpenGLRudesheim',
	#superclass : 'ParameterOpenGLRudesheim',
	#category : 'Rudesheim-OpenGL-Private-Parameters',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Parameters'
}

{ #category : 'drawing' }
UniformOpenGLRudesheim >> apply: aValueObject
location: aLocationInteger
vertexCount: aCountInteger
units: aTextureOrderedCollection [
	self elementType
		uniform:	aLocationInteger
		value:	aValueObject
		count:	self count
		units:	aTextureOrderedCollection.
]

{ #category : 'drawing' }
UniformOpenGLRudesheim >> disableAt: aLocationInteger [
	"a uniform leaves nothing enabled"
]

{ #category : 'declaring' }
UniformOpenGLRudesheim >> fragmentDeclaration [
	^ self
		declarationWith:	'uniform'.
]

{ #category : 'declaring' }
UniformOpenGLRudesheim >> locationIn: aProgramInteger [
	^ Rudesheim OpenGL Native Functions
		uniformLocation:	aProgramInteger
		name:	self name.
]

{ #category : 'declaring' }
UniformOpenGLRudesheim >> vertexDeclaration [
	^ self
		declarationWith:	'uniform'.
]
