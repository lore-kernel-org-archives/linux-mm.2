Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B316606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vu6gDyPS
Received: by kanga.kvack.org (Postfix)
	id 3B2776B05B4; Wed, 23 Dec 2026 03:39:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3635B6B05B5; Wed, 23 Dec 2026 03:39:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F9396B05B6; Wed, 23 Dec 2026 03:39:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E9D086B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:39:53 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6E30C1618C9
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:39:53 +0000 (UTC)
X-FDA: 85574599866.02.534EB87
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id C043E180012
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:39:51 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vu6gDyPS;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798015191;
	b=bCLdeTJ7e1l2jQgzxgtUpmOoEJQtiFHmkCxnGNJVbjHEwF3lMO/XsmnRVOWgHAAQudHnh/
	IRshYaeq5a1uMPvEU0hYBAISrks6dpNe5WKKIhC1fkus4bE04eqB8WZ1ohnXSE3LZQ1EDW
	wtX+8qRQg9jLuG44ivc+E1L7lks+TtE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798015191;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zNQ25tIQTxO234G3V/HRfK1FTZzFvfylEGQhGPvPYJM=;
	b=tBIU2OE9fsdAEnL4MuHeY75GbifogknqIjcYpRScEKVwhWqB/rikKsX5C0e86Y9O4HSdD0
	PbL98j5z5xVWd3S/7RzF5HsbkDpiHatg+3FMlBjWCDFmBBlF0piuuf4S5t9R2EKbeUshyp
	WpUB4fFB6X7QRrXs+DKhOHJQ01tg7WA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vu6gDyPS;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E8BA61DC4;
	Wed, 23 Dec 2026 08:39:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257561F000DA;
	Wed, 23 Dec 2026 08:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015191;
	bh=zNQ25tIQTxO234G3V/HRfK1FTZzFvfylEGQhGPvPYJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vu6gDyPSbe0PJeeDNhEeA40RH2slJ1J2Ft1X8rtZf5MBILRqhPVapDRE3bJoTk7he
	 RfdLFEhay/6+I0siAxUz62QIvklZFS17GPdZ+HKaBB7oRO1Nq/wpLKOD2hisetiFJF
	 ubPPi64qldg6p/My8QEJESXESrjnxCS9fdPJHUuoJX65mxB4MwtaePSVSN9oes2CR8
	 y1aLidfxPW3uviR8fhrMJLG8GEBJj+rnkW0CL7xwDJSwLhQZbiikTcKjBL9iKH7cv9
	 l8K2lwrN8C6Q1DcHBJTcziplaOVOVSllXZI2g/pGw+0BMEdUnCcdk8axUtDmQdxYyo
	 iCKoLopfzNktA==
