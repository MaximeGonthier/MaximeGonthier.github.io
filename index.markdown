---
layout: page
permalink: /
excerpt: Academic web page
does_not_need_title: true
---

<section class="hero">
  <div class="hero-text">
    <!-- <img class="hero-avatar" src="/assets/projects/maxime.png" alt="Maxime Gonthier" /> -->
    <h1 class="hero-greeting">Hi, I'm Maxime!</h1>
    <p class="hero-bio">
      I'm a post-doctoral fellow at <a href="https://www.inria.fr/en/inria-centre-university-bordeaux">Inria Bordeaux</a>, in the <a href="https://team.inria.fr/tadaam/">TADAAM</a> team, where I work on I/O for HPC systems, scheduling, data locality, GPUs and energy-aware computing.
      My goal is to make <strong>HPC systems and Cloud computing</strong> run fast and green, while using fewer computing resources.
    </p>

    <ul class="hero-tags" aria-label="Research keywords">
      <li>Scheduling</li>
      <li>Data locality</li>
      <li>GPUs</li>
      <li>Energy &amp; carbon-aware scheduling</li>
      <li>HPC user incentives</li>
      <li>Erasure coding</li>
      <li>Parallel algorithms</li>
      <li>Deadline-aware scheduling</li>
      <li>LLM scheduling</li>
      <li>I/O clustering</li>
      <li>Data-intensive computing</li>
    </ul>
    <div class="hero-socials">
      <a href="https://github.com/MaximeGonthier" title="GitHub" aria-label="GitHub"><i class="svg-icon github"></i></a>
      <a href="https://www.linkedin.com/in/maxime-gonthier-198b96195" title="LinkedIn" aria-label="LinkedIn"><i class="svg-icon linkedin"></i></a>
      <a href="https://scholar.google.com/citations?user=Y-BmF8gAAAAJ" title="Google Scholar" aria-label="Google Scholar"><img class="hero-social-img" src="/assets/about/googlescholar_icon.svg" alt="Google Scholar" /></a>
      <a href="mailto:maxjp.gr@gmail.com" title="Email" aria-label="Email"><i class="svg-icon email"></i></a>
    </div>
    <p class="visitor-count" id="visitorCount" aria-live="polite" hidden>
      <span class="visitor-eye" aria-hidden="true">&#128065;</span>
      <span id="visitorCountNumber"></span> <span id="visitorCountLabel">visitors</span>
    </p>
    <!-- The whole box opens the deadlines (stretched link); the GitHub link sits above it. -->
    <div class="hpc-card">
      <svg class="hpc-card-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false">
        <rect x="3" y="5" width="18" height="16" rx="2.5"/>
        <path d="M3 10h18M8 3v4M16 3v4"/>
        <path d="M8 14.5h3M8 17.5h6"/>
      </svg>
      <p class="hpc-card-text">I maintain a list of <a class="hpc-card-link" href="https://maximegonthier.github.io/HPC-conferences/">HPC conference deadlines</a>, updated every day (<a class="hpc-card-source" href="https://github.com/MaximeGonthier/HPC-conferences">source on GitHub</a>).</p>
      <span class="hpc-card-arrow" aria-hidden="true">&rarr;</span>
    </div>
  </div>
</section>

<h1 style="margin:0px; font-size: 36px">About</h1>

- Before working at INRIA Bordeaux, I was a post-doctoral fellow at the <a href="https://www.uchicago.edu/">University of Chicago</a> and <a href="https://www.anl.gov/">Argonne National Laboratory</a>. 
I was part of <a href="https://labs.globus.org/">Globus Labs</a> and worked with the supervision of <a href="https://www.anl.gov/profile/ian-t-foster">Ian Foster</a> and <a href="https://cs.uchicago.edu/people/kyle-chard/">Kyle Chard</a>.
- I received my <a href="https://theses.hal.science/tel-04260094/file/GONTHIER_Maxime_2023ENSL0061.pdf">PhD</a> at <a href="http://www.ens-lyon.fr/">ENS Lyon</a> in 2023. I worked in the <a href="http://www.ens-lyon.fr/LIP/ROMA/">ROMA team</a> at the LIP laboratory under the supervision of <a href="http://perso.ens-lyon.fr/loris.marchal/" label="Loris MARCHAL website">Loris Marchal</a> (ENS Lyon, CNRS) and in the <a href="https://www.inria.fr/fr/storm">STORM team</a> at <a href="https://www.inria.fr/fr/centre-inria-universite-bordeaux">INRIA Bordeaux</a> under the supervision of <a href="https://dept-info.labri.fr/~thibault/" label="link to the Samuel THIBAULT's website"> Samuel Thibault</a> (Université de Bordeaux, Inria).

