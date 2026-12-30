Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 196AF606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 18:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gusYHx00
Received: by kanga.kvack.org (Postfix)
	id 119E16B05B1; Wed, 30 Dec 2026 13:04:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B27F6B05B2; Wed, 30 Dec 2026 13:04:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F09F76B05B3; Wed, 30 Dec 2026 13:04:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 77C886B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:04:29 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DF28D1603D8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:04:28 +0000 (UTC)
X-FDA: 85601424216.04.F222B54
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3322018001B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:04:27 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gusYHx00;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798653867;
	b=HDcEP5AU25d118PztvVtvusOcdVaKQ/79r1yFZ7M5LmaR/BM0QwWCWLXIA/YFIg1rW/TGl
	7hM/DdbvyPoEJTA+muyX7gc61WD8xTqAXDJE6Aw8aCLqnH+oOtTV8c+cnbMKbx9oRA6UC2
	V3CFetlpE2NXmRftcwIQLb1SRiI44ic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798653867;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7qXypMa1xfCZ12Nn8hw53H3r4Q5+GFhzi4oJFhdqZtk=;
	b=BrpEcampI/zgzpG1PbbZ6sQA87EJ7xRSAkgypzz7zjLpjJwy5LkPx0Zy8zsQ41nWwPwjzP
	bZcbdzS6Iha6qKp6OPONsbuni5QhrkBRAQmjl4LhvgtUwm4KJNkg84TzPD0iUMJDNBiG1y
	ZU33GzcX5k5DubSyTPVgMa1wE6DNXAY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gusYHx00;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EC4E443BA;
	Wed, 30 Dec 2026 18:04:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFCF1F000CE;
	Wed, 30 Dec 2026 18:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653866;
	bh=7qXypMa1xfCZ12Nn8hw53H3r4Q5+GFhzi4oJFhdqZtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gusYHx00yp+/Hd+jVqQA1jfkvxH3qm/C2W6GzCjhRrjLL9VdIKX+Pjiw6rdxTaLde
	 JSnZQU2Z+B/GFHl2wW/fmCoa3ZsmHdz3uLuxFHI0UMwYGv3dzg5eBEiT97Rt5bwqin
	 jAkmx986qc2ufzkSbqNdCK4p1NnKuMBHS4c2SJnn6ryRN8liANsyvWdFcZ2CIlLUTG
	 4bq92qGlLdhv/jt6EWyR21hBi/+8E/kgJWQnUzWe/R9YJdzPbhETFeuvDy9f905Yvr
	 WxHnAGaYK6LT5EUwaAyYYRfmN+7pVU0D8DstzkVbeLtUPg/UNFRIp8y+2QkTciJI6v
	 uOK3k+blMsNVw==
Date: Wed, 30 Dec 2026 10:04:24 -0800
From: Harry Yoo <harry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Kalesh Singh <kaleshsingh@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, android-mm@google.com, 
	android-kernel-team@google.com, Willy Huang <willyhuang@google.com>, 
	Martin Liu <liumartin@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, 
	Quentin Perret <qperret@google.com>, Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Message-ID: <azU6TZnUVsfCzXgR@kernel.org>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
 <sashiko-outbox-285815@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-285815@kernel.org>
