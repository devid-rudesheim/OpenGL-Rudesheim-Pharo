Class {
	#name : 'ArgumentCountMismatchOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ArgumentCountMismatchOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ArgumentCountMismatch
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ArgumentCountMismatch.
]
