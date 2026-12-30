Class {
	#name : 'NotSupportedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
NotSupportedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error NotSupported
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error NotSupported.
]
