Class {
	#name : 'ErrorNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ErrorNativeOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL Native Error ArgumentCountMismatch
		identicalTo:	ArgumentCountMismatchOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ArgumentTypeMismatch
		identicalTo:	ArgumentTypeMismatchOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error BufferTransferFailed
		identicalTo:	BufferTransferFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ContextCreationFailed
		identicalTo:	ContextCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error DrawFailed
		identicalTo:	DrawFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error FramebufferIncomplete
		identicalTo:	FramebufferIncompleteOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error FramebufferReadFailed
		identicalTo:	FramebufferReadFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error NotSupported
		identicalTo:	NotSupportedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ProgramCreationFailed
		identicalTo:	ProgramCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ProgramLinkFailed
		identicalTo:	ProgramLinkFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ShaderCreationFailed
		identicalTo:	ShaderCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ReleasedObject
		identicalTo:	ReleasedObjectOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ShaderCompileFailed
		identicalTo:	ShaderCompileFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error TextureCreationFailed
		identicalTo:	TextureCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error BufferCreationFailed
		identicalTo:	BufferCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error VertexOutOfRange
		identicalTo:	VertexOutOfRangeOpenGLRudesheim.
]
