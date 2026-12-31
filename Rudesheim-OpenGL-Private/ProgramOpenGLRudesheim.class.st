Class {
	#name : 'ProgramOpenGLRudesheim',
	#superclass : 'HandleNativeOpenGLRudesheim',
	#instVars : [
		'parameters',
		'locations'
	],
	#category : 'Rudesheim-OpenGL-Private-Objects',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Objects'
}

{ #category : 'instance creation' }
ProgramOpenGLRudesheim class >> context: aContextOpenGLRudesheim
vertex: aVertexString
fragment: aFragmentString
uniformTypes: aUniformsSequenceableCollection
attributeTypes: anAttributesSequenceableCollection [
	"the arguments of a draw are the uniforms followed by the attributes"
	|
		parameters
		program
		shaders
		status
	|

	parameters :=
	(
		aUniformsSequenceableCollection asArray
			collect:
			[ :each |
				each asUniform.
			]
	) ,
	(
		anAttributesSequenceableCollection asArray
			collect:
			[ :each |
				each asAttribute.
			]
	).

	aContextOpenGLRudesheim activate.
	shaders := OrderedCollection new.
	program := self basicNew.

	program
		setContext:	aContextOpenGLRudesheim
		name:	Rudesheim OpenGL Native Functions createProgram.

	program name = 0
		ifTrue:
		[
			Rudesheim OpenGL Native Error ProgramCreationFailed
				signal:	'no program'.
		].

	[
		shaders
			add:
			(
				Rudesheim OpenGL Shader
					context:	aContextOpenGLRudesheim
					kind:	35633
					source:
					(
						self
							source:	aVertexString
							declarations:
							(
								parameters
									collect:
									[ :each |
										each vertexDeclaration.
									]
							)
					)
			).

		shaders
			add:
			(
				Rudesheim OpenGL Shader
					context:	aContextOpenGLRudesheim
					kind:	35632
					source:
					(
						self
							source:	aFragmentString
							declarations:
							(
								parameters
									collect:
									[ :each |
										each fragmentDeclaration.
									]
							)
					)
			).

		shaders
			do:
			[ :each |
				Rudesheim OpenGL Native Functions
					attachShader:	program name
					shader:	each name.
			].

		Rudesheim OpenGL Native Functions
			linkProgram:	program name.

		status :=
			ByteArray
				new:	4.

		Rudesheim OpenGL Native Functions
			program:	program name
			parameter:	35714
			value:	status.

		(
			status
				signedLongAt:	1
		) = 0
			ifTrue:
			[
				|
					log
				|

				log :=
					Rudesheim OpenGL BuildLog
						programNamed:	program name.

				program releaseRudesheim.

				Rudesheim OpenGL Native Error ProgramLinkFailed
					signal:	log.
			].
	]
		ensure:
		[
			shaders
				do:
				[ :each |
					each releaseRudesheim.
				].
		].

	program
		setParameters:	parameters
		locations:
		(
			parameters
				collect:
				[ :each |
					each
						locationIn:	program name.
				]
		).

	^ program.
]

{ #category : 'releasing' }
ProgramOpenGLRudesheim class >> newDeletionOfName: aNameInteger [
	^
	[
		Rudesheim OpenGL Native Functions
			deleteProgram:	aNameInteger.
	].
]

{ #category : 'accessing' }
ProgramOpenGLRudesheim class >> source: aBodyString
declarations: aDeclarationsSequenceableCollection [
	^ String
		streamContents:
		[ :stream |
			stream
				<< '#version 120';
				lf.

			aDeclarationsSequenceableCollection
				do:
				[ :each |
					stream << each.
				].

			stream
				<< '#line 1';
				lf;
				<< aBodyString.
		].
]

{ #category : 'drawing' }
ProgramOpenGLRudesheim >> draw: aModeDrawModeOpenGLRudesheim
elements: anElementsObject
arguments: anArgumentsSequenceableCollection [
	|
		arguments
		vertexCount
		textures
	|

	arguments := anArgumentsSequenceableCollection asArray.

	arguments size = self parameters size
		ifFalse:
		[
			Rudesheim OpenGL Native Error ArgumentCountMismatch
				signal:	self parameters size printString , ' arguments are needed, not ' , arguments size printString.
		].

	vertexCount := anElementsObject openGLVertexCountRudesheim.
	textures := OrderedCollection new.

	Rudesheim OpenGL Native Functions
		useProgram:	self name.

	[
		self parameters
			withIndexDo:
			[ :each :index |
				each
					apply:
					(
						arguments
							at:	index
					)
					location:
					(
						self locations
							at:	index
					)
					vertexCount:	vertexCount
					units:	textures.
			].

		anElementsObject
			openGLDrawRudesheim:	aModeDrawModeOpenGLRudesheim code.

		Rudesheim OpenGL Native Error DrawFailed shouldSucceed.
	]
		ensure:
		[
			self parameters
				withIndexDo:
				[ :each :index |
					each
						disableAt:
						(
							self locations
								at:	index
						).
				].
		].
]

{ #category : 'accessing' }
ProgramOpenGLRudesheim >> locations [
	^ locations.
]

{ #category : 'accessing' }
ProgramOpenGLRudesheim >> parameters [
	^ parameters.
]

{ #category : 'initialization' }
ProgramOpenGLRudesheim >> setParameters: aParametersSequenceableCollection
locations: aLocationsSequenceableCollection [
	parameters := aParametersSequenceableCollection.
	locations := aLocationsSequenceableCollection.
]
