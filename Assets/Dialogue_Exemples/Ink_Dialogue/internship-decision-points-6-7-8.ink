VAR internship_points = 0
// TODO: Connect internship_points to the global variable. This is only a standin.

-> Decision6

===Decision6===
Three weeks into developing a feature that was supposed to be your crowning achievement, disaster strikes in the form of an overexcited CEO. He bursts into the morning meeting, yelling, "FANTASTIC NEWS! We've partnered with LocalEats! Pivot everything to restaurants only! Isn't that AMAZING?"

Jax turns to you and says, "So... about that feature you've been working on. We need to completely rethink it. I know you've put in more hours than a medical resident, but..." 

What do you do?

* Request a meeting to see if there’s another way to keep your work alive since you planned so well.
  Your structured approach to the transition impresses Jax, and you discover about 40% of your code can be repurposed; however, the CEO is upset you are questioning him.
  ~ internship_points = internship_points + 3
  -> Decision7
* Argue to keep your original design.
  Jax listens patiently but grows uncomfortable with your resistance to the change. Word spreads that you pushed back against the pivot, and Jax gently notes that "adaptability is as important as coding ability." You're excluded from strategic conversations for weeks and must rebuild your reputation as a team player.
  ~ internship_points = internship_points + 1
  -> Decision7
* Embrace the pivot.
  Your positive attitude impresses both Jax and the CEO, even if it's partially manufactured. " You're given more responsibility on the new restaurant-focused features, and your opinion is actively sought during future planning sessions.
  ~ internship_points = internship_points + 7
  -> Decision7
* Agree reluctantly but complain to other interns.
  Your rant about "corporate indecisiveness" is overheard by the CEO sitting just around the corner. Your access to certain meetings is mysteriously restricted, and Jax eventually pulls you aside to explain that "how you handle disappointment is being watched."
  ~ internship_points = internship_points + 2
  -> Decision7

===Decision7===
Last week, your supervisor assigned what he described as a "super quick, ultra-simple, basically-does-itself" task. However, upon investigation, you discover it's actually a coding nightmare.

The documentation consists entirely of comments like "Fix this later LOL," "Don't touch or everything explodes (not sure why)," and the especially helpful "Good luck future developer, you'll need it 😈." It's now 3 PM and the deadline is tomorrow morning. 

What do you do?

* Wait until tomorrow to report failure.
  Jax is visibly disappointed when you report failure the next morning: "Why didn't you say something yesterday? We could have reprioritized or gotten you help." The team scrambles to implement a temporary solution while you work on fixing the original issue.
  ~ internship_points = internship_points + 0
  -> Decision8
* Immediately explain the challenges.
  Jax laughs when you show him the coding disaster: "Ah, you've discovered Dave's Cursed Module. It's a rite of passage." He calls over senior developers who help create a plan to tackle the issue. Later, he commends your instinct to communicate early: "Technical problems we can solve. Deadline surprises we can't."
  ~ internship_points = internship_points + 3
  -> Decision8
* Work late without telling anyone.
  You submit a working fix at 6:30 AM and collapse at your desk, only to be awakened by a concerned Jax at 9. Your solution works technically, but contains sleep-deprived oversights that cause minor production issues. Jax appreciates your dedication but warns: "The hero coder pulling all-nighters is a toxic stereotype. Next time, flag the issue early."
  ~ internship_points = internship_points + 4
  -> Decision8

===Decision8===

You commit the cardinal sin of startup kitchen etiquette: you grab what appears to be just another quirky mug from the cupboard. Only after filling it with coffee and entering the all-hands meeting do you realize your error.

The CEO's eyes lock onto your mug. The room falls so silent. Looking down, you realize you're clutching a "World's Best CEO" mug.

// TODO: Add Conditional to text based on DP5 result. I don't know if its adding a single phrase or a conditional for all of the choices.

What do you do?

* Make a joke about getting promoted.
  After some silence, the CEO unexpectedly laughs at your promotion joke. The meeting continues with knowing chuckles whenever you take a sip. Jax later warns that "not everyone can pull off that kind of joke," but the incident becomes a positive anecdote in company lore. 
  ~ internship_points = internship_points + 3
  -> DONE
* Apologize and offer to get another mug.
  The CEO waves off your apology and tells you to stay seated. After the meeting, you wash the mug thoroughly and return it with another apology. The next day, you find a brand-new "World's Best Intern" mug on your desk.
  ~ internship_points = internship_points + 5
  -> DONE
* Pretend not to notice.
  You studiously avoid eye contact with everyone. After the meeting, Jax corners you: "Why didn't you just apologize and switch mugs?"
  ~ internship_points = internship_points + 0
  -> DONE