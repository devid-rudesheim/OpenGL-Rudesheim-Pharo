Class {
	#name : 'UniformOpenGLRudesheim',
	#superclass : 'ParameterOpenGLRudesheim',
	#instVars : [
		'sentValues'
	],
	#category : 'Rudesheim-OpenGL-Private-Parameters',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Parameters'
}

{ #category : 'accessing' }
UniformOpenGLRudesheim >> defaultSentValues [
	^ {}.
]

{ #category : 'accessing' }
UniformOpenGLRudesheim >> sentValues [
	"empty, or the bytes the program holds"
	^ sentValues
		ifNil:
		[
			sentValues := self defaultSentValues.
		].
]

{ #category : 'accessing' }
UniformOpenGLRudesheim >> sentValues: aValuesArray [
	sentValues := aValuesArray.
]

{ #category : 'drawing' }
UniformOpenGLRudesheim >> apply: aValueObject
location: aLocationInteger
vertexCount: aCountInteger
units: aTextureOrderedCollection [
	"a program keeps its uniforms, so equal packed bytes are not sent again"
	self sentValues =
	{
		aValueObject
	}
		ifTrue:
		[
			^ self.
		].

	self elementType
		uniform:	aLocationInteger
		value:	aValueObject
		count:	self count
		units:	aTextureOrderedCollection.

	self
		sentValues:	aValueObject openGLSentValuesRudesheim.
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
