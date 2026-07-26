VAR commStyle = ""
VAR metroChoice = ""
VAR points = 0

VAR scheduleChoice = ""   // expected values: "email" | "kevin" | "maya"
VAR platformChoice = ""   // expected values: "norms_doc" | "email" | "slack"
VAR dressChoice = ""   // expected values: "ask" | "casual" | "formal"

// ─── GLOBAL VARIABLES ───────────────────────────────────────────────────────
VAR time = 15

-> Decision4
// ════════════════════════════════════════════════════════════════════════════
=== Decision4 ===
# background:backgrounds/library-1
# character:character/mc
You're added to the longest email thread you've ever seen.
+ [Continue] -> Decision4_1

=== Decision4_1 ===
It includes your Montreal team, who communicate exclusively in memes and hockey metaphors, partners from Tokyo, who send perfectly formatted responses at 3 AM, and colleagues from Mumbai, who write novels instead of emails.
+ [Continue] -> Decision4_2

=== Decision4_2 ===
{ scheduleChoice == "kevin":
    You realize you're missing context from the design kickoff you never attended; half the project references in this email thread are a mystery to you.
}
+ [Continue] -> Decision4_3

=== Decision4_3 ===
# character_1:character/mc
# character_2:character/jax
Your supervisor, looking mildly panicked, asks you to draft a response that somehow unravels this international communication knot.
+ [Continue] -> Decision4_choices

=== Decision4_choices ===
What do you do?

+ [Write formally with technical jargon.]
    ~ commStyle = "jargon"
    ~ points += 2
    -> D4C1
+ [Write clearly without slang, acknowledging perspectives diplomatically.]
    ~ commStyle = "clear"
    ~ points += 5
    -> D4C2