<h1 style="font-size: 36px">Selected publications</h1>

<div class="row publications">
    <div class="col-sm-5 vcenter marginbottom">
        <!-- TODO: replace with the publication image -->
        <img class="img-responsive pub-image" src="/assets/about/carbon_credit_img.png" alt="Core Hours and Carbon Credits: Incentivizing Sustainability in HPC" />
    </div>
    <div class="col-sm-7 vcenter" style="text-align: justify;">
        <p class="title">Core Hours and Carbon Credits: Incentivizing Sustainability in HPC</p>
        <p class="authors">Alok Kamatar, Maxime Gonthier, Valerie Hayot-Sasson, André Bauer, Marcin Copik, Raul Castro Fernandez, Torsten Hoefler, Kyle Chard, Ian Foster</p>
        <p class="conf">SC 2025</p>
        <p class="description">
            User choices, such as where to run, can be as consequential as provider decisions for the environmental impact of HPC. Our survey of 300 HPC users finds that fewer than 30% of them are aware of their energy consumption. We propose two multi-resource accounting methods that charge for computations based on their energy consumption or carbon footprint, and evaluate them through simulation and a user study. Feedback alone had no effect, but associating energy with cost incentivized users to select more efficient resources and use 40% less energy.
        </p>
        <div class="links">
            <a href="https://doi.org/10.1145/3712285.3759858">Paper</a>
            <a href="https://doi.org/10.1145/3712285.3759858">DOI</a>
        </div>
    </div>
</div>

<div class="row publications">
    <div class="col-sm-5 vcenter marginbottom">
        <img class="img-responsive pub-image" src="/assets/about/jpdc*.png" alt="A scheduler to foster data locality for GPU and out-of-core task-based linear algebra applications" />
    </div>
    <div class="col-sm-7 vcenter" style="text-align: justify;">
        <p class="title">A scheduler to foster data locality for GPU and out-of-core task-based linear algebra applications</p>
        <p class="authors">Maxime Gonthier, Loris Marchal, Samuel Thibault</p>
        <p class="conf">JPDC 2025 (extended work) - IPDPS 2022 (original work)</p>
        <p class="description">
            We propose a scheduler for task-based runtimes that improves data locality for out-of-core linear algebra computations in order to reduce data movement, with a data-aware strategy for both task scheduling and data eviction from limited memories. Implemented in StarPU, it achieves comparable performance to existing schedulers when memory is not a constraint, and significantly better performance when application input data exceeds memory, on both GPUs and CPU cores. The proposed scheduler is available on the main branch of StarPU and will be released with StarPU 1.5. You can use it right now by selecting the "darts" scheduler.
        </p>
        <div class="links">
            <a href="https://www.sciencedirect.com/science/article/pii/S0743731525001376">Paper</a>
            <a href="https://doi.org/10.1016/j.jpdc.2025.105170">DOI</a>
        </div>
    </div>
</div>

