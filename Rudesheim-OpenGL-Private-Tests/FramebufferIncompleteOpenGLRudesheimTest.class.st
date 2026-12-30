Class {
	#name : 'FramebufferIncompleteOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
FramebufferIncompleteOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error FramebufferIncomplete
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error FramebufferIncomplete.
]
