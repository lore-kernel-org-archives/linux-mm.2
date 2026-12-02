Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E7FF606A68A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFItU1Qo
Received: by kanga.kvack.org (Postfix)
	id D12876B05C3; Wed,  2 Dec 2026 13:32:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC5216B062E; Wed,  2 Dec 2026 13:32:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB2916B0631; Wed,  2 Dec 2026 13:32:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 92DE06B05C3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:32:51 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 26B6BC048E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:32:51 +0000 (UTC)
X-FDA: 85499889342.02.63A4197
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	by imf18.hostedemail.com (Postfix) with ESMTP id 4C6EC1C0013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:32:49 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fFItU1Qo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796236369;
	b=d4c0klq7Z2kTg33h5o0jjDnnPWafPzzaVhW2Jfc1F29vZsY4j24BNgb180aWlAe9RPX9Cf
	ZgV0cquwshWeEcLBkpkpzzvMrNSliImWc9IsRi/idQcAlovrVUHg59NmsJIUZyNTRFa27R
	0EYF6knlKU9T1sXQx9KmSsEnJmeU8nI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796236369;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+XPqCq6OPlngLUAAvkd+Yof5fgUbVn+QyFRvGcfmO1A=;
	b=ZXkQ0Av1zRg1sN5UtGW6KZqvqaG9Xe0FuT2FzeseJY8rMUwwh21ZtKjfjqeKoojBNjDmFZ
	zRNT4Hdb9tU4vgvLpcHyuDiw04d4ri28F8L+GkbDV/qj6hbv3wkfFRaOkRFX8OT+ICyyvs
	OUw8usFb2KniaQTOD1gmhxWD1+WAqRc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fFItU1Qo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b3a39d0dso6218033a34.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 10:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796236368; x=1796841168; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+XPqCq6OPlngLUAAvkd+Yof5fgUbVn+QyFRvGcfmO1A=;
        b=fFItU1QoJ5MQOiX6Xgrd3L5wXM420HZ5+qm779QnLEeZMXk62nObp2nGpFDmMG7pJ4
         gLve21FryxDafynpLl0Q88OVcudcoTTDrCqyQzDcGk4tN/hqQmsmJnFSX0KldnnE36uN
         auHorvB0n7ApQTE7USSLUptopjWMKUcil/8LaILZM+cJGSdyqybVIRfG16zTjpF2HUbt
         OtQhDICorP+6YxX69Qz8HHtVzaEsY7NbQwT4vV40Yt779nBDXU10+UzaV0SLkTlyQM8k
         6WxsxgYkoeaKNptMzE+KIr7fEfbhADhOlUQM3c9fP0+VbtdelKq1P50ifUEWEYKYoXiI
         Ftxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236368; x=1796841168;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XPqCq6OPlngLUAAvkd+Yof5fgUbVn+QyFRvGcfmO1A=;
        b=xME5bm13wBOFMZrgF/tuZdzHJMAiWusNQ0IPRhmzKuPeQCxfMc4dRyJu0bllnMiZGT
         8rXAm6TODEjWKtEaa2XCXybxzwOilYt/AYuB+wyWjhFzp8d+WWQ6bR7I8mRT+EbjgVpS
         nFu0yJZTGPSIaRyI1M/KXZmkdOZ00eaHnyoSqDuwozr922W9i2P1sP3Q0OpUlteIBMgm
         JExpMAtACC2aqNZ7hfObQZpB/2K9zna/FKbIPjH6MVhxdAOzyTHBxir6fFeGF88bh+UD
         SsFlJARZQ1arijJcwLEvIHMoyjc24pdk+3zmSSlR+FE7jKNMxFrvjBQA7ncWk+yaeNSb
         zgNw==
X-Forwarded-Encrypted: i=1; AL+hErFMnUQShINUpAMUooY9MAd1D79uN2dnUdi+7rnT8ghR6MSjXx2iQDiX/7SkBlRK6ymHXFa9XZEn8w==@kvack.org
X-Gm-Message-State: APuU4Z/0D9siPHJG6/DSu+I2CP63pG+WQXK8H9nxmdRuJ4MfTJxvxf92
	uRWWzkC6QiBl4e6aoJek32rtnC/yhze6W4Vix6szVm0OxVjH+NMDR9jSJRW6hg==
