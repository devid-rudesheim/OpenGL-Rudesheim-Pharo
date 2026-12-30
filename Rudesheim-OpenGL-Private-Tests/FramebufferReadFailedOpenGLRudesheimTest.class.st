Class {
	#name : 'FramebufferReadFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
FramebufferReadFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error FramebufferReadFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error FramebufferReadFailed.
]
