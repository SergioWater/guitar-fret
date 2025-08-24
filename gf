<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Interactive Guitar Fretboard</title>
    <style>
        /* --- General Body & Layout --- */
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #1e1e1e;
            color: #dcdcdc;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            margin: 0;
            padding: 2rem 1rem;
            min-height: 100vh;
            box-sizing: border-box;
        }

        .app-container {
            width: 100%;
            text-align: center;
        }

        h1 {
            color: #e0e0e0;
            font-weight: 300;
            letter-spacing: 1px;
            margin-bottom: 2rem;
            font-size: 2rem;
        }
        
        h1 strong {
            font-weight: 600;
            color: #4fc3f7;
        }

        /* --- (FIX) Wrapper to center fretboard & selectors --- */
        .fretboard-wrapper {
            display: inline-block; /* This makes the wrapper shrink to fit the content */
            text-align: left;      /* Resets text-align for children */
        }

        /* --- Fretboard Styles --- */
        .fretboard {
            display: flex;
            flex-direction: column;
            background: linear-gradient(90deg, #5d4037, #4e342e);
            border: 2px solid #3e2723;
            border-radius: 8px;
            padding: 20px 0; /* (FIX) Removed horizontal padding */
            box-shadow: 0 10px 20px rgba(0,0,0,0.4);
            overflow-x: auto; /* For responsiveness on small screens */
            width: fit-content; /* Makes the fretboard width based on its content */
        }

        .string {
            display: flex;
            align-items: center;
            position: relative;
        }

        .fret {
            box-sizing: border-box;
            width: 70px;
            height: 40px;
            border-right: 2px solid #a0a0a0;
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
            transition: all 0.2s ease-in-out;
        }

        /* Adjusting fret widths for realism */
        .fret:nth-child(1) { width: 25px; } /* Nut */
        .fret:nth-child(2) { width: 78px; }
        .fret:nth-child(3) { width: 74px; }
        .fret:nth-child(4) { width: 70px; }
        .fret:nth-child(5) { width: 67px; }
        .fret:nth-child(6) { width: 64px; }
        .fret:nth-child(7) { width: 61px; }
        .fret:nth-child(8) { width: 58px; }
        .fret:nth-child(9) { width: 55px; }
        .fret:nth-child(10) { width: 52px; }
        .fret:nth-child(11) { width: 50px; }
        .fret:nth-child(12) { width: 48px; }
        .fret:nth-child(13) { width: 46px; }
        .fret:nth-child(14) { width: 44px; }
        .fret:nth-child(15) { width: 42px; }
        .fret:nth-child(16) { width: 40px; }
        .fret:nth-child(17) { width: 38px; }
        .fret:nth-child(18) { width: 37px; }

        /* --- (CHANGE THIS) Adjusting fret widths for realism --- */
        .fret:nth-child(1) { width: 40px; } /* Nut - Increased from 25px */
        .fret:nth-child(2) { width: 78px; }
        /* ... other fret widths remain the same ... */

        /* --- (CHANGE THIS) Strings Visual --- */
        .string::after {
            content: '';
            position: absolute;
            /* Start the string from the new nut's right edge */
            left: 40px; /* Increased from 25px */
            /* End the string at the start of the last fret */
            right: 37px;
            top: 50%;
            transform: translateY(-50%);
            background-color: #c0c0c0;
            box-shadow: 0 1px 2px rgba(0,0,0,0.5);
            z-index: 1;
        }
        .fret.last-fret {
            border-right: none;
        }

        /* --- Fret Markers / Inlays --- */
        .fret .marker {
            position: absolute;
            width: 12px;
            height: 12px;
            background-color: #bcaaa4;
            border-radius: 50%;
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.3);
        }

        .fret.has-marker .marker {
            /* Markers are typically centered between strings 3 and 4 */
            top: -26px; 
        }

        .fret.has-double-marker .marker.top {
            /* Between strings 2 and 3 */
            top: -66px;
        }

        .fret.has-double-marker .marker.bottom {
            /* Between strings 4 and 5 */
            top: 14px;
        }

        /* --- (FIX) Strings Visual --- */
        .string::after {
            content: '';
            position: absolute;
            /* Start the string from the nut's right edge */
            left: 25px;
            /* End the string at the start of the last fret */
            right: 37px;
            top: 50%;
            transform: translateY(-50%);
            background-color: #c0c0c0;
            box-shadow: 0 1px 2px rgba(0,0,0,0.5);
            z-index: 1;
        }
        .string:nth-child(1)::after { height: 2.5px; } /* E */
        .string:nth-child(2)::after { height: 2.2px; } /* A */
        .string:nth-child(3)::after { height: 1.9px; } /* D */
        .string:nth-child(4)::after { height: 1.6px; } /* G */
        .string:nth-child(5)::after { height: 1.3px; } /* B */
        .string:nth-child(6)::after { height: 1.0px; } /* e */
        
        /* --- Note Display Styles --- */
        .note-display {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #000;
            font-weight: bold;
            font-size: 0.9rem;
            position: relative;
            z-index: 2;
            cursor: pointer;
            border: 2px solid transparent;
            opacity: 0;
            transform: scale(0.5);
            transition: all 0.2s ease-out;
        }

        .note-display.visible {
            opacity: 1;
            transform: scale(1);
        }
        
        /* Note Colors */
        .note-display.note-A  { background-color: #ff5252; border-color: #b71c1c; }
        .note-display.note-As { background-color: #ff4081; border-color: #880e4f; }
        .note-display.note-B  { background-color: #e040fb; border-color: #4a148c; }
        .note-display.note-C  { background-color: #7c4dff; border-color: #311b92; }
        .note-display.note-Cs { background-color: #536dfe; border-color: #1a237e; }
        .note-display.note-D  { background-color: #448aff; border-color: #0d47a1; }
        .note-display.note-Ds { background-color: #40c4ff; border-color: #01579b; }
        .note-display.note-E  { background-color: #18ffff; border-color: #006064; }
        .note-display.note-F  { background-color: #64ffda; border-color: #004d40; }
        .note-display.note-Fs { background-color: #69f0ae; border-color: #1b5e20; }
        .note-display.note-G  { background-color: #b2ff59; border-color: #33691e; }
        .note-display.note-Gs { background-color: #eeff41; border-color: #827717; }
        
        /* --- Note Selector Styles --- */
        .note-selector {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: center;
            padding: 1.5rem;
            background-color: #2a2a2a;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
            margin-top: 2rem; /* Added margin to separate from fretboard */
        }

        .note-button {
            padding: 10px 18px;
            border: 2px solid #555;
            background-color: #3c3c3c;
            color: #dcdcdc;
            font-size: 1rem;
            font-weight: 500;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.2s ease;
            user-select: none; /* Prevents text selection on click */
        }
        
        .note-button:hover {
            border-color: #aaa;
            background-color: #4a4a4a;
        }

        .note-button.selected {
            color: #000;
            font-weight: bold;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
        
        .note-button.note-A.selected  { background-color: #ff5252; border-color: #b71c1c; }
        .note-button.note-As.selected { background-color: #ff4081; border-color: #880e4f; }
        .note-button.note-B.selected  { background-color: #e040fb; border-color: #4a148c; }
        .note-button.note-C.selected  { background-color: #7c4dff; border-color: #311b92; }
        .note-button.note-Cs.selected { background-color: #536dfe; border-color: #1a237e; }
        .note-button.note-D.selected  { background-color: #448aff; border-color: #0d47a1; }
        .note-button.note-Ds.selected { background-color: #40c4ff; border-color: #01579b; }
        .note-button.note-E.selected  { background-color: #18ffff; border-color: #006064; }
        .note-button.note-F.selected  { background-color: #64ffda; border-color: #004d40; }
        .note-button.note-Fs.selected { background-color: #69f0ae; border-color: #1b5e20; }
        .note-button.note-G.selected  { background-color: #b2ff59; border-color: #33691e; }
        .note-button.note-Gs.selected { background-color: #eeff41; border-color: #827717; }

        .instructions {
            margin-top: 2rem;
            color: #888;
        }
    </style>
</head>
<body>

    <div class="app-container">
        <h1>Interactive <strong>Fretboard</strong></h1>

        <div class="fretboard-wrapper">
            <div id="fretboard-container" class="fretboard">
                </div>

            <div id="note-selector-container" class="note-selector">
                </div>
        </div>

        <p class="instructions"><strong>Click</strong> a note to show it. <strong>Right-click</strong> to add more notes. Click a selected note to remove it.</p>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            // --- CONFIGURATION ---
            const CONFIG = {
                tuning: ['E', 'A', 'D', 'G', 'B', 'E'].reverse(), // Reversed for top-to-bottom display
                fretCount: 17,
                notes: ['A', 'A#', 'B', 'C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#'],
                notesWithSharps: ['A', 'A#', 'B', 'C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#'],
                fretMarkers: [3, 5, 7, 9, 15, 17],
                doubleFretMarkers: [12]
            };

            // --- STATE ---
            let selectedNotes = new Set();

            // --- DOM ELEMENTS ---
            const fretboardContainer = document.getElementById('fretboard-container');
            const noteSelectorContainer = document.getElementById('note-selector-container');
            
            // --- NOTE MAPPING AND HELPERS ---
            const noteMap = {
                'A': 'A', 'A#': 'A♯', 'Bb': 'B♭', 'B': 'B', 'C': 'C', 
                'C#': 'C♯', 'Db': 'D♭', 'D': 'D', 'D#': 'D♯', 'Eb': 'E♭',
                'E': 'E', 'F': 'F', 'F#': 'F♯', 'Gb': 'G♭', 'G': 'G', 'G#': 'G♯', 'Ab': 'A♭'
            };

            const noteClassMap = {
                'A': 'A', 'A#': 'As', 'B': 'B', 'C': 'C', 'C#': 'Cs', 'D': 'D',
                'D#': 'Ds', 'E': 'E', 'F': 'F', 'F#': 'Fs', 'G': 'G', 'G#': 'Gs'
            };


            /**
             * Generates the entire fretboard grid.
             */
            function createFretboard() {
                fretboardContainer.innerHTML = ''; // Clear previous content for safety
                
                CONFIG.tuning.forEach((openNote, stringIndex) => {
                    const stringEl = document.createElement('div');
                    stringEl.classList.add('string');
                    
                    const openNoteIndex = CONFIG.notes.indexOf(openNote);

                    // Create frets for this string
                    for (let fret = 0; fret <= CONFIG.fretCount; fret++) {
                        const fretEl = document.createElement('div');
                        fretEl.classList.add('fret');
                        
                        const noteIndex = (openNoteIndex + fret) % CONFIG.notes.length;
                        const noteName = CONFIG.notes[noteIndex];
                        
                        fretEl.dataset.note = noteName;
                        fretEl.dataset.string = stringIndex;
                        fretEl.dataset.fret = fret;
                        
                        if (fret === 0) {
                            fretEl.classList.add('nut');
                        }
                        if (fret === CONFIG.fretCount) {
                            fretEl.classList.add('last-fret');
                        }
                        
                        // Add markers only for the G string (index 2) to avoid duplication
                        if (stringIndex === 2) { 
                            if (CONFIG.fretMarkers.includes(fret)) {
                                fretEl.classList.add('has-marker');
                                const marker = document.createElement('div');
                                marker.classList.add('marker');
                                fretEl.appendChild(marker);
                            }
                            if (CONFIG.doubleFretMarkers.includes(fret)) {
                                fretEl.classList.add('has-double-marker');
                                const markerTop = document.createElement('div');
                                markerTop.classList.add('marker', 'top');
                                fretEl.appendChild(markerTop);
                                const markerBottom = document.createElement('div');
                                markerBottom.classList.add('marker', 'bottom');
                                fretEl.appendChild(markerBottom);
                            }
                        }

                        // Create the element to display the note name
                        const noteDisplay = document.createElement('div');
                        noteDisplay.classList.add('note-display');
                        fretEl.appendChild(noteDisplay);
                        
                        stringEl.appendChild(fretEl);
                    }
                    fretboardContainer.appendChild(stringEl);
                });
            }

            /**
             * Creates the selectable note buttons at the bottom.
             */
            function createNoteSelectors() {
                noteSelectorContainer.innerHTML = ''; // Clear previous content
                
                CONFIG.notesWithSharps.forEach(note => {
                    const button = document.createElement('button');
                    button.classList.add('note-button');
                    button.dataset.note = note;
                    
                    const noteClassName = noteClassMap[note];
                    if (noteClassName) {
                        button.classList.add(`note-${noteClassName}`);
                    }
                    
                    // Use textContent for security and performance
                    button.textContent = noteMap[note] || note; 
                    noteSelectorContainer.appendChild(button);
                });
            }
            
            /**
             * Updates the visibility of notes on the fretboard based on the selectedNotes Set.
             */
            function updateFretboardView() {
                const allFretElements = document.querySelectorAll('.fret');
                allFretElements.forEach(fretEl => {
                    const noteName = fretEl.dataset.note;
                    const noteDisplay = fretEl.querySelector('.note-display');
                    
                    if (noteDisplay) {
                        if (selectedNotes.has(noteName)) {
                            // Display the note
                            noteDisplay.textContent = noteMap[noteName] || noteName;
                            const noteClassName = noteClassMap[noteName];
                            
                            // Clear old note classes before adding new one
                            noteDisplay.className = 'note-display'; // Reset
                            noteDisplay.classList.add(`note-${noteClassName}`);
                            noteDisplay.classList.add('visible');

                        } else {
                            // Hide the note
                            noteDisplay.classList.remove('visible');
                        }
                    }
                });
            }
            
            /**
             * Updates the visual state of the note selector buttons.
             */
            function updateSelectorView() {
                const allButtons = document.querySelectorAll('.note-button');
                allButtons.forEach(button => {
                    if (selectedNotes.has(button.dataset.note)) {
                        button.classList.add('selected');
                    } else {
                        button.classList.remove('selected');
                    }
                });
            }

            // --- EVENT HANDLERS ---
            function handleNoteSelection(event) {
                const button = event.target.closest('.note-button');
                if (!button) return;

                event.preventDefault(); // Prevents right-click menu
                
                const note = button.dataset.note;

                if (event.type === 'contextmenu') { // Right-click
                    // Toggle note without affecting others
                     if (selectedNotes.has(note)) {
                        selectedNotes.delete(note);
                    } else {
                        selectedNotes.add(note);
                    }
                } else { // Left-click
                    // If this is the only note selected, deselect it.
                    // Otherwise, make it the only selection.
                    if (selectedNotes.has(note) && selectedNotes.size === 1) {
                        selectedNotes.clear();
                    } else {
                        selectedNotes.clear();
                        selectedNotes.add(note);
                    }
                }
                
                updateFretboardView();
                updateSelectorView();
            }

            // --- INITIALIZATION ---
            function init() {
                createFretboard();
                createNoteSelectors();
                
                // Use event delegation for performance
                noteSelectorContainer.addEventListener('click', handleNoteSelection);
                noteSelectorContainer.addEventListener('contextmenu', handleNoteSelection);
            }

            // Let's go!
            init();
        });
    </script>
</body>
</html>