+ [Match your local team's casual tone, throwing in jokes that will win you points with your team.]
    ~ commStyle = "casual"
    ~ points += 0
    -> D4C3

// ════════════════════════════════════════════════════════════════════════════
=== D4C1 ===
# character:character/mc
Your technical jargon only deepens the confusion, with Tokyo requesting clarification on seven points and Mumbai sending a 500-word politely noncommittal response.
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
Your slang-filled email with metaphors and poutine jokes is met with confused silence.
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
An "unauthorized iguana" has delayed your metro.
+ [Continue] -> Decision5_1

=== Decision5_1 ===
The transit authority announcement sounds suspiciously like they're making it up as they go: "Ladies and gentlemen, we're experiencing delays due to... um... an unauthorized iguana situation. No, this is not a code for something else. Yes, it's actually an iguana. No, we don't know how it got a metro card."
+ [Continue] -> Decision5_2

=== Decision5_2 ===
It's 8:30 AM, you have a 9:15 presentation on a project you barely understand, and alternative routes will make you at least 45 minutes late. Your presentation notes are half-finished.
+ [Continue] -> Decision5_choices

=== Decision5_choices ===
What do you do?

+ [Take an alternate route that may get you there in time and apologize when you arrive.]
    ~ metroChoice = "alternate"
    ~ points += 3
    -> D5C1
+ [Keep waiting, hoping service resumes soon.]
    ~ metroChoice = "wait"
    ~ points += 0
    -> D5C2
+ [Text your supervisor, explaining the situation.]
    ~ metroChoice = "text"
    ~ points += 5
    -> D5C3

// ════════════════════════════════════════════════════════════════════════════
=== D5C1 ===
# character:character/mc
You arrive sweaty and stressed out, but only seven minutes late, bursting into the room mid-presentation. Your actual presentation goes surprisingly well despite your flustered state.
+ [Continue] -> D5C1_1

=== D5C1_1 ===
{ dressChoice == "formal":
    You look for the silver lining that although you need to change your shirt, you at least knew how to dress for this meeting.
}
+ [Continue] -> D5C1_2

=== D5C1_2 ===
# character_1:character/mc
# character_2:character/jax
Afterward, Jax suggests a heads-up text would have allowed them to reschedule you for later in the meeting instead of your dramatic entrance.
-> MidInternshipReview

// ════════════════════════════════════════════════════════════════════════════
=== D5C2 ===
# character:character/mc
The iguana situation proves more complex than anticipated, and you miss your presentation entirely without warning.
+ [Continue] -> D5C2_1

=== D5C2_1 ===
Your explanation about the iguana sounds like the world's least believable excuse.
+ [Continue] -> D5C2_2

=== D5C2_2 ===
For the next two weeks, people jokingly confirm that you'll actually be attending meetings.
-> MidInternshipReview

// ════════════════════════════════════════════════════════════════════════════
=== D5C3 ===
# character:character/mc
Jax quickly reschedules your presentation and covers your key points until you arrive.
+ [Continue] -> D5C3_1

=== D5C3_1 ===
# character_1:character/mc
# character_2:character/jax
Your presentation goes well, and afterward, Jax commends your communication: "That's exactly how to handle delays: prompt notification and proposed solutions."
+ [Continue] -> D5C3_2

=== D5C3_2 ===
The iguana incident becomes a running joke that highlights your good handling of the situation rather than the delay itself.
-> MidInternshipReview


// ════════════════════════════════════════════════════════════════════════════
=== MidInternshipReview === // Replace these backgrounds and such when art is available
# background:backgrounds/library-1
# character_1:character/mc
# character_2:character/jax
Jax arrives to your mid-internship review four minutes late with two coffees, sets one in front of you, and opens his laptop.
+ [Continue] -> MidInternshipReview_1

=== MidInternshipReview_1 ===
JAX: "So... halfway through. Let's talk about what I've been seeing."
+ [Continue] -> MidInternshipReview_2

=== MidInternshipReview_2 ===
He works through his notes methodically, while your heart races.
+ [Continue] -> MIR_DP1

// ─── DP1 callback ────────────────────────────────────────────────────────────
=== MIR_DP1 ===
# character:character/jax
{ scheduleChoice == "email":
    JAX: "Day one. You emailed me about Kevin and Maya's overlap. I know some people would see that as indecisive, but I saw someone who wanted to get it right more than they wanted to look like they already knew everything. That matters here."
- else: { scheduleChoice == "kevin":
    JAX: "Early on I noticed you gravitate toward the technical side when things get ambiguous. That's not a bad instinct, but I want you to watch whether you're making that call deliberately or just defaulting to your comfort zone."
    - else: { scheduleChoice == "maya":
        JAX: "You made a friend in Maya on day one, which sounds small but isn't. She doesn't warm up to everyone. Just be careful you're not managing relationships at the expense of the full picture."
        }
    }
}
+ [Continue] -> MIR_DP2

// ─── DP2 callback ────────────────────────────────────────────────────────────
=== MIR_DP2 ===
# character:character/jax
{ platformChoice == "norms_doc":
    JAX: "You're one of three people in this office who has actually read that document. The fact that you did tells me you take context seriously before you act."
- else: { platformChoice == "email":
    JAX: "I want to flag something. There have been a couple of moments where your instinct was to go formal when speed mattered more. Email is great; it's just not always the right tool."
    - else: { platformChoice == "slack":
        JAX: "You got the answer, which I respect. But I want you to think about what you might have interrupted to get it. Reading the room applies to digital communication too."
        }
    }
}
+ [Continue] -> MIR_DP3

// ─── DP3 callback ────────────────────────────────────────────────────────────
=== MIR_DP3 ===
# character:character/jax
{ dressChoice == "ask":
    JAX: "The Mega Corp meeting. The CEO mentioned your shoes afterward. That sounds like nothing, but with that client, it genuinely isn't nothing. You read the room."
- else: { dressChoice == "casual":
    JAX: "The client meeting was a learning moment. I could see you clock it the second they walked in. The good news is you only have to learn that one once."
    - else: { dressChoice == "formal":
        JAX: "You were overdressed for the client meeting, but one of them gave you her card anyway. There's something to sit with there about what professionalism actually communicates."
        }
    }
}
+ [Continue] -> MIR_DP4

// ─── DP4 callback (uses commStyle, set above) ────────────────────────────────
=== MIR_DP4 ===
# character:character/jax
{ commStyle == "clear":
    JAX: "The Tokyo and Mumbai thread. Honestly, I was going to handle that myself and then your draft landed in my inbox and I just sent it. People noticed. The right people."
- else: { commStyle == "jargon":
    JAX: "The international thread set us back. I don't think you knew it would; that's the thing about jargon. It feels precise to the person using it."
    - else: { commStyle == "casual":
        JAX: "I have to be straight with you about the international thread. Mumbai asked that you not be included going forward. That stings, and I think it should, because it was fixable."
        }
    }
}
+ [Continue] -> MIR_DP5

// ─── DP5 callback (uses metroChoice, set above) ──────────────────────────────
=== MIR_DP5 ===
# character:character/jax
{ metroChoice == "text":
    JAX: "The iguana." He pauses for precisely the right amount of time. "I know it sounds absurd, but how someone handles chaos when they're already stressed tells me everything. You communicated. You didn't spiral. That's the skill."
- else: { metroChoice == "alternate":
    JAX: "When you burst in during the presentation, your actual content was solid. But we'd rescheduled twice already that morning and nobody knew where you were. A thirty second text changes that whole situation."
    - else: { metroChoice == "wait":
        JAX: "Missing the presentation without any communication was the hardest thing for me to see. Not because of the presentation itself; because I know you're more resourceful than that moment showed."
        }
    }
}
+ [Continue] -> MIR_Wrapup

// ─── Wrap-up + self-assessment choice ────────────────────────────────────────
=== MIR_Wrapup ===
# character:character/jax
He closes the laptop halfway and looks at you.
JAX: "Here's what I want to say overall. I see someone who has real instincts. What I'm watching for in the second half is whether you trust them."
+ [Continue] -> MIR_Wrapup_1

=== MIR_Wrapup_1 ===
He slides the laptop toward you. At the bottom of your review is a section that reads: Intern self-assessment and goals for remaining weeks.
JAX: "Your turn. What do you think you need to work on?"
+ [Continue] -> MIR_choices

=== MIR_choices ===
What do you do?

+ [Give a vague answer about "continuing to grow and learn from the team."]
    ~ points += 0
    -> MIR_A
+ [Name one specific thing you struggled with and one concrete thing you want to do differently.]
    ~ points += 5
    { metroChoice == "text":
        ~ points += 2
    }
    -> MIR_B
+ [Turn the question back on Jax and ask what he thinks you should focus on.]
    ~ points += 1
    -> MIR_C

// ════════════════════════════════════════════════════════════════════════════
=== MIR_A ===
# character:character/jax
Jax nods. "Sure," he says. "Though I'd push you to be more specific next time someone asks you that." He makes a note. You don't want to know what it says.
+ [Continue] -> MIR_A_1

=== MIR_A_1 ===
The rest of the review is pleasant and forgettable.
-> Decision6

// ════════════════════════════════════════════════════════════════════════════
=== MIR_B ===
# character:character/jax
Jax stops typing mid-note. "Okay. That's good. That's actually really good."
+ [Continue] -> MIR_B_1

=== MIR_B_1 ===
He asks one follow-up question, you answer it, and for a moment the review feels less like an evaluation and more like a real conversation.
+ [Continue] -> MIR_B_2

=== MIR_B_2 ===
He updates something in the document and turns the laptop back around. You can see he's added a note in the goals section. It just says: Gets it.
-> Decision6

// ════════════════════════════════════════════════════════════════════════════
=== MIR_C ===
# character:character/jax
Jax raises an eyebrow. "I asked you first." He waits.
+ [Continue] -> MIR_C_1

=== MIR_C_1 ===
You eventually answer, but the moment where you could have shown genuine self-reflection has passed, and you both know it.
-> Decision6


// ════════════════════════════════════════════════════════════════════════════
=== Decision6 ===
// Placed until the real decision 6 is implemented
Decision 6.
-> END
