Class {
	#name : 'FunctionsNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
FunctionsNativeOpenGLRudesheimTest >> testError [
	self
		assert:	Rudesheim OpenGL Native Functions error
		equals:	0.
]
