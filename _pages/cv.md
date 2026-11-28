---
layout: page
permalink: /cv/
title: CV
description: Xiheng Tom Wang · Computer Science and Applied Mathematics & Statistics
nav: true
nav_order: 3
cv_pdf: /assets/pdf/Xiheng_Tom_Wang_CV.pdf
---

{% assign cv_pdf_url = page.cv_pdf | relative_url %}

<div class="cv-actions">
  <a class="paper-button" href="{{ cv_pdf_url }}" target="_blank" rel="noopener">Open PDF in a new tab</a>
  <a class="paper-button" href="{{ cv_pdf_url }}" download="Xiheng_Tom_Wang_CV.pdf">Download PDF</a>
</div>

<object class="cv-pdf" data="{{ cv_pdf_url }}#view=FitH&amp;navpanes=0" type="application/pdf" aria-label="Xiheng Tom Wang’s curriculum vitae, two-page PDF">
  <p>Your browser cannot display the PDF here. <a href="{{ cv_pdf_url }}">Open or download my CV</a>.</p>
</object>
