Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B650606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmUSP8F1
Received: by kanga.kvack.org (Postfix)
	id 8202B6B05B3; Wed, 23 Dec 2026 03:39:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A94D6B05B4; Wed, 23 Dec 2026 03:39:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 673986B05B5; Wed, 23 Dec 2026 03:39:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 36BF16B05B3
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:39:49 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 72BA880626
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:39:48 +0000 (UTC)
X-FDA: 85574599656.03.4238DAF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id BF724140008
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:39:46 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AmUSP8F1;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798015186;
	b=sGL6S4XrdDYIMyFcY72RqgwHwIsq3fAjX1eRzj1GQCG2BkoyAtQnBX/ea1+/mSZhjEo2aP
	FJcGv4om3OyLVkyy97Bz6CsGt4uyXYiAeE7bV55mT9GaNX4BvPdfvU624T3VFWeHvj9GYd
	Hv9HvjbNmzm0R9Dxp5hklAYRso68at0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798015186;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4+qBoLwYdOKKeW4zasmIQfIqzDZ292fMgwHX/waHZPc=;
	b=wfogaMhK1GSg9Jb91K8c9f7NNwRg54EQI74LXb2Wb43xkdwdbARDrDVPRYYM8gi5bDqM6q
	ATq43jqfU+PqmFe4L48V62xdNFZ+gH+WJh/y+ylfgX+U74DAOeQrvkEwJ3//TOAxJpv9km
	FEfKXUwARB5Wm0Cjvdw8BpjORzyjdS0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AmUSP8F1;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E9DB261DC4;
	Wed, 23 Dec 2026 08:39:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43CC1F000D9;
	Wed, 23 Dec 2026 08:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015184;
	bh=4+qBoLwYdOKKeW4zasmIQfIqzDZ292fMgwHX/waHZPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AmUSP8F1tDV+C1+z/dVNPftSCmx0CN8/owkiK+wHV8NlnI0CQjaB2thdwMAaMS5QW
	 wlcvn1x9CRWGkgydBAqujrtllvzb+OUO+95m+ZuPeh+PKGuOlDpnRllhpNHobKJIeE
	 mHwAB3R/gejF50rEPO3+u7WxhGnbeABYKTJhomMDxIPkyVD9ekh+wtClJbZuthfmEs
	 yCo+3IObZYY0jtYYgyHVFoRDf0QLl8/FHckZEAeVVYwEVFMAMUftMPcJsUBvtdKX6S
	 JMIOxFvrN/nLM0S0RQPt6Yp3bufTlG0nR3EeOqo6BKvOiJ7kLEOAtJaqAGszBk/+1a
	 VgeoIEoFgLiRg==
Message-ID: <sashiko-outbox-285815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalesh Singh" <kaleshsingh@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sasha Levin" <sashal@kernel.org>, "Hao
 Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org, android-mm@google.com, android-kernel-team@google.com, "Willy
 Huang" <willyhuang@google.com>, "Martin Liu" <liumartin@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Mike Rapoport" <rppt@kernel.org>, "Will
 Deacon" <will@kernel.org>, "Quentin Perret" <qperret@google.com>, "Oreoluwa
 Babatunde" <oreoluwa.babatunde@oss.qualcomm.com>
