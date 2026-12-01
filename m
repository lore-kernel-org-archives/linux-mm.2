Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F036606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 22:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DULSqEyy
Received: by kanga.kvack.org (Postfix)
	id 387CD6B0626; Tue,  1 Dec 2026 17:06:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3109B6B062D; Tue,  1 Dec 2026 17:06:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D8E56B067E; Tue,  1 Dec 2026 17:06:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D853B6B0626
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:06:02 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 34CBFC013A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:06:02 +0000 (UTC)
X-FDA: 85496797764.16.DEE8CD5
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4E82020006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:06:00 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DULSqEyy;
	spf=pass (imf31.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796162760;
	b=xmf8O6M7CTfhgiEM2o9iyh6L2Blwc/Bdc534/jKMQ4iQ2mgB0/ktoDWGnBgmWzyST3Wv5v
	QSib/2OuDr00tufrdm1kW947FY4yA1CrLJBPy+BQiEar9l4VrM57W4qWL7FrVDgG2vOT00
	RaEGnEDumb4Sf6Drulgty9HV9CiThk0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796162760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+36avX+/BC+yHhwR7exVHFMgN6hko889Nn+nZxsAsCA=;
	b=mfWSwyQyi+RsVIg6ih04e4yZmRpMEWyKGvFVNXZJdSH/6TbTpDZPWxPYq+21gaq2Ieg4or
	61QqLV+hAUkCyfKouALvpkB2VQBO7KZ5FCTVVxKRNEi7ZYkYEd80miKqUGLmtDsx9NdMgt
	8GOg8umcKJnn8aCf72U+hTgp0/+H78U=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DULSqEyy;
	spf=pass (imf31.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8633b750a19so4656133a34.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 14:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162759; x=1796767559; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+36avX+/BC+yHhwR7exVHFMgN6hko889Nn+nZxsAsCA=;
        b=DULSqEyyfLyDnW0ADNw88CibqWEFMCGdsdbfGnOMqzZHsubZGMjYPhxwpU6pqvVFTM
         7pqtsIs6aUzBk2TqlbOZuSfFsLRetyr1YgBOaB0OQ8sbGCyPs4W5grhWnEGpCGYXIBEH
         j9x/e3nHaj/6GtLGfDlqIY1P7kvnpY5pzu7AvBDy/LC3/0fLK7vT9A07KyVuITJaDO9d
         dPbf5/gFk7rdxMBtlh+vN/AYeKqvwf4cfBYao+DrqkV78VPbV1ncOfpZWcKVcm257dA/
         hBaWrxX79JbcLSWWt1agHoJWUM9S6y62lTjLkVc8dIBk67f0p7G/7OEtbMbRfyM2BNoJ
         gLKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162759; x=1796767559;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+36avX+/BC+yHhwR7exVHFMgN6hko889Nn+nZxsAsCA=;
        b=C86Q2N/D0YNwN2OYBDYwj6/REOIEptUYd1h+7qrfHIb/aBXRwM7T7Tip2uBrAzbPck
         W6bWo1inyCzmaJi/ytnDsz2BznKgGRRndkzyE8eOMaZF9PRHY1LKM2SRo6gfj2YXXija
         jalKQ7qpwkOQZheQ2j3MKXIt4qmN9frRLZYTNtJAD1UKNBPfMEUqa5SLrDuN7pr3K4Xf
         JbkycwnJ6qghGLJWI/muz+BiMETK5nZbyAJGmKYV+Zx3SeBZybM2UD+rT+/Z0bi6IM/1
         aIXGt8FA2x8pIhm6kbXX/gL4TFfr9xGhmYWBEG8ibSupU6DkRhPBcG++LGohHyk7IrQj
         11EA==
X-Forwarded-Encrypted: i=1; AL+hErECGIhKQFK+trVRqyl32bqTXsEvpt7x8qT/xov2N9+YGKQdtZ2S3dB1RFCY53yruZUDW/wgiA+wRA==@kvack.org
X-Gm-Message-State: APuU4Z9u0pp5naISFGxCSn6XJS/u5lUhxTBthdIm/TRqww7+1JKfVqFv
	svCsYCZUJJTvZePKXgengrbSOHHWUYGCBQPgNW6ccUMk5U4ELJ9ytEj4
X-Gm-Gg: AZFdTZcaMIjPaBDps6kk4IEL1wKGPXI9EmnG9iN7FQpYUNxwoKSD5u7wDBk8oXRheLA
	57ClVCWVspV/Xeeq5aL3++f21I7E3nYGczrjR8N/XniOSD9wXEqcl10V0nDsovLX1B22V7wL3kP
	CZ0pw8FbkhNgRdCo1cPCLQVUlk3Vys9VsYmGblqgADMbdSJjhAGfX1faSG6CiP50Yd0KkjW7PiS
	yFmJW2jxlBVFbdJF72yrASy741S+lmBv6/yJw5a/qyaalxB+SpKKAhMhPhwcbawnzItg50PLeoC
	YLKUyWd5UES63D6nTn3Thv6/9HljQEV9DWXtPUaYn8eZtZeLcFvNtXCJb5rp0v3JwaHic9FdMz0
	esmyzmkbiyvI4vxTsn7ACBRbAhR/ilxUtbSM6vpoz1AmXz/tfzdmAqDBgIfEPI8IXmKXG4MMmvV
	IdK1q9D4OiijQP1vYdo+wE8cCUtvpbN1cFrkcF76nkiVIv1EXCRQeqYi95CI2fFt/lzHTZVJjaA
	ZgfTZDxAjAoBHR1rGrxefvP+APDReut3qZav0mKOxtImUuXCzcqsrCBMcdnq0S2jNzwdTveuvoo
	bjHRP7TMmmC+WoM54/WYa8w5F1rmcgp/S5AEhiTcFGyat+vtD6hhPRDmBWk=
X-Received: by 2002:a05:6808:1790:b0:53c:7298:3591 with SMTP id 5614622812f47-57a07716aa8mr42447873b6e.1.1796162759024;
        Tue, 01 Dec 2026 14:05:59 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3575f5bfsm28990153b6e.14.2026.12.01.14.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:05:58 -0800 (PST)
Date: Tue, 1 Dec 2026 14:05:57 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 0/3] mm/page_alloc: drop the pcp lock before re-enabling
 IRQs
Message-ID: <20261201213125.294531-5-joshua.hahnjy@gmail.com>
Mail-Followup-To: Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org, 
	kernel-team@meta.com
References: <20261125212730.1128631-1-joshua.hahnjy@gmail.com>
 <aw4XIYgoOCDA0ND8@minisforum>
 <20261201161138.294531-2-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201161138.294531-2-joshua.hahnjy@gmail.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 4E82020006
X-Stat-Signature: f1pi5oycpk5j31k88p8hch38tojqaju1
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796162760-477794
X-HE-Meta: U2FsdGVkX18l+fjCB/WvjSvqhY0pQTwMvZB6EiZjqpFq54YX6bLX5YBq26/Qrczmbeb4uVesJHsjHHTLuEhW25iIR4QSHDvg9u5bXk476ZF575BcejJlwWdP29KsbAEtrmmAhl2OojGVsLyUybPzY9yGqCkH4Hrfku1B72vOpuo/uV/ECIoONsR73tWNpsaJyHRdZ4xIdwMP08xl+wVapr94w8TRe5QwKDGssI/tFMceGEfhhHxMD8vhiD8meS8dbbH2GbNq9czmMOnV5krgKsFeUC1Br3jJW52KqakUSPvF6jGQ5QSUsVLNta23Hfm4SaBbVbOSKGgBvDEoH7GeQ5ElQhqTIgokGAsduF3y9hwQqOENShmpGvOI/s1/ipI0CgHy5SfGEAsZVJxmkZuyTWCwKnV+6Cjl87Im7kqmNOHiA8lYmYaA+rHqWvDgUL6oCykJzApDjWZREO8q00xfzuOhDkbOa6ZgyJd/zCSFYhNvHi9fGFYIE8DYrA8+exODdX0fH518L+FLtwxNhrup3Z/YjPzT4E2dLaz1OMYXRP6A5RQirr09YlL9VhG/GawDBVJntVpX0RprgcMIo+15CJ/CtkpNV6IMgvls1bOxZvhBebctF4I+QdyCMcZSwTBWxxi/el9/frbF1wQAhLauWV7lwRghSGqtvEUCXzVXqIkcQOq0CMzX0Ah0s8Jre4UXkF3ZcWOJ6cetmKN1C9BE438xjSecSU48t5suurfpahvZkvROm0w1vuvtulx9HYqmEkKd82BWQQrm/4CnCdhpubsOyDsOAeDUfpxKADznlJxEwZKxvxu6h9VgkKauo2ygnQdGgIsc3jf1ZYFZF0fuPJASd3SIX6NHEGmBvkGw4DmgpvV8L+0oWwttf46CMvsRpACt3e580F5+gj0MdleIqBrus2kS0kB5D7NYv7rWk+v7avLJP/5No4bQIKGe1H45KFbkQV8C0HU1qRjRx1T
 rbBkZPHM
 b1zfMX9TTMgbbVyfIK6gKxcQ76MuMpmN3Ohr9dCDUEFO+RVXsIcOL7cl9p/fnCYwY7YD9GlW2AG3MS+w8OCUKpjZ3b+Ryz/WWFLmOD6eBHmV+bAjiGzIWk/BzzJ+n840/bcvdciYq3tHB6qlHeMNlmq5bi14rNLr1+KxMuiqwuhqyz/MGzvxYju81p0hkWvN1E9gNZ6nT3z6MHMc5PhCITlocUGxKSsgrzPeXovYzjuKg0Xxqoxj7vi1KimMdUExXX0z8bAfLVqH+K+alJSAgxgSU9HeoI1ufvozocjc2bnkMPfzkaF35n9O5qCAbNS9oqmZxnDEhpnVU7nufxyc3Qy0FttWVGl+0FV4/0NmHtbO9mpLk9ZjHPJ3BGM9e5xHeUy5c+Ze+T8mB5kq72lxxcmdGrclG2V1IMRMLDVQ+DQtotPEZmxixb2dtlEOZ/sLwCclCyiN8WAXItjEjf+Qetqqt4/4qff2DbyDSqcGtwuBi1+4+NsrwwsUVboqsJPPtwT6GTYvuQvVMSR8Tl3mOiKMNWszG729Z+zffsP8S37BGUVjXLZ1G45O+lvUN5/tbOcTJFvWdqwFZH5BSTDxXPOaOZLAmEkbyvMmaDRXfsXbWiCohlWxOrnvMDH5IcuHlk4eO0+1fTEcP5NINQ0vZTSQRgR0BSP1otP05vWipzrkhd7t/pfE3fwmLR4WkPqVJeoAa1jBI75Z+DraXzZPXpr5BSjB85I8Oh1LVkermThVTHR0MtZlvqjm891BZuXlBccTXjFOf1CcVv/ADCM4eCF/UugKQXA2cp3ZLyvuYbPLyNUpINbC5JgPrcK5puU4gStCT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > The PCP lock is already complicated and now we're trying to add more
> > complexity only to avoid disabling and enabling IRQ around the PCP
> > lock in the common path.
> > 
> > We should probably revisit the tradeoff made in [1] instead of adding
> > more complexity, what do you think?
> 
> Yeah, I think this is very reasonable :p It does seem like a lot to
> remember about when the IRQ is enabled / disabled and who needs to
> remember what... I also did not really like the fact that the locking
> and IRQ toggling wouldn't be FILO if we switched the order of the
> pcp unlock and IRQ enabling.
> 
> Anyways, let me do some benchmarking to revisit the cost and the
> tradeoffs. It would essentially be a revert of Mel's commit but I think
> there's been a lot of changes on top of it over the years, it might
> be a bit more plumbing than a simple revert.

Hey Harry, so I did some quick prototyping with AI (diff at the end).

So first, disabling IRQs for pcp locks resolves the issue I was seeing
of pcp lock attempts falling back to the zone lock. From userspace
this would show up as long softirqs. I re-ran the same benchmark I used
for the cover letter:

"series" is this 3-part series, "revert" is the diff at the end.

+-------------------+--------+--------+--------+
|                   | mm-new | series | revert |
+-------------------+--------+--------+--------+
| pcp fallbacks     | 136839 |    214 |      0 |
| callback avg (ms) |   14.6 |    0.6 |    0.6 |
| softirqs > 65ms   |   1059 |     31 |     37 |
+-------------------+--------+--------+--------+

I guess this is to be expected though.

The next benchmark is about the fast-path cost, which is what Mel's
commit originally set out to save. I ran David's benchmark with
one alloc_pages() and __free_pages() on a single CPU. The results are
median nanoseconds over 30 runs:

+---------+--------+--------+--------+
|         | mm-new | series | revert |
+---------+--------+--------+--------+
| order-0 |     80 |     81 |     84 |
| order-1 |     80 |     80 |     88 |
| order-3 |     86 |     86 |     95 |
+---------+--------+--------+--------+

So yeah, there is indeed some regression based on my microbenchmark,
somewhere between 5% to 10%. This should be the worst-case scenario,
though. I also ran will-it-scale, this one measures faults per second
so higher is better:

+-------------+--------+--------+--------+
|             | mm-new | series | revert |
+-------------+--------+--------+--------+
| page_fault1 | 1.081M | 1.080M | 1.051M |
| page_fault2 | 0.756M | 0.760M | 0.752M |
+-------------+--------+--------+--------+

And here it seems like the regression is a bit smaller (< 3%). Also note
that between 16 to 128 tasks there wasn't much of a measurable
difference.

This was on an x86 kvm, by the way. I think running it on bare metal / 
arm hosts could give different results, especially with arm IRQ masking
being potentially more expensive.

So based on this, I think it would be reasonable to at least submit an
RFC to see what folks think? Of course for that I'll try to test on
real baremetal hardware before sending it out.

Here's the diff, it's a lot of churn because there's a lot of plumbing
that has to be done everywhere :p

Thanks again!
Joshua

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6b..e644d95a7549c 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -121,23 +121,28 @@ static DEFINE_MUTEX(pcp_batch_high_lock);
  * A helper to lookup and trylock pcp with embedded spinlock.
  * The return value should be used with the unlock helper.
  * NULL return value means the trylock failed.
+ *
+ * The pcp lock is IRQ-safe: it is always held with IRQs disabled (except on
+ * PREEMPT_RT), so an interrupt cannot find it held by the task it interrupted
+ * and fall back to zone->lock. The trylock only fails due to a parallel drain
+ * from another CPU, or when re-entered from NMI.
  */
 #ifdef CONFIG_SMP
-#define pcp_spin_trylock(ptr)						\
+#define pcp_spin_trylock(ptr, flags)					\
 ({									\
 	struct per_cpu_pages *_ret;					\
 	pcpu_task_pin();						\
 	_ret = this_cpu_ptr(ptr);					\
-	if (!spin_trylock(&_ret->lock)) {				\
+	if (!spin_trylock_irqsave(&_ret->lock, flags)) {		\
 		pcpu_task_unpin();					\
 		_ret = NULL;						\
 	}								\
 	_ret;								\
 })

-#define pcp_spin_unlock(ptr)						\
+#define pcp_spin_unlock(ptr, flags)					\
 ({									\
-	spin_unlock(&ptr->lock);					\
+	spin_unlock_irqrestore(&ptr->lock, flags);			\
 	pcpu_task_unpin();						\
 })

@@ -148,10 +153,13 @@ static DEFINE_MUTEX(pcp_batch_high_lock);
  * the slow path unconditionally.
  */
 #else
-#define pcp_spin_trylock(ptr)		\
-		NULL
+#define pcp_spin_trylock(ptr, flags)	\
+({					\
+	typecheck(unsigned long, flags);\
+	(struct per_cpu_pages *)NULL;	\
+})

-#define pcp_spin_unlock(ptr)		\
+#define pcp_spin_unlock(ptr, flags)	\
 		BUG_ON(1)
 #endif

@@ -159,10 +167,10 @@ static DEFINE_MUTEX(pcp_batch_high_lock);
  * In some cases we do not need to pin the task to the CPU because we are
  * already given a specific cpu's pcp pointer.
  */
-#define pcp_spin_lock_nopin(ptr)			\
-		spin_lock(&(ptr)->lock)
-#define pcp_spin_unlock_nopin(ptr)			\
-		spin_unlock(&(ptr)->lock)
+#define pcp_spin_lock_nopin(ptr, flags)			\
+		spin_lock_irqsave(&(ptr)->lock, flags)
+#define pcp_spin_unlock_nopin(ptr, flags)		\
+		spin_unlock_irqrestore(&(ptr)->lock, flags)

 #ifdef CONFIG_USE_PERCPU_NUMA_NODE_ID
 DEFINE_PER_CPU(int, numa_node);
@@ -2584,6 +2592,7 @@ static int rmqueue_bulk(struct zone *zone, unsigned int order,
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 {
 	int high_min, to_drain, to_drain_batched, batch;
+	unsigned long flags;
 	bool todo = false;

 	high_min = READ_ONCE(pcp->high_min);
@@ -2603,9 +2612,9 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 	to_drain = pcp->count - pcp->high;
 	while (to_drain > 0) {
 		to_drain_batched = min(to_drain, batch);
-		pcp_spin_lock_nopin(pcp);
+		pcp_spin_lock_nopin(pcp, flags);
 		free_pcppages_bulk(zone, to_drain_batched, pcp, 0);
-		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_unlock_nopin(pcp, flags);
 		todo = true;

 		to_drain -= to_drain_batched;
@@ -2622,14 +2631,15 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
  */
 void drain_zone_pages(struct zone *zone, struct per_cpu_pages *pcp)
 {
+	unsigned long flags;
 	int to_drain, batch;

 	batch = READ_ONCE(pcp->batch);
 	to_drain = min(pcp->count, batch);
 	if (to_drain > 0) {
-		pcp_spin_lock_nopin(pcp);
+		pcp_spin_lock_nopin(pcp, flags);
 		free_pcppages_bulk(zone, to_drain, pcp, 0);
-		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_unlock_nopin(pcp, flags);
 	}
 }
 #endif
@@ -2640,10 +2650,11 @@ void drain_zone_pages(struct zone *zone, struct per_cpu_pages *pcp)
 static void drain_pages_zone(unsigned int cpu, struct zone *zone)
 {
 	struct per_cpu_pages *pcp = per_cpu_ptr(zone->per_cpu_pageset, cpu);
+	unsigned long flags;
 	int count;

 	do {
-		pcp_spin_lock_nopin(pcp);
+		pcp_spin_lock_nopin(pcp, flags);
 		count = pcp->count;
 		if (count) {
 			int to_drain = min(count,
@@ -2652,7 +2663,7 @@ static void drain_pages_zone(unsigned int cpu, struct zone *zone)
 			free_pcppages_bulk(zone, to_drain, pcp, 0);
 			count -= to_drain;
 		}
-		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_unlock_nopin(pcp, flags);
 	} while (count);
 }

@@ -2847,11 +2858,12 @@ static int nr_pcp_high(struct per_cpu_pages *pcp, struct zone *zone,
  * pcp's watermarks below high.
  *
  * May return a freed pcp, if during page freeing the pcp spinlock cannot be
- * reacquired. Return true if pcp is locked, false otherwise.
+ * reacquired. Return true if pcp is locked, false otherwise. @flags are the
+ * caller's saved IRQ flags for the pcp lock, and are restored if it is dropped.
  */
 static bool free_frozen_page_commit(struct zone *zone,
-		struct per_cpu_pages *pcp, struct page *page, int migratetype,
-		unsigned int order, fpi_t fpi_flags)
+		struct per_cpu_pages *pcp, unsigned long *flags, struct page *page,
+		int migratetype, unsigned int order, fpi_t fpi_flags)
 {
 	int high, batch;
 	int to_free, to_free_batched;
@@ -2911,9 +2923,9 @@ static bool free_frozen_page_commit(struct zone *zone,
 		if (to_free == 0 || pcp->count == 0)
 			break;

-		pcp_spin_unlock(pcp);
+		pcp_spin_unlock(pcp, *flags);

-		pcp = pcp_spin_trylock(zone->per_cpu_pageset);
+		pcp = pcp_spin_trylock(zone->per_cpu_pageset, *flags);
 		if (!pcp) {
 			ret = false;
 			break;
@@ -2925,7 +2937,7 @@ static bool free_frozen_page_commit(struct zone *zone,
 		 * returned in an unlocked state.
 		 */
 		if (smp_processor_id() != cpu) {
-			pcp_spin_unlock(pcp);
+			pcp_spin_unlock(pcp, *flags);
 			ret = false;
 			break;
 		}
@@ -2960,6 +2972,7 @@ static void __free_frozen_pages(struct page *page, unsigned int order,
 	struct per_cpu_pages *pcp;
 	struct zone *zone;
 	unsigned long pfn = page_to_pfn(page);
+	unsigned long flags;
 	int migratetype;

 	if (!pcp_allowed_order(order)) {
@@ -2991,12 +3004,12 @@ static void __free_frozen_pages(struct page *page, unsigned int order,
 		add_page_to_zone_llist(zone, page, order);
 		return;
 	}
-	pcp = pcp_spin_trylock(zone->per_cpu_pageset);
+	pcp = pcp_spin_trylock(zone->per_cpu_pageset, flags);
 	if (pcp) {
-		if (!free_frozen_page_commit(zone, pcp, page, migratetype,
-						order, fpi_flags))
+		if (!free_frozen_page_commit(zone, pcp, &flags, page,
+					     migratetype, order, fpi_flags))
 			return;
-		pcp_spin_unlock(pcp);
+		pcp_spin_unlock(pcp, flags);
 	} else {
 		free_one_page(zone, page, pfn, order, fpi_flags);
 	}
@@ -3019,6 +3032,7 @@ void free_unref_folios(struct folio_batch *folios)
 {
 	struct per_cpu_pages *pcp = NULL;
 	struct zone *locked_zone = NULL;
+	unsigned long flags = 0;
 	int i, j;

 	/* Prepare folios for freeing */
@@ -3059,7 +3073,7 @@ void free_unref_folios(struct folio_batch *folios)
 		if (zone != locked_zone ||
 		    is_migrate_isolate(migratetype)) {
 			if (pcp) {
-				pcp_spin_unlock(pcp);
+				pcp_spin_unlock(pcp, flags);
 				locked_zone = NULL;
 				pcp = NULL;
 			}
@@ -3078,7 +3092,7 @@ void free_unref_folios(struct folio_batch *folios)
 			 * trylock is necessary as folios may be getting freed
 			 * from IRQ or SoftIRQ context after an IO completion.
 			 */
-			pcp = pcp_spin_trylock(zone->per_cpu_pageset);
+			pcp = pcp_spin_trylock(zone->per_cpu_pageset, flags);
 			if (unlikely(!pcp)) {
 				free_one_page(zone, &folio->page, pfn,
 					      order, FPI_NONE);
@@ -3095,7 +3109,7 @@ void free_unref_folios(struct folio_batch *folios)
 			migratetype = MIGRATE_MOVABLE;

 		trace_mm_page_free_batched(&folio->page);
-		if (!free_frozen_page_commit(zone, pcp, &folio->page,
+		if (!free_frozen_page_commit(zone, pcp, &flags, &folio->page,
 				migratetype, order, FPI_NONE)) {
 			pcp = NULL;
 			locked_zone = NULL;
@@ -3103,7 +3117,7 @@ void free_unref_folios(struct folio_batch *folios)
 	}

 	if (pcp)
-		pcp_spin_unlock(pcp);
+		pcp_spin_unlock(pcp, flags);
 	folio_batch_reinit(folios);
 }

@@ -3385,9 +3399,10 @@ static struct page *rmqueue_pcplist(struct zone *preferred_zone,
 	struct per_cpu_pages *pcp;
 	struct list_head *list;
 	struct page *page;
+	unsigned long flags;

 	/* spin_trylock may fail due to a parallel drain or IRQ reentrancy. */
-	pcp = pcp_spin_trylock(zone->per_cpu_pageset);
+	pcp = pcp_spin_trylock(zone->per_cpu_pageset, flags);
 	if (!pcp)
 		return NULL;

@@ -3399,7 +3414,7 @@ static struct page *rmqueue_pcplist(struct zone *preferred_zone,
 	pcp->free_count >>= 1;
 	list = &pcp->lists[order_to_pindex(migratetype, order)];
 	page = __rmqueue_pcplist(zone, order, migratetype, alloc_flags, pcp, list);
-	pcp_spin_unlock(pcp);
+	pcp_spin_unlock(pcp, flags);
 	if (page) {
 		__count_zid_vm_events(PGALLOC, page_zonenum(page), 1 << order);
 		zone_statistics(preferred_zone, zone, 1);
@@ -5221,6 +5236,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	struct alloc_context ac;
 	unsigned int alloc_flags = ALLOC_WMARK_LOW;
 	unsigned int zonelist_iter_cookie;
+	unsigned long flags;
 	int nr_populated = 0, nr_account = 0;

 	/*
@@ -5316,7 +5332,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 		goto failed;

 	/* spin_trylock may fail due to a parallel drain or IRQ reentrancy. */
-	pcp = pcp_spin_trylock(zone->per_cpu_pageset);
+	pcp = pcp_spin_trylock(zone->per_cpu_pageset, flags);
 	if (!pcp)
 		goto failed;

@@ -5335,7 +5351,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 		if (unlikely(!page)) {
 			/* Try and allocate at least one page */
 			if (!nr_account) {
-				pcp_spin_unlock(pcp);
+				pcp_spin_unlock(pcp, flags);
 				goto failed;
 			}
 			break;
@@ -5349,7 +5365,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 		page_array[nr_populated++] = page;
 	}

-	pcp_spin_unlock(pcp);
+	pcp_spin_unlock(pcp, flags);

 	__count_zid_vm_events(PGALLOC, zone_idx(zone), nr_account);
 	zone_statistics(preferred_zone, zone, nr_account);
@@ -6408,6 +6424,7 @@ static void zone_pcp_update_cacheinfo(struct zone *zone, unsigned int cpu)
 {
 	struct per_cpu_pages *pcp;
 	struct cpu_cacheinfo *cci;
+	unsigned long flags;

 	pcp = per_cpu_ptr(zone->per_cpu_pageset, cpu);
 	cci = get_cpu_cacheinfo(cpu);
@@ -6418,12 +6435,12 @@ static void zone_pcp_update_cacheinfo(struct zone *zone, unsigned int cpu)
 	 * This can reduce zone lock contention without hurting
 	 * cache-hot pages sharing.
 	 */
-	pcp_spin_lock_nopin(pcp);
+	pcp_spin_lock_nopin(pcp, flags);
 	if ((cci->per_cpu_data_slice_size >> PAGE_SHIFT) > 3 * pcp->batch)
 		pcp->flags |= PCPF_FREE_HIGH_BATCH;
 	else
 		pcp->flags &= ~PCPF_FREE_HIGH_BATCH;
-	pcp_spin_unlock_nopin(pcp);
+	pcp_spin_unlock_nopin(pcp, flags);
 }

 void setup_pcp_cacheinfo(unsigned int cpu)

