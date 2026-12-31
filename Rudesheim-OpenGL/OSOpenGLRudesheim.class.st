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

{ #category : 'namespace' }
OSOpenGLRudesheim class >> Win [
	^ WinOpenGLRudesheim.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> activate: anExternalAddress [
	"a context that is current already keeps its surfaces, for example the one of a window"
	anExternalAddress isNull
		ifTrue:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:	'no current EGL context'.
		].

	self currentHandle = anExternalAddress
		ifTrue:
		[
			^ self.
		].

	self
		makeCurrent:	anExternalAddress
		display:	self newDisplay.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> bindOpenGL [
	"EGL_OPENGL_API"
	Rudesheim OpenGL Native EGLFunctions
		bindAPI:	16r30A2.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> configAttributes [
	"EGL_SURFACE_TYPE EGL_PBUFFER_BIT, EGL_RENDERABLE_TYPE EGL_OPENGL_BIT, EGL_NONE"
	^ #( 16r3033 1 16r3040 8 16r3038 ).
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> configOn: aDisplayExternalAddress [
	|
		attributes
		config
		count
	|

	attributes :=
		ByteArray
			new:	self configAttributes size * 4.

	self configAttributes
		withIndexDo:
		[ :each :index |
			attributes
				int32AtOffset:	( index - 1 ) * 4
				put:	each.
		].

	config :=
		ByteArray
			new:	8.

	count :=
		ByteArray
			new:	4.

	Rudesheim OpenGL Native EGLFunctions
		chooseConfig:	aDisplayExternalAddress
		attributes:	attributes
		config:	config
		size:	1
		count:	count.

	(
		count
			int32AtOffset:	0
	) = 0
		ifTrue:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:	'no EGL config'.
		].

	^ ExternalAddress
		fromAddress:
		(
			config
				unsignedLongLongAt:	1
		).
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> currentHandle [
	"EGL answers the context of the API that is bound, OpenGL ES unless said otherwise"
	self bindOpenGL.
	^ Rudesheim OpenGL Native EGLFunctions currentContext.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> destroy: anExternalAddress [
	|
		display
	|

	display := self newDisplay.

	self currentHandle = anExternalAddress
		ifTrue:
		[
			self
				makeCurrent:	ExternalAddress null
				display:	display.
		].

	Rudesheim OpenGL Native EGLFunctions
		destroyContext:	display
		context:	anExternalAddress.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> makeCurrent: anExternalAddress
display: aDisplayExternalAddress [
	(
		Rudesheim OpenGL Native EGLFunctions
			makeCurrent:	aDisplayExternalAddress
			draw:	ExternalAddress null
			read:	ExternalAddress null
			context:	anExternalAddress
	) = 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:
					'make current: 0x' ,
					(
						Rudesheim OpenGL Native EGLFunctions error
							printStringBase:	16
					).
		].
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> newDisplay [
	"EGL_PLATFORM_SURFACELESS_MESA; EGL answers the same display every time, and initializing it again does nothing"
	|
		display
	|

	display :=
		Rudesheim OpenGL Native EGLFunctions
			platformDisplay:	16r31DD
			native:	ExternalAddress null
			attributes:	ExternalAddress null.

	(
		Rudesheim OpenGL Native EGLFunctions
			initialize:	display
			major:	ExternalAddress null
			minor:	ExternalAddress null
	) = 1
		ifFalse:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:
					'no EGL display: 0x' ,
					(
						Rudesheim OpenGL Native EGLFunctions error
							printStringBase:	16
					).
		].

	^ display.
]

{ #category : 'invoking' }
OSOpenGLRudesheim class >> newOffscreenHandle [
	"a context without any surface, so no window system is needed"
	|
		display
		handle
	|

	display := self newDisplay.
	self bindOpenGL.

	handle :=
		Rudesheim OpenGL Native EGLFunctions
			createContext:	display
			config:
			(
				self
					configOn:	display
			)
			share:	ExternalAddress null
			attributes:	ExternalAddress null.

	handle isNull
		ifTrue:
		[
			Rudesheim OpenGL Native Error ContextCreationFailed
				signal:
					'create context: 0x' ,
					(
						Rudesheim OpenGL Native EGLFunctions error
							printStringBase:	16
					).
		].

	^ handle.
]