<div class="row publications">
    <div class="col-sm-5 vcenter marginbottom">
        <img class="img-responsive pub-image" src="/assets/about/drex_illustration.png" alt="D-Rex: Heterogeneity-Aware Reliability Framework and Adaptive Algorithms for Distributed Storage" />
    </div>
    <div class="col-sm-7 vcenter" style="text-align: justify;">
        <p class="title">D-Rex: Heterogeneity-Aware Reliability Framework and Adaptive Algorithms for Distributed Storage</p>
        <p class="authors">Maxime Gonthier, Dante D. Sanchez-Gallegos, Haochen Pan, Bogdan Nicolae, Sicheng Zhou, Hai Duc Nguyen, Valerie Hayot-Sasson, Greg Pauloski, Jesus Carretero, Kyle Chard, Ian Foster</p>
        <p class="conf">ICS 2025</p>
        <p class="description">
            Distributed storage is challenged by the heterogeneity of nodes in capacity, I/O performance, and failure rates, while erasure coding adds reliability at a high computational cost. D-Rex tackles both: we propose two dynamic schedulers, D-Rex LB and D-Rex SC, that adaptively choose erasure coding parameters and map data chunks to heterogeneous nodes under user-defined reliability requirements, plus two greedy algorithms for storage utilization and load balancing. Our dynamic schedulers store on average 45% more data items without significantly degrading I/O throughput compared to state-of-the-art algorithms.
        </p>
        <div class="links">
            <a href="https://doi.org/10.1145/3721145.3730412">Paper</a>
            <a href="https://doi.org/10.1145/3721145.3730412">DOI</a>
        </div>
    </div>
</div>

<div class="row publications">
    <div class="col-sm-5 vcenter marginbottom">
        <img class="img-responsive pub-image" src="/assets/about/deadlineschedulingimg.png" alt="Deadline-Aware Scheduling of Mixed-Criticality Tasks" />
    </div>
    <div class="col-sm-7 vcenter" style="text-align: justify;">
        <p class="title">Deadline-Aware Scheduling of Mixed-Criticality Tasks</p>
        <p class="authors">Maxime Gonthier, Kyle Chard, Ian Foster, Loris Marchal, Frédéric Vivien</p>
        <p class="conf">ICPP 2025</p>
        <p class="description">
            HPC centers and cloud providers mix routine tasks with urgent real-time computations that must meet hard deadlines. Rather than reserving resources or killing lower-criticality tasks, we interleave critical and non-critical tasks. We formulate a bi-objective problem. Our goal is to guarantee all critical tasks meet their deadlines while minimizing the maximum flow of non-critical tasks. We prove an approximation algorithm as well as a lower bound, and develop several heuristics. Extensive simulations on synthetic and real-world workloads show one of our heuristic (in green on the figure) reduces the maximum flow of non-critical tasks by up to 14% compared to static resource partitioning.
        </p>
        <div class="links">
            <a href="https://doi.org/10.1145/3754598.3754639">Paper</a>
            <a href="https://doi.org/10.1145/3754598.3754639">DOI</a>
        </div>
    </div>
</div>

<h1 style="font-size: 36px">PhD defense</h1>

