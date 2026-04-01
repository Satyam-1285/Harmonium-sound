import pygame
import sys
import os

def main():
    # 1. Initialize Pygame and its audio mixer
    pygame.init()
    pygame.mixer.init()

    # Set up a small display window (Pygame requires a window to detect key presses)
    screen = pygame.display.set_mode((400, 300))
    pygame.display.set_caption("🎹 PyKey Harmonium")
    
    # Fill the screen with a nice background color (e.g., Harmonium wood color)
    screen.fill((139, 69, 19)) 
    pygame.display.flip()

    # 2. Map computer keyboard keys to the Indian Classical notes (Sargam)
    # Using the middle row of the keyboard for ergonomics
    note_files = {
        pygame.K_a: "audio/sa.wav",
        pygame.K_s: "audio/re.wav",
        pygame.K_d: "audio/ga.wav",
        pygame.K_f: "audio/ma.wav",
        pygame.K_g: "audio/pa.wav",
        pygame.K_h: "audio/dha.wav",
        pygame.K_j: "audio/ni.wav",
        pygame.K_k: "audio/sa_high.wav"
    }

    # 3. Load the sounds into memory for instant playback
    sounds = {}
    for key, filepath in note_files.items():
        if os.path.exists(filepath):
            sounds[key] = pygame.mixer.Sound(filepath)
        else:
            print(f"⚠️ Warning: Could not find '{filepath}'. Please add this file.")

    print("\n" + "="*30)
    print("🎹 PyKey Harmonium is Ready!")
    print("="*30)
    print("Press A, S, D, F, G, H, J, K to play notes.")
    print("Press ESC to quit.")
    print("="*30 + "\n")

    # 4. The Main Event Loop
    running = True
    while running:
        for event in pygame.event.get():
            # Handle window close
            if event.type == pygame.QUIT:
                running = False
            
            # Handle key presses
            if event.type == pygame.KEYDOWN:
                if event.key == pygame.K_ESCAPE:
                    running = False
                elif event.key in sounds:
                    # Play the sound assigned to the pressed key
                    # Using max_time (optional) or letting it ring naturally
                    sounds[event.key].play()
                    
                    # Optional: Print the key being pressed for visual feedback
                    key_name = pygame.key.name(event.key).upper()
                    print(f"🎵 Note played via key: {key_name}")

    # Clean exit
    pygame.quit()
    sys.exit()

if __name__ == "__main__":
    main()
