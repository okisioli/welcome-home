# Subtitle workflow

## Video intake and archiving

- **YouTube links:** Pass the supplied URL directly to `yt-dlp` as the first step. Use `yt-dlp` for the title and metadata, and run `yt-dlp --no-playlist --skip-download --list-subs "<URL>"` to check both uploaded subtitles and automatic captions. Use the `yt-dlp` results to determine availability, even if the YouTube page or web search fails.
- **Every supported video link means download and subtitle.** Accept YouTube links and links to other sites supported by `yt-dlp`. Check the platform's subtitle tracks, then download the video and retrieve any qualifying captions. Follow the source priorities below for uncovered passages. Proceed without asking the user to select a workflow.
- Use the user's archive destination when specified. Otherwise use `C:\Users\olive\Videos\Music\Clips` for music clips, `C:\Users\olive\Videos\Music\Live` for live music performances, and the project's `outputs/` folder for other videos. Request sandbox approval when the download or archive writes require it.
- **Default subtitle formats:** Use ASS (.ass) with word-by-word karaoke highlighting for tracks that preserve the original spoken or sung language for any source language, including songs, music videos, live performances, trailers, and mixed-language originals. Include an original-language ASS whenever reliable wording and word timing can be recovered. Deliver tracks containing translated text as plain SRT (.srt), including mixed tracks that retain original lyrics alongside translated dialogue. Follow explicitly requested formats.
- **Platform caption downloads:** Retrieve qualifying captions in a format that preserves the available timing detail. Convert or adapt them to the requested output formats and use the downloaded video's final filename for the sidecars.
- **Make every saved subtitle file hidden.** Set the Windows Hidden file attribute on each ASS and SRT file, including downloaded and generated tracks. Preserve the exact filename and verify the attribute on each saved copy.

## Source and transcription

- Verify the source language; assume English absent other evidence. Cyrillic alone does not distinguish Ukrainian from Russian.
- When speech sounds Russian or Ukrainian, treat both languages as plausible from the outset, including a roughly even mix. Assess representative passages across the whole recording and across speakers before assigning a source language. Use location and other context as clues, and compare uncertain passages in both languages when transcribing. Preserve each speaker’s wording and code-switching in the original track.
- For every media type, including movie/game trailers and songs, use the platform's video title and metadata as context for transcription and translation. Infer the subject, franchise, setting, and relevant terminology when reasonably clear. Preserve authoritative subtitle wording and avoid guessing unclear dialogue.
- **Use platform captions first.** Prefer uploaded or manually authored captions in the original language. Preserve their wording and timing, subject to the trailer rule below, and translate missing output languages directly from their text.
- **Auto-generated captions:** where manual captions are unavailable, use reliable auto-generated captions. For non-song YouTube videos, check the English auto-generated track and use it for wording and timing where it accurately captures the speech. For songs, use auto-generated captions only where they reliably capture the original sung words. Combine short fragments into readable cues aligned to their original timing.
- **Pasted lyrics:** A paste from a lyrics site may include page layout text and related content, such as navigation, ads, song recommendations, credits, or commentary. Keep the performed lyrics in order, discard the surrounding page material, and apply the ad-lib rule below. Use section headings and singer labels only as alignment context.
- **Lyrics source priority for songs with missing or incomplete platform captions:**
  1. Look for published original-language lyrics using the artist, title, and version. Use a reliable match to the recording.
  2. If no reliable match is available, ask the user to supply the original-language lyrics or a link to them.
  3. If the user cannot provide lyrics or asks to proceed without them, use speech-to-text on the downloaded recording.
  Take cue timing from the actual performance in all three cases.
- **Speech-to-text for non-song media:** automatically transcribe passages without usable platform captions from the downloaded video's audio. Translate from the authoritative caption or transcript into the applicable output languages.
- **Unclear speech-to-text:** review recognition errors. If a spoken or sung passage is audible and its timing can be identified, but its wording cannot be recovered reliably, leave an empty cue with the passage's start and end times for manual editing. Carry the empty cue and its timing into each output track. Keep the text field empty. Where an isolated word is unclear and the surrounding line remains intelligible, keep the intelligible wording. Add empty cues only for audible speech or vocals with identifiable timings.

## Audio and special cases