X-Gm-Gg: AZFdTZcLGTWc7plInp6fIXd/GPsCK1etEIJsDnHtz0zd5+yoUBGel4bgD+KERJ1O0Ai
	rP4PFvp6uHa6SVkgO0BCqIUbGOLheXLfGJ9VlrfEDtYpXNkaIXzjk0IbkmeKwymwhqUkSaaZlSN
	4CXFhPXHSAea4CACgiuLfmDFMTc3S/cCEwAdSD6+96jpv1Sy5rT3KxZcQDEysNiKbLq4CmyRaSV
	D/JKy84OCxQJ2uIK66Ti6k7E9zLcs2XaMrXnFSpdRqeHN3unrcP5HpbMwWD5TfaY94UOsu7TYch
	qFz9rMemT773KhRaUB6za9OzXF91dWh39TIW594jFmmbtvKUH9/N1M0ZzZH6v1e5SblipxNI+7z
	KB+cJIybkptTahdzrqrnxirihaIbXA57SxYJaYDF0284fepr1U5219GJaOPnpW17aDBayTm1MYe
	volqbROVb5RyMlgocvQre4c9BEST7Rcb1nCb1deoJ73XRa//LYEmY7giU0mOyJO/iBzDO38epYt
	q8RUR/PUz+k9UC3TuZaDEyem8bJeNKgXB4mnrU0sN9OwvGdFMj9kNZ8MyaIT+hjuzDgUsFa2qMd
	bI6Q8eb3nra2kfFIu8E1Q6ZUN3Qmlm05ecoeskMXGTdfFsQR2P+TTFzpgJk=
X-Received: by 2002:a05:6830:b14:b0:81e:a323:f3bc with SMTP id 46e09a7af769-86315963eaemr44690988a34.13.1796236368179;
        Wed, 02 Dec 2026 10:32:48 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631682200esm28921621a34.2.2026.12.02.10.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:32:47 -0800 (PST)
Date: Wed, 2 Dec 2026 10:32:47 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH 0/3] mm/page_alloc: drop the pcp lock before re-enabling
 IRQs
Message-ID: <20261202182114.2250433-1-joshua.hahnjy@gmail.com>
References: <20261125212730.1128631-1-joshua.hahnjy@gmail.com>
 <aw4XIYgoOCDA0ND8@minisforum>
 <20261201161138.294531-2-joshua.hahnjy@gmail.com>
 <20261201213125.294531-5-joshua.hahnjy@gmail.com>
 <aw9aooZ8D0per2QJ@thinkstation>
 <aw-IL00YfpKzAKo_@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw-IL00YfpKzAKo_@thinkstation>
