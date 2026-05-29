\version "2.24.0"

\header {
  title = "Lágrima (excerpt)"
  subtitle = "Opening — The Tear"
  composer = "Francisco Tárrega (1852–1909)"
  arranger = "Study edition with tablature and right-hand fingerings"
  tagline = "Public domain — prepared for Classical Guitar Companion"
}

#(set-global-staff-size 18)

% Right-hand fingerings (p = thumb, i = index, m = middle, a = ring)
% We use markup for clarity in both staff and tab

rh = #(define-music-function (parser location finger) (string?)
  #{ \markup \fontsize #-4 \italic #finger #})

global = {
  \key e \minor
  \time 3/4
  \tempo "Andante"
}

% === Accurate study excerpt (first 8 bars of the "Lágrima" motif) ===
% E minor, 3/4. The famous descending "tear" is in the top voice.
% Right-hand: p (thumb) on bass, i-m-a arpeggio on treble strings.
% This is a clean pedagogical reduction of the standard public-domain opening.

melody = \relative c'' {
  \global
  % 1: p on bass B, then i-m-a arpeggio with melody entering on top
  b4^\rh "p"  e8^\rh "i" g8^\rh "m" |
  % 2: the sigh / tear — held F# (top voice a finger)
  fis2^\rh "a" e4^\rh "m" |
  % 3-4: descending tear line B-A-G-F#-E
  b,4^\rh "p" a'8^\rh "i" g8^\rh "m" |
  fis2^\rh "a" e4^\rh "m" |
  % 5-6: repeat with slight variation
  b4^\rh "p" e8^\rh "i" g8^\rh "m" |
  fis4^\rh "a" e4^\rh "m" dis4^\rh "i" |
  % 7-8: resolution — open low E held (the teardrop lands)
  e2.^\rh "p" ~ |
  e2. |
  \bar "|."
}

bass = \relative c, {
  \global
  % Characteristic Tárrega bass: mostly root movement with pedal feel
  e,4 b' e, | a, e' a, | b, fis' b, | e, b' e, |
  e,4 b' e, | a, e' a, | b,2. ~ | b2. |
}

% Full guitar staff (melody + bass sounding together)
guitar = {
  \clef "G_8"
  << \melody \\ \bass >>
}

% Tablature (explicit strings for learning)
tab = \relative c, {
  \global
  % String 5 fret 2 = B bass; top voice mostly string 1
  <b' 5 2>4   <e' 1 0>8  <g 3 0>8 |
  <fis 1 2>2          <e 1 0>4 |
  <b, 5 2>4   <a' 2 0>8 <g 3 0>8 |
  <fis 1 2>2          <e 1 0>4 |
  <b' 5 2>4   <e' 1 0>8  <g 3 0>8 |
  <fis 1 2>4  <e 1 0>4   <dis 2 4>4 |
  <e,, 6 0>2. ~ |
  <e,, 6 0>2. |
}

\score {
  <<
    \new Staff \with {
      instrumentName = "Guitar"
      midiInstrument = "acoustic guitar (nylon)"
    } {
      \guitar
    }
    \new TabStaff \with {
      instrumentName = "Tab"
    } {
      \tab
    }
  >>
  \layout {
    \context {
      \Score
      \omit BarNumber
    }
  }
  \midi {
    \tempo 4 = 72
  }
}

\paper {
  top-margin = 15\mm
  bottom-margin = 15\mm
  left-margin = 15\mm
  right-margin = 15\mm
  system-system-spacing.basic-distance = 18
}

% Usage:
%   lilypond --pdf --png lagrima-opening.ly
% Produces lagrima-opening.pdf (beautiful print) and PNGs for the book.
% MIDI is also generated for audio examples.