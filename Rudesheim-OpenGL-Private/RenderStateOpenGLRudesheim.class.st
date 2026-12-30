Class {
	#name : 'RenderStateOpenGLRudesheim',
	#superclass : 'Object',
	#instVars : [
		'capabilities',
		'depthMask',
		'culledFaces',
		'frontFace'
	],
	#category : 'Rudesheim-OpenGL-Private-Defines',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Defines'
}

{ #category : 'instance creation' }
RenderStateOpenGLRudesheim class >> default [
	^ self basicNew.
]

{ #category : 'drawing' }
RenderStateOpenGLRudesheim >> apply [
	"sets everything it covers, so that nothing is left from an earlier draw"
	#( 2929 2884 3042 )
		do:
		[ :each |
			Rudesheim OpenGL Native Functions
				disable:	each.
		].

	self capabilities
		do:
		[ :each |
			Rudesheim OpenGL Native Functions
				enable:	each.
		].

	Rudesheim OpenGL Native Functions
		depthFunction:	515.

	Rudesheim OpenGL Native Functions
		depthMask:	self depthMask.

	Rudesheim OpenGL Native Functions
		frontFace:	self frontFace.

	self culledFaces
		do:
		[ :each |
			Rudesheim OpenGL Native Functions
				cullFace:	each.
		].

	Rudesheim OpenGL Native Functions
		blendSource:	770
		destination:	771.
]

{ #category : 'converting' }
RenderStateOpenGLRudesheim >> blending [
	^ self
		withCapability:	3042.
]

{ #category : 'accessing' }
RenderStateOpenGLRudesheim >> capabilities [
	^ capabilities
		ifNil:
		[
			capabilities := self defaultCapabilities.
		].
]

{ #category : 'accessing' }
RenderStateOpenGLRudesheim >> culledFaces [
	^ culledFaces
		ifNil:
		[
			culledFaces := self defaultCulledFaces.
		].
]

{ #category : 'converting' }
RenderStateOpenGLRudesheim >> cullingBackFaces [
	|
		state
	|

	state :=
		self
			withCapability:	2884.

	state
		setCulledFaces:
		{
			1029
		}.

	^ state.
]

{ #category : 'converting' }
RenderStateOpenGLRudesheim >> cullingFrontFaces [
	|
		state
	|

	state :=
		self
			withCapability:	2884.

	state
		setCulledFaces:
		{
			1028
		}.

	^ state.
]

{ #category : 'accessing' }
RenderStateOpenGLRudesheim >> defaultCapabilities [
	^ #(  ).
]

{ #category : 'accessing' }
RenderStateOpenGLRudesheim >> defaultCulledFaces [
	^ #(  ).
]

{ #category : 'accessing' }
RenderStateOpenGLRudesheim >> defaultDepthMask [
	^ 1.
]

{ #category : 'accessing' }
RenderStateOpenGLRudesheim >> defaultFrontFace [
	^ 2305.
]

{ #category : 'accessing' }
RenderStateOpenGLRudesheim >> depthMask [
	^ depthMask
		ifNil:
		[
			depthMask := self defaultDepthMask.
		].
]

{ #category : 'converting' }
RenderStateOpenGLRudesheim >> depthReadOnly [
	|
		state
	|

	state := self copy.

	state
		setDepthMask:	0.

	^ state.
]

{ #category : 'converting' }
RenderStateOpenGLRudesheim >> depthTested [
	^ self
		withCapability:	2929.
]

{ #category : 'accessing' }
RenderStateOpenGLRudesheim >> frontFace [
	^ frontFace
		ifNil:
		[
			frontFace := self defaultFrontFace.
		].
]

{ #category : 'converting' }
RenderStateOpenGLRudesheim >> frontFaceClockwise [
	|
		state
	|

	state := self copy.

	state
		setFrontFace:	2304.

	^ state.
]

{ #category : 'initialization' }
RenderStateOpenGLRudesheim >> setCapabilities: aCapabilitiesSequenceableCollection [
	capabilities := aCapabilitiesSequenceableCollection.
]

{ #category : 'initialization' }
RenderStateOpenGLRudesheim >> setCulledFaces: aFacesSequenceableCollection [
	culledFaces := aFacesSequenceableCollection.
]

{ #category : 'initialization' }
RenderStateOpenGLRudesheim >> setDepthMask: aMaskInteger [
	depthMask := aMaskInteger.
]

{ #category : 'initialization' }
RenderStateOpenGLRudesheim >> setFrontFace: aFaceInteger [
	frontFace := aFaceInteger.
]

{ #category : 'converting' }
RenderStateOpenGLRudesheim >> withCapability: aCapabilityInteger [
	|
		state
	|

	state := self copy.

	state
		setCapabilities:
		(
			self capabilities
				copyWithout:	aCapabilityInteger
		) ,
		{
			aCapabilityInteger
		}.

	^ state.
]
