// Global Variables for the decision points
VAR email_style = ""
VAR texted_jax = false
VAR pivot_reaction = ""
VAR mug_resolution = ""
VAR final_strategy_choice = ""
VAR intern_interaction = ""
VAR iguana_incident = ""

VAR points = 26

->9_FinalStrategyMeeting

=== 9_FinalStrategyMeeting ===
It's your last week at BuzzLaunch, and you've been invited to the quarterly strategy meeting, an honor usually reserved for full-time employees and people who've proven they can survive the company's chaotic energy. 

{ email_style == "clear":
Jax says: "After what you did with the Tokyo and Mumbai thread, honestly, we need someone in that room who actually thinks before they speak."
}
{ pivot_reaction == "embrace":
Jax says: "After the way you handled the LocalEats pivot, the team actually wanted your perspective in the room.". 
}
{ intern_interaction == "complain":
Jax invites you, though he looks mildly uncertain about it.
}

The conference room is packed with every department head, including some you've never even seen before.  

The meeting quickly devolves into passionate chaos. The sales team wants to add seventeen new features by next week. The developers insist that's physically impossible unless they discover time travel. The design team is presenting mockups that would require reinventing physics. The finance person keeps muttering about "budget constraints" while being completely ignored.

Your supervisor Jax turns to you with unexpected seriousness: "As our intern who's seen every department, what do you think? We need a fresh perspective." 

Suddenly, the room falls silent. All eyes are on you. The CEO leans forward with interest. This is clearly some sort of final test of your skills.

What do you do?

*[Say what you think everyone wants to hear. (Pro: Avoid conflict on your last week. Con: Miss opportunity to demonstrate actual thoughts exist in your brain.)] -> 9_A
*[Actively listen, then ask clarifying questions before offering a balanced perspective that acknowledges different viewpoints. (Pro: Show mature professional communication. Con: Risk sounding too logical in this tornado of a company.)] -> 9_B
*[Passionately disagree with everyone, establishing yourself as a "disruptive thinker" with spicy hot takes. (Pro: Stand out memorably in your final week. Con: Leave everyone wondering if you understood anything about reality.)] -> 9_C
*[Panic and suggest a completely random new direction, like pivoting to become an artisanal pickle company. (Pro: They might remember you forever. Con: Your LinkedIn recommendations will be... interesting.)] -> 9_D

=== 9_A ===
~ points = points + 2
~ final_strategy_choice = "A"
Your response is an attempt to validate everyone as a sign of respect for their expertise.
Afterward, Jax mentions this was "a real opportunity to make an impression" with an honest and fresh perspective.
*[(Ending)] -> Game_Ending

=== 9_B ===
~ points = points + 12
~ final_strategy_choice = "B"
Your clarifying questions about core objectives and constraints cause a visible shift in the room. Your balanced suggestion for a phased approach prioritizing three key features wins approval from the CEO: "That's... actually quite sensible." 

Jax looks at you with pride. 

*[(Ending)] -> Game_Ending

=== 9_C ===
~ points = points + 4
~ final_strategy_choice = "C"
Your dramatic critique of each department's approach leaves the room in shocked silence, with the CEO's eyebrows reaching unprecedented heights. The meeting awkwardly continues with occasional concerned glances in your direction. Jax later explains diplomatically that "there's a difference between disrupting thoughtfully and just throwing grenades."

*[(Ending)] -> Game_Ending

=== 9_D ===
~ points = points + 1
~ final_strategy_choice = "D"
Your impromptu pitch for "the Uber of artisanal pickles" featuring blockchain verification and AI-driven brine recommendations leaves the room in various states of confusion and barely contained hysteria. The CEO finally responds: "That was... unexpected. Though I do like pickles." You become a company legend as "Pickle Intern" for years to come.

*[(Ending)] -> Game_Ending

=== Game_Ending ===
{ 
- points >= 42:
->Excecutive_Success_Path

- points >= 25:
-> Mixed_Result_Path

- else:
-> Learning_Experience_Path
}

=== Excecutive_Success_Path ===
You demonstrated strong communication, adaptability, and professional judgment throughout. Even when you stumbled, you generally took it as a learning opportunity rather than a reason to spiral. 
{ 
    - email_style == "clear":
    Jax mentions it one final time in your exit interview: "That Tokyo-Mumbai thread could have derailed the whole partnership. Your email is still the template we use for international communications. I'm not joking."
    - email_style == "jargon":
    Jax notes: "The international thread was a tough lesson, but watching you build that glossary afterward showed real ownership of the mistake."
}

{ 
    - iguana_incident == "texted_jax":
    Jax grins: "The iguana will go down in BuzzLaunch history. But more importantly, so will the way you handled it. That's the kind of professional instinct that's hard to teach."
    - iguana_incident == "different_route_notext":
    Jax says: "You got there, which counts. Next time, thirty seconds of communication saves thirty minutes of confusion."
}

{ 
    - pivot_reaction == "embrace":
    The CEO stops by your desk on your last day: "I heard about how you handled the LocalEats pivot. That kind of adaptability is worth more than any technical skill on your resume."
    - pivot_reaction == "request":
    Jax says: "The way you approached the pivot, you were structured, professional, and solutions-focused. That's exactly the kind of thinking we need more of around here."
}

