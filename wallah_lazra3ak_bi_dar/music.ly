\version "2.25.29"

\include "arabic.ly"
\pointAndClickOff
\language "english"


date = #(strftime "%d-%m-%Y" (localtime (current-time)))

\header {
  title = "Wallah Lazra3ak Bi'Dar"
  subtitle = "For Hanoun Brass Band"
  tagline = \date
  composer = ""
  arranger = "arr. Simon Moushabeck"
  meter = "Hijaz"
}

\bookOutputName "wallah_lazra3ak_bi_dar"

\paper {
  #(set-paper-size "letter")
}

global = {
  \time 4/4
  \key d \hijaz
  \set Score.rehearsalMarkFormatter = #format-mark-box-alphabet
}

form = \markup \column {
  \line {
    \bold Form:
    "|:"
    \bold A \sub (maksum)
    \bold A' \sub (maksum)
    \bold B \sub (maksum)
    \bold B' \sub (chiftitelli)
    "[" \bold Taqasim \sub (chiftitelli) "]"
    ":|"
  }
}

aMelody = {
  \relative g'{
    \repeat unfold 2 {
      % highs		-	mids
      r8 g4 g8 g4 g4 |			% 13, 17	-	1, 5
      g4 g g8 fs ef4 |	 		% 14, 18	-	2, 6
      r8 fs g fs ef4 g8 fs |	% 15, 19	-	3, 7
      fs8 ef ef d ef2 |			% 16, 20	-	4, 8
    }
  }
}

aAccompaniment = {
  \relative g' {
    r8 g r g r4 g | 		% 1
    r2 g8 fs ef d |			% 2
    c1 |					% 3
    r2 fs8 g ef d |			% 4

    g2 r4 g4 |				% 5
    r2 bf8 a g fs |			% 6
    ef1 |					% 7
    r2 g8 a fs g |			% 8
  }
}

refrainMelody = {
  \relative g' {
    d4 ef d g | 				% 9
    fs8 g a4 a r | 				% 10
    g4_\markup \small "(chiftitelli)"
    a g a |					% 11
    g4 bf a8 g fs ef |			% 12
  }
}

refrainAccompaniment = {
  \relative g'{
    a1 ~ |					% 9
    a2. r4					% 10
    g4_\markup \small "(chiftitelli)"
    a g a |				% 11
    g4 bf a8 g fs ef |		% 12
  }
}

bMelody = {
  d8 d'4 d8 d4 d8 c |			% 13
  bf8 a bf a g2 |				% 14
  c4 c bf d8 c |				% 15
  bf8 a g fs ef2 |			% 16
}

bAccompaniment = {
  \relative bf' {
    % high	-	mid
    r8 bf8 ~ bf2 bf8 a |	% 29	-	25
    g2 g8 gf f e |			% 30	-	26
    ef1 |					% 31	-	27
    r2 r8
    fs8_\markup "1st x only"
    g a			% 32	-	28
  }
}

HighPart = \new Voice {
  \relative g' {
    \repeat segno 2 {
      \break \section \mark \markup \box \bold A
      \aAccompaniment

      \break
      \refrainAccompaniment

      \break \section \mark \markup \box \bold A'
      \aMelody

      \break
      \refrainMelody

      \break \section \mark \markup \box \bold B
      \repeat volta 2{
        \bMelody
      }

      \break \section \mark \markup \box \bold B'
      \repeat volta 2{
        \bAccompaniment
      }

      \break
      \refrainMelody
    }
    \bar "|." d4 r2. \fine
  }
}

aBass = {
  \repeat unfold 2 {
    d8 g4. g,4 g' 		| % 1, 5
    g,8 g'4. g,4 g' 	| % 2, 6
    c,8 c'4. c,4 c' 	| % 3, 7
    ef,2 fs4 ef			| % 4, 8
  }
}

refrainBass = {
  d8 g4. g,4 g' 		| % 09, 21
  d4 d'2.				| % 10, 22
  d,4 r2.				| % 11, 23
  g4 bf a8 g fs ef		| % 12, 24
}

bBass = {
  \relative d,{
    d'8 g4. g,4 g'	| % 25
    g,4 a bf b		| % 26
    c4 r c c'		| % 27
    bf4 g ef c		| % 28
  }
}

bPrimeBass = {
  \relative d{
    d4. g8 ~ g2 	| % 29
    g,2 g'2			| % 30
    c,,4. c'8 ~ c2	| % 31
    d,2 d'			| % 32
  }
}

BassPart = \new Voice {
  \relative g {
    \repeat segno 2 {
      \break \section \mark \markup \box \bold A
      \aBass

      \break
      \refrainBass

      \break \section \mark \markup \box \bold A'
      \aBass

      \break
      \refrainBass

      \break \section \mark \markup \box \bold B
      \repeat volta 2{
        \bBass
      }

      \break \section \mark \markup \box \bold B'
      \repeat volta 2{
        \bPrimeBass
      }

      \break
      \refrainBass
    }
    \bar "|." d4 r2. \fine
  }
}

MidPart = \new Voice {
  \relative g' {
    \repeat segno 2 {
      \break \section \mark \markup \box \bold A
      \aMelody

      \break
      \refrainMelody

      \break \section \mark \markup \box \bold A'
      \aAccompaniment

      \break
      \refrainAccompaniment

      \break \section \mark \markup \box \bold B
      \repeat volta 2{
        \bAccompaniment
      }

      \break \section \mark \markup \box \bold B'
      \repeat volta 2{
        \bMelody
      }

      \break
      \refrainAccompaniment
    }
    \bar "|." d4 r2. \fine
  }
}