- **Talent-show clips with a song and spoken exchanges (such as America's Got Talent or The X Factor):** when the spoken and sung sections can be reliably distinguished, default to one Czech SRT that translates the judges' and contestant's spoken exchanges before and after the performance into Czech and keeps the performed lyrics in their original language. Use this mixed Czech track in place of separate translation tracks. Also deliver an original-language ASS whenever reliable wording and word timing can be recovered. Apply the same caption priority and speech-to-text fallback.
- Use audio from the archived video when transcription is needed. If a transcription service requires a separate audio file, extract it with FFmpeg, preferably as M4A or audio-only MP4.
- Workflow network access is pre-approved. Request tool permissions without separate chat confirmation. If sandbox networking blocks extraction, retry once with expanded permissions. Respect denials; if access or processing still fails, stop and ask before a workaround.
- **Trailers:** subtitle spoken dialogue and narration; omit background-song lyrics, even from uploaded subtitles. If lyrics are explicitly included, retain their original wording in every track and never translate them; italics are optional. This overrides direct delivery of unchanged subtitles.
- **Live songs:** time subtitles to the actual live performance, including its pacing, repetitions, omissions, and order. Preserve captioned crowd interaction and include clear spoken extras where practical. Translate included extras into the same output languages.

## Output languages

Explicitly requested languages override these defaults. Otherwise, always include the original language:

| Media | Default tracks |
| --- | --- |
| Songs, music videos, and live songs | Original only |
| Trailers and all other or unspecified media | Original, Czech, Slovak |
| Russian, Ukrainian, or mixed Russian/Ukrainian sources, including songs | Original, English, Czech, Slovak |

- Translate each target directly from the authoritative source, preserving meaning, tone, and imagery. Keep source wording unchanged.
- English should be natural and idiomatic. Czech/Slovak may favor related Slavic vocabulary and structure where natural; meaning, grammar, and readability take precedence over literalness and false friends.

## Naming and delivery

- For a song, set a new chat's name to `Artist - Song Title` when the artist and track are identifiable from platform metadata.

- Replace only the target media filename's final extension with `.xy.ass` for ASS or `.xy.srt` for SRT. Preserve every remaining character and space exactly; never clean up the filename or add anything else. Use lowercase language codes: `uk`, `ru`, `en`, `cz` for Czech, `sk`, or the appropriate two-letter code for another source language. Verify an exact basename match before delivery.
- Use the final video filename reported by `yt-dlp` to name and verify the subtitle files.
- Align every track to the same performed passages; segment for readability and verify timing and translation consistency.
- **Cue starts:** set the start time at the audible onset of the first word or sung syllable in the cue. Avoid showing a cue early during an instrumental lead-in, pause, or preceding line. Check uncertain starts against the actual audio, especially after breaks and when a new speaker or singer enters. Apply the same start times to matching translation cues.
- **Word timing for ASS:** Keep the full cue visible while highlighting each word at its audible onset. Use reliable source word timings when available. Otherwise, align the verified text to the recording and check uncertain timing against the audio. Use platform captions for wording and cue boundaries where applicable, and use audio alignment to add word timing. Apply the same rule to sung lyrics and spoken dialogue.
- For very fast or overlapping dialogue, prioritize readability and comprehension over exact word-by-word timing in transcripts and translations. Group short exchanges into movie-style cues, adjust end times where practical for reading time, and condense wording where needed while preserving meaning, tone, and speaker turns.
- **Music video lyric cues:** Prefer short, single-line cues. Split a longer lyric at a natural sung phrase boundary when each part has enough time to read. Use two lines when keeping the phrase together better fits the performance or improves readability.
- **Lyric wording and punctuation:** use the available, verified lyrics verbatim and preserve the performed order. For every lyric cue, including source captions, transcribed lyrics, and translations, remove any period at the end of the cue. Internal commas and commas at line breaks within a cue are allowed. Apply this formatting without changing the source words.
- **Background ad-libs:** Omit brief, faint interjections or mumbles that add little to the lyric, such as a buried “yeah” or “uh” behind the lead vocal. Check the recording when the lyric source puts words in parentheses, and keep clearly audible lines, call-and-response, and ad-libs that carry meaning or form part of the hook. Apply this rule to every lyric track, including reused captions and translations.
- **Repeated lyrics:** In ASS, give each audible repetition its own timed cue so word highlighting follows every repetition. In SRT, when the same lyric line repeats several times in succession, display it once from the start of the first repetition through the end of the last. Start a new cue when the wording changes or a clear musical break interrupts the repetitions.
- Deliver a single subtitle directly in its output format. When there are multiple subtitle files, deliver them together in one ZIP, not as separate downloads; preserve their exact filenames inside the ZIP. Include only subtitles unless other files are requested.