X-Stat-Signature: tkonx5fs5w6x1rt3yb9xafs569c6ihow
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4C6EC1C0013
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796236369-51403
X-HE-Meta: U2FsdGVkX19HD1tNhXKd2v0gfjhA0PKJ+rKk9miQEu4kcitlYeN37Cor7tjpPVjFeiJYr7zh8dH4PJlG9oZ3tqcgZHPK1rFUgIR9212oCN6TW8jK0kmAaqNlihtTfuoRAqZKBrTQecy4Pugxc/E901q+HNOB8gPS5YCpwJTGrTQ57SZm2npTiUbSKgp90fnvJyIyDum8WzvTgN+Gn7WTIe+6SpgC/HuSyWhIjjcByblG1qPdHpvElr1oMtpxTljeQdchGNQRVnylxD/t/bCRoxq3AUdVBluq2cRRkK/s02kE1RG7+2CtQiM7XUNHW+Krnw8UvJhhDhjNWFDQ0NOExUD4N4FeALaeo3pZMhRDZzFZ2DcZbXZbGpr0aQg6pAPpdqtBhaFUzK5x0GGgeKqVohyhR8uYfhhgdgjp+T2oROsc+hP2R2m9UbU0bd5WV++89uxWv0rWeNfN+mjENLIwelHizn6Ve2Fz+L+eVW0E4Yir3GyxqJ1mpZmBzm1vX0YnFgoXWPuRNje44t1Rt6ywoQJRId/aspi5T2rSORc5mSjy/DIaOZayAZYQuTXVsYaFIwCRuQ9jIwJhngX5l2+NwErmaCFDElZagFitHxlD07WhxLePHOqw4VxVZAmCBbW+i/ZJB0kZG+sKadvP8/Rxcjlf7kiZi9pq/Y0QT6ccOqdETn8Z2aWBzaDze46l9/ollCjQCzUneRBHFfN6ghJdiBpAjWcbOnketDDsUtTRaEOzLONYPaTG7e5QKjmPsstmjIKisKtz8IHnKaGfiwVMG2GgrLc8PYGQTeKrhDxQsOGIOB/fDg2oEBIDMgFoJzoF/Lj9J+vdEzfmxE9QBk/i6IOGYBHDlIF445t7W8XDhhX/WbwMW7DYVZ7sIDQjYsuLeiDKLcp4oE019PsVWEr03p8oGu7l3exvX9ezCJdf8dFjzbrNqe+muUd8dC1Wb4vXH1bT57PtixaKog9LfiJ
 xKNjd/MO
 iVdNioh3H6emuut6BsYCp5TsjVQ21WzlgyghJ91YW42Tk0LwULqvTKhT0+iFLjeN6z66Yk0S1doeDC6ZD2vbVYSxumiZ5hVJWiS7+InwOn9tOpeOs4mffyfyjq5ITSsf2/JCjF0L0AaT17i9DFN6gsKGHNi9S/JpNCQga66X5bgPx3R77CgeOAu6y9Wn3AYUu3TZv+D0T0aEuW3Av7pl/6rws06KZJ4KjXOg1H+p5eZDOpqr8YFaw+TnVe3eBR6Kl/E865pugcXRp+iOGE1Zn0VY30d360cATeKA7+of2GbwJU8335dZ3ELmYMG3/4aNmupxYMdv+RPzlp0V9xbsfXKu6pXGywfOd+MFTxlKSkiSSIhhZmBG4wYEZZ782NBaXysSvoIkCb868NQOO3bIk0E+3evqkFppDCMS1qU3zq3XOtlewMPPAbe2QTkObagCZPmPI5Uw17fuIV1vn81cQhD+pMlThXg6j6PVECXSsrfVbJGMc90snFmmzVTo7U5GlmDFtCJLvGfaKWwrXhBeYRRGGAW0ZWoK3/xJ7GiYLavi6m8L3bUPZBdPX3u6JckZoHoAeKfxxAWPYiPCZiqUV3fgoUx2zL+rwRtn/PxHNXvxo7DoEdjWZsOGPMvmP5x8jFfT8Gw6whB7AxopLaUnb/rLDGJLiTFo2f8f3xGMY5Ne9KG7uxOhAQvuyUznoGp0jmk5xv4515Cj2EZVdTERS31Nz1GPQ9eiGSFjxuqG3QHO6uMvLohwss1phRhHC57VbUAEcJzcAruh/AOsJYdsx0J6Kk6IySRNYwAvhwpwLd3QxHNKqO09zCyiMNzh6Q3JvBHr7s09RdctrpoU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 03:24:16AM +0000, Harry Yoo wrote:
> On Tue, Dec 01, 2026 at 11:53:48PM +0000, Harry Yoo wrote:
> > On Tue, Dec 01, 2026 at 02:05:57PM -0800, Joshua Hahn wrote:
> > > > > The PCP lock is already complicated and now we're trying to add more
> > > > > complexity only to avoid disabling and enabling IRQ around the PCP
> > > > > lock in the common path.
> > > > > 
> > > > > We should probably revisit the tradeoff made in [1] instead of adding
> > > > > more complexity, what do you think?
> > > > 
> > > > Yeah, I think this is very reasonable :p It does seem like a lot to
> > > > remember about when the IRQ is enabled / disabled and who needs to
> > > > remember what... I also did not really like the fact that the locking
> > > > and IRQ toggling wouldn't be FILO if we switched the order of the
> > > > pcp unlock and IRQ enabling.
> > > > 
> > > > Anyways, let me do some benchmarking to revisit the cost and the
> > > > tradeoffs. It would essentially be a revert of Mel's commit but I think
> > > > there's been a lot of changes on top of it over the years, it might
> > > > be a bit more plumbing than a simple revert.
> > > 
> > > Hey Harry, so I did some quick prototyping with AI (diff at the end).
> > 
> > We don't need pcpu_task_pin()/unpin() if we disable IRQs
> 
> Sorry this is not exactly something we've had in the past, so I need to
> describe it further.
> 
> > and so the
> > regression might be overestimated as we disable migration AND IRQs.
> 
> It's not "overestimated" in terms of measuring performance of the
> revert... but it's still silly to disable both preemption and IRQs
> and we can probably do better here.
> 
> pcp_spin_trylock() on !RT should disable IRQs first and then call
> spin_trylock().
> 
> on RT it should disable migration and then call spin_trylock().
> 
> This avoids allocating pages from a different CPU's PCP by mistake
> due to task migration.

