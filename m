Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F9FE606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kl3PSYar
Received: by kanga.kvack.org (Postfix)
	id A39E16B05B6; Tue,  1 Dec 2026 10:58:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9EAFD6B05DE; Tue,  1 Dec 2026 10:58:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D9876B0603; Tue,  1 Dec 2026 10:58:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 566E16B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:58:57 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E9952A8EE6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:58:56 +0000 (UTC)
X-FDA: 85495872672.08.181709D
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	by imf25.hostedemail.com (Postfix) with ESMTP id E6B6BA0018
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:58:54 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kl3PSYar;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.41 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796140735;
	b=Nu/DUvsaBnEOn1sVV2jtCHtGdHwdKbDhQEjpf4Ex9REeYr9Pb96SZcNzrTouWK/SkQ4lMQ
	11atqhZ99mE5/28Hk24I6g4zGzrDRJeUsLzsSex7d8Fvcvgtd96Rb+44pyTf8H15cI5meX
	9OicNIOdMZocaYlxDhMGorIwIkvLCA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796140735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kMHkgSYt59eCPLnPJ8LEO568haJpH1WNk3r8zkbxtYU=;
	b=qPMCCTPVNuox4tdQPEDjd1OzLX+hR5k2WQ0H0NaSZfSkMFPPYcH/KrHvytP8ZdWDWXEPkX
	XVzasMCO5LzF7aiyDCufZCL27Ezx6KlbKoOQNVfVi4TiIjkUXcyJrWBbB+e8vyH2BfJfSA
	F3U8dcRxzUzwsZ3GOLG0dZsSiF6FgkQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kl3PSYar;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.41 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4bd734cf350so6919840fac.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140734; x=1796745534; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kMHkgSYt59eCPLnPJ8LEO568haJpH1WNk3r8zkbxtYU=;
        b=Kl3PSYar9tv7V/OQxoqnMzfbqQ7ELI48WofBsUO4St0EiXx+GB/IDYgRgDlb69ZLc5
         R54k6tModT1rFtQCv0QoP7cvB5TOm/B8Y7BENZHngoy62TDu/x9rqZF3rVm1Ks0XSQTK
         Wm8k2bUyAR8hY6TCnmrduw8NKr8Ow2aHgnxl1SNZOeeRvnNEBusLw3LHBfYyvjud2zx6
         tUCcTyQZW1v9biJ6J6dEcZ2wMq3X0214Qz2FOxrNKYrEAQBVR/DZTvj+FIdVYNcJk4wI
         23xKB+S/ALWBXPuVhvIXkgUiXkaqMOiJQs+kN9KfAF9AJthT+5mJetUR7gg4m8mZ0AMc
         UptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140734; x=1796745534;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kMHkgSYt59eCPLnPJ8LEO568haJpH1WNk3r8zkbxtYU=;
        b=QxlIobYZGy3x+TYtMZ1vWarFTF87qNIkJWRHJPc0QF4YJvh4qFW3irrA9skRDs8Oi+
         WGOT8axiUiGDvGlO+BIJ9bsezJ84CTrWHi6rv10pOJkXtDVlRrhB3eyP8O5C2hd+l2qC
         RjPfSFsvEJ1hWOK9nJ8mZi6JIXP/coPPOWihsoVbrjev0ByaYVpjbaoc64hW7DjMMXfN
         h+gOhkAxJklCTFy/jyriA51ajn1Fu1BpADMD982/iNo9wlq2194tTpOzO9qvtxMbzloS
         5pFutej7Uf/KKQj/vUGwEF7lSex0I9qeBEeYPGPqDpi9uD7qydnmoQR7HzaZTrMdh1dv
         UO+g==
X-Forwarded-Encrypted: i=1; AL+hErExuNYygB0k4kdnBzP2Zewk9KqhAqYa6UP+KX4R6PXjuu0+ZeeRy/MXtTp3xmHXIKZliBuDZNTeFA==@kvack.org
X-Gm-Message-State: APuU4Z9RjdE0O3smAxtZCiQzZKU7LFS3MS4vDAh38WRlvJhaz2bYhhEv
	N4rijvTRkx/hM/wuLxBVEo5cdqbwEc+e2OIH+DJQltCfTGVMjy45YqTk
