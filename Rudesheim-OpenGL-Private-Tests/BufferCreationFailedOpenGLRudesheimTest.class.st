Class {
	#name : 'BufferCreationFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
BufferCreationFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error BufferCreationFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error BufferCreationFailed.
]
