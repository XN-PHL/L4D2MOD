# User Runtime Test R29

Automated static/build/load gates do not replace these five gameplay observations:

1. Right Dash with a Tank in the forward 180-degree hemisphere, left and right offsets: Tank moves along +locked dash direction; player recoils along -locked dash direction.
2. Tank behind the terminal plane: no terminal heavy transaction.
3. Charger in the forward 180-degree hemisphere: launch and recoil use the same locked direction pair.
4. Charger behind: no terminal heavy transaction.
5. A Common stalls Right movement, but a Heavy remains forward within 224 hull-gap range: terminal compensation resolves once.

Expected logs include direction_locked, immediate_gate, terminal_primary, and heavy_player_recoil_final_owner.