X-Stat-Signature: kswmjz3pim6j8g15ar89ukf3u155qzuq
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3322018001B
X-Rspamd-Server: rspam01
X-HE-Tag: 1798653867-168829
X-HE-Meta: U2FsdGVkX1+taT1CvheicOU4xn/ZiZ4TnT9/3mi94RlVsY32WaVlv5OjxOpf3qlFMpudodhLM4HJDoFk4PiGZm8TUwTi9J8OA7Q7LXB/MDLlc2FQspZrZeCc103oMiQb5zjV+JJpYkng9XEfW+7VpW6cb07FgqsXtmbWi/LAItG7ZdGGZPuN35Pnetu4ca86duff+8o7QM3e1iWrAPXjSTKR8VzPEeOKT3JlezQNFix3yfDvnqHD3pvf1gYjDXq4jB0oTc8EV34UuMxqFUK16h0DnCJ2hqcsTInIzGjRmSMKbIdUTroqI2eww+PXILUI9+emrHK9LPgeBMp+8bOpMNiFTjrDbWK9OE4F3iw3W0P/Q9BVEdhkaw8nw6XoAZWKKLkoZJXUfHsbaPUndrUAqzEvSLQ/8hS8ENKSsrvocNWc+GFPYW3k8nB42eLElF7GEvS67NWRA37LRcH6ozEPmaAvFUtDglK8+q2R0gLaOMbcLA3viqaU+mJrkKQdgDHbihzmLyM3CFkYD0NKKZ8pdGVpDaWneTwT4WuDLJMpuBsrgqLBeDaisgiaafg4fSPPL6NXUOznihdKFBRF42fHqgw+eD7E8p1U/GGKfL87coVRbd5ctiS8y01v4jAk0BHcjVdeyIEGabjht/EAes6q9frIhdJrMM4nf96nc9993GvAaR0MncWimPu/tFnHJenp8JC27a4wv4xYGnwawKsasmPudC5slThgPTa2/XsmdqEJ6HYaXGPlKh7jIodfQu7zrafDDhExpt0EopbRBJqMWoTmAroVo5h6OvBU1Xx4fab/Qv1kWjoxY4JI6ECvO/AHi+GS4q6GwrsSAC1cRS1Usp28hUgD8JLuLW35zrUA8WWutY7GCbJ/T3smJxkuSxw/r2iXmx3ZnuHyTcSYzeckZEQm/C+hl+vOOVDkvLxPFfigB2oLofwIbF6iNwU6lLVI8tjTbSuBZk9NCIpXixw
 mB066lJZ
 XGYva9XD1pn/H2hnMOwkzp6G9mxzaS7x7bCIo+eWz2HrMMbUMYOixIdmme2gr/W7DKqmeCp2kvsmIgeSe7RhiQG5Ha+EV1Pnol7kJwkYL9WjOjaBWBmhclEF+jrN5UYhebD67LI4HI+bfvdYORNuTAzcPHl5lkTG2cNmBDAYMIlUs5DQEvKEUwtb8lb16ccn3LYIHhsV8Svn7fW7yUCFRGET8hLRU3nk8c4jdtAQbpwDSomqt5w8QCWhPy2oIp6keLmQbAdhgjaX5vH6EpksnE9V9DO6gwZmj2uk4X5GjK4VCkEzl1TOTtaZdCyaiWS0D5Co8+K3jc51U8q55Au5n44blQea168x8zVGDQcGApWGuK4YIeTyOxybhMAzOFMiLggeS+MWpt2LOtAjO9ptVulJBwJmwfPyavO847tWjdq5A3Kpr9zZb2qDF3np/+oLebv1cz/uX+WwiM0flR29RIq78G8nIiHiVat48cqjejENKOR5B8rYy/lxuxUq7c9LBiOtacB/r+u6DwKU6zs7r+7FggQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 08:39:39AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/slub: unconditional __get_kernel_nofault() panics UML on
