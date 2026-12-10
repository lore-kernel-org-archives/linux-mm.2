Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D35E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei2bLIcu
Received: by kanga.kvack.org (Postfix)
	id 54F196B07E0; Thu, 10 Dec 2026 10:29:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 500196B07E2; Thu, 10 Dec 2026 10:29:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 415456B07FE; Thu, 10 Dec 2026 10:29:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CD3EA6B07E0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:29:11 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5CA421A0700
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:29:11 +0000 (UTC)
X-FDA: 85528456902.05.ABB2D61
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	by imf25.hostedemail.com (Postfix) with ESMTP id 75D83A001A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:29:09 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ei2bLIcu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796916549;
	b=78lcpkHsmQzdu47YikEu/+MboSSPpq2FPayYs/JJRHh8t5tJxk6c1OeSnJCgSstlWPmy9R
	OhDm09Xl9I6mNP+75VfBw7Exd96P0ri/v7oqtNEqc+FXFKcfbhrnDO8aypvDJPZWQB33ev
	QGvUJBGahU8WXZVQiZ/LydCU/hyuPag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796916549;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RZymmoCUyjvr6uccVnsGcZrwrORHat4egUOIHuUgNbk=;
	b=7UkkuJ1n+xVQ+r1H9S9fX/NvUTj/Di+qXf6mkfOuCnVmFCygI4z+1+nkcteEe05uxVK3PV
	FxkW4jVWR9OVBdCyhGIsJIWAUVY0fSwz7e1NCjRSVzuHSAlijKk7iP/JRCGnYGq+Ua89NF
	ohs+KrvMFFJUIUee3humm0Vvu3lr7Kk=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ei2bLIcu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4f5baa543baso1191101fac.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916548; x=1797521348; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RZymmoCUyjvr6uccVnsGcZrwrORHat4egUOIHuUgNbk=;
        b=ei2bLIcunpBWMAD6c7KfnrzBBIaOkW1KkFUY6dt+DXsdu0xSSnNEJUdzWQJGOrGfqk
         lNjPmMcBuJsRs/tRX2uLLLopiMqu1UDvKZOUhTXm7Zp05S3ezbPgWO8cs5YlDrGWJR5e
         kjbp3sMu84ADVk+WwoUYNxm204lIn5DHOKrGYGEWpwHh6fO8aQNL9Dtk65kZb/j45aIN
         nuzZN4D6qgFeAfqb1AYO1teFMkHSr2tRbC69mTt5azwMojF66TDP6/y/DliUZ76p/bHN
         DO/I3EvsEM2rVV5LEk7HhwwgXqABfhAe5Y4X19BOSvB7yw3NUL6IHKCL1fJXp/SQR7PZ
         li2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916548; x=1797521348;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZymmoCUyjvr6uccVnsGcZrwrORHat4egUOIHuUgNbk=;
        b=RuxLRRE5Nl+2o48MgjFyXbcKy5f9wb35KgAX091L+dC7+ePT06QZWrjxnT6DQq03dj
         PAfx6xicKQRu324bUllsrY1f2wWhrjWh+m0GwKdetGy4BzqeTTQcRyXWfQ3qW6D5geDR
         XRvgvPFjUYLaA/rZesn/9ib7mX2eyO/o7ZqoaxYakPAvgJxVkptxMlmyAMg3pxuBBtDl
         PsSuUBMDNlAFxxbZKdw/p0wnIEdsQp0ufTyw5LWfQlJ8S6N1aNPPc+vj/8GqKEZm9bi+
         z0AXqCDygTJ5Hyig+l9Awmp3y2fb/m5M9lIa3v5QqQT0uDI703cO8fZKja3ZSHMFjUpK
         t4GQ==
X-Forwarded-Encrypted: i=1; AL+hErHjOgnz3ftVro2Ik812+zJe79wIvwXjCfmL+xCMwCCbbyhoWMuIzCvn6kvsru/N605CaooNCRMS8w==@kvack.org
X-Gm-Message-State: APuU4Z/CdbDP7R0ZYjaA5FOgSLx/NWn7EppP1/9OxoSJSRePW8bwD8SI
	PNqJetqmuGPR2F3G6TEfNQALD2FqV6r4Y3XOEQj5V+8vDZ4Oln3FJx0g
