Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CB26606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCgBiiRf
Received: by kanga.kvack.org (Postfix)
	id 337D76B05E0; Fri, 11 Dec 2026 11:10:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30EBC6B05E1; Fri, 11 Dec 2026 11:10:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2253E6B05E2; Fri, 11 Dec 2026 11:10:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E0CA76B05E0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:10:31 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 45CADA87F3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:10:31 +0000 (UTC)
X-FDA: 85532189862.02.CCA1849
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4B3B4140009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:10:29 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xCgBiiRf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005429;
	b=ddOHfAQC82OSSPuz7weGhjpPSyDtzp3MBffsfhOSvaDf0etqQZgeN2qO3i7Iwt/uttx48P
	gFB7DnmdBCktwkWGenNs/nj7POVhxD5DTIQ0nWuuqEqXJdwschsDck3jLzQ0I8eFFhwXCh
	+2+piJcw1uFoRpRzOLjgOz6wP1MPSEU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gPqLNALt66L1y0SDBmiUUoUPhNaKpejapSSyZpqN+cE=;
	b=NEoemh3eOEtFJGNUsLXH+Q486OdzQE44Y70Wynvy2+TFB+JgfUElBVccHngHG30hz1/Mc5
	LxKvPX6UgvWRSIb8QGsdLoMpkbnMK4yphPm7bZLWIXLNuP3H9XuaRGKIosT0YuQiJp6yeR
	zVX0P4U7G/z0d1kZztY3q00rBMEPZNI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xCgBiiRf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b76e3c8cso606845a34.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005428; x=1797610228; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gPqLNALt66L1y0SDBmiUUoUPhNaKpejapSSyZpqN+cE=;
        b=xCgBiiRf1r2R0B0JaJpLo4rLWVGZZzg4jwpA+PwgCU3Ymx6fQmbhNtnEfTmRfUfOb0
         87yiLXDO4EHXNn6FNXCJ7S0Th8AWE4tV4HRwepAkTZdGVeay/Iuu8YyE/W6HSLlSme2p
         CodNLTBdNBx8qw95HXFoxi5SSHSf0gaceZJSVeHPpVV8Boa2tonrzca0wo8i+MjUYleB
         x8e+mleO8O5Wd5djmUSek3xFNEyNDSS9DjRUD/8njOfDoIZx4+CmQwHn5ZtZXsfNel2Z
         1Pp/uXiP9wEDDrJBjLyKiRUuyXky6ViZCauyUD2rXYS8kNsmX6Kx17NncrrGjzx/z9RU
         i3mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005428; x=1797610228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gPqLNALt66L1y0SDBmiUUoUPhNaKpejapSSyZpqN+cE=;
        b=XKH8QpY09D1R2itnE6a8AFWn1ZJLbRu2q1Himbk8DiGAAUAkxJc4I3sb8OLKAVgZW1
         w5hIn1r3K/LiTZRKxGwhyl7fkLUMMX0/0ORG5+kEpRheq8Zzr63s+TQw/gIaDby2sPFO
         fKyW7JQmJMtga3L2GxDxJ7jVAtAZzQoMCC6HtUFN4nl+crdG30zhRFD33xaRPiLuA8AL
         zIHBhTOVczod6CYxe2/SHyvZFssSeV6FbnA9k3mjtO9gzG8Qggyde+MV7UzDw9Ry/4gu
         M1hSOjVdU2TrzCEb8rZcmSyqQmrAbmF612N3ZWashfbo3s42O+YLaMuvb4ZVqGTGWEOx
         1i/g==
X-Forwarded-Encrypted: i=1; AL+hErEJMMKgoaz1kpU1TbT2khTE7bVD6Lqv6K6C8QSRSo53LjHagREjoH7OUroxHThoqe2wMM9+drQXIw==@kvack.org
X-Gm-Message-State: APuU4Z8xm9d0B/G9BXgudNIjQKUJqAvAGMVB0Fo0tRUb4YrANzqs7cII
	bzCqmuB97CnPlbAAiT3rOrgd3s5yEFzPbWSC97dE2dW7g6iaqtuE+Ifc
