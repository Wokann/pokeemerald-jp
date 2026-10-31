"""Exercise the real JSON processor for world and facility wild encounters."""
from pathlib import Path
import copy
import json
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
JSONPROC = ROOT / "tools/jsonproc/jsonproc"
JSON_PATH = "src/data/wild_encounters.json"
TEMPLATES = {
    "src/data/wild_encounters.h": "src/data/wild_encounters.json.txt",
    "include/constants/wild_encounter.h": "src/data/wild_encounters.constants.json.txt",
}

@unittest.skipUnless(JSONPROC.is_file(), "build tools/jsonproc before running")
class WildEncounterGenerationTests(unittest.TestCase):
    def generate(self, data):
        work = ROOT / ".tmp/agent-work/tests"
        work.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="wild-encounter-generation-", dir=work) as directory:
            folder = Path(directory)
            (folder / JSON_PATH).parent.mkdir(parents=True)
            (folder / JSON_PATH).write_text(json.dumps(data))
            result = {}
            for output, template in TEMPLATES.items():
                (folder / template).write_bytes((ROOT / template).read_bytes())
                (folder / output).parent.mkdir(parents=True, exist_ok=True)
                subprocess.run([str(JSONPROC), JSON_PATH, template, output],
                               cwd=folder, check=True, capture_output=True)
                result[output] = (folder / output).read_text()
            return result

    def test_cold_generation_preserves_every_encounter_and_native_headers(self):
        data = json.loads((ROOT / JSON_PATH).read_text())
        generated = self.generate(data)
        for output, text in generated.items():
            self.assertEqual(text, (ROOT / output).read_text(), output)
        text = generated["src/data/wild_encounters.h"]
        suffixes = {"land_mons": "LandMons", "water_mons": "WaterMons",
                    "rock_smash_mons": "RockSmashMons", "fishing_mons": "FishingMons"}
        for group in data["wild_encounter_groups"]:
            self.assertRegex(text, r"\b" + re.escape(group["label"]) + r"\[\]")
            for encounter in group["encounters"]:
                for field, suffix in suffixes.items():
                    if field not in encounter:
                        continue
                    symbol = encounter["base_label"] + "_" + suffix
                    array = re.search(r"\b" + re.escape(symbol)
                                      + r"\[\][^=]*=\s*\{(.*?)\};", text, re.S)
                    self.assertIsNotNone(array, symbol)
                    actual = re.findall(r"\{\s*(\d+),\s*(\d+),\s*(SPECIES_\w+)\s*\}", array[1])
                    expected = [(str(mon["min_level"]), str(mon["max_level"]), mon["species"])
                                for mon in encounter[field]["mons"]]
                    self.assertEqual(actual, expected, symbol)

    def test_json_species_edits_reach_world_pyramid_and_pike(self):
        data = copy.deepcopy(json.loads((ROOT / JSON_PATH).read_text()))
        for group in data["wild_encounter_groups"]:
            group["encounters"][0]["land_mons"]["mons"][0]["species"] = "SPECIES_MEW"
        text = self.generate(data)["src/data/wild_encounters.h"]
        for group in data["wild_encounter_groups"]:
            symbol = group["encounters"][0]["base_label"] + "_LandMons"
            array = re.search(r"\b" + re.escape(symbol)
                              + r"\[\][^=]*=\s*\{(.*?)\};", text, re.S)
            self.assertIsNotNone(array, symbol)
            first = re.search(r"SPECIES_\w+", array[1])
            self.assertEqual(first[0], "SPECIES_MEW", symbol)

    def test_json_slot_probabilities_reach_generated_constants(self):
        data = copy.deepcopy(json.loads((ROOT / JSON_PATH).read_text()))
        rates = data["wild_encounter_groups"][0]["fields"][0]["encounter_rates"]
        self.assertEqual(rates[:2], [20, 20])
        rates[:2] = [19, 21]
        text = self.generate(data)["include/constants/wild_encounter.h"]
        self.assertIn("#define ENCOUNTER_CHANCE_LAND_MONS_SLOT_0 (19)", text)
        self.assertIn("#define ENCOUNTER_CHANCE_LAND_MONS_SLOT_1 (ENCOUNTER_CHANCE_LAND_MONS_SLOT_0 + 21)", text)

if __name__ == "__main__":
    unittest.main()
