Class {
	#name : 'BufferTransferFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
BufferTransferFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error BufferTransferFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error BufferTransferFailed.
]