In-Reply-To: <20261222083919.1847464-1-kaleshsingh@google.com>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:39:39 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BF724140008
X-Rspam-User:
X-Stat-Signature: k8q8beoa9s36dzfipb1p6yq73ru9ccay
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798015186-186618
X-HE-Meta: U2FsdGVkX19dFr1I2Ka2x+P/R7xnuF9TR9tkJdK0/9Ej5AOBwPncxAQd9y08iL5qXGjD+xTbmf/0o7S8VgSkjEiov+tIKGlYK+csPNmUowvJJWvJlJre9euvJaSfx2NiwJ2A4sF+Cjrc3HINU2JLJhODuBTvCj5D20Gfa5fUffDxEwxNdsnT9SWj83SB1uxKNiIg8+Vhwi0I7Knb86nt/JbjyNeVnLTbER19oRe9JGF2lCzYOefsiw6HOsJKTecNYg1aqkxsWrEx5t3KSKRJsCCC5QuM4x13REYuSEfel+Nbfz5EAUwnVzY66goRwhGOPfzWJtU60oay9nTvAGpJx0MiFo7GQQQuZm1mdoXLuKKHOzf/hBykqdpU6727Ji6dc/4XKKqtFimHcDeBUzxtTPT1LSt3565dIy2SxudET6MVkkq5sdoK07R+hyv8MqjHN5iufSKM3TbCQvn6r/eOhGlQeKTb5W1+PrpD4GBPMoy4roCGfT9NEaHLpi9iC/ZW/vxebPvKsHmoO2O1XzXzFIUOCTjV5SETYFiLFYA4zJAAkfGoPjEFta29nRi+xY5GXyfa5eaQPHaFaBsz7F8hPro0utW567UtEWC50+kDieB1hR/N+Bq+gIxuJzCKohZL3384WgocyUs0HBdk+cYODH+JUNUEoHbT3PvUd56dau5MGjBA5vFQozLQbObODNsdpVY3AX2oa5zmr5IQ1hj/MgtG7Xhfv0FE6H1bBS0T9u2nFqQAQiMe1J5BDcDPUVpWONUN2jK3SrziENoef/dW5YZmUQq2QebOKSiRne7yaH5wviNlGcOo/XdSJMpqn26BE54y67TJ/Mt48ywN8Y5R29LACxR3rA+VMoSN06LZ+HsHEOkTjj/5MnUpRAA2JJrpHxEZITkS+NY0F7sACdJdvtcfpAeQAXb7Z0d/raWh4ILeR3Y5eQnCG1uhBeSq+PbVuh2VqH5pnEACZJcglQJ
 jNTh8zdD
 iQ0rvlsQqtQE175uWn90NWx68pmjPWV3zWqR48l072IjeVGwo0X1/0wjWutXwC1vs3sXMXdAdnOUcxcsVgm/ddVue1s+UMdaSLybHv5iF6mIiTp+xKK7vWoAGFi+wsQTKaKGN0mgo9PmpoqbMBoljzo5z+J3Q/ygOSUxkUIYrqq6ikniggygF+K+Agrs+w3WzzXfFu9IA4wIL+0D9Sa1QrzQDtKOyBkZu8PndhZb5y7wnEC9cMYv+ryaLE22DMFj7MtFUpKcz4hNXjoxy3vdFYR2+fm1dNMkfIFjf/bXgKg1sE4qWmnBxCXv0vUSu4etPYKDdln3pw38cw55MqymbQXmz0Fi1J6YPaGX1f8MrxUq/kD0dT+aFfOgXBlsBXqi09Fd3TJSWFoi8ScTmgrLTHYbEJWCGA2i/vJluhnFB5y99GKsuWOA/ygi3A3CMy4vTGIUyqR5kgOCGzeABPqq2+gEWns7BvAuv36yV9G/igJZX/xYtZByx+RwxeeKGHp9FNx4UbmsOwSeK+mSsfG6Qf8plghK9Wq+chgz+re2ph4bxHNJ6/5SaGhq6VG9xwmShR267RZtR4LMPXbtPmEVPEH9A5T7bi+RM0mYzJlVsqY8AwhD0WxFodlQozUi/DEsBM4oAXp4+Wcun/Q5DzLpcoR6WS90GqCehV4MNwVH4R9/SGjvK+WC9tUZA+Aet3UTaHHrIZxJeG4t7QzfNkVVBi7mFPK+N9+RnKUfH2jPRIQuusZSyi03tpXuaedCqZrrr7jixsNH+8NYd18M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/slub: unconditional __get_kernel_nofault() panics UML on
  IRQ reentrancy
- [Medium] mm/slub: redundant arm64 SET_PSTATE_TCO writes in
  get_freepointer_safe()
--

commit bdc246960c2f0461c5ce0f31b157adf2b061703b
Author: Kalesh Singh <kaleshsingh@google.com>

mm/slub: tolerate faults when reading a stale free pointer

