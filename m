Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 133CA606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ppq5g7C0
Received: by kanga.kvack.org (Postfix)
	id E128D6B05B6; Wed, 23 Dec 2026 03:39:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D75106B05B7; Wed, 23 Dec 2026 03:39:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C3FE26B05B8; Wed, 23 Dec 2026 03:39:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 931FB6B05B6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:39:59 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DEDDC1418E5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:39:58 +0000 (UTC)
X-FDA: 85574600076.03.5031DEA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id BEA7120006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:39:55 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ppq5g7C0;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798015196;
	b=NezRTKYw4Hl5KgU4AjmfHBaZbirgXwAvW8ib7YDYM9TS0pKTHYPZvLEuOxKKKOBr3xQbaE
	kkXohxTO5oTKCewEWhsbAiFbQ+xP0TIAaypwix4TBp/9lHW33RE2G590U72N2TWNQRLseA
	MX3Wc1chBYhkbE0c+7sNlqW53SMLIjg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798015196;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+FoMWgLzzQXTN9CG+dPV/jE/+X1q/NauhW50b8qQQGI=;
	b=Ge6t5boUm/lni417XQv9daGfojd9ff+Zs9RiFsNzRp7mQUjGilMZinkSVsPCmAykGlArZF
	oi7j7uOy7Sm6lMXxD6hm4UjXkoHCLi0c9RymTnx6X0ns+qe1wxU5jtwQFsAep1qFjaUHn/
	oaWSiQUY28IqqBBKb2DfwLk/s0qM+TI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ppq5g7C0;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BA0961E08;
	Wed, 23 Dec 2026 08:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0CE11F000D9;
	Wed, 23 Dec 2026 08:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015194;
	bh=+FoMWgLzzQXTN9CG+dPV/jE/+X1q/NauhW50b8qQQGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ppq5g7C0CuROYUB6rElj0NLeifNswJa9ldokEC8/6Yz3BEZiW8zP6mSm/9GEVXIrG
	 WwmfBu7JlDrAZfjvrMD8yC6UgBVXI/EZNRaWBBglQsKhF3BaYxv9gFxntKvA9xmsKN
	 lxGdlGGzIxq11Xjukqij9O/fscKhBcQrIyrOsJ2UtgGjtNJgzMBvDfk9Xh+/oaJ8s9
	 7h03p/UBbEo1I4ijYG235lasBlZLsY/RL6wGoQbds7EZoFF1HsDWSmpnKtgGMAl1US
	 Nmtu8awwsbHaCGsHZ0khPVugsjoDMMWYps7bnJwsriEvDuhXoOxe61Abi4G6NwJuKZ
	 W6UvmTK8GZ+Qg==
Message-ID: <sashiko-outbox-285818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y] mm/slub: tolerate faults when reading a stale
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
In-Reply-To: <20261222083928.1848659-1-kaleshsingh@google.com>
References: <20261222083928.1848659-1-kaleshsingh@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:39:53 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: BEA7120006
X-Rspamd-Server: rspam03
X-Stat-Signature: r7w4jbnn5fqsa5s4m3e8qkm89bnf44hk
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798015195-892800
X-HE-Meta: U2FsdGVkX18/fXIwM6c1AyjcIH4n7WtGKO12Jofu/dw7w2hteOxzG1HOmPfJrkqwVb9j8onjmUlhl6HVZOiQKRybOMzAm0WitYcWvK9dOkT3r7UXklM8F/ek6INDutDf2+IBew8/kHQnQlLRtNcWShf7Uye73RORnO0a1tthBiolotVQ6pRICiFjg11uVrSLz5K9uF9YtD7aPeBt4eyzKnh+IAxDzbHgj/nAiT554vsAajnox2uKlbOTu5O3jOi6FXe3G/xVKmyfNX6Q2r7a+ovmrmnvt+bmMFXvolBHfn4HyV+pDzw9CpjD4GW3xLIfSugezdz9ZjtxMhLmVedMZkovL41n/8liaC23u6UyykgDqulaNcVVhOn/92vTGLToTIbls/OqwlUb64/NC8pTGfFYGrHQFi1DcfhQpw4KldShLdSAtoeSd2LJRNKXrjyfRQE+sWhEpIkHEablerAywxrDxZ+eWG+ebgN9Hg1I8LjHJUsvxghIrWurPpWnnLwdmfLmeLcTpiSSAq+TRSD+ReMLnYQVACABhp4L1BiAbJ9mrqNaTBeDk+lwZa5iKmtax+0emZLFJDHVZSLTlrLsbszmTIznGDn3KeTsRQrS9WPwBjp0CFN4z+TY5Jk75l5F0O1hBCl6rQE+uqBswbfxhvYoUivISTLvSyq2Dgl037CzNWkrg2GloZ0FnT2fadIxcDH4AFP4P+HrCmt4TEiwgtrbaZNXzkduiKGcu550Lz2xzatEgQIOwNvi9C1CXXxHT5iCk7IryTxi5PMlRCkS9RtLpMucHr6Dmdgarbd4ATWXiH6hnwEhEAMUvTXE8cQ0bruWlx4scT8rgX8KiFaKUXnVx01Tx2Q6AdDNgQGhJ47FTPJ8SZx5xIli2WRuHHmw0C7+DqS8Gb6P0IVtGMWWf/XqVgoDl6i6dwL7ldeGs2IzoDF4FO0MhaYNe5QF2mI1F+a9Gzhg6mh0kkKFWgk
 3ewJRCa0
 mEdHIsh2W7fEk9vZT9xE1sbog5kThu5x7eQvZ4mbdgITmTuHgFRa6ntbgtDqIGFedhSO7Nu/wOkCct5OcHhhqi9krQwQph4mvITpNmqrS2WVJFcs3s8XtpdvmYHFz4pF2yTkznPYSnOt6CCzMON6FbW2BUq2oS/GECDVUWqhm+ZKNS/hbkpBOe7WXQ5l1U6B8jgLyFDWStcs9PdJPOZXuSEpGeskrHg2cMKq2z6rzkUUInmhKS/EHAWA79t8DO+Nwbu/sCv+SZ4zS+iiIQ/Ed7v2gTDPWMRFRZLf1e8ZFMHn3PGy+QBNZYhsd1JeQ5hpS6fxfPoAO45csGwq6tzlT3Bndq1pY/RZGyiz46oL7xxBDwCHPn4HWGYWqUrO1hAtnzoUMOIyv0czR2GcjWQrhWz+R5q2GyQEFBMsT94DKTMbutljG90EGMpEjD0XNPlnz4ya/a9rUa5SrvCgTkuVgOfOR1fYNh+x4ePvJHzDDfpFt6wbKk/KkJNNGn2mgyD04SstQ8S2pW8Ud080i2q9+NA17Y608i+SAhKR4feNktwjtGidXmcbTXu4zy85gfMYD3+VEfAeu0BQq8gXU9CLhx3BARhvxbVA1cNAvnAxaVGC2yGJqC/RKFR1xp515sYG6g98Ae94/8/I99tao14hEUZDkkrEz/+QCCUdS2Q6e6TdDl+k05dSyFtrfvvzQjhNt1KlHxELAMVhLS3gJer2HvyJK+xOwM3KKeplGg2FZHnceyBPO8LIgTwDvHo5nzQ8g4wXeiuZpB6Yo0yE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/slub: redundant arm64 PSTATE.TCO MSR toggling in
  get_freepointer_safe()
