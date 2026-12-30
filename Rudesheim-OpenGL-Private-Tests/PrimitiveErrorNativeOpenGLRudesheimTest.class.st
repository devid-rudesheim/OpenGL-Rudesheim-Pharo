Class {
	#name : 'PrimitiveErrorNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
PrimitiveErrorNativeOpenGLRudesheimTest >> testShouldSucceed [
	"an unknown capability leaves an error behind"
	Rudesheim OpenGL Native Error DrawFailed shouldSucceed.

	Rudesheim OpenGL Native Functions
		enable:	1.

	self
		should:
		[
			Rudesheim OpenGL Native Error DrawFailed shouldSucceed.
		]
		raise:	Rudesheim OpenGL Native Error DrawFailed.
]