This commit changes get_freepointer_safe() to always read the SLUB freelist
pointer with __get_kernel_nofault() under pagefault_disable() instead of
only when debug_pagealloc is enabled.  On a fault it returns NULL so the
lockless fastpath cmpxchg fails cleanly.

> diff --git a/mm/slub.c b/mm/slub.c
> index 6cf4be5f9a69f..1d90f7e4c7437 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -616,15 +616,29 @@ __no_kmsan_checks
>  static inline void *get_freepointer_safe(struct kmem_cache *s, void *obj=
ect)
>  {
>  	unsigned long freepointer_addr;
> -	freeptr_t p;
> -
> -	if (!debug_pagealloc_enabled_static())
> -		return get_freepointer(s, object);
> +	freeptr_t fp;
> =20
>  	object =3D kasan_reset_tag(object);
>  	freepointer_addr =3D (unsigned long)object + s->offset;
> -	copy_from_kernel_nofault(&p, (freeptr_t *)freepointer_addr, sizeof(p));
> -	return freelist_ptr_decode(s, p, freepointer_addr);
> +
> +	/*
> +	 * The lockless fastpath calls this before its tid cmpxchg confirms
> +	 * that the object is still at the head of the per-cpu freelist. If
> +	 * the task was preempted after loading the object, the object may
> +	 * have been allocated since, its slab freed and the page removed from
> +	 * the linear map, e.g. by debug_pagealloc or memfd_secret(). The read
> +	 * below then faults. That can only happen once the object has left
> +	 * the freelist, so the cmpxchg will fail and the value returned here
> +	 * is not used.
> +	 */
> +	pagefault_disable();
> +	__get_kernel_nofault(&fp.v, (unsigned long *)freepointer_addr,
> +			     unsigned long, fault);
> +	pagefault_enable();

[Severity: Medium]
Can unconditional __get_kernel_nofault() here panic User Mode Linux when an
IRQ nests inside another nofault access?

On arch/um, __get_kernel_nofault() does not use an exception table.  It
stores the recovery label in current->thread.segv_continue without saving
any previous target and resets it to NULL on exit.  Because
pagefault_disable() does not mask interrupts, an IRQ or softirq SLUB
fastpath allocation can overwrite and clear the outer target:

copy_from_kernel_nofault()
  pagefault_disable()
  __get_kernel_nofault()
    current->thread.segv_continue =3D label
    <irq>
      ... -> __slab_alloc_node()
        get_freepointer_safe()
          __get_kernel_nofault()
            current->thread.segv_continue =3D inner_label
            current->thread.segv_continue =3D NULL
    *(type *)src  <-- faults, segv() panics

Previously debug_pagealloc_enabled_static() was always false on arch/um, so
get_freepointer_safe() returned early via get_freepointer().  Now, if the
outer access faults after the interrupt returns, segv() in
arch/um/kernel/trap.c sees current->pagefault_disabled set with a NULL
current->thread.segv_continue and panics with "Segfault without recovery
target".

Either arch/um's __get_kernel_nofault() and __put_kernel_nofault() need to
save and restore current->thread.segv_continue, or get_freepointer_safe()
should skip __get_kernel_nofault() on architectures where linear-map slab
pages cannot be unmapped.

[Severity: Medium]
Does calling __get_kernel_nofault() here add two redundant SET_PSTATE_TCO
writes to every lockless SLUB allocation on arm64 with
CONFIG_KASAN_HW_TAGS?

get_freepointer_safe() already strips the pointer tag with
kasan_reset_tag(object), leaving freepointer_addr with the 0xF match-all
tag.  With TCR_TCMA1 enabled under CONFIG_KASAN_HW_TAGS, hardware never
raises MTE tag faults on a match-all kernel address.

Arm64's __get_kernel_nofault() still wraps its load in
__mte_enable_tco_async() and __mte_disable_tco_async(), which emit
SET_PSTATE_TCO(1) and SET_PSTATE_TCO(0) in MTE async or asymmetric mode.
Those two system-register writes run on every kmalloc() and
kmem_cache_alloc() fastpath on arm64 MTE async/asymm kernels, adding
avoidable overhead beyond the 4.5% cost measured without MTE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083919.1847=
464-1-kaleshsingh@google.com?part=3D1

