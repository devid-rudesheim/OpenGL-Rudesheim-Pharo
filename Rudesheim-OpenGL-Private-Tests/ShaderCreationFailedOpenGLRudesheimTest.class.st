Class {
	#name : 'ShaderCreationFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ShaderCreationFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ShaderCreationFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ShaderCreationFailed.
]
