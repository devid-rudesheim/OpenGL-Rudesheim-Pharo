Class {
	#name : 'ArgumentTypeMismatchOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ArgumentTypeMismatchOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ArgumentTypeMismatch
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ArgumentTypeMismatch.
]
