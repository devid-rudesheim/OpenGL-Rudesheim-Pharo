Class {
	#name : 'OSOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Unix-Private-Tests',
	#package : 'Rudesheim-OpenGL-Unix-Private-Tests'
}

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testActivateWithoutContext [
	self
		should:
		[
			OSOpenGLRudesheim
				activate:	ExternalAddress null.
		]
		raise:	Rudesheim OpenGL Native Error ContextCreationFailed.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testCurrentHandle [
	self
		assert:	OSOpenGLRudesheim currentHandle
		equals:	self context handles first.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testDestroyOfTheCurrentContext [
	|
		handle
	|

	handle := OSOpenGLRudesheim newOffscreenHandle.

	OSOpenGLRudesheim
		activate:	handle.

	OSOpenGLRudesheim
		destroy:	handle.

	self
		assert:	OSOpenGLRudesheim currentHandle isNull.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testNewOffscreenHandle [
	|
		handle
	|

	handle := OSOpenGLRudesheim newOffscreenHandle.

	self
		deny:	handle isNull.

	OSOpenGLRudesheim
		destroy:	handle.
]
