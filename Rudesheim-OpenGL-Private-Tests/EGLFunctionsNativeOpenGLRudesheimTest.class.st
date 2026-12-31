Class {
	#name : 'EGLFunctionsNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
EGLFunctionsNativeOpenGLRudesheimTest >> testError [
	OSPlatform current isUnix
		ifFalse:
		[
			^ self skip.
		].

	self
		assert:	Rudesheim OpenGL Native EGLFunctions error
		equals:	16r3000.
]
