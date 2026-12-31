Class {
	#name : 'BaselineOfRudesheimOpenGL',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfRudesheimOpenGL',
	#package : 'BaselineOfRudesheimOpenGL'
}

{ #category : 'baselines' }
BaselineOfRudesheimOpenGL >> baseline: spec [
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
						repository:	'github://devid-rudesheim/Kernel-Rudesheim-Pharo:develop'.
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
				package:	'Rudesheim-OpenGL-MacOS-Private-Tests'
				with:
				[
					spec
						requires:	#( 'Rudesheim-OpenGL-Private-Tests' ).
				];
				package:	'Rudesheim-OpenGL-Unix-Private-Tests'
				with:
				[
					spec
						requires:	#( 'Rudesheim-OpenGL-Private-Tests' ).
				];
				group:	#core
				with:	#( 'Rudesheim-OpenGL-Private' 'Rudesheim-OpenGL' );
				group:	#tests
				with:	#( 'Rudesheim-OpenGL-Private-Tests' 'Rudesheim-OpenGL-Tests' );
				group:	'macos-tests'
				with:	#( #tests 'Rudesheim-OpenGL-MacOS-Private-Tests' );
				group:	'unix-tests'
				with:	#( #tests 'Rudesheim-OpenGL-Unix-Private-Tests' );
				group:	#default
				with:	#( #core ).
		].
]
