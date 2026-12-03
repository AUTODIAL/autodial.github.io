---
layout: default
title: Research
description: Explore AutoDIAL research in AI for materials discovery, autonomous experimentation, electrochemistry, and trustworthy scientific AI.
---

<header class="research-intro">
  <h1>Research</h1>
  <p class="research-intro__lead">AutoDIAL develops AI methods and autonomous experimental systems to accelerate materials discovery. We also study when the scientific decisions made with these systems can be trusted.</p>
  <p>Our work connects computation, automation, characterization, and electrochemistry in scientific workflows that learn from each experiment.</p>
</header>

<nav class="research-jump" aria-label="Research areas">
  <ul>
    <li><a href="#ai-materials-discovery">AI &amp; computational materials discovery</a></li>
    <li><a href="#autonomous-experimentation">Autonomous experimentation &amp; characterization</a></li>
    <li><a href="#electrochemistry">Electrochemistry &amp; materials discovery</a></li>
    <li><a href="#trustworthy-ai">Trustworthy scientific AI</a></li>
  </ul>
</nav>

<section class="research-area" id="ai-materials-discovery" aria-labelledby="ai-materials-discovery-title">
  <h2 id="ai-materials-discovery-title">AI &amp; Computational Materials Discovery</h2>
  <p>We develop computational methods that help scientists navigate materials spaces, select informative experiments, and learn from scientific data. By connecting these methods to experimental workflows, we can use each result to guide what to measure or make next.</p>
  <h3>Methods and questions</h3>
  <ul class="research-area__topics">
    <li>Active learning and Bayesian optimization</li>
    <li>Information-guided measurement selection</li>
    <li>Language models and AI agents for experiment selection</li>
    <li>Diversity-aware data selection</li>
    <li>Machine-learning interatomic potentials</li>
    <li>AI-assisted materials characterization</li>
  </ul>
  <figure class="research-area__figure">
    <img src="{{ '/assets/images/research/llm-active-learning-workflow-800.webp' | relative_url }}" srcset="{{ '/assets/images/research/llm-active-learning-workflow-800.webp' | relative_url }} 800w, {{ '/assets/images/research/llm-active-learning-workflow-1350.webp' | relative_url }} 1350w" sizes="(max-width: 800px) 100vw, 800px" width="1350" height="638" alt="Diagram of an LLM proposing experiments, matching them to a dataset, and using new observations to guide the next proposal" loading="lazy" decoding="async">
    <figcaption>LLM-guided active learning, from <a href="https://doi.org/10.1038/s41524-026-02136-4">Wang et al., <cite>npj Computational Materials</cite> (2026), Fig. 1</a>. <a href="{{ '/assets/images/research/llm-active-learning-workflow-1350.webp' | relative_url }}">Open figure</a>.</figcaption>
  </figure>
</section>

<section class="research-area" id="autonomous-experimentation" aria-labelledby="autonomous-experimentation-title">
  <h2 id="autonomous-experimentation-title">Autonomous Experimentation &amp; Characterization</h2>
  <p>We build and connect the hardware and software needed for experiments that can run, measure, and adapt with less manual intervention. This includes high-throughput synthesis and characterization as well as methods for choosing where and how to measure next.</p>
  <h3>Methods and questions</h3>
  <ul class="research-area__topics">
    <li>Self-driving laboratories and high-throughput experimentation</li>
    <li>Adaptive data acquisition and region-of-interest selection</li>
    <li>Autonomous scanning electron microscopy</li>
    <li>Automated beamline alignment</li>
    <li>Integrated synthesis and characterization</li>
  </ul>
  <figure class="research-area__figure">
    <img src="{{ '/assets/images/research/ampere-2-platform-800.webp' | relative_url }}" srcset="{{ '/assets/images/research/ampere-2-platform-800.webp' | relative_url }} 800w, {{ '/assets/images/research/ampere-2-platform-1600.webp' | relative_url }} 1600w" sizes="(max-width: 800px) 100vw, 800px" width="4063" height="1380" alt="Photograph and schematic of the AMPERE-2 robotic platform and its electrodeposition and testing tools" loading="lazy" decoding="async">
    <figcaption>AMPERE-2 robotic electrochemistry platform, from <a href="https://doi.org/10.1039/d5dd00180c">Fisker-Bødker et al., <cite>Digital Discovery</cite> (2025), Fig. 1</a>. <a href="{{ '/assets/images/research/ampere-2-platform-1600.webp' | relative_url }}">Open figure</a>. See also our <a href="{{ '/sdls' | relative_url }}">self-driving lab platforms</a>.</figcaption>
  </figure>
