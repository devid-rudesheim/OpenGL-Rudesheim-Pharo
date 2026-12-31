Class {
	#name : 'ErrorNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
ErrorNativeOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL Native Error ArgumentCountMismatch name
		equals:	#ArgumentCountMismatchOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ArgumentTypeMismatch name
		equals:	#ArgumentTypeMismatchOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error BufferTransferFailed name
		equals:	#BufferTransferFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ContextCreationFailed name
		equals:	#ContextCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error DrawFailed name
		equals:	#DrawFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error FramebufferIncomplete name
		equals:	#FramebufferIncompleteOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error FramebufferReadFailed name
		equals:	#FramebufferReadFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error NotSupported name
		equals:	#NotSupportedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ProgramCreationFailed name
		equals:	#ProgramCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ProgramLinkFailed name
		equals:	#ProgramLinkFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ShaderCreationFailed name
		equals:	#ShaderCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ReleasedObject name
		equals:	#ReleasedObjectOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error ShaderCompileFailed name
		equals:	#ShaderCompileFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error TextureCreationFailed name
		equals:	#TextureCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error BufferCreationFailed name
		equals:	#BufferCreationFailedOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Error VertexOutOfRange name
		equals:	#VertexOutOfRangeOpenGLRudesheim.
]
