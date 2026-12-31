Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B22E606A684
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 12:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcKuCs+x
Received: by kanga.kvack.org (Postfix)
	id 8101C6B05B1; Thu, 31 Dec 2026 07:19:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C0EA6B05B2; Thu, 31 Dec 2026 07:19:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D69E6B05B3; Thu, 31 Dec 2026 07:19:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 45C456B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:19:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D15391A02B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:19:29 +0000 (UTC)
X-FDA: 85604183658.06.79F5EF8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 36E84A0002
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:19:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EcKuCs+x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798719568;
	b=dzS9BhLOMlWEcJIr2wTZ74bjqBZkHciNG6RV2tMpPwZe25hL4J6MLAj1FLneOExQWxQg/w
	Q4bJz22o4bdO1oArPrLLxAnk6ChnSIiVn0OkEiR8dLsQWk47kcUU0cIqQa3tlUl1Hd20Qt
	8oCeOXFrFkG1shxrhz5CIZVziOdlLQ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798719568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hEHDpJrLMLgfSzTtk3DLxjFMQJIsD5agJjr/f2A//BE=;
	b=cKuj4jPBCu09ogAcBUUSy//ZR+7Zqm3N74Nz0DjoQBTyl0b6+Su1lr6Jz7i/65tcBnCumS
	Cd5sWszzPV9BHFf99UFL5uaf9rVGI0Lch9frIY09xHQAxi1Wa0i3sJG/gIFWuGv6FAh/JH
	UjDtqgDAG6u2HRz/vIn7hH6q7iYpyM8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EcKuCs+x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E61CB601F0;
	Thu, 31 Dec 2026 12:19:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B46D1F000DB;
	Thu, 31 Dec 2026 12:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719566;
	bh=hEHDpJrLMLgfSzTtk3DLxjFMQJIsD5agJjr/f2A//BE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EcKuCs+x8LN+tbMzBCRZrWbIkiyxSr4ixb4LZnc83gnNaeIYD4jroGdYxIhA+3Zcu
	 /g2dEB7f2Wy44/qvtnk5AUvQu+Fb92Ho062OROBrPYNBLqAq8lPeZjAwBqAqqFH5oX
	 PQ79rJ+xhf/Z5W0Z+ye2NOBRyjMfr81XOb4iL6xds+bXxxlqs+w2rE/yzj7aCHEHp4
	 SlB1wZgkQ/gAzM09wW2Sm5PwzFlDzTpZO7a6McQLj/hBGl9aX+7m+WMVwI00fgcjQz
	 KiPsZ/RKubC3J2W5fAFCOEZMO29dJFd9ZZViljHRTP6waOXh6/5XVoPwGWxGJUtWaJ
	 3L9DjBqNNZ4rQ==
Date: Thu, 31 Dec 2026 12:19:24 +0000
From: Harry Yoo <harry@kernel.org>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
Message-ID: <azZDQfz06_GdF76s@kernel.org>
References: <20261222001419.2966196-1-weihsu@google.com>
 <20261222231206.482365-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222231206.482365-1-weihsu@google.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: k6a9edogrd7pxkxs8xekbhtegwd1uzuk
X-Rspamd-Queue-Id: 36E84A0002
X-HE-Tag: 1798719568-258748
X-HE-Meta: U2FsdGVkX19fAENreccteZ4rHPg6IGqCjjofnF9UlPwMqwakvdouqPZRzAFKNbg2N+BFI/di83aSKXPi8LF6cWTgqaMmWuYuCF0zddPQ6FTngh8pAlPjtsbbp9tELMI09VC3YbjYsJiJYkSLLk+nrxq3JRDLIbwc6eQ5Xh28oTcacqto34FcXTzGTSE/5hYrxSMEugSBd0DbJXsF+hXTNHBsAcgKwPF+HZadO53RWfLBqW38oO89Dc+jcFGMYU/IfNE37YL1DBHkhEe/r2MY3SWwGQXVyg+6iFN5ZRL6kusecnlk2SNey7v5PwC4CLpZA/AULudVfKAd/5a570U8mhnh2DPdEaEseD6CzDRJ3t7UAEFj62zO3tykTWACl2g6v/jEfoe8ulK3vv1RHfZV85W5TEkmdwg3TotHwcuTFKJPtOWF0ka1zLbFhx8Jh+MLVrK00ir3EVtKXZZW/1U/SSwMWG+l0Kz7b7cihebEkPtJ7yk6rmUDK5/3E0POjCGKT9yeSZu/lJzOgzrIdCNYSWjIFc5w6EYNk7Ioarl5yOKr1DLG5KapJ0DuVQrdDP0lVgUcPNG5uJTgvUrBg85YXUiDs4wWLenqtQcC0P00eYccsnMvdHI3DgTfy2KSQ8ZjA21TyouzEHRSfIpgrGFGynxeOpp+dU179FgH2LoZ6ZPVnrVBcvTvlycAKOYQNiiIl3dDHLPVvNhk4FChJUp1LrUuzCwv09wwelujZ8z8E++kVcnn54+F6PUSlLJI06N1w7xJjU/CuTwoIYhmRTcZGPMs1cCM3/ujMMm2JcktkJi6omOxnI5zEMpMOEEENwhHrnKFyNRj3983MO5yTKL6vJRtpSjghsqtMfYvRifn972S7BdtPwccCKD5l1pE58etKyQhMwuA05B1OdOou4hDtIPFeyJn0SABdCJQLXPgHUaQDI8JQj+j98uthI8dksFOminxMWe2/njyBJeFN7p
 UeWMI8up
 R+KwN9+tPzMppW0UlJUQ1tHCRUBB8w6oMEJNEAP4BADKP11aRhKxU+TC4dKlT3V9yPt+YBDSZg7Oh3U9VIuil9onZl7SvZ5WUVTjXww1JUEP7PLSqkS5YZUS8gplZwGvvZYMox0LE6pnsTN+cYEv08GxhEMBzFh9z3kNYxiOk+nesjzdU8St23GZ75CgKuMi626/TclhPpLOc39+8QPmF/LVVeKr/ad9Qwbq9TKgm6HMv+/OLbjGbpo94dRhgIBVN1gQlMerOP9z0E1cUiQj3OeMFv3E4gFOeaDJ9guXeyrfhqEMB6O1AMt71jjCTloGZppjyTBl9/JDqmLpxGIcccaUefLJG6ys8lbAn6iWDBUNrHHOqDAH0TC8Ah5YvOlJddVcTdsaZPHaiXSlFt2V4hnGKtPvIyxWy4qniyckgv9CArJViquOpHMjEfx1GfwHfl7ok1fQn9o7kCm900XVgt8e5f6LguZ566r0d8w7Tipw96pkWW8+wooYaREJk6OQ+Jm19dX2IKKSlcw2Zt0pfz7FTLviSwxOrIjgx6wckhJZz63k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 11:12:06PM +0000, Wei-chung Hsu wrote:
