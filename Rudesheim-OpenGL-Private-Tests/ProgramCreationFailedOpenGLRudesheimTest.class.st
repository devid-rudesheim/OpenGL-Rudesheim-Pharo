Class {
	#name : 'ProgramCreationFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ProgramCreationFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ProgramCreationFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ProgramCreationFailed.
]
