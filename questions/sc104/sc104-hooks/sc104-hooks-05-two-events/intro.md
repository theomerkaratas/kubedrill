One hook can listen to several events, separated by commas. A Job with a fixed name from the previous run would block the next one, which is what the delete policy `before-hook-creation` solves.
