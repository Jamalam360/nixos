final: prev: {
  gnomeExtensions =
    prev.gnomeExtensions
    // {
      tiling-assistant = prev.gnomeExtensions.tiling-assistant.overrideAttrs (old: {
        patches = (old.patches or []) ++ [./tiling-assistant-maximized-popup.patch];
      });
    };
}
