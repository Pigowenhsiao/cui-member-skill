# /// script
# dependencies = [
#     "python-dotenv",
#     "numpy",
# ]
# ///

import os
import sys
import unittest
from types import ModuleType, SimpleNamespace
from unittest.mock import Mock, patch

import numpy as np

import skills.transcribe as transcribe


class LocalWhisperDeviceTests(unittest.TestCase):
    def test_local_backend_uses_cuda_by_default(self):
        model = Mock()
        model.transcribe.return_value = (
            iter([SimpleNamespace(start=0.0, end=1.0, text="測試")]),
            SimpleNamespace(language="zh", language_probability=0.99),
        )
        faster_whisper = ModuleType("faster_whisper")
        whisper_model = Mock(return_value=model)
        setattr(faster_whisper, "WhisperModel", whisper_model)

        with (
            patch.dict(os.environ),
            patch.dict(sys.modules, {"faster_whisper": faster_whisper}),
            patch.object(transcribe, "get_audio_duration", return_value=1.0),
            patch.object(
                transcribe.subprocess,
                "run",
                return_value=SimpleNamespace(stdout=b"\x00\x00\x00\x00"),
            ),
        ):
            os.environ.pop("WHISPER_DEVICE", None)
            os.environ.pop("WHISPER_COMPUTE_TYPE", None)
            result = transcribe.transcribe_local("audio.mp3")

        whisper_model.assert_called_once_with(
            "medium", device="cuda", compute_type="float16"
        )
        self.assertTrue(result)

    def test_local_backend_decodes_audio_to_waveform_before_transcribing(self):
        model = Mock()
        model.transcribe.return_value = (
            iter([]),
            SimpleNamespace(language="zh", language_probability=0.99),
        )
        faster_whisper = ModuleType("faster_whisper")
        whisper_model = Mock(return_value=model)
        setattr(faster_whisper, "WhisperModel", whisper_model)
        samples = np.array([0.25, -0.5], dtype=np.float32)
        ffmpeg_result = SimpleNamespace(stdout=samples.tobytes())

        with (
            patch.dict(os.environ),
            patch.dict(sys.modules, {"faster_whisper": faster_whisper}),
            patch.object(transcribe, "get_audio_duration", return_value=1.0),
            patch.object(
                transcribe.subprocess, "run", return_value=ffmpeg_result
            ) as ffmpeg_run,
        ):
            os.environ.pop("WHISPER_DEVICE", None)
            os.environ.pop("WHISPER_COMPUTE_TYPE", None)
            transcribe.transcribe_local("audio.mp3")

        self.assertEqual(ffmpeg_run.call_args.args[0][0], "ffmpeg")
        self.assertEqual(ffmpeg_run.call_args.args[0][-1], "pipe:1")
        np.testing.assert_array_equal(model.transcribe.call_args.args[0], samples)


if __name__ == "__main__":
    _ = unittest.main()