X-Gm-Gg: AZFdTZd4cRC26U2s77V5Y/5w9GvrEZ28d+MW2IAXl4EjfotQSX95L0WS4GjexbQ2vSu
	QG1VYApbErnCtwTRSKmumHI8F76Zt5bFH6vuf99dbL+inPDGkniMPP7hJTozMastmKCY4qADWVj
	+kVXyvBFzDOQoyuqqSlEI9uKmX7Z6OedBrjZcwd1BE0s1K9qjDkRA5VpI4LyG7ReaVgbJh2S46q
	KI9j4QHSLrHqbcjfFTccgk0XWGCrlgWteFRxKyTLnWPqxKGNtvFicy7pUzVfl+fmyHmUgfFlnJk
	zXixt62JS3A2GycUy78/jmeJIircdm7oUXb63E9RioT1gMLfeM7+2Gi3c26AE63VRk0KUyPRZ1S
	Mut5mTav5r5X1Qbomv04SPXAfORGpvDU98xwVAseaidK/MuQcfc523euOuhCsQMYqMau4RVVe6A
	G8P67F//3C1U2JxrI0FModfhXQ94NzO9qv5LA2yvToM4LfXzKUi2+MTGTIRiL+X5348bizq9dpP
	OlP0SyeFF42uhq83Z12XQxJ4zu07/v2da5zoab78GR/e0blFRGH+nCtwBud+gb5YkhUsGT7VpUq
	NhBADCFrRcz7xFBwv0JgpWH9X1RT7EFtQmdTdu75blaXY5Kz0wY5wHKsygaS2Y8jad7T6H8LUiM
	V29e1
X-Received: by 2002:a05:6870:4584:b0:4a8:b12:79f9 with SMTP id 586e51a60fabf-4bc84f1b70cmr34003672fac.46.1796140733803;
        Tue, 01 Dec 2026 07:58:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:18::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm34942217fac.16.2026.12.01.07.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:58:53 -0800 (PST)
Date: Tue, 1 Dec 2026 07:58:52 -0800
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
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
Message-ID: <20261201155714.294531-1-joshua.hahnjy@gmail.com>
Mail-Followup-To: "Huang, Ying" <ying.huang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-3-joshua.hahnjy@gmail.com>
 <87qzg1yv12.fsf@DESKTOP-5N7EMDA>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87qzg1yv12.fsf@DESKTOP-5N7EMDA>
X-Rspam-User:
X-Rspamd-Queue-Id: E6B6BA0018
X-Stat-Signature: x4d5wo7huemwod9gjfn6zbrope8d41o1
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796140734-898416
X-HE-Meta: U2FsdGVkX18JxNl3NCeZWFqXP4HYDuXNH6RYH9GxwsdfHT3yJFOFdYEm6H9TetwTkHmfAlEF8AhtmYG5HCt6hed7+z9Ok6K5wu8FCSp4FlCmE37htnpDW8N5mFpyyQKNEOCUge1YmnNup8oBMbYz5/T5/mwfgkfWmvB+zEpdIpUzEWgABUxy9jVG94oC4CCztbX9HXy7JhKiPntNxsZtsFxcKAnCjiP0aXyJuPDQ2gz9MiaqP6Qi8eqTFlSRM4GEDn98yZ6zfZwpw7pARh28e2IKDs8Xoy/FoNOv9gpMi2eM4l6Z6yGEP3bbTWYxhWywhzrNKxYwShBtKncAckum1x8Asz7hAdTdVi5RodPlUcsFlNdHC3hJnFs4ukGvhYhStEosS5cqNS2DlixEHC/UjSMTiKwiVF7XPEx4GbAGpMkWpKVfj/Nx0weFuGByomeStCk1UCrFJwtuaii/eR4ovWegzL+e2RQlWlOWc8c3s5pe89aBxjxm+SBh1mdlHsj8L5XupbVG99MWgdAvSeF22LN4FescjakSDaOTPE88o8BzuAnGxoexk+i4pKJafN2k/W9KZANqTrLxyj3YdW1axQHT21A0zpi0R2IOiPumdsos07KsAQWXfSm3TF5NsjpO/hNYyv/XbF06G9T1grVkcjZltahYt0C/IKHjR6y7XYB0pk6fb+B4OACujzJ06RGaehz/WzWigZd92Lw2PeI/sd6yI6/KAYSdVcnusdPjsL0x0XQVkXYGi07oLh/Ius5Vk7ZGcb6O7ysVFVw0G2QsadwTBN/mlnRqQKWldRRy2ajfGYYRYgD5BdJChTDC3zJ7RLpCPn+Wr9wvyiRnnMvcUKoykxjg38TSVsbVQdCPDg5UAjTYrQQmqQuiJ7fI0eK3/NDz516riRssRrMddpAR1e0Bu1eSIo2pA26qsZW4/1fG/PvpsvGVFV4w+qcFymmYG9HsbfLY8C96wNj9Evh
 fx57r49V
 3RcPGHVeDiYytxsA7+oD2vmDMKxQQZ/sMqCzykTa1bKqCYTweGD6JXvgBeFmwPGSiQaAsGhzQ0WaOnTTybNce0I0dHc6I59Ex9/2chrnUN1byjoCXoJR9HktGS2xrgKNyB/W1Hg7TpgiULK5Hi1E+/mvVeCR01IiChWMNREPLETbS9sv3vKHMGYqp7ouWNmyI5MRa/niAzQ6i5UIDLLYk357I9NwccV5nVnHUTTzWW0oOITVJyVGBo09TT4cRLqgUOTqzv42rFW20WSjb8uG7j9lxkSjat6YgcRM2mWHvHYxpmjBQ9Ax8eAAr54dsXYnOnXKNNIKRL8plhzgsdNKjTU+BbVd2h/j0tiH4ENId7F9jAwSim9jyILVGq7Vw2HQrvFr1TggTdjAIwnRJ+2PQJztwK6zt528yEemrxAM9FNxubDm51URpgMJjg7rIpLZjNH08Micrk+QEzwzvgeegom9rIJu3MhybWPNIBT/E14G14B/APlrsnzx052vV1htLJZEfC+94KawvgWsjTk2dYtDUsxtGOK6kB/jn+whh+9OJjiTpp5BJvJBUyxB0GsDP4PSh+BhqjqWLaNoskMC9hdWZZJ9dOYrMAMCdMXIx2NqpnqFwe9hM7BnNukr5krgs7ieskujXn+OHQS2LBIjdiQ3dcnVb4+sTPNuLhw44UeEsIYVyLDx7aoud5bpR6eKqQLLx8A8HW42/Bv+SOi+9CRd8e1owTvC2UjeYhori75GEYS7Z3n22Ob69Z1xxt+EKzvc2eKwzG40cg2k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:45:13PM +0800, Huang, Ying wrote:
> Hi, Joshua,
> 
> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> 
> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> > nodes and only swaps out the ones it fails to demote. Demoted folios
> > stay charged, so it does not bring the memcg closer to the limit.
> > It still counts towards reclaim progress though:
> > - try_to_free_mem_cgroup_pages(): If demotion can satisfy the nr_pages,
> >   pages are not swapped out.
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
> > node that pgdat_free_space_enough() considers to have enough room, as
> > long as memcg can swap. This is the same check that promotion makes
> > to determine when the toptier is full.

[... snip ...]

> > +	if (sc && cgroup_reclaim(sc) && !sc->proactive && memcg &&
> > +	    mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
> > +	    pgdat_free_space_enough(pgdat))

Hi Ying, I hope you have been doing well, thanks a lot for taking a
look at the patch!

> pgdat_free_space_enough() is much larger than WMARK_PROMO.  Is it better
> to use a watermark that is closer to it?

Yeah, that's a good point. Thinking about it again, I guess space_enough
is only the ratelimiting threshold, so it wouldn't make much heuristic
sense here anyways. Maybe pgdat_balanced() is a better fit here? Then
this check here will be in agreement with kswapd.

Hopefully the rest of the commit makes sense to you. Thanks again,
I hope you have a great day!
Joshua

> > +		return false;
> > +
> >  	/* Filter out nodes that are not in cgroup's mems_allowed. */
> >  	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
> >  	return !nodes_empty(allowed_mask);
> 
> ---
> Best Regards,
> Huang, Ying

