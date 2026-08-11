VAR points = 0
VAR asked_jax = false

->Decision1


===Decision1===

I can follow instructions and seek out the right person to ask questions when I need help, support, clarification, or to build my knowledge.

At 9:15 AM on your first day, you face a scheduling conflict before you've even finished your first cup of coffee.

Kevin, a developer with hair that suggests he's either a disheveled genius or recently survived electrocution, invites you to his 10:00 AM coding workshop.

"It's life-changing. The last intern cried tears of joy. Or maybe regular tears. Hard to tell."

Meanwhile, Maya from design swoops in, wearing neon glasses so bright they might be visible from space, insisting you attend her absolutely critical, life-altering, career-defining design kickoff at the same time.

"Miss this," she whispers, "and you'll wander the professional wilderness forever. Plus, we have donuts. With sprinkles that cost more than your last DoorDash, and that's including the service fees."

What do you do?

+ [Email your supervisor for guidance. Pro: Get official direction. Con: You might appear indecisive on your first day.]
    ~ asked_jax = true
    ~ points += 5
    ->D1C1

+ [Attend Kevin's coding workshop. Pro: Gain relevant technical skills. Con: Miss important design context and the fancy donuts.]
    ~ points += 3
    ->D1C2

+ [Attend Maya's design meeting. Pro: Meet important team members. Con: Miss technical training and risk Kevin's disappointment.]
    ~ points += 4
    ->D1C3


===D1C1===

Jax directs you to the design meeting but suggests stopping by Kevin's workshop afterward.

Kevin seems disappointed, dramatically sighing about you missing his "semicolon emotions" lecture.

Jax later commends your communication but warns that you'll sometimes need to make judgment calls on your own.

->Decision2


===D1C2===

Kevin's workshop turns out to be mostly him eating cereal while showing YouTube tutorials, although you learn some useful debugging tricks.

Maya is visibly disappointed, warning that you've been branded as "that intern who prioritizes code over design."

You spend weeks trying to understand design team emails that make no sense without the meeting context.

->Decision2


===D1C3===

You meet important team members at Maya's design meeting.

Later, Kevin sighs dramatically about your choice of "sprinkles over semicolons."

A helpful developer named Raj helps you catch up on what you missed but warns that you've been added to Kevin's mental "betrayal spreadsheet."

->Decision2


===Decision2===

I can actively seek out help, support, and advice from people in my network.

I can clearly and respectfully express my needs and make specific requests.

BuzzLaunch's communication system is a digital labyrinth. They use Slack for quick chats, email for formal communications, Asana for tasks, and Zoom for meetings.

You need to ask your supervisor about a deadline, and you need your answer today.

However, his Slack status says, "In meetings all day, urgent matters only," followed by a palm tree emoji that nobody understands.

He hasn't responded to yesterday's emails, or possibly any email since 2019.

There's also an unread "Communication Norms" document that's rumored to be longer than the entire Percy Jackson series.

What do you do?

+ [Check the Communication Norms document first. Pro: Follow company protocol. Con: You might die of old age before reaching page six.]
    ~ points += 5
    ->D2C1

+ [Send a detailed email. Pro: Thorough and respectful. Con: It might join the graveyard of unread messages.]
    ~ points += 2
    ->D2C2

+ [Send a Slack message with multiple friendly emojis. Pro: Likely to receive a quick response. Con: Ignores his status.]
    ~ points += 3
    ->D2C3


===D2C1===

The document reveals that Slack is appropriate for quick questions if you start your message with "Quick Q:" to signal brevity.

Your message gets an immediate response, and Jax is impressed that you actually read the infamous document.

You accidentally revive a forgotten company communication practice that several colleagues start using again.

Unfortunately, you lost precious time reading the document.

->Decision3


===D2C2===

Your email vanishes into the void, forcing you to awkwardly interrupt Jax on his way to the bathroom.

"Email? I haven't checked that since Tuesday... or maybe last Tuesday," he says vaguely.

You ask him about the deadline and receive an answer, but the interaction feels awkward.

->Decision3


===D2C3===

Jax responds within seconds despite his busy status and later praises your direct communication style to another manager.

You realize that your message interrupted an important client call, but he doesn't seem bothered.

The next day, a new line appears in the Slack guidelines about status indicators that somehow manages to be both instructive and completely contradictory.

->Decision3


===Decision3===

I can consistently dress appropriately for position responsibilities and duties.

If there is a uniform, all components of the uniform are well-kept, well-managed, and in good condition.

There's a client meeting tomorrow, and you're having a fashion crisis.

The office dress code can best be described as "teenage rebellion meets Silicon Valley dropout." Your colleagues wear hoodies and jeans that cost more than your laptop.

You have no idea how to dress for this important meeting.

{asked_jax:
You think about texting Jax again, but his earlier comment about making judgment calls on your own is ringing in your head.
}

Maya corners you by the kombucha tap and lowers her voice to a whisper.

"The last intern wore flip-flops to the Mega Corp client meeting and... something BAD happened."

What do you do?

+ [Ask colleagues about the meeting's dress expectations. Pro: Get accurate information. Con: You might appear to lack basic human functioning skills.]
    ~ points += 5
    ->D3C1

+ [Wear casual clothes like everyone else. Pro: Match the team culture. Con: Risk becoming the next mysterious intern horror story.]
    ~ points += 2
    ->D3C2

+ [Wear formal business attire. Pro: Look professional to the clients. Con: Feel overdressed, silly, and uncomfortable.]
    ~ points += 4
    ->D3C3


===D3C1===

An engineer named Priya finally gives you clear advice: dark jeans, a button-up shirt or nice sweater, and clean sneakers.

The CEO compliments your shoes, and Jax notes your ability to "read the room well."

->GameEnd


===D3C2===

You discover too late that everyone else subtly upgraded their usual attire while you're wearing a hoodie and joggers.

The clients arrive in business attire, and you feel painfully underdressed as the CEO gives you a quick grimace.

Jax explains their "client casual" approach afterward, but you sense some annoyance.

->GameEnd


===D3C3===

Your formal attire causes Kevin to snicker, and you're definitely the most dressed-up person when the clients arrive in business casual.

The CEO introduces you as "our new intern, who clearly takes this meeting more seriously than the rest of us slobs."

One of the clients secretly slips you her card, appreciating your professionalism amid the startup casualness.

->GameEnd


===GameEnd===

->END