</section>

<section class="research-area" id="electrochemistry" aria-labelledby="electrochemistry-title">
  <h2 id="electrochemistry-title">Electrochemistry &amp; Materials Discovery</h2>
  <p>We combine electrochemistry, machine learning, and laboratory automation to discover materials and understand how they behave. Automated campaigns let us explore compositions and operating conditions systematically while improving measurement reproducibility.</p>
  <h3>Methods and questions</h3>
  <ul class="research-area__topics">
    <li>Oxygen evolution catalysts and materials stability</li>
    <li>Corrosion and electrochemical materials synthesis</li>
    <li>High-throughput electrochemical testing</li>
    <li>Connecting experimental results to mechanisms</li>
  </ul>
  <p class="research-area__platforms"><strong>Platforms:</strong> AMPERE and CorrosionMAP. <a href="{{ '/sdls' | relative_url }}">Explore the lab platforms</a>.</p>
  <figure class="research-area__figure">
    <img src="{{ '/assets/images/research/mixed-acceleration-oer-workflow-800.webp' | relative_url }}" srcset="{{ '/assets/images/research/mixed-acceleration-oer-workflow-800.webp' | relative_url }} 800w, {{ '/assets/images/research/mixed-acceleration-oer-workflow-1600.webp' | relative_url }} 1600w" sizes="(max-width: 800px) 100vw, 800px" width="1651" height="1386" alt="Mixed-acceleration workflow connecting catalyst precursors, synthesis, oxygen evolution testing, and machine-learning models" loading="lazy" decoding="async">
    <figcaption>Mixed-acceleration workflow for oxygen evolution catalysts, from <a href="https://doi.org/10.1038/s41929-025-01463-x">Bai et al., <cite>Nature Catalysis</cite> (2026), Fig. 1</a>. <a href="{{ '/assets/images/research/mixed-acceleration-oer-workflow-1600.webp' | relative_url }}">Open figure</a>.</figcaption>
  </figure>
</section>

<section class="research-area" id="trustworthy-ai" aria-labelledby="trustworthy-ai-title">
  <h2 id="trustworthy-ai-title">Trustworthy Scientific AI</h2>
  <p>We test whether scientific models remain useful when data are limited, noisy, or different from their training data. We study uncertainty, generalization, reproducibility, and interpretability so that models can communicate the limits of what they know before they guide an experiment.</p>
  <h3>Methods and questions</h3>
  <ul class="research-area__topics">
    <li>Uncertainty estimation and calibration</li>
    <li>Out-of-distribution generalization</li>
    <li>Robust active learning and data quality</li>
    <li>Model reproducibility and interpretability</li>
  </ul>
  <figure class="research-area__figure">
    <img src="{{ '/assets/images/research/uncertainty-active-learning-formation-energy-640.webp' | relative_url }}" width="640" height="224" alt="Two plots comparing prediction error as active-learning training sets grow under different uncertainty estimates" loading="lazy" decoding="async">
    <figcaption>Formation-energy active-learning results, from <a href="https://doi.org/10.1038/s41524-026-02368-4">Dale et al., <cite>npj Computational Materials</cite> (2026), Fig. 6</a>. <a href="{{ '/assets/images/research/uncertainty-active-learning-formation-energy-640.webp' | relative_url }}">Open figure</a>.</figcaption>
  </figure>
</section>

<aside class="research-more" aria-label="Explore more AutoDIAL work">
  <h2>Explore the work</h2>
  <p>Browse our <a href="{{ '/publications' | relative_url }}">publications</a>, <a href="{{ '/software' | relative_url }}">open software</a>, and <a href="{{ '/sdls' | relative_url }}">self-driving lab platforms</a> for research examples and tools.</p>
</aside>