X-Gm-Gg: AZFdTZed0uAsUKeIIXmdIYWbynCQbX0rz/3yeixS0LBBCWlcos2KaL+DEQIXEnkJAAL
	0L91ifFgfElgGHbRwwvVlNfFEW2Jl4RVW7eFU2bK/gaBWpCokzvAtA+DuoR2N0JlOwWZXccuY95
	8s6zr4koufTViak6S6TCAmlX22lLorc+oGLjywxtUT64dVRyNujcFgqyD0tnrrtPdGjQN0CFjze
	I499mwb2BFN0OKze5phk1/PCvLnAyFG+TevDEJE8W0X/66HETKxZPLX1PofSxAMEqXKPhMlnmH1
	o1AxU4+gxplxCnAWYH6SjrwQhRTTKW0oBIV8/QSLPR08U3wn9j+yusokQwcNkHBsklY7bxwqd/f
	eWl9NQJN8j64A22TKSkldfnmcSKzPqBwEO2Mr5H6UusITIM/Qd8Etib5kYS1/TNR9Vu+tnVgwTk
	gQ6BzNBO5WlhbemunMqi0WIxWJelfqTKc8JkgoLUB0cerpAXAts0/tah7F3cSl/g5csuwQq1jhd
	wi+PCyJ1haLK39uFkul6QY0t0HZjVqU2oXbJedNIMjuc+TBZJmctLAuWvG17v9HFNtsGAFdT+hb
	gppAHvXdpAA/ZIflZl0anFI1FESLo1URLYBeWyAl0HeSAH7BwhCsjSeN6dU=
X-Received: by 2002:a05:6830:4486:b0:822:95ff:43f3 with SMTP id 46e09a7af769-8645bff1ac3mr2948166a34.24.1797005428149;
        Fri, 11 Dec 2026 08:10:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:8::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d9959esm1952378a34.23.2026.12.11.08.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:10:27 -0800 (PST)
Date: Fri, 11 Dec 2026 08:10:27 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
Message-ID: <20261211160749.3155944-21-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
 <sashiko-outbox-256731@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256731@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4B3B4140009
X-Stat-Signature: n66sutoxtw3seg1rpoyb1xzccxsoez1d
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797005429-182375
X-HE-Meta: U2FsdGVkX19MzruqpE/t4Y5TjO7X22lhQiDNf05nX3j0l5dHKkKpONab0EVRWQLNYw/Bl2yi9sNzpTvDrNFBIdhKMCMhtt6mYspeduufq8vuJWy/7Mfei7KdOuSk4eyd7DJS0nK+zuzeETettYzBuwevtBrCHEm7kTCMjXRr6ZXhHQH2oHQiaZr1qmHmZZe0VKsbq1FUH/HwCG3wLY2ypPmC8UsSHFMBrRa18BkN4hezAsbWcT6HbQH3ZIXBFZVK/P1oD+fu5mL/jRYmFSnLesWa8d6r3N9gV2kZ02mLif544soFDxk/eKCerhP4OqoweSVDDZfGl+6lnMRiY4mvW9Qo47HKM7k/tVfCq8xO/lYXocB5x1U6U518AQzyj7ZlxZK7d4JIGxdLVK9UO97m2e2lVtXxLfLK87emsMvJT2KSnvFwX+jzCDNCVr+a9YYMSMBF0zMFcnfETf2mD9AzKpJdiPMQ516sL+7jPzCyf2o9XCsqgwKX2gDmwRG69OrFNHnB4NFUu1jKpJa/ULEAVs9p/6XGAf1cwRpkPfqiZyLiR1nP9C5u4j11VNsLhqXdI0+nEw9nIOo2ExRPyOEYIMvBTyg/LedM4C21K7fxNqGgS4B6ETdY8ODvgk26FnROBlVm5V2FzGzVS88+ty4EyL2dGH2Kzn/e1zj9I6yiv1VWviOrJA5LQNH1teZ0HBFYvNfStsUb8s2BZ/jkfCXChi9jp/oW5DnUo3+GP9F0ssYB7q+Komwx+qCMW+BygQnbNAPxpjbDT4St/FhnVKVfPFiEPiS5t75htuPG0Orvj7LUUOmpGgk/xQBgLTAAfIQnZIueS0k30jUe1AMnWpZqlzR3LWXzL3MXFRQMl9B9vd/hFTWngVRhkWW09BboAm1VyD25tqCRRmlmUtD34NRaeM2/O1uIu6VdF/L+juJBrp513VU6ubYaSYm4mT5pCsNe50DH4KMZ5layUbeeync
 pUxrLOvB
 hOecvZ0IfK90hzVAcMTXLTzN0O2XEZjWPI9mtlttdhmOMpMbNBGUDi1n+z4+VQbLN2TnHTxQ+UYxWfMGZOWzdRFs0ldLzSsaA5pF/Maik2yBJAG7fI9SfkeSGHdgcyKgH497N7o/YPSkT6B+VexDVzV50qkx3QXBCE0xHWG7vaWvlR9F/wCGbB27bzg6zvfOvk8fIVaJo/xbPjeRNPXx+lW1J/wgRq5JpL7vbOL3+6htlLY+VSfutNoeHyZRXo53kOniv1G5RPQyWmWaTFIIcA7CI2ZVc1iQDgkRDT5KbIfG/yBhxIV/gJMBnOoc15QNnxLkbaIugNQwG5o8mVVq718R5P7vwA6D5VYz3vE4wPRkpfN6wxEZRsnLhgNqUrT9lk4+Zn0BTCLENikt9kA7fzge+vY2XkN8Jk8nF4cvqMvCaT83YkJJyb0X/rN5QjQi1PyQXCJKOTvk3gqXaoXM9mOaCVl9XhejXompX4voL6qQ3owWYlQP5cYfLFLU1PqEXJWuQD3CaHXuJlDutXcUMUyF0CqRXLCcOymPCgrqzKYjSf/k7+zvVsEGRgAbY1wJUB9W2W1UlDhT33rwfnoMWCCnsWhQyYSE50aTYNu7/8K7j0zg8UFw0TDIbBrn0uotCsThUVG4XvpezEdCdiQrK/EUm7VMCaFqoqDARaGTpGL7PQsd8Wi5mokKOWuE+QAqAN7lf+SWBmzdDmiaBTnScJQrTwY15AkjozXxaDxjbCBWd2gOgg5VBTnid17AvhFaSTfqM8qFRRctYaKMhpzcPwURnJoDHoyEu8HHE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:20:07PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] mm/memcontrol: unconditional xchg() dirties read-mostly
