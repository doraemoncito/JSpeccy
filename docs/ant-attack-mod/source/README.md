# Hormigas source disassembly

The unmodified source is `Hormigas (Microbyte).tzx` at the repository root. The final standard-speed block contains the machine-code payload loaded at `$5C00`; the TZX wrapper remains the authoritative source.

| Artifact | Description | SHA-256 |
|---|---|---|
| `hormigas-original.bin` | Extracted 0xA400-byte payload | `923c802f4a76d62db6a0c801cf93538686b926369b61fe48a10fd64d18000fcd` |
| `hormigas-original.asm` | Linear `z80dasm` listing, `$5C00-$FFFF` | `55a6597021a0f66ab177f5068168d9f41131e52237739b0f4fe935ea2beda741` |
| `Hormigas (Microbyte).tzx` | Original tape source | `2823e843c22dab22321cf21e30f128fed7ad77825a366ec8f6d818c8bdc5b28c` |

Regenerate the raw payload from the TZX with:

```sh
python3 scripts/map_extractors/hormigas_tzx.py --output docs/ant-attack-mod/source/hormigas-original.bin --force
```

Regenerate the annotated listing inside the devcontainer with:

```sh
docker run --rm -v "$PWD:/workspace" --workdir /workspace jspeccy-zx-devcontainer:local \
  z80dasm -a -l -t -g 0x5C00 \
  -o docs/ant-attack-mod/source/hormigas-original.asm \
  docs/ant-attack-mod/source/hormigas-original.bin
```

The listing is a linear disassembly of a mixed code/data image, not a fully analyzed source reconstruction. `z80dasm` warns about self-modifying code and instructions outside 8080 compatibility; labels and apparent instructions inside embedded data must be checked against runtime traces before patching.