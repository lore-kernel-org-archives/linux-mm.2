Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 412CE606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6CI607e
Received: by kanga.kvack.org (Postfix)
	id 34D8B6B05EB; Thu, 10 Dec 2026 10:26:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FEA16B05ED; Thu, 10 Dec 2026 10:26:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2143B6B05EF; Thu, 10 Dec 2026 10:26:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EBFAC6B05EB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:26:46 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D839880734
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:26:45 +0000 (UTC)
X-FDA: 85528450770.17.10BD2E7
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	by imf01.hostedemail.com (Postfix) with ESMTP id 041CE40012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:26:43 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=H6CI607e;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796916404;
	b=2TvDGHTXdXrioOXHg+7v+lmhm7Xskrc3fggHhC9AicNldlLXTpP+FwpU+MBdXoZzVPM77x
	uFQOhL8lSp/1m0dIG1paF5lbS35XqiH1ApuEovC/mpEky5s91UvPCG0vlSscRH15P69piu
	uCwGpPkDbT3L1++kO2hb1kQj2DbFUh0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796916404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CqYJORQj7xevT2MZxyt7R2wdtmALBZE2/fRWurCI8ss=;
	b=Fh2ZlpLyJavTAuljGXPCHBZ3VOS3z0+Iyl8H+5obk2OUvmmiGE4Y2elKV20Hx9gRtnMmlP
	QP+148c1R8nOlrsaA51/PxW+N0GTX5XAUv67sBI8qqVtfbRd0mFPEleFtL22YkKlmf6TZb
	lmoKElmP1YL5sYSNljbv2g/URhJmMm0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=H6CI607e;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.42 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-70bf1671c21so1290411eaf.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916403; x=1797521203; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CqYJORQj7xevT2MZxyt7R2wdtmALBZE2/fRWurCI8ss=;
        b=H6CI607eWR1L66A3szKeT6cdgzPoBYCOcuPqO4xuadpy+oG15F2B9tCLlXV3s70eGV
         SZhjjRPxngUsmlvRorVW/DpdNykF2m7VNcSu10IeCAiYxFzSiMBGZ3cL0GziLlU7XXqz
         lIpSrli+WxdbCAb692ln3DHOS4s/Hnk1ODjEOU2M/rEhmQIB0JByjclC9lKVvVP/Tqm0
         e8DZ0Kts0xY8WOuyd4lyti2kTnReAfNdRlT5LQW0L7hjqK3LLnhcRoeuQ20qLmskJFk3
         CnK9hhWNfWJneezvj3hBxQku3cwcdUzmIiYtMGxnkaTSimF4OFqD6kkLduxs9EDo6wiS
         mzAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916403; x=1797521203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CqYJORQj7xevT2MZxyt7R2wdtmALBZE2/fRWurCI8ss=;
        b=U77UEgqRv4CUelaPdqq6BofZAfxBFYhcX+Eq9hBXlwekOVe6wNVG7Uj6PXcBlG2eTF
         t+T0I4y+nmrMzmf+OaGwY1Zfe8uuRMmXrLC0ZiKVlAwPCAbSDWHTBiWvPu1ArWSwe8Xc
         mXeoA5JhXlPuBN0BT1Mh0Il9iXmt5pU+ONwNGNMQkrE3ZQ8MBc3fuA/JT96bEn1NVL9i
         pkpQP9vGvh2Dd8eUSq5aVtz2jDuRnELzQ6Cnmr3znrflfBrNCbE+YSoptVZXhQZFjbEw
         gSwKf4rdjZtkIxB8gcIENxm7/Gzw8hYY0OUbGBYKdIIKL6+VzMr2SnaUXElLljKQl5G/
         wVZg==
X-Forwarded-Encrypted: i=1; AL+hErFyyxEkOfojfl4Et+gMyd1pbQpCZep8mmJywndZ9FefWfzuFCsqLLVlvF8kDGobbWqXGrnc9MxiuQ==@kvack.org
X-Gm-Message-State: APuU4Z+Nx/TMwKgHVCCJqJbfJGRu633ub4kmPLrA+XNBpEKuXVPVC3QR
	b4fH1rpbb5nFS/hpYbvWsb1mRqrwBzYKpUcoPHJKnclwV5XUNeQT1Fl6