{ 
    - mug_resolution == "apologize":
   The CEO shakes your hand on your last day and says: "You know what I remember most? You owned that mug situation immediately. Small thing, but it told me everything."
   - mug_resolution == "joke":
   The CEO grins: "Still thinking about that promotion comment. Gutsy move. Paid off."

}

{ final_strategy_choice == "B":
   Jax says during your exit interview: "That final meeting. The questions you asked before you spoke…that's a skill most people take years to develop. You did it instinctively."
}

You receive a part-time job offer to continue while finishing at Vanier, with Jax noting: "We need more people who value professionalism as much as you do."

->Conclusion




=== Mixed_Result_Path ===
Your internship had ups and downs. You have good instincts with mixed results. Sometimes you nail professional interactions; other times you miss the mark.
{ 
    - email_style == "clear":
    Jax says: "The international thread was a real bright spot. That's the kind of communication skill that travels well across any industry."
    - email_style == "jargon" or email_style == "casual":
    Jax says: "The international thread was a stumble, but I watched you take it seriously afterward. That matters more than the stumble itself."
}

{ 
    - iguana_incident == "texted_jax":
    Jax says: "The iguana situation showed me you can think clearly under pressure. That's not nothing."
    - iguana_incident == "missed":
    Jax says: "The presentation miss was hard to watch, but I noticed you didn't make the same communication mistake twice after that."
}

{ 
    - pivot_reaction == "embrace" or pivot_reaction == "request" :
    Jax says: "The LocalEats pivot showed some real adaptability. Keep building on that."
    - pivot_reaction == "complain" or pivot_reaction == "argue":
    Jax says: "The pivot was a tough moment. I'd think about how you want to handle those situations going forward. They come up a lot in this industry."
}

{ 
    - mug_resolution == "apologize":
   Jax says: "You handled that mug situation well.  Direct, professional, no drama."
   - mug_resolution == "joke":
   Jax says: "The mug joke was a gamble that paid off. Just remember it doesn't always land that way."
   - mug_resolution == "ignore":
   Jax says: "The mug thing lingered longer than it needed to. A quick apology would have closed it in ten seconds."

}
{ 
    - final_strategy_choice == "B":
    Jax says: "That final meeting showed real growth. The questions you asked before speaking were great. Keep doing that."
    
    By the end, you've grown significantly. Jax gives you a positive and honest review: "You've got potential. Learning to listen actively and disagree respectfully without backing away from challenges will serve you well. In professional settings, we value people who can navigate complex discussions with maturity."
    - else:
    Jax says: "The final meeting was a chance to show everything you'd learned. I think you know there was more in you than what came out."

}

As you leave, Jax shakes your hand and says, “Good things are going to happen for you; just remember to keep it professional at all times.” You leave with a good reference and valuable lessons about the importance of engaged, mindful communication at work.

->Conclusion




=== Learning_Experience_Path ===
Your internship provided many hard lessons. There were moments of real promise buried under some choices that made things harder than they needed to be.
{  
    - email_style == "casual":
    Jax says: "The Mumbai situation was a hard one. I want you to think about that email the next time you're writing to someone you've never met. What do they need from you in that moment?"
    - email_style == "jargon":
   Jax says: "The international thread set the project back. The lesson isn't about being less technical. It's about knowing your audience before you write a single word."

}

{ 
    - iguana_incident == "missed":
    Jax says: "I want you to think about the iguana situation. Not the delay. That wasn't your fault. The silence was. You had options, and you didn't use them."
    - iguana_incident == "different_route_notext":
    Jax says: "You got there, and the content was solid. But your team was in the dark for forty-five minutes. That's a long time when a meeting is running."
}

{ 
    - pivot_reaction == "argue" :
    Jax says: "About the pushback on the LocalEats pivot. I understand the frustration. But in this industry, the ability to adapt quickly isn't optional. It's the job."
    - pivot_reaction == "complain":
    Jax says: "I heard about the lunch conversation after the pivot announcement. I know you know that wasn't your best moment."
}

{  mug_resolution == "ignore":
   Jax says: "Muggate." He says it with a small smile. "I bring it up because it's a perfect example of a moment where doing nothing made everything worse. Remember that pattern."
}
{ 
    - final_strategy_choice == "A":
   Jax says: "In the final meeting, you played it safe when we needed you to play it real. I hope next time someone asks for your honest perspective, you give it to them."
   - final_strategy_choice == "D":
   "The pickle pitch." He pauses. "I admire the commitment. I really do. But next time, anchor the big ideas to the actual business."
   - final_strategy_choice == "C":
   Jax says: "Disagreeing is good. Disagreeing without listening first is just noise."

}

In your final review, Jax is kind and direct: "Everyone starts somewhere. In professional environments, we value people who can listen actively, ask thoughtful questions, and engage respectfully even when disagreeing. These skills take practice. Remember that how you engage is just as important as what you say."

->Conclusion

=== Conclusion ===
As you leave BuzzLaunch on your last day, you pass the kitchen and notice someone has finally labeled the mugs.

You think about everything that happened: the iguana, the international email mess, the pivot, and that final meeting with Jax. 

The technical skills you came in with are sharper. But the things that actually shaped your internship had less to do with code or design or product features; they had everything to do with how you communicated when things were unclear, how you adapted when plans changed, and whether you could stay professional when the situation was anything but.

Jax sends you a LinkedIn connection request before you reach the elevator.

You accept it.  
->END

