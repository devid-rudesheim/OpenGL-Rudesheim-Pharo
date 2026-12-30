Class {
	#name : 'ProgramLinkFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ProgramLinkFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ProgramLinkFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ProgramLinkFailed.
]
