Class {
	#name : 'OSOpenGLRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-OpenGL-OS',
	#package : 'Rudesheim-OpenGL',
	#tag : 'OS'
}

{ #category : 'namespace' }
OSOpenGLRudesheim class >> Mac [
	^ MacOSOpenGLRudesheim.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> activate: anExternalAddress [
	Rudesheim OpenGL Native Error NotSupported
		signal:	'context activation on this platform'.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> currentHandle [
	^ Rudesheim OpenGL Native Error NotSupported
		signal:	'current context on this platform'.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> destroy: anExternalAddress [
	Rudesheim OpenGL Native Error NotSupported
		signal:	'context destruction on this platform'.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> newOffscreenHandle [
	^ Rudesheim OpenGL Native Error NotSupported
		signal:	'offscreen context on this platform'.
]
