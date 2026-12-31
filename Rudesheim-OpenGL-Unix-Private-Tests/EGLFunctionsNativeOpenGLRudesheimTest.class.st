Class {
	#name : 'EGLFunctionsNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Unix-Private-Tests',
	#package : 'Rudesheim-OpenGL-Unix-Private-Tests'
}

{ #category : 'tests' }
EGLFunctionsNativeOpenGLRudesheimTest >> testError [
	self
		assert:	Rudesheim OpenGL Native EGLFunctions error
		equals:	16r3000.
]