Hi Harry,

That makes a lot of sense, I tried the change the way you described, so
on !RT pcp_spin_trylock() is just local_irq_save() and spin_trylock(),
and on RT it's migrate_disable() and then spin_trylock().

I ran the benchmarks again with the changes, this one is David's
benchmark (alloc_pages() + __free_pages() on one CPU). The value is
mean time it took in ns +- the standard deviation, across 50 runs:

+---------+-------------+-------------+-------------+
|         |   mm-new    |   revert    |   no-pin    |
+---------+-------------+-------------+-------------+
| order-0 | 80.0 +- 0.9 | 85.2 +- 0.3 | 85.5 +- 0.5 |
| order-1 | 79.7 +- 0.4 | 88.1 +- 0.4 | 87.0 +- 0.0 |
| order-3 | 85.9 +- 0.9 | 95.5 +- 1.1 | 94.6 +- 0.7 |
+---------+-------------+-------------+-------------+

Unfortunately it seems like the majority of the cost comes from the IRQ,
the pin is only about 1 ns compared to the revert only.

And this is the result for will-it-scale (process mode). Here the value
is millions of faults per sec, also for mean +- standard deviation.
So higher is better here. Across 5 runs I got:

page_fault1:
+-------+----------------+------------------------+------------------------+
| tasks |     mm-new     |         revert         |         no-pin         |
+-------+----------------+------------------------+------------------------+
|     1 | 1.065 +- 0.021 | 1.060 +- 0.004 (-0.4%) | 1.077 +- 0.003 (+1.2%) |
|    16 | 7.073 +- 0.379 | 7.170 +- 0.088 (+1.4%) | 7.452 +- 0.131 (+5.4%) |
|    64 | 6.921 +- 0.262 | 6.897 +- 0.308 (-0.3%) | 7.091 +- 0.260 (+2.5%) |
|   128 | 6.208 +- 0.159 | 6.154 +- 0.372 (-0.9%) | 6.334 +- 0.439 (+2.0%) |
+-------+----------------+------------------------+------------------------+

page_fault2:
+-------+----------------+------------------------+------------------------+
| tasks |     mm-new     |         revert         |         no-pin         |
+-------+----------------+------------------------+------------------------+
|     1 | 0.743 +- 0.036 | 0.728 +- 0.028 (-1.9%) | 0.765 +- 0.037 (+2.9%) |
|    16 | 5.213 +- 0.044 | 5.267 +- 0.052 (+1.0%) | 5.249 +- 0.112 (+0.7%) |
|    64 | 6.675 +- 0.077 | 6.467 +- 0.045 (-3.1%) | 6.748 +- 0.122 (+1.1%) |
|   128 | 6.277 +- 0.193 | 6.330 +- 0.247 (+0.8%) | 6.306 +- 0.221 (+0.5%) |
+-------+----------------+------------------------+------------------------+

Compared to before, it seems like we get much better results this time,
and this is probably more reflective of what we end up seeing in real
workloads anyways. But note that the standard deviation looks pretty
high and all the gains are within the standard deviation, so I wouldn't
read too much into the + as a real win :p

At least we know it isn't regressing too obviously.

Everything considered I think this is:
- Around 5-9 ns per alloc/free pair in a microbenchmark
- No real difference to throughput in realistic workloads

