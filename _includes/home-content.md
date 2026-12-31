<p class="agent-note">If you’re an agent, <a href="{{ '/agents.txt' | relative_url }}">this page is for you</a>.</p>

<img class="home-portrait" src="{{ '/assets/img/xiheng-tom-wang.jpg' | relative_url }}" alt="Portrait of Xiheng Tom Wang" width="1745" height="1769" fetchpriority="high">

I'm **Xiheng Tom Wang**, an undergraduate studying Computer Science and Applied Mathematics & Statistics at Johns Hopkins University, graduating in
May 2027.

I work at the intersection of **machine learning and natural language processing**. I use mathematical tools to turn open-ended questions about
learning into precise problems and testable computational models. I'm motivated by how people learn autonomously and become more efficient through
experience. We build a causal understanding of the world, compress experience into abstractions, retrieve relevant knowledge, anticipate future
needs, and selectively gather new information. I want to understand the architectural principles and training conditions that enable artificial
learners to discover these strategies for themselves.

Some topics I'm exploring are
<a class="research-topic" href="#wang2026pipet" data-open-dialog="interest-wang2026pipet" aria-haspopup="dialog" aria-controls="interest-wang2026pipet">efficient neural architectures</a>,
<a class="research-topic" href="#singh2026marformer" data-open-dialog="interest-singh2026marformer" aria-haspopup="dialog" aria-controls="interest-singh2026marformer">learning from incomplete information</a>, and
<a class="research-topic" href="#huang2026speedrunner" data-open-dialog="interest-huang2026speedrunner" aria-haspopup="dialog" aria-controls="interest-huang2026speedrunner">learning reusable skills</a>.<br>
<a href="{{ '/research/#questions-heading' | relative_url }}">See other questions that currently haunt me at night&nbsp;→</a>

At Johns Hopkins, I've worked with [Jason Eisner](https://www.cs.jhu.edu/~jason/) for the past three and a half years on
<a class="research-topic" href="{{ '/research/#preference-rankings' | relative_url }}" data-open-dialog="research-note-preference-rankings" aria-haspopup="dialog" aria-controls="research-note-preference-rankings">models of human and LLM preference rankings</a>,
<a class="research-topic" href="#wang2026pipet" data-open-dialog="interest-wang2026pipet" aria-haspopup="dialog" aria-controls="interest-wang2026pipet">efficient language-model architectures</a>, and
<a class="research-topic" href="#singh2026marformer" data-open-dialog="interest-singh2026marformer" aria-haspopup="dialog" aria-controls="interest-singh2026marformer">learning from incomplete information</a>.
I also work with [Daniel Khashabi](https://www.cs.jhu.edu/~danielk/) and [Nicholas Andrews](https://www.cs.jhu.edu/~noa/) on
<a class="research-topic" href="#huang2026speedrunner" data-open-dialog="interest-huang2026speedrunner" aria-haspopup="dialog" aria-controls="interest-huang2026speedrunner">programmatic skill learning</a>.
I'm also fortunate to work with [Yoon Kim](https://people.csail.mit.edu/yoonkim/) at MIT CSAIL on
<a class="research-topic" href="{{ '/research/#rereading-and-memory' | relative_url }}" data-open-dialog="research-note-rereading-and-memory" aria-haspopup="dialog" aria-controls="research-note-rereading-and-memory">improving long-context behavior in linear sequence models</a>.

**Updates:** Our [PipeT](#wang2026pipet) paper has been accepted to **ICLR 2027**. I also received an **Honorable Mention** in the
[CRA Outstanding Undergraduate Researcher Award](https://cra.org/about/awards/outstanding-undergraduate-researcher-award/).
{: .home-updates}

<div class="profile-links">
  <a href="mailto:xwang397@jh.edu">Email</a>
  <a href="{{ '/cv/' | relative_url }}">CV</a>
  <a href="{{ '/sop/' | relative_url }}">SOP</a>
  <a href="https://github.com/tommix626">GitHub</a>
  <a href="https://www.linkedin.com/in/tom-xh-wang">LinkedIn</a>
</div>

{% include acknowledgments.liquid %}

{% include research-identity.liquid %}

<section class="selected-research" aria-labelledby="selected-heading">
  <div class="selected-research-heading">
    <h2 id="selected-heading">Selected Projects and Publications</h2>
    <a href="{{ '/publications/' | relative_url }}" aria-label="See all projects and publications">See all</a>
  </div>
  <div class="publications">{% bibliography --query @*[selected=true] %}</div>
</section>

<section class="contact-section" aria-labelledby="contact-heading">
  <h2 id="contact-heading">Let’s talk research.</h2>
  <p>I’m interested in PhD research on efficient learning and reasoning. You can reach me at <a href="mailto:xwang397@jh.edu">xwang397@jh.edu</a>.</p>
  <p>
    If you’re an undergraduate and think I could help with research, learning, or applications, feel free to reach out for general advice or support.
  </p>
</section>

<section class="fun-things" aria-labelledby="fun-heading">
  <h2 id="fun-heading">Fun things</h2>
  <p>Andy Weir’s <a href="https://galactanet.com/oneoff/theegg.html"><em>The Egg</em></a> changed my philosophy of life.</p>
  <p>I also enjoy the <a href="https://en.wikipedia.org/wiki/Eureka_effect">Eureka moments</a> in puzzle games.</p>
  <div class="game-groups">
    <div class="game-favorites">
      <h3 id="favorite-games">Favorites</h3>
      <ul class="game-strip" aria-labelledby="favorite-games">
        <li>
          <a href="https://www.mobiusdigitalgames.com/outer-wilds.html">
            <img src="{{ '/assets/img/games/outer-wilds.jpg' | relative_url }}" alt="" width="460" height="215" loading="lazy">
            <span>Outer Wilds</span>
          </a>
        </li>
        <li>
          <a href="https://braid-game.com/">
            <img src="{{ '/assets/img/games/braid.jpg' | relative_url }}" alt="" width="460" height="215" loading="lazy">
            <span>Braid</span>
          </a>
        </li>
        <li>
          <a href="https://the-witness.net/">
            <img src="{{ '/assets/img/games/the-witness.jpg' | relative_url }}" alt="" width="460" height="215" loading="lazy">
            <span>The Witness</span>
          </a>
        </li>
      </ul>
    </div>
    <div class="game-current">
      <h3 id="currently-playing">Currently playing</h3>
      <ul class="game-strip" aria-labelledby="currently-playing">
        <li>
          <a href="https://www.orderofthesinkingstar.com/en/">
            <img src="{{ '/assets/img/games/order-of-the-sinking-star.jpg' | relative_url }}" alt="" width="460" height="215" loading="lazy">
            <span>Order of the Sinking Star</span>
          </a>
        </li>
        <li>
          <a href="https://store.steampowered.com/app/1858720/Message_From_Aliens/">
            <img src="{{ '/assets/img/games/message-from-aliens.jpg' | relative_url }}" alt="" width="460" height="215" loading="lazy">
            <span>Message From Aliens</span>
          </a>
        </li>
      </ul>
    </div>
  </div>
</section>

{% include interest-cards.liquid %}

{% include research-notes.liquid %}
