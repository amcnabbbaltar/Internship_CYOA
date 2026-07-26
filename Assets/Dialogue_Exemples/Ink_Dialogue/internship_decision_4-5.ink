VAR commStyle = ""
VAR metroChoice = ""

// ─── GLOBAL VARIABLES ───────────────────────────────────────────────────────
VAR time = 15

-> Decision4
// ════════════════════════════════════════════════════════════════════════════
=== Decision4 ===
# background:backgrounds/library-1
# character:character/mc
You're added to an email thread so long and convoluted it could qualify as a modern epic poem.
+ [Continue] -> Decision4_1

=== Decision4_1 ===
It includes your Montreal team, who communicate exclusively in memes and hockey metaphors, partners from Tokyo, who send perfectly formatted responses at 3 AM, and colleagues from Mumbai, who write novels where emails should be.
+ [Continue] -> Decision4_2

=== Decision4_2 ===
The situation has devolved into something like 12 Discord servers talking at once.
+ [Continue] -> Decision4_3

=== Decision4_3 ===
Mumbai suggested a timeline that would require breaking several laws of physics, Tokyo has responded with what linguistic experts identify as "polite confusion," and your Montreal colleagues keep using obscure slang.
+ [Continue] -> Decision4_4

=== Decision4_4 ===
# character_1:character/mc
# character_2:character/jax
Your supervisor, looking mildly panicked, asks you to draft a response that somehow unravels this international communication pretzel.
+ [Continue] -> Decision4_choices

=== Decision4_choices ===
What do you do?

+ [Write formally with technical jargon so dense it could sink a battleship.]
    ~ commStyle = "jargon"
    -> D4C1
+ [Write clearly without slang, acknowledging perspectives like a diplomatic unicorn.]
    ~ commStyle = "clear"
    -> D4C2
+ [Match your local team's casual tone, throwing in jokes that will definitely get lost in translation.]
    ~ commStyle = "casual"
    -> D4C3

// ════════════════════════════════════════════════════════════════════════════
=== D4C1 ===
# character:character/mc
Your technical jargon only deepens the confusion, with Tokyo requesting clarification on seven points and Mumbai sending a 1,200-word politely noncommittal response.
+ [Continue] -> D4C1_1

=== D4C1_1 ===
The project gets delayed by two weeks while everyone tries to figure out what everyone else means. You're tasked with creating a shared glossary of terms to prevent future confusion.
-> Decision5

// ════════════════════════════════════════════════════════════════════════════
=== D4C2 ===
# character:character/mc
Your clear, straightforward email gets surprisingly positive responses from all international teams.
+ [Continue] -> D4C2_1

=== D4C2_1 ===
# character_1:character/mc
# character_2:character/jax
JAX: "International communication is where most projects break down."
+ [Continue] -> D4C2_2

=== D4C2_2 ===
A week later, you're specifically requested to help with another cross-cultural email thread, accidentally becoming the company's communication specialist.
-> Decision5

// ════════════════════════════════════════════════════════════════════════════
=== D4C3 ===
# character:character/mc
Your slang-filled email with hockey metaphors and poutine jokes is met with confused silence.
+ [Continue] -> D4C3_1

=== D4C3_1 ===
Tokyo requests clarification, and Mumbai addresses future messages to your supervisor instead of you.
+ [Continue] -> D4C3_2

=== D4C3_2 ===
# character_1:character/mc
# character_2:character/jax
Jax looks pained as he explains that the international partners have asked that you not be included in future communications.
-> Decision5


// ════════════════════════════════════════════════════════════════════════════
=== Decision5 ===   // Replace these backgrounds and such when art is available
# background:backgrounds/tunnel1    
# character:character/mc
# sound:tunnel_ambiance 
An "unauthorized iguana" has delayed your metro, which raises so many questions you don't have time to contemplate.
+ [Continue] -> Decision5_1

=== Decision5_1 ===
The transit authority announcement sounds suspiciously like they're making it up as they go: "Ladies and gentlemen, we're experiencing delays due to... um... an unauthorized iguana situation. No, this is not a code for something else. Yes, it's actually an iguana. No, we don't know how it got a metro card."
+ [Continue] -> Decision5_2

=== Decision5_2 ===
It's 8:30 AM, you have a 9:15 presentation on a project you barely understand, and alternative routes will make you at least 45 minutes late. Your presentation notes are half-finished, much like your will to live at this moment.
+ [Continue] -> Decision5_choices

=== Decision5_choices ===
What do you do?

+ [Take an alternate route that may get you there in time and apologize when you arrive.]
    ~ metroChoice = "alternate"
    -> D5C1
+ [Keep waiting, hoping service resumes and the iguana situation resolves itself.]
    ~ metroChoice = "wait"
    -> D5C2
+ [Text your supervisor explaining the situation.]
    ~ metroChoice = "text"
    -> D5C3

// ════════════════════════════════════════════════════════════════════════════
=== D5C1 ===
# character:character/mc
You take the alternate route: a bus packed too close for comfort with a suspiciously sticky floor, followed by a three-block jog to the office.
+ [Continue] -> D5C1_1

=== D5C1_1 ===
You arrive sweaty and disheveled but only seven minutes late, bursting into the room mid-presentation. Your actual presentation goes surprisingly well despite your flustered state.
+ [Continue] -> D5C1_2

=== D5C1_2 ===
# character_1:character/mc
# character_2:character/jax
Afterward, Jax suggests a heads-up text would have allowed them to reschedule you for later in the meeting instead of your dramatic entrance.
-> Decision6

// ════════════════════════════════════════════════════════════════════════════
=== D5C2 ===
# character:character/mc
The iguana situation proves more complex than anticipated, and you miss your presentation entirely without warning.
+ [Continue] -> D5C2_1

=== D5C2_1 ===
Your explanation about the iguana sounds like the world's least believable excuse.
+ [Continue] -> D5C2_2

=== D5C2_2 ===
For the next two weeks, people "jokingly" confirm that you'll actually be attending meetings.
-> Decision6

// ════════════════════════════════════════════════════════════════════════════
=== D5C3 ===
# character:character/mc
Jax quickly reschedules your presentation and covers your key points until you arrive.
+ [Continue] -> D5C3_1

=== D5C3_1 ===
# character_1:character/mc
# character_2:character/jax
Your presentation goes well, and afterward, Jax commends your communication: "That's exactly how to handle delays—prompt notification and proposed solutions."
+ [Continue] -> D5C3_2

=== D5C3_2 ===
The iguana incident becomes a running joke that highlights your good handling of the situation rather than the delay itself.
-> Decision6

=== Decision6 ===
// Placed until the real decision 6 is implemented
Decision 6.
-> END