Message-ID: <sashiko-outbox-285816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] mm/slub: tolerate faults when reading a stale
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
In-Reply-To: <20261222083924.1848018-1-kaleshsingh@google.com>
References: <20261222083924.1848018-1-kaleshsingh@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:39:49 +0000
X-Stat-Signature: 7tr6psdcd1fkziyo7bpjhr5oyeagnqmb
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C043E180012
X-Rspamd-Server: rspam01
X-HE-Tag: 1798015191-524680
X-HE-Meta: U2FsdGVkX18oCAeTLmP3zNfeVFN/cCBIpVBriuaFHVBG0bW7RUAVweXqQn9VObJg0RICrnLF4+Ewrshw9+ED2F5/31yxKOh0+mJ7eh2yDq7Yglja++SjYD0hxL/9+7gkAde0H3/SRh+qEcsrdTR3e4MqZyauZD0zSCe3o9mI2KNW2BxwyivqlT4pLF/X1/aaLO/qgd60p1yA+z8czRONqLCla0paeUYfoHOUTymxAvywBKykbn4zmPFJEw9E03pd+lB54qIJdtHmovOJyDLj5SfT/NEnjJUQx/cB8SPGqLEMYVq4qZgX6JCPL/RQdIccfVxj6ISNN1qnbjH1Wb1PJf5b00UOqgypu9KuQ1vCNagRAj0Oaop9S+UJMD8nP3BzTUv5JpRFKMS00XdLLYR7I4fERm1wnFQm04OulDnsYLzZfkv0p7F96CXoojyk+6UPGjyYEfKqTozlZvQtrGNAKb6C5YA8QnH1S1hlVR4H/0LB3T3GUaaaZiHA5WBjk4PIXfuURY2RBH7TaMgxicHDCr2NaKfN5jX5WoGWHEv8IOVNLYfYXtCOucM3RXZ9s8YjZU0HTOgcW+voCedpF2wEVE4ZJZM+oHFME1kl7uVOvMlnRTpWcXPNAqOZ27kG8CreHqlj0sBnP6XPl4w0nwcov0d44NRy68DRgAjVwcdwqBZ604JGAW5IYw8rU2e3aEsipdlrXPvpg7ajF5MWGJYdjdU5+krNYytwHItZEJZfGlFRqOaOYuD9L5vmFgFDeJ1zS/RMs5krwYtbRJlCXLoq/iV80OYsJSTdfsaYjXUDAWaI34EMwHpAyiR+0S1R896AoilLARFrcjlG1SSLAUeAt4QqcbNYW+D5+0+PZZwV3aKJUqmASZRwI+CIJBZDOoyfuMUVl/0ZanRe4ss9FaSq5ImC3ekTuMLneNcAglBkqGwqkUXdb1Egwp3ZqYgbkBRbfJ9SJv9T7C7NKnGLyLV
 kXBpzmUl
 J71mRisJk+5Q3I2/WKwMO5Z6dsghR0LrhLTU+v4l6o1+Waf+H9s1gKiVfxAuddmTd3H29CK24uioiBPu7dl5Al4JG15edwLTbd2LyE4E0P8hSAtgb7uS81ISkZ20tk4yoIC8djtQy3XyLmw5EaupoGisOcixvjhRxYVSyjUNg83BZOT29oQvjU67SXyl30RNffOlyTIilF+OpVtGDhPhpec2+qPCW/IauVYkhHLPa/eCRRZXXMs1Z0LG6cn5lTtUd6Jkma25VKn9Ib6LYLQ77T4Ytwh931s8HHa0iJcM1EzESF4q4fhPdDbZlyiUbFd1VT/PjIqzJOS0sEn2+fYj6cAm/OumF01dRAxgax8IA6PeQyXsTZPxqFu/rTHfGdqmv9q0wK5igSINJwxBignmmk2AX6V7b6RexOpwnNeGgUv56A8+X/XP6AGQddFmGeXYvth+t6+vxR+jbIwUbDHi5qHOOc/Ut8Gqq+GNtM8S9k+fnv/ySF0JBCI30Fr9eT5MHGpsitMX4xLn/g21Tmg90mdBduljC/l5g1Tn5Q6dtfZbd6wOEcZrLVeYx0dhPq4hzS1Q/Vxte1aVn7+q/Vlcgg9Lcg3lXjfqxgzlIOkVi6FYGQ7RWfhM3A/tpAiqS2rPpYBi/tZk4cCORo2b8KL7uODkF/C+/kgxh9tmv1pyZoI2o2IaU2UF1UmuoQa9sUdCUmKQ3wZYA6oUDtzfkR9oyT2HvwlAGdTLn3CXJQlpySNuC9j2rOmkuFgzEjTBr/trwGoIvZgBkrpl05yE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/slub: redundant arm64 MTE TCO toggles in
  get_freepointer_safe()
--

commit 93596f5082639ab10a542eb4d413d9b73b4c3af7
Author: Kalesh Singh <kaleshsingh@google.com>

mm/slub: tolerate faults when reading a stale free pointer

This commit changes get_freepointer_safe() to unconditionally read the
free pointer with __get_kernel_nofault() under pagefault_disable(),
returning NULL on a fault, so that the lockless SLUB fastpath tolerates
unmapped pages even when debug_pagealloc is disabled.

> diff --git a/mm/slub.c b/mm/slub.c
> index aeb9fdd76ef9b..d7a564707796c 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -531,15 +531,29 @@ __no_kmsan_checks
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
Does calling __get_kernel_nofault() here add redundant arm64 MTE PSTATE.TCO
toggles to every lockless SLUB fastpath allocation?

On arm64 with CONFIG_KASAN_HW_TAGS in async or asymm MTE mode,
__get_kernel_nofault() wraps the load in __mte_enable_tco_async() and
__mte_disable_tco_async():

arch/arm64/include/asm/uaccess.h:__get_kernel_nofault() {
	...
		__mte_enable_tco_async();
		__raw_get_mem("ldr", *((type *)(__gkn_dst)),
		      (__force type *)(__gkn_src), __gkn_label, K);
		__mte_disable_tco_async();
	...
}

Because kasan_reset_tag(object) already sets the top byte to the 0xFF
match-all tag (unchecked under TCR_TCMA1), this load cannot fault on MTE.
Re-enabling tag checking via SET_PSTATE_TCO(0) is expensive on arm64,
adding extra overhead to every fastpath allocation on MTE systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083924.1848=
018-1-kaleshsingh@google.com?part=3D1