> Commit af92793e52c3 ("slab: Introduce kmalloc_nolock() and
> kfree_nolock().") introduced lockless slab allocation backed by 64-bit
> freelist cmpxchg. BPF subsequently adopted kmalloc_nolock() for
> bpf_timer and bpf_wq allocations in commit 5fb750e8a9ae ("bpf: Replace
> bpf_map_kmalloc_node() with kmalloc_nolock() to allocate bpf_async_cb
> structures."), for task and cgroup local storage in commit f484f4a3e058
> ("bpf: Replace bpf memory allocator with kmalloc_nolock() in local
> storage"), and for socket and inode local storage in commit 5063e7758899
> ("bpf: Use kmalloc_nolock() universally in local storage").
> 
> On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
> both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
> enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
> unconditionally returns NULL on non-debug caches. That breaks
> kmalloc_nolock() callers (including BPF local storage, bpf_timer,
> bpf_wq, and BPF program streams) on 32-bit ARM.

Just commenting on the underlying problem, for context.

There are a couple of different problems involved here.

First, kmalloc_nolock() is currently not supported on architectures
without double-width compare-and-swap (or LL/SC) operations.

On 32-bit ARM, yeah, adding support for system_has_cmpxchg64() would
fix that. On architecture that truely lacks such an atomic
operation, I think we could loosen the restriction as demonstrated in
https://lore.kernel.org/linux-mm/1315d145-49ee-412f-ad91-0f6c61c4c2c9@kxxt.dev
(Sorry. This fell through the cracks).

Second, kmalloc_nolock() is never menat to provide reliable memory
allocation. That said, even always-returning-NULL kmalloc_nolock()
should not _break_ anything, but the reality is harsh I guess.

Third, kmalloc() should be used instead of kmalloc_nolock() when we
know it is safe.
https://lore.kernel.org/linux-mm/CABFh=a6izEGZiQP=d2KC9AWBVPzq7HGeachEZ9L4jxtOuUNCbw@mail.gmail.com

> ARMv6K and ARMv7-A (!CONFIG_GENERIC_ATOMIC64, i.e., CPU_32v6K && !CPU_V6
> && !CPU_V7M && AEABI) already provide lock-free hardware 64-bit
> ldrexd/strexd compare-exchange via arch_cmpxchg64_relaxed() in
> arch/arm/include/asm/cmpxchg.h and already select
> ARCH_HAVE_NMI_SAFE_CMPXCHG.
> 
> Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
> !CONFIG_GENERIC_ATOMIC64 (matching arch/arm/include/asm/atomic.h) so
> SLUB enables __CMPXCHG_DOUBLE and native NMI-safe kmalloc_nolock().
> 
> struct page size impact (measured on ARMv7 multi_v7_defconfig):
> - CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
>   32 bytes (already 8-byte aligned; 0 bytes overhead).
> - CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
>   from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).
> 
> Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
> skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
> kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
> Verified Kconfig and compile-tested mm/slub.o across ARMv7 (ARM,
> Thumb-2, UP, with/without CONFIG_MEMCG), ARMv6K (bcm2835_defconfig),
> ARMv5 (multi_v5_defconfig), ARMv7-M (stm32_defconfig), and OABI
> (assabet_defconfig).
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

-- 
Cheers,
Harry / Hyeonggon

