Class {
	#name : 'ShaderCompileFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ShaderCompileFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error ShaderCompileFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error ShaderCompileFailed.
]
