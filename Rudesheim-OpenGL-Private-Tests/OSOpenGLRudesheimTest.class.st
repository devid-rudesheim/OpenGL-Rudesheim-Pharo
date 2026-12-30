Class {
	#name : 'OSOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testUnsupportedPlatform [
	self
		should:
		[
			OSOpenGLRudesheim newOffscreenHandle.
		]
		raise:	Rudesheim OpenGL Native Error NotSupported.
]
