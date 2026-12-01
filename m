Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8910B606A689
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOKxXIrh
Received: by kanga.kvack.org (Postfix)
	id AE8136B061A; Tue,  1 Dec 2026 11:24:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A984E6B061B; Tue,  1 Dec 2026 11:24:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 988566B061C; Tue,  1 Dec 2026 11:24:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 70B9F6B061A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:24:36 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0DD58A0F55
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:24:36 +0000 (UTC)
X-FDA: 85495937352.15.ED04121
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	by imf23.hostedemail.com (Postfix) with ESMTP id F1F5F140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:24:33 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rOKxXIrh;
	spf=pass (imf23.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142274;
	b=oY4WMiWNI4x/HplcxhQE/ZABhqMJ1KsV4DxssjaUqOqruF1lL3+r88Jy9JpjsJ3ExMT5s2
	kgjzqyz9Nks/89RxTu15M9XGsv3gjssOSaGGW9GpPVy+oSl1tF8yyf9dg+ys4QLky4j6g4
	EKBIFjZi102I4Aw+MFEHiaPXDpxsP5g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TUdiQ9LJ/HG5uuFBIUZdhKOngZNCUj6u/9uvu2UphY0=;
	b=sdj8O0vdLJ01RlU57Kc1CH3yys4xuzpK1qUY4Rj07EdJBZlXtldUljn+7BZgG1i9DYYCeE
	FZw0ttP2guCwGPFdBOFYHlL8i9Flr/zQLW8rlnc+kuGbKGQ63RfFbXRZy8dmzwj6Lbxcsu
	HAs5aKUMH+RivcPV8V5FbXCOQ+O7z6s=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rOKxXIrh;
	spf=pass (imf23.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.53 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6e560e00a86so7244250eaf.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142273; x=1796747073; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TUdiQ9LJ/HG5uuFBIUZdhKOngZNCUj6u/9uvu2UphY0=;
        b=rOKxXIrhmGwJM3pDLWfxq75kYCC2PpV5hM7SgPHK765ldMBjynQSr8QZVEGbEltxwu
         5rpeBnLouK0989w8i4yD4UOMTSCJWks6SDOs4fvyY+3QdFTDkW2fHGgD//N80G450xim
         Mvq6msvQlKtWZZq1cysp3r2LUSudvGx8rpjGzadA4I4Kkw7IX05AZ+oDmq+ijvr3Z0jp
         xTQ5I2MXwoSN60TXghnDAOeHqyRqvQqMn50vOV53hxSwLG16AW/snUABMPqTAUIUeLfp
         KGYdA2KlbMF9V1jFzImcF6APcB3Vmco4qUIrBm3sFdXDurqqHyYSuq5IlHT0uS7IZgsS
         5isA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142273; x=1796747073;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TUdiQ9LJ/HG5uuFBIUZdhKOngZNCUj6u/9uvu2UphY0=;
        b=jJKxFo7B8cU48t35k0rQvGNVYRErbUxbAjLTxSgv5q/4D3Wo58gvYyDFkQm/C4zmsZ
         NlZHlwnhrzO3RzvmZCg6lmoahYhvqqRebCUp+C4VDUBU3S78leNw2iJanF6zPr+jLr+0
         O4WQC9l5jqDift+yQE5jfPFVh05Jz4U+tT48dCgD7Iazv/6pDBTBEFf40GY4rLqbj9XZ
         z9Pi8mmbQuq9mbtOBb7JlvH3VajIfwCmD1UnNk1coAFX3H16rWSwf0qFXpwVpXt1Gbbi
         oKe2i4f33fRaXzJYjfKDKdnWhuSO3nnTJnNKV9bH/Gts18Bof3tvt6LM1QH8MoKM800r
         byzg==
X-Forwarded-Encrypted: i=1; AL+hErH4lDrqMlWRB68unCqHPbHj1f5PVx/5AMfoJxgvdWG68bSlgG//wcAuMV5eyCzjLmRyFYVJQVTDzg==@kvack.org
X-Gm-Message-State: APuU4Z+e5dTI7+RJyzEjKtZ60W3tM8feDEsQNauyoCvxoqsFC0tf5fMT
	6b7eFv3313O52TxMTqpmb1ZZdP7vMVMsgx5PA/ztvS5EkyXKxokiL835
X-Gm-Gg: AZFdTZdM60trb7yTmE/igu9Et4pBJIYz0Wyu/aTKBmASKMbTctg/v9wgo8OZVkkpBc7
	+MmH3LfoJuIJNQcZ74TPVSe1B1FVl6Wa4gZSwqEUGY9B3Jw4G00oUap0KaFvajOLlUNkB4Pz/ew
	JOZ8ctt/ROtFWYur2B1+CkBwtTYsCvIhHBUB5uvCcnLFmM++rzlLhvev6k+e7Y1FJ4W9FDOeRgv
	CgucQWTDeHqYJdzSQi34twgF8PJ0YuW9NRHrngU2UntYHMVwmtMX2RP3mVezIBrjpKT2JaXDCRI
	yDrwE5rA/FqSkPcP+6jKGxeEzS4LcvgMzDgELdnNaGSBeHklF0Dl4ybkP1+S4pleLSz1xNtjEwS
	sQTqZJugEzqLN4ilZbbv/hXmDTTfiwE6XuSV1jnA90515b3NZWgxVfWKRTM4sATwBo7sjz9oD8i
	bEEzBQXCOeqS0q5uPNhlX6NHMWltqsDpvnWk182HDfgN5Dy2TlyJFeuYTyD0hwGqWWmigl6AdTU
	eGF8/mIHhLJIYH7zaDJTI+0SJdB0zsTD0E/Wns3SmeIMdL9VHwAU0GBAlB9zS6Kr/AUK2ne9gsa
	f6jCQwhYkPy6g70MTqOb2K1DPVRjub7E3+rGasTR3CLLlRYVeOkveWae+w==
X-Received: by 2002:a05:6820:1c8a:b0:71b:cf7c:6062 with SMTP id 006d021491bc7-71bcf7c630emr415328eaf.69.1796142272835;
        Tue, 01 Dec 2026 08:24:32 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:3::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316822ad4sm25489241a34.3.2026.12.01.08.24.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:24:32 -0800 (PST)
Date: Tue, 1 Dec 2026 08:24:31 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH 0/3] mm/page_alloc: drop the pcp lock before re-enabling
 IRQs
Message-ID: <20261201161138.294531-2-joshua.hahnjy@gmail.com>
Mail-Followup-To: Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Mel Gorman <mgorman@techsingularity.net>, linux-mm@kvack.org, 
	kernel-team@meta.com
References: <20261125212730.1128631-1-joshua.hahnjy@gmail.com>
 <aw4XIYgoOCDA0ND8@minisforum>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw4XIYgoOCDA0ND8@minisforum>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: F1F5F140003
X-Rspam-User:
X-Stat-Signature: i9f4afiptn11rf63pa4km5b7cgzkwuts
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796142273-452346
X-HE-Meta: U2FsdGVkX1+CX7VOGVIHebBTOUpthhMLOA0yqrhZ58tQPTPt3YrjXIBBLJWR2A6qOkKytrGHkfFpbEsngtkm2g32SODRBbwFSp8Hw8dadYNIVvTi0SRHNqNjE8cX10c1YeUUuURvbAIr9FxzbxmRXpLrYhu0Jra11NcH/G/4XVLmW72XBIuMkE04N8KtIgekfqEjkpnDQmTZXtG3A2jlNcsjbMOM95HjepXCvUI+fE3CWrh8TmSbtN834DU1yOjln74Vi/ubxX0J7mZ5ofd3hQVoYKpCFoUmtc4fwFnasHcOB9AINggu79O6d2cmC20GuIpoq8li9qySzUArZfKZrjL3xErJyY0oxeM0MLIJY3TGkCqovGHuB8S6bvfz0dtOgB7ndOd1PwbKLpUPsT84OVyp4X/SC2/2zBOqZcKOSXWnn8EyHiWoCXdq+WtJxE6K5Y6Q5BaCixCRyBQn5AHexmK7NZtQKz+qny2Ln/62kpVJRmuhkpAKNJVQBRXSOK65sRdcz2+J9CPOlcrzJeGKZ/PVsewljWzCxpA0+L9CEDflVtCSpNXmuw8MLN/Qj4Jz20YjZ0nsgWm1sjQr4/dPiPxGLMwcQ4zZT2OY5D6debFG+H6g8ZHiEMRzizTPSyEYICRsz0T/+51dLOYDD5e3i0h8aTOHTZuOd7Cs9WtdH3Nxmh3SFiH+3tnv+XTq/FgFnqJ02hTJbG9P7aZO0G0T/c2UPqC6UIGxh9W7FkHGDhGM7QhUIvAqGd2maFr1AjPxOyDTBVaapv9Rrzq9F6id0BryNtyYQkP8AFZELlPR52Vdwwls1tzTF0Tf+giZ7MNyGQvFqtk1offXW0koFAfMWwGHgjoaWptKoh69Lk8taN24QiiLhNjaBcFFNe/DhxEAGs/mj07rShKUysxBF98Zar0U9tqI5a6QP4JAyFZzoNfGTS/qg0nrW/1JmNEdr9x4Z059lMQkMn83oyjLuft
 +E+TufD3
 r6JPki0e66rwJQh7S+J8/lL6vbqoGXQ+Bnf+Ox5enrIsj5v4adHCciF+YKP1V5ckjF90oPQTJhH+qeieM7t3qTEv1myhBc0mC0i/H1wBXdw7hi+xTfSxJSBg+Hkz+CkuyKoJHpNfZbWAHUpdimvdztaqQXaVTmYPlXSGHAouN69RZ1oJCRnZ2PopB2Wf7roIfDSalktOvHxkJyvLYkkyASJYi89Tz6jYAaCN5gagVxfJjUoKPoJQmpPtMDFmPKuRR6iJdF0NwoBJd90eltOtHY5gWw7sOEVDSE5zah4oLgy7iUkbb7fViq5sOhV2qevckqZ7KSz4C13h3NcvSlz4pIwW8uiDoyHHiJF1aZDRRLlviOmjn1uNm6VowndrXVYPKUCphDgJA5/zHNMGchU20a1DjVoK8Ctd7fApfS312wq5AccTFFdgdRFhFjJuOv6bF1Bc4YhbKvth8SaYnHpZt7S1TkIX4ADTrW9cfOgTEIaDPqrELeznbzpgPlrPqL6cKsTiVT3riJsZef0dKFaaQN/hai86ws060v7yfH5t+rI6LupaqOsi8jDENiwbGY+Vh9zfTP3L9OcL880Z611DZjEgKFTp1rx9q0mIXvwyaUAxo5TPv7x96M1UqezdKde+MwWp53RTK/Uc/7zs0DN1A51r4IkI7bBbNoLkaBJ0Y0WxNdG7TXz0jvCRp+Uj2S11oWhaWWJBNJERdRRvV3GpHMFslWNudU/MN7hE5Zn4+/rOlrrPBOFkNjxpr8ookCrWAZRUrHSVTWEYEJaNG6vq94qouqK/o3BYh0kgIjH2emaale0AoWSYphbkQAK0K91p653b7otUALylCMccKwNDqgBkzkKtdSgVZPolswlK5TIxCw5x51oSuKyz/hQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:40:08AM +0000, Harry Yoo wrote:
> Hi Joshua!

Hi Harry, I hope you're doing well, thanks for taking a look at this!

> On Wed, Nov 25, 2026 at 01:27:24PM -0800, Joshua Hahn wrote:
> > When the zone lock needs to be acquired from within the pcp lock
> > (due to refills or drains), IRQs are disabled to prevent deadlocks
> > with the IRQ handler. Today it looks like this:
> > 
> > pcp lock
> >   IRQ disabled
> >     zone lock
> >     zone unlock
> >   IRQ enabled
> > pcp unlock
> > 
> > So any interrupt that queues during the IRQ disabled section fires
> > before the pcp unlock. This is not a rare operation; the zone lock
> > remains one of the most contended locks on large systems. 
> > 
> > Together, those two observations mean that any IRQ handler that requires
> > taking the pcp lock will fire before the interrupted task can let go of
> > the pcp lock, and the handler will always fall back to the already
> > contended zone lock.
> 
> Interestingly, this was anticipated when it was converted to a
> spin_trylock without disabling IRQs.
> 
> [1] https://lore.kernel.org/all/20221118101714.19590-1-mgorman@techsingularity.net
> 
> "Demote the lock to pcp_spin_lock avoids an IRQ disable/enable in the common
> case at the cost of some IRQ allocations taking a slower path. If the PCP
> lists need to be refilled, the zone lock still needs to disable IRQs but
> that will only happen on PCP refill and drain. If an IRQ is raised when
> a PCP allocation is in progress, the trylock will fail and fallback to
> using the buddy lists directly. Note that this may not be a universal win
> if an interrupt-intensive workload also allocates heavily from interrupt
> context and contends heavily on the zone->lock as a result."
> 
> Apparenlty back then it was considered to be a corner case...

Ah I see, thanks for the context. 

> > In Meta production workloads, we've seen softlockups on large machines
> > where one CPU spent 23s in an RCU softirq freeing page tables, and
> > taking zone->lock once per page because it had interrupted a task
> > already holding the pcp lock.
> 
> But now it has become easer to hit by freeing page tables by RCU ([2]
> has a good summary of this)
> 
> [2] https://lore.kernel.org/linux-mm/20260925-rcu-pagetable-freeing-v5-0-31e91065fea4@kernel.org

Yup, it seems like that is the case. I do think both of the series make
sense and it wouldn't have been entirely obvious to find the interaction
at the time. 

> > Instead, keep the IRQ disabled until the pcp unlock, so that interrupt
> > handlers can have a better chance at taking the pcp lock and relieving
> > contention on the zone lock:
> > 
> > pcp lock
> >   IRQ disabled
> >     zone lock
> >     zone unlock
> > pcp unlock
> >   IRQ enabled
> 
> The PCP lock is already complicated and now we're trying to add more
> complexity only to avoid disabling and enabling IRQ around the PCP
> lock in the common path.
> 
> We should probably revisit the tradeoff made in [1] instead of adding
> more complexity, what do you think?

Yeah, I think this is very reasonable :p It does seem like a lot to
remember about when the IRQ is enabled / disabled and who needs to
remember what... I also did not really like the fact that the locking
and IRQ toggling wouldn't be FILO if we switched the order of the
pcp unlock and IRQ enabling.

Anyways, let me do some benchmarking to revisit the cost and the
tradeoffs. It would essentially be a revert of Mel's commit but I think
there's been a lot of changes on top of it over the years, it might
be a bit more plumbing than a simple revert.

I've also CCed Mel here, in case he has any thoughts on this : -)

Thanks for going through and gathering all the context for this Harry.
I hope you have a great day!
Joshua

> > This series was tested on a 128-vCPU KVM guest, where every vCPU faults
> > in and MADV_DONTNEEDs in a loop. The "pcp fallbacks" (taking the zone
> > lock instead of the pcp lock) and long softirqs were summed across 6
> > runs of 30 seconds each.
> > 
> > +----------+---------------+-------------------+-----------------+
> > |          | pcp fallbacks | callback avg (ms) | softirqs > 65ms |
> > +----------+---------------+-------------------+-----------------+
> > | mm-new   |        135590 |                14 |             832 |
> > | +patch 1 |         10481 |               1.5 |             116 |
> > | +patch 2 |          2327 |               0.6 |              55 |
> > | +patch 3 |           190 |               0.6 |              10 |
> > +----------+---------------+-------------------+-----------------+
> > 
> > Running the same tests with PROVE_LOCKING, DEBUG_VM, and DEBUG_PREEMPT
> > also raised no concerns. 
> > 
> > Joshua Hahn (3):
> >   mm/page_alloc: drop the pcp lock before enabling IRQs after a drain
> >   mm/page_alloc: drop the pcp lock before enabling IRQs after a refill
> >   mm/page_alloc: disable IRQs around the remaining pcp drains
> > 
> >  mm/page_alloc.c | 59 +++++++++++++++++++++++++++++++++++++++++--------
> >  1 file changed, 50 insertions(+), 9 deletions(-)
> > 
> > 
> > base-commit: 9f004372ebeb18fdeb699f9880a0e472df90135b
> > -- 
> > 2.53.1-Meta
> 
> -- 
> Cheers,
> Harry / Hyeonggon
> 