>   page_counter line
> - [Medium] mm: mem_cgroup_disable_stock() scans CPUs and drains stock
>   filled in alloc
> - [Low] mm/memcontrol: mem_cgroup_css_offline() inspects internal
>   css.online_cnt
> --
> 
> commit 863fa94553f6ebebea9015c313b75c575fb4770e
> Author: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> mm/memcontrol: restrict memory stock to leaf cgroups on v2
> 
> This commit disables memory page_counter stock on cgroup v2 parents when
> a child cgroup is onlined, scheduling per-CPU stock drains for the parent,
> and re-enables stock when the parent's last child is offlined.
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index a9f32e31369d5..ac7f67b535446 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -2229,6 +2229,22 @@ static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
> >  		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
> >  }
> >  
> > +static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
> > +{
> > +	struct page_counter_stock_pcp __percpu *stock;
> > +	int cpu, curcpu;
> > +
> > +	stock = xchg(&memcg->memory.stock, NULL);
> > +	if (!stock)
> > +		return;
> 
> [Severity: Medium]
> Does this unconditional xchg() dirty the read-mostly cacheline of
> struct page_counter even when stock is already NULL?

Yeah, that's true. I'll change this in the next version.

> > +	migrate_disable();
> > +	curcpu = smp_processor_id();
> > +	for_each_online_cpu(cpu)
> > +		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
> > +	migrate_enable();
> > +}
> 
> [ ... ]
> 
> > @@ -4341,6 +4357,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
> >  	 */
> >  	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_objcg, GFP_KERNEL);
> >  
> > +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
> > +		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
> 
> [Severity: Medium]
> Is disabling parent's stock here in mem_cgroup_css_online() too late,
> causing a self-inflicted local drain and an all-CPU scan under
> cgroup_mutex?

I did think a bit about where to do the actual disabling, and ultimately
ended up here. css_create() can still fail after css_alloc and the error
path frees the css from a workqueue, so it's not really plausible to
later re-enable the stock safely. I think on the other hand the cost
here is rather small, so I'd prefer to keep it this way.

> > @@ -4393,6 +4412,20 @@ static void mem_cgroup_css_offline(struct cgroup_subsys_state *css)
> >  	drain_all_stock(memcg);
> >  
> >  	mem_cgroup_private_id_kill(memcg);
> > +
> > +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
> > +		struct mem_cgroup *parent = parent_mem_cgroup(memcg);
> > +
> > +		/*
> > +		 * The parent's online_cnt counts itself and its children.
> > +		 * Once the current css is offlined, a parent with an online_cnt
> > +		 * of 2 will become a leaf again.
> > +		 */
> > +		if (parent && !css_is_dying(&parent->css) &&
> > +		    atomic_read(&parent->css.online_cnt) == 2 &&
> > +		    !mem_cgroup_is_root(parent))
> > +			WRITE_ONCE(parent->memory.stock, &memory_stock);
> > +	}
> >  }
> 
> [Severity: Low]
> Should mem_cgroup_css_offline() reach into cgroup core's private
> parent->css.online_cnt field and compare against the magic constant 2?

OK, the next version will check cgrp->nr_descendants and subtree_ss_mask
under cgroup_mutex instead. I think it's a bit overkill to add a counter
to mem_cgroup just so we can track this.