<p>My PhD defense took place on September 25<sup>th</sup>, 2023 at the <a href="https://www.labri.fr/" alt="">LaBRI</a> in Bordeaux, France. The title of the presentation was <span class="bold-text">Scheduling Under Memory Constraint in Task-based Runtime Systems</span>.<br>
<span class="bold-text">Abstract:</span> Hardware accelerators, such as GPUs, now provide a large part of the computational power used for scientific simulations. GPUs come with their own limited memory and are connected to the main memory of the machine via a bus with limited bandwidth.  Scientific simulations often operate on very large data, to the point of not fitting in the limited GPU memory. In this case, one has to turn to out-of-core computing, where data movement quickly becomes a performance bottleneck. During this thesis, we worked on the problem of scheduling for a task-based runtime to improve data locality in an out-of-core setting, in order to reduce data movements. We designed strategies for both task scheduling and data eviction from limited memories. We implemented them in the StarPU runtime and compared them to existing scheduling techniques. Our strategies achieves significantly better performance when scheduling tasks on multiple GPUs with limited memory, as well as on multiple CPU cores with limited main memory.
</p>
<p>My PhD manuscript is available <a href="https://dumas.ccsd.cnrs.fr/THESES-ENS-LYON/tel-04260094v1" label="Access to my PhD manuscript" download>here</a>. A capture of my PhD defense is also available:</p>
<div class="video-embed">
  <iframe src="https://www.youtube.com/embed/6lCvyj4qtcQ?si=ZESnkhbeYUaszu_q" title="Recording of my PhD defense" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy">
    <span class="italic-text">Your browser does not support this video :(</span>
  </iframe>
</div>

<p>Execution of a Cholesky factorization using StarPU under two schedulers, DMDAS and DARTS. Use the buttons to switch between them:</p>
<div class="video-switch">
  <div class="video-switch__buttons">
    <button type="button" class="video-switch__btn" data-cholesky-mp4="/assets/about/cholesky_dmdas.mp4" data-cholesky-webm="/assets/about/cholesky_dmdas.webm" aria-pressed="true">DMDAS</button>
    <button type="button" class="video-switch__btn" data-cholesky-mp4="/assets/about/cholesky_darts.mp4" data-cholesky-webm="/assets/about/cholesky_darts.webm" aria-pressed="false">DARTS</button>
  </div>
  <div class="video-switch__frame">
    <video id="choleskyVideo" poster="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAAAAACwAAAAAAQABAAACAkQBADs=" controls loop playsinline preload="metadata">
      <source src="/assets/about/cholesky_dmdas.mp4" type='video/mp4; codecs="avc1.64001F"'>
      <source src="/assets/about/cholesky_dmdas.webm" type='video/webm; codecs="vp9"'>
      <span class="italic-text">Your browser does not support this video :(</span>
    </video>
  </div>
  <p class="video-switch__caption">Animations made by <a href="https://dept-info.labri.fr/~thibault/" label="link to the Samuel THIBAULT's website">Samuel Thibault</a>. Both runs last the same time, so switching keeps the playback position.</p>
</div>

<script>
  // Cholesky capture switcher. Both runs have the same length, so the playback
  // position (and play/pause state) carries over when swapping schedulers —
  // that way the two are compared at the same point of the execution.
  // Each run exists as H.264 MP4 and VP9 WebM: some browsers (e.g. Opera on
  // Linux) ship without H.264, so fall back to WebM when MP4 can't be decoded.
  // Both share a black 1×1 GIF poster, so the frame is plain black before
  // playback and while a swapped source loads.
  (function () {
    var video = document.getElementById('choleskyVideo');
    if (!video) return;
    var buttons = Array.prototype.slice.call(document.querySelectorAll('[data-cholesky-mp4]'));
    var useWebm = video.canPlayType('video/mp4; codecs="avc1.64001F"') === '' &&
                  video.canPlayType('video/webm; codecs="vp9"') !== '';
    var current = buttons.filter(function (b) { return b.getAttribute('aria-pressed') === 'true'; })[0];

    buttons.forEach(function (btn) {
      btn.addEventListener('click', function () {
        if (btn === current) return;
        current = btn;

        var time = video.currentTime;
        var wasPlaying = !video.paused && !video.ended;

        video.addEventListener('loadedmetadata', function restore() {
          video.removeEventListener('loadedmetadata', restore);
          // Seeking hides the poster, so skip it when there is no position to
          // carry over: switching before playback stays black.
          if (time > 0) { video.currentTime = Math.min(time, video.duration || time); }
          if (wasPlaying) { video.play(); }
        });

        video.setAttribute('src', btn.getAttribute(useWebm ? 'data-cholesky-webm' : 'data-cholesky-mp4'));
        video.load();

        buttons.forEach(function (b) {
          b.setAttribute('aria-pressed', b === btn ? 'true' : 'false');
        });
      });
    });
  })();

  // Visitors of the home page (path "/"), from GoatCounter, which counts every page
  // through _includes/analytics.html. Not /counter/TOTAL.json: the account also counts
  // the HPC-conferences and howmuchcaffeine pages. Counts can be a few hours old, and
  // the line stays hidden before the first visit is counted or if GoatCounter is blocked.
  (function () {
    var line = document.getElementById('visitorCount');
    if (!line || !window.fetch) return;
    fetch('https://{{ site.goatcounter }}.goatcounter.com/counter/' + encodeURIComponent('/') + '.json')
      .then(function (r) {
        if (!r.ok) throw new Error('HTTP ' + r.status);
        return r.json();
      })
      .then(function (data) {
        // count is a string with thousands separators, e.g. "1,234"
        document.getElementById('visitorCountNumber').textContent = data.count;
        document.getElementById('visitorCountLabel').textContent = data.count === '1' ? 'visitor' : 'visitors';
        line.hidden = false;
      })
      .catch(function () {
        // Blocked, offline or no visit counted yet: keep the line hidden.
      });
  })();
</script>
