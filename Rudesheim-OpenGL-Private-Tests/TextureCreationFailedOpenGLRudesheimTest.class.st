Class {
	#name : 'TextureCreationFailedOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
TextureCreationFailedOpenGLRudesheimTest >> testSignal [
	self
		should:
		[
			Rudesheim OpenGL Native Error TextureCreationFailed
				signal:	'reason'.
		]
		raise:	Rudesheim OpenGL Native Error TextureCreationFailed.
]