X-Gm-Gg: AZFdTZdOGU1KX5GXS6jZvRt1pYyEjtI2a4ZiR2E6ytbJO6clB/E90mBFZfcFkpGwsO+
	ogmGiRQ8EXDFnAYq5LmsTnpVwuarUGSHyHE4LGds2aK7flLjXiQC7lFcLbgHfAf6h7s5wV0ozgd
	bDStowFZ/Kpyb8pUU6ED70FauEgp9f/sihKLzAh6u2gIq40nEJ0A5vCLnWFXw3FlcxJCqkcZjNz
	xRwlONpZDAu7UCF7Fl8ePJm7+KbYxn9tg8TbGxRrKUXglUgZ1y5PVIyDfG2PR1mJQrrxKqIMNmk
	AkVxe1E1rUuqAIIEGI6DpCSP0qx8a8AqZIQ0iZsNAdx9lMunFMY3y8eKA4wTwp/Ncf+wF1r4R/S
	4qBJrBsWmSXlAuYEm3mQbhN1hzzaYUTPSxL0gIHdXs7+QwdRvc0VEBXOPARTPB4MwqadUjwflAU
	UoCD14+npqmZ9rglQ+7ooRoXCHaECFTTjrnb2slIycFjUH1YR+G6B3+BSMeKEfz6A+QPLOlHbqf
	DwqB6PN3LiwBXzCAmgqxBXcc3IbCP+m/Np+Kj0p/TCd85iAEomkM492fM/icSszrCvtnnXqpNhD
	AVtmKDgByYVmwSJ0aUmGYdR6mAphttVHMak/uSWEakvVit5r+bpzy8cUp5IsNtcsaNZ9aU58OlS
	jUfnjcw0=
X-Received: by 2002:a05:6820:3384:20b0:71a:e7ba:8ae8 with SMTP id 006d021491bc7-71c2964d658mr3788185eaf.1.1796916402567;
        Thu, 10 Dec 2026 07:26:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5a::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm5331574eaf.8.2026.12.10.07.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:26:42 -0800 (PST)