X-Gm-Gg: AZFdTZfGzp3hoizpHN8VcXsF5/r4m03B9U9PkNxLLE3EMMngLNpxOpkRAg+hfgneWuS
	rA0N0ZMBTPz10xw6ElJt1+mtZyPgGQu8eQFaIfQ/ihlzIXJzOn5kHKnU090JUjGeaJjBYM7eC8R
	uIs7quyYdypF7DRHnUNDtn1CrxHovs+7y6TsXEp8ydCi24zzE9o2wqBLVKjr5X39BlTLmXJgOSg
	EvGL4ZCuDVp+lqHsVzRIq386e45s6DjmwswU62lGjkYD6QOZ039p+Ldkg0PyvALrq1DRSOmPMbs
	hG8UL7xYB3anqZdrHfd9QuD7Fe/BPE1y934+GAJbBCSO6iYeRZwVknGpL2jk62XPIwqQw3gLCW2
	A+U9n3vaEvfohM4m9Yy5oWQ3A7v0fD1UIC9jPvfM6bU2q8fM6k+tPfs6DSTyuawmZuyjNU1f6lo
	cvQTbidqgIKAnXov7CGzL4SMGzhTTjEkHPmBhsCzMyAxK60SGG+/0KYt0BzCGGBxy9vuExtrjF1
	V4RWZWJ21FzD3w7MFgXP7i7M5R4ncwI1t6/jJk3GMtWycpuNIUeo+eSlBF1yid0BVz87ERf4ci4
	9vLyNalbjDoC2j3ayOhztNhVa57XJtONMsGxw+HchvjFsjv6m4e1zTyRrL1E
X-Received: by 2002:a05:6870:c48:b0:49e:5d89:be9a with SMTP id 586e51a60fabf-4f5139c3720mr5069105fac.58.1796916548236;
        Thu, 10 Dec 2026 07:29:08 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4e::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm4530714fac.10.2026.12.10.07.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:07 -0800 (PST)
Date: Thu, 10 Dec 2026 07:29:06 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261210152650.3155944-16-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <874icl97nf.fsf@DESKTOP-5N7EMDA>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <874icl97nf.fsf@DESKTOP-5N7EMDA>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 75D83A001A
X-Stat-Signature: e1hfa3pxa9ndtid7cgynm7k9z6off1so
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796916549-369342
X-HE-Meta: U2FsdGVkX1+1COodgDJ9IFFkrH9zCufx+YWRymhR5YM2yXLKYqOJbQVQHxys9+VYRhP6LUEn72sILnRfUxHgwoYZdC0jV08AoQxB9gRbfJy3SSJfuOSBCLIPBvh+Vz1Q8Tghb3POQxSxzCVrvM+2ZrIzsIq1KrRyMbD5oibGAHe7CsmSFCpruvbRTMAO8UQ+QfpNeWzsmQd4OQj3+8btweHrR5YCikFgRmO3lVhki4QTrB62MNkaokYwSHU2cmuAwLwz8tfsoJOzSiNcztaHJJuya4dXfSyVqS4oshBrnfKpPUBqT8LlIBPg1mETWuNAZWLhI7TSz1FfQYXP3qO+ZoaQt5eH50yWNSqlVveBzqvTRjnNussMWdIuY28xe6kPPEvYg3jW9S4fEx6ynXb8a6IZuCjEL9ZoBCsXicKBwTBVwNNZ1w7mceoTI5BrNnzZyNFWOnMUFQ6z7UfzP/tqd34sabIOxJBHS6Xk4lo81r0iW0tiwsqwOi7ki+RD6+c+AbEmIIdmzmcfMoKajeS1jjsrc/cUVKZSKIdf+mgX+Sges2/pZG2jtX4dX7oITSUDndAOWGByOo7nHxAfgCxOBasp5tY+65CYsIq8miTDxULlcmQO4PRjspOKb+equ4OZUGwdRekqknrnu52QNFcvWZT1bNzzBni0pIg+B4uKJ76/46mvU48q53e/VHmEWpAposYZeDrPin+w/4k5zErFkYrzsf5H5sR3uo/hMU4AqG+9CwHmzL5J5rYJMzRono3cxI6Kwr2K2b7sWFkudsh71xouPcHA7wrG17vVJuFmT2gcSIrgtfwaqZKdRfp1wwnw0RvaCilS3OaZIycsUXjEJwi8iHw4CD3ZRZ4RcPDP3SMHOT6MJAFbCl/cbDyl028t7JlhG2KsXH0yye0xupwHVDbkt6Ibg912FdTdZogYXisuF81BAlo9mbSr48NYceFNt7Ti5bwpCqwRgx4ttDh
 qc0lBAOq
 KUuT5d9dx7IkgqMU8/2U9c5mENPt2VV/YMfJ1uEF5YRLU81pMzKh8BmXJl5lxxrVOovtUJd/t9J1geYXHvAIfD1isAY0cDxPRW5XgzJ63FjVgkurdZF7P9/kfK27dHmRvg0TdrPFg2XekA4/fS2UtuXa7xrUIiYy14tr7t6yk11ApJR+X3SO4nfP5ZNanMZlhZQStJM4JrHHNuC5gnmZ/rzcBV14N3BJPgQDJAzbHnfXsTu+AfkEj9DI6lmIGZSgl2uQ2wiMuoan1Hbc+lFhnBwEjzVmTFEOQ31tn5nxdVdJd8ujNguX3yk5soOuzn1SSm0ihUmWYUK7z4EFrE2d5SNdwao1YklfdpDzx1wuPlYk2/z5/i6dxQOQLq3mV4uBNO2ZR4RzY8Z2MEMgirD5gyKgqwsidN7imYnJsbXbRQAfi4iiTOioCYSJbgZilyW1FVojwu/jqUDzX10XPrSs9nfl8vjWrNJD31zeGktS18eY+1L4JzKAZ7fceVBPMhTR9F9xJFVeO/OMp2D2MxfWzfH1ph696TTvfT32Z0Z80o7oMGs9Jcj5AImO+AGUf8+TZEhQJxHb13xWdnvPGkn6TzPTZVVMnZUOgyNsBO6BY2PF0vuq5CmEYu79rLHPL4BfZfaAgXjM4OBEidgAnZJ7ubK2/82jtRBU+b5eEeomv7na6wQ2ZNT1BepTeoTcck1Z+zK7cp04gXGYan//M90VRHdfTIXEeQsMi23dUoTNP3tuOf3hHSNCDE8nPUGSavUtspqxpBavix9tL6d4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:44:20AM +0800, Huang, Ying wrote:
> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> 
> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> > nodes and only swaps out the ones it fails to demote. This is so that
> > limit reclaim participates in the cross-node LRU aging process.
> >
> > But demoted folios still stay charged, so it does not bring the memcg
> > closer to the limit. It still counts towards reclaim progress though:
> > - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
> >   the pages are not swapped out.
> > - try_charge_memcg(): Demoted pages count towards progress, so retries
> >   are not used up.
> >
> > When toptier nodes have room, this is the undercommit case that commit
> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> > describes at the end. A memcg at its limit keeps demoting its own memory
> > to the lower tier with no bound, as long as demotion target nodes have
> > capacity to take the demotions. This leads to memcg-limit bound
> > workloads on otherwise empty machines to run mostly out of the lower
> > tier. If NUMA balancing tiering mode is on, the demotions constantly
> > churn against promotion that then brings those pages back to DRAM.
> >
> > This has been observed in Meta production workloads, where we see
> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> > continuously being hammered while DRAM still has 60% of its memory free.
> >
> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> > node whose free pages are above WMARK_PROMO plus a watermark step, as
> > long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> > tiering mode. The extra step keeps a node that kswapd has just balanced
> > from immediately counting as having room.
> >
> > The tradeoff is that while the toptier node has room, cold pages that
> > the memcg already has on the lower tier (e.g. from proactive reclaim
> > or earlier pressure on the node) can stay resident while warmer toptier
> > pages get swapped out first.
> >
> > This still leaves 3 participants in the cross-node aging process:
> > proactive reclaim, kswapd / global direct reclaim, and memcgs that
> > cannot swap out.
> >
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> > ---
> > v2 --> v3:
> > ==========
> > - Made sure not to let the watermark underflow. I opted to leave a
> >   comment there since it wasn't really obvious to me that this could
> >   happen.
> > - Wordsmithing
> >
> >  mm/vmscan.c | 34 ++++++++++++++++++++++++++++++++++
> >  1 file changed, 34 insertions(+)
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index 3db55735b8628..ddaca0d4806f0 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control *sc)
> >  	}
> >  }
> >  
> > +/*
> > + * Demoted folios stay charged, so demotion for a memcg at its memory limit does
> > + * not reduce the memcg's usage. Prefer swap over demotions when the node has
> > + * more free pages than the promotion watermark, plus one extra step. The extra
> > + * step keeps a node that kswapd just balanced from counting as having room.
> > + * Proactive reclaim and memcgs that cannot swap still demote.
> > + */
> > +static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_control *sc,
> > +				    struct mem_cgroup *memcg)
> 
> The function name feels a little too general to me.  Could we make it
> more specific -- for example, demote_for_cgroup() or something similar?

Sounds good to me! How does limit_reclaim_skip_demotion()?
I'll send out a new version, I also need to address the other Sashiko
comment anyways.

Thanks Ying!
Joshua

