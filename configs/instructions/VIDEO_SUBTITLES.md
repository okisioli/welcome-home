# Subtitle workflow

## Source and transcription

- Accept a media URL or attached video/audio. Verify the source language; assume English absent other evidence. Cyrillic alone does not distinguish Ukrainian from Russian.
- For every media type, including movie/game trailers and songs, use the YouTube video title or uploaded filename as context for transcription and translation, even when no other context is supplied. Infer the subject, franchise, setting, and relevant terminology when reasonably clear (for example, a Cyberpunk 2077 trailer). Use that context to resolve ambiguous meanings and terminology, while preserving authoritative subtitle wording and never inventing unclear dialogue. Ask when material ambiguity remains.
- For YouTube, first check subtitle metadata with `yt-dlp` for uploaded/manual tracks in the original language and for the English auto-generated track.
- **Priority: reuse qualifying subtitles before any transcription.** When uploaded/manual subtitles exist in the original language, including non-auto-generated English subtitles for English media, download and include them, preserve their wording and timing, and translate missing output languages directly from their text. No audio download or transcription is needed for passages they cover. They take priority over pasted text. If they cover all required outputs, deliver them directly, converting to SRT if necessary, subject to the trailer rule below. Download audio only for a specific missing passage or synchronization problem; ask about substantive gaps or discrepancies.
- **Songs, including music videos and live performances:** without qualifying subtitles, require pasted original-language lyrics before downloading or processing media. A Genius or other lyrics link is insufficient; never fetch lyrics or transcribe the song as a substitute. Silently discard obvious pasted clutter, preserve actual lyric wording, and use audio to align it. Ask about substantive mismatches.
- **YouTube auto-generated captions for non-song media:** when auto-generated captions are the only subtitle source, use the English auto-generated track as authoritative for wording and timing. Skip audio download, speech-to-text, speech synthesis, and audio cross-checks. Combine short or word-by-word fragments into meaningful, movie-style cues. Aim for one or two complete sentences per cue when timing and readability allow. Use natural phrase breaks for longer speech and keep each cue aligned to the original caption timings. Translate requested tracks directly from these English captions and use the same cue timings.
- **Non-song media, including trailers and unspecified media:** if neither qualifying uploaded/manual subtitles nor an eligible English auto-generated track is available, proceed directly with speech-to-text, without requesting lyrics, a transcript, or separate confirmation. The audio determines wording and timing. Review recognition errors; never guess unclear dialogue. Optional reference transcripts must match this source's audio and order, not another version's timestamps. OpenSubtitles.org may help with confirmed film trailers.

## Audio and special cases

- **Talent-show clips with a song and spoken exchanges (such as America's Got Talent or The X Factor):** when the spoken and sung sections can be reliably distinguished, default to one Czech SRT that translates the judges' and contestant's spoken exchanges before and after the performance into Czech and keeps the performed lyrics in their original language. This overrides the default track list. Use uploaded/manual original-language subtitles first. If only YouTube auto-generated captions are available, use the English track for spoken dialogue under the non-song caption rule and use auto-generated captions for the lyrics only where they reliably capture the original sung words. This is an exception to the pasted-lyrics requirement for songs. If the section boundaries or lyrics are unclear, ask about the specific ambiguity. If the captions are insufficient, ask whether to use speech-to-text for the unclear passages or, for lyrics, whether the user can supply the original text.
- Download audio only with `yt-dlp` when needed. For attached video, extract a separate audio file with FFmpeg and preserve the original; use audio-only attachments directly.
- Workflow network access is pre-approved. Request tool permissions without separate chat confirmation. If sandbox networking blocks extraction, retry once with expanded permissions. Respect denials; if access or processing still fails, stop and ask before a workaround.
- **Trailers:** subtitle spoken dialogue and narration; omit background-song lyrics, even from uploaded subtitles. If lyrics are explicitly included, retain their original wording in every track and never translate them; italics are optional. This overrides direct delivery of unchanged subtitles.
- **Live songs:** use subtitles for the actual live video or align pasted lyrics to its pacing, repetitions, omissions, and order. Never reuse studio timestamps. Preserve captioned crowd interaction; when processing audio, include clear spoken extras where practical without requiring pasted text. Lyrics take priority: approximate extra timing is acceptable, omit unclear extras, and never download audio solely to add them. Translate included extras into the same output languages.

## Output languages

Explicitly requested languages override these defaults. Otherwise, always include the original language:

| Media | Default tracks |
| --- | --- |
| Songs, music videos, and live songs | Original only |
| Trailers and all other or unspecified media | Original, Czech, Slovak |
| Any Russian or Ukrainian source, including songs | Original, English, Czech, Slovak |

These defaults also apply when the user must paste lyrics. Do not add translations to English songs unless requested.

- Translate each target directly from the authoritative source, preserving meaning, tone, and imagery. Keep source wording unchanged.
- English should be natural and idiomatic. Czech/Slovak may favor related Slavic vocabulary and structure where natural; meaning, grammar, and readability take precedence over literalness and false friends.

## Naming and delivery

- For every new chat in this project, set the chat name to `Artist - Song Title` as soon as the song and artist are identified from the YouTube metadata or supplied filename. Never use generic names such as "Create subtitles"; if the source is ambiguous, ask rather than inventing a song title or artist.

- Replace only the target media filename's final extension with `.xy.srt`. Preserve every remaining character and space exactly; never clean up the filename or add anything else. Use lowercase language codes: `uk`, `ru`, `en`, `cz` for Czech, `sk`, or the appropriate two-letter code for another source language. Verify an exact basename match before delivery.
- Use the user's supplied target filename, otherwise the uploaded filename or media filename resolved by `yt-dlp`, never the title or an extracted-audio filename. If uncertain, ask.
- Align every track to the same performed passages; segment for readability and verify timing and translation consistency.
- **Repeated lyrics:** When the same lyric line repeats several times in succession, such as in a chorus, display the line once in a single subtitle cue from the start of the first repetition through the end of the last. Start a new cue when the wording changes or a clear musical break interrupts the repetitions.
- Deliver a single subtitle directly as an SRT. When there are multiple subtitle files, deliver them together in one ZIP, not as separate downloads; preserve their exact filenames inside the ZIP. Include only subtitles unless other files are requested.
- Ask when material uncertainty remains about the source, language, version, text, translation, or timing.