--

commit ff7480c6eab99807b44d3c1ea8614d053070ced4
Author: Kalesh Singh <kaleshsingh@google.com>

mm/slub: tolerate faults when reading a stale free pointer

This commit changes get_freepointer_safe() to always read the free pointer
with __get_kernel_nofault() under pagefault_disable(), instead of falling
back to get_freepointer() when debug_pagealloc is disabled.

> diff --git a/mm/slub.c b/mm/slub.c
> index bafb09a3c00a4..99c88734932ea 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -400,15 +400,29 @@ __no_kmsan_checks
>  static inline void *get_freepointer_safe(struct kmem_cache *s, void *obj=
ect)
>  {
>  	unsigned long freepointer_addr;
> -	void *p;
> -
> -	if (!debug_pagealloc_enabled_static())
> -		return get_freepointer(s, object);
> +	unsigned long fp;
> =20
>  	object =3D kasan_reset_tag(object);
>  	freepointer_addr =3D (unsigned long)object + s->offset;
> -	copy_from_kernel_nofault(&p, (void **)freepointer_addr, sizeof(p));
> -	return freelist_ptr(s, p, freepointer_addr);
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
> +	__get_kernel_nofault(&fp, (unsigned long *)freepointer_addr,
> +			     unsigned long, fault);
> +	pagefault_enable();

[Severity: Medium]
Does calling __get_kernel_nofault() here add two redundant PSTATE.TCO MSR
writes to every lockless SLUB allocation on arm64 kernels using
CONFIG_KASAN_HW_TAGS in async or asymmetric MTE mode?

On arm64, __get_kernel_nofault() wraps the load in
__uaccess_enable_tco_async() and __uaccess_disable_tco_async():

arch/arm64/include/asm/uaccess.h:__get_kernel_nofault() {
	...
	__uaccess_enable_tco_async();
	__raw_get_mem("ldr", *((type *)(__gkn_dst)),
		      (__force type *)(__gkn_src), __gkn_err, K);
	__uaccess_disable_tco_async();
	...
}

When mte_async_or_asymm_mode is active, those run SET_PSTATE_TCO(1) and
SET_PSTATE_TCO(0) on every slab_alloc_node() fastpath.  kasan_reset_tag()
already sets the 0xFF match-all tag, which bypasses MTE checks in hardware
via TCR_TCMA1 without toggling PSTATE.TCO.

As noted in arch/arm64/include/asm/mte.h, re-enabling tag checking with
SET_PSTATE_TCO(0) is expensive on arm64 microarchitectures, adding hot-path
overhead to every lockless allocation beyond the non-MTE figure.  A nofault
load without TCO toggling would avoid those MSR writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083928.1848=
659-1-kaleshsingh@google.com?part=3D1

