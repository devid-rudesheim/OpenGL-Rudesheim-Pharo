Class {
	#name : 'BaselineOfRudesheimOpenGL',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfRudesheimOpenGL',
	#package : 'BaselineOfRudesheimOpenGL'
}

{ #category : 'baselines' }
BaselineOfRudesheimOpenGL class >> baseline: spec [
	<baseline>

	spec
		for:	#common
		do:
		[
			spec
				baseline:	'RudesheimKernel'
				with:
				[
					spec
						repository:	'github://devid-rudesheim/Kernel-Rudesheim-Pharo:main'.
				];
				package:	'Rudesheim-OpenGL-Private'
				with:
				[
					spec
						requires:	#( 'RudesheimKernel' ).
				];
				package:	'Rudesheim-OpenGL'
				with:
				[
					spec
						requires:	#( 'Rudesheim-OpenGL-Private' ).
				];
				package:	'Rudesheim-OpenGL-Private-Tests'
				with:
				[
					spec
						requires:	#( 'Rudesheim-OpenGL' ).
				];
				package:	'Rudesheim-OpenGL-Tests'
				with:
				[
					spec
						requires:	#( 'Rudesheim-OpenGL' ).
				];
				group:	#core
				with:	#( 'Rudesheim-OpenGL-Private' 'Rudesheim-OpenGL' );
				group:	#tests
				with:	#( 'Rudesheim-OpenGL-Private-Tests' 'Rudesheim-OpenGL-Tests' );
				group:	#default
				with:	#( #core ).
		].
]