>   IRQ reentrancy
> --
> 
> commit bdc246960c2f0461c5ce0f31b157adf2b061703b
> Author: Kalesh Singh <kaleshsingh@google.com>
> 
> mm/slub: tolerate faults when reading a stale free pointer
> 
> This commit changes get_freepointer_safe() to always read the SLUB freelist
> pointer with __get_kernel_nofault() under pagefault_disable() instead of
> only when debug_pagealloc is enabled.  On a fault it returns NULL so the
> lockless fastpath cmpxchg fails cleanly.
> 
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 6cf4be5f9a69f..1d90f7e4c7437 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -616,15 +616,29 @@ __no_kmsan_checks
> >  static inline void *get_freepointer_safe(struct kmem_cache *s, void *object)
> >  {
> >  	unsigned long freepointer_addr;
> > -	freeptr_t p;
> > -
> > -	if (!debug_pagealloc_enabled_static())
> > -		return get_freepointer(s, object);
> > +	freeptr_t fp;
> >  
> >  	object = kasan_reset_tag(object);
> >  	freepointer_addr = (unsigned long)object + s->offset;
> > -	copy_from_kernel_nofault(&p, (freeptr_t *)freepointer_addr, sizeof(p));
> > -	return freelist_ptr_decode(s, p, freepointer_addr);
> > +
> > +	/*
> > +	 * The lockless fastpath calls this before its tid cmpxchg confirms
> > +	 * that the object is still at the head of the per-cpu freelist. If
> > +	 * the task was preempted after loading the object, the object may
> > +	 * have been allocated since, its slab freed and the page removed from
> > +	 * the linear map, e.g. by debug_pagealloc or memfd_secret(). The read
> > +	 * below then faults. That can only happen once the object has left
> > +	 * the freelist, so the cmpxchg will fail and the value returned here
> > +	 * is not used.
> > +	 */
> > +	pagefault_disable();
> > +	__get_kernel_nofault(&fp.v, (unsigned long *)freepointer_addr,
> > +			     unsigned long, fault);
> > +	pagefault_enable();
> 
> [Severity: Medium]
> Can unconditional __get_kernel_nofault() here panic User Mode Linux when an
> IRQ nests inside another nofault access?
> 
> On arch/um, __get_kernel_nofault() does not use an exception table.  It
> stores the recovery label in current->thread.segv_continue without saving
> any previous target and resets it to NULL on exit.  Because
> pagefault_disable() does not mask interrupts, an IRQ or softirq SLUB
> fastpath allocation can overwrite and clear the outer target:
> 
> copy_from_kernel_nofault()
>   pagefault_disable()
>   __get_kernel_nofault()
>     current->thread.segv_continue = label
>     <irq>
>       ... -> __slab_alloc_node()
>         get_freepointer_safe()
>           __get_kernel_nofault()
>             current->thread.segv_continue = inner_label
>             current->thread.segv_continue = NULL
>     *(type *)src  <-- faults, segv() panics
> 
> Previously debug_pagealloc_enabled_static() was always false on arch/um, so
> get_freepointer_safe() returned early via get_freepointer().  Now, if the
> outer access faults after the interrupt returns, segv() in
> arch/um/kernel/trap.c sees current->pagefault_disabled set with a NULL
> current->thread.segv_continue and panics with "Segfault without recovery
> target".
> 
> Either arch/um's __get_kernel_nofault() and __put_kernel_nofault() need to
> save and restore current->thread.segv_continue,

This looks like a separate problem to be addressed in UML.

Although this appears to be beyond the scope of the fix, we should not
introduce a new bug by fixing one. Kalsh, Could you please make sure we
avoid that?

> or get_freepointer_safe() should skip __get_kernel_nofault()

> on architectures where linear-map slab pages cannot be unmapped.

I don't think we have a good way to tell this in -stable kernels.

> [Severity: Medium]
> Does calling __get_kernel_nofault() here add two redundant SET_PSTATE_TCO
> writes to every lockless SLUB allocation on arm64 with
> CONFIG_KASAN_HW_TAGS?
> 
> get_freepointer_safe() already strips the pointer tag with
> kasan_reset_tag(object), leaving freepointer_addr with the 0xF match-all
> tag.  With TCR_TCMA1 enabled under CONFIG_KASAN_HW_TAGS, hardware never
> raises MTE tag faults on a match-all kernel address.
> 
> Arm64's __get_kernel_nofault() still wraps its load in
> __mte_enable_tco_async() and __mte_disable_tco_async(), which emit
> SET_PSTATE_TCO(1) and SET_PSTATE_TCO(0) in MTE async or asymmetric mode.
> Those two system-register writes run on every kmalloc() and
> kmem_cache_alloc() fastpath on arm64 MTE async/asymm kernels, adding
> avoidable overhead beyond the 4.5% cost measured without MTE.

Hmm. This could be relevant to newer Android phones with MTE.
But I don't have a good idea to avoid this without intrusive changes. 

-- 
Cheers,
Harry / Hyeonggon