Date: Thu, 10 Dec 2026 07:26:41 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261210152612.3155944-15-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-258715@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-258715@kernel.org>
X-Stat-Signature: j85gydmo53xtqk9f93qbf1tqcb9cu4cg
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 041CE40012
X-HE-Tag: 1796916403-376246
X-HE-Meta: U2FsdGVkX18dFEs+DXHZU2CHqip2dthrPgZuOtbtxXqTzbEmLAF/KfkQtSP4uqEarhkX9mGSGVDUzXFbbUBnsqvI9UY63NWSbJ+ZO5m5p5etKDObp+LM9magVF9QmyllKhSOv4c9ErxwrliacrP2SyQnGAY7PGREquQWLV0pyBhrII/amm1c+FBjEP5kTnDKwmj5yqkvJwMGZngvvaMTCbr650TPKStRpDVSFOhryTD+wW3h6CeQavelXvZk5WcuzLd1w+myrHzpdn/thel6sgjZzvoSxLn2hMGADeIUCtE9kXEygADDbfEUq2HSoyl8K22B9PU6N1fg0wguaV6kt5JRwrrk4IsjW4sncYkVac7+65vOimSwyDZ7BYjG/RXtgE4wsJDR0ZCBXPORTyff17zTzb51DwR4ic0VxlOxTAeHm52buNnR4vpRfS1xq77e8vEJqhRmH+FYoeWSKczWIR8Fr82RGQi5MtElDDA79jQKE8cIiayVLVnveQzgRDR8BkmFPwJwDJ+N9p4RrQW4t0fYAhBVB/3tIIhZeElHLssoupUTljFtbi+zihxf+IEEDANS4rqtN96VrlLpj/yDwZIJP+NCPBJW6KZSYLpxLTgIfiHvi1bIMi47DJx/KwM5b1/cmnDxod+9S3dRc9G1liasS2dRACSzTSVOcZOov5qluAJRW1Bn6NY+eQuIy2VWwS5QxDcUHEHPEubIX3eCabbxpI6uh87G6hMhqNO7eb991VQcRYAnqo5vyH2BGMvhm1Nt5QqcpYpEhTiSiiTxbJE3+ECOw/K2p9gsFvryCvts5kvm65+8gVHkegZpfkqSu7pzZ/TwaBx2tgM9MmrzNO7HZCD05q4eIczwi6WkqS/JMIziG/sH5JmDEzbKWIgFSOcU4+JDLdcnnpbu5CPi0aYTbSpH9CWHe8I5iE/QkCdGeSf7x+sGzwTZO6BuCJzNWKg3W7zrU+nfXwCTY42
 KJpA/3dO
 ba2MEQx1GS/jBmvDw1KYqLg2fpDLR7uK9er81uUr4BtJS/9eNMzZtJxP8Gu8Yjlh+gUDAbfPneqnUGTHkVAkbMtGaxb5ldkmWO9lh/iCPEydF8chM8R/gz6+9PYCaXEaF+2HaGIsyWyRWA2Hrdt3lI+XvF+uUP/DgZyLI4e2XgSCd1qx9le55IJeAhIenp+rLxZBuFMztERUDNGcCode1fga9iLHC3EcWr80sXlkMxT9K9CNTpVYivGPR7G+oFnvXK0NgPPVyNlNfJsprOW+MlCVPvBf3BBlb8jZS290z/eFDfH5oRQVG2hx40oO/+gLI9zdNj6YhgjnO2fSENR+6+xOUgsjh+goDpNwW1Wc15dOEofcJhI4qTPMfmBa4tNZU/m81hxiCEXEpsuxYbJGneikPb1hzyk2TalBsAWKnfrGwll3EB4tyhEO3Y8NMYdxFNmBR1XaqVZuUo5nOB3e3hO7Rl3uk67waIjJPqD+Vr1jWB/LxvIsxhG+iLdaiHu2YrT0yM47cvf/+yZ29QXP3oW4z0WVUVQnEcEKVE4qvD9vFHQDTX6PoDe7P5EAkxh7rjrEoFOqq3ttFYo2nSl8Nq24PVFgq+2Fsr2rPBqhrShZiREFZBd7FVP7Tf9OWLyUienU35ctsR+HqoVU6WU36vyD4ZO2wF1Go402hlT2d6Q3SpsK6D6ygyaTkXP7uilBqm+wB96S3eOmF6x0THYQjj5RXLv9tGx56EzaT3CzrHWCYM0VZBoGM3XZhM+yrbnWvTRVhoiKvwM0hqmYG9otSXLfK6vyctnLh22TL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 12:14:58PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: swap-margin mismatch in prefer_swap_to_demotion() and
>   get_swappiness()
> --
> 
> commit 342369b54749f69e6b880ac45ce077ea64b4ede3
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/vmscan: don't demote in memcg limit reclaim while the node has room
> 
> This commit adds prefer_swap_to_demotion() to can_demote() so non-proactive
> memcg limit reclaim skips demotion in favor of swap when a toptier node has
> free pages above WMARK_PROMO plus one watermark step and the memcg has swap
> space available.
> 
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
> > +{
> > +	struct zone *zone;
> > +	int z;
> > +
> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> > +		return false;
> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> > +		return false;
> 
> [Severity: Medium]
> Can this threshold mismatch with MGLRU's get_swappiness() leave a memcg
> unable to either swap or demote anonymous folios?
> 
> When a memcg approaching memory.swap.max has between 1 and MIN_LRU_BATCH - 1
> remaining swap pages on a node with room, prefer_swap_to_demotion() returns
> true and causes can_demote() to return false.  Under MGLRU, get_swappiness()
> then disables anonymous scanning:
> 
> mm/vmscan.c:get_swappiness() {
>     ...
> 	if (!can_demote(pgdat->node_id, sc, memcg) &&
> 	    mem_cgroup_get_nr_swap_pages(memcg) < MIN_LRU_BATCH)
> 		return 0;
>     ...
> }
> 
> With swappiness at 0, try_to_shrink_lruvec() skips LRU_GEN_ANON and forces
> all cgroup limit reclaim onto LRU_GEN_FILE, risking file cache thrashing on
> mixed workloads.  Because anonymous pages stop swapping out, those remaining
> swap pages are never consumed and demotion stays disabled.

Ah yes, that's right. I'll address this in the next version.
Thanks Sashiko!

