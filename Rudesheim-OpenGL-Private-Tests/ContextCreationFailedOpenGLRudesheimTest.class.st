Class {
	#name : 'ContextCreationFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ContextCreationFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ContextCreationFailed.
]
