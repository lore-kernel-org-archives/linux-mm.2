Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1827E606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCjKAKud
Received: by kanga.kvack.org (Postfix)
	id 77D9C6B05B7; Wed,  9 Dec 2026 12:02:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7531D6B05C2; Wed,  9 Dec 2026 12:02:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 644926B05C4; Wed,  9 Dec 2026 12:02:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E9BF16B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:02:33 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7C4174048C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:02:33 +0000 (UTC)
X-FDA: 85525063386.01.4956F05
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9B22FC001E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:02:31 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jCjKAKud;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835751;
	b=F1aPbmU77P3pNblk+ImdU/kbW+bgxTnKhyK1UG3Wmw9RVC3WBmQjze+1e9+k+KmBu/4t4I
	T7SWEZehg+7ldRl53Lhtp04FER0APAhynZsmSOHK6d7PBkpJr6vN28lBHLPuO/xKer/RGa
	zcffbtrUl216pAhW/xBowOQO/JHNgJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835751;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gnFEzXCBz/dCrT5ObjJeqv29iIUKwPw7OIQhD6iu9ro=;
	b=aSeo4drkqZY17ZdUX2q8JnyZy1XW08cQwQTmbUZm0u086xcCshkb4v6rkvviFH5Si7r0Df
	5R9RYwdhsoTG98qisgxtKJDTLlmoGG5qwSg/VdXaowZ4YdFnuvWcjKthgbB8FV4M+uYZuF
	3sKl9UkkxrXPWStGxtVE3rWH8oYwvu0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jCjKAKud;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB58B40FE1;
	Wed,  9 Dec 2026 17:02:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43DAF1F0092B;
	Wed,  9 Dec 2026 17:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835750;
	bh=gnFEzXCBz/dCrT5ObjJeqv29iIUKwPw7OIQhD6iu9ro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jCjKAKudD2Z7XSfvchPBdyZiZ4SWjIzohNHcypdKW6zmRHt1pwFxuEMPTp6KBcGa2
	 bVy7v2Yd4Vpa6O6nN6Q3/ncwZNW+wmkteRXeYa21VsBLj+fIie/v0f4nsLLZpW51o7
	 g5HrXFnd0Z9XM7TZs257A3H45jvTNJrPBzZF5n4iV+PsAt8R6DHKb0vocRXqDHmWGV
	 lD52U16BtE9SrX4Ny4EVEhzsmC0L7m6U/QtvgTpfDog4ZDB5cFr5K13ka2rXulHfxM
	 UvRDegAtFS5EWfqqtb/upG9mwSQPymdtUqtzc6wtNxXTvxDwAO84My/BeZKF2gjF5s
	 2JpkxWy786KaQ==
Message-ID: <sashiko-outbox-259225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 4/4] lib/tests/slub_kunit: add a test case for
 kvrealloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sang-Heon Jeon" <ekffu200098@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Harry
 Yoo" <harry@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>
Cc: "Christoph Lameter" <cl@gentwo.org>, "Danilo Krummrich" <dakr@kernel.org>, "David
 Rientjes" <rientjes@google.com>, "Hao Li" <hao.li@linux.dev>, "Jose A.
 Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:02:29 +0000
X-Rspamd-Queue-Id: 9B22FC001E
X-Stat-Signature: g64armkyw3bonpbfnn6qx3t3dt46wp17
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796835751-263045
X-HE-Meta: U2FsdGVkX1/3JolPxI8WhjqNcxa1cneumvxsHZLQ76db5JUmruqtqIR6/JT51MdXqtS/2tOJwSlYaiRQbSkbJRga2CPerjWnXDQUIrnj5CelwJWmciOmo6vIb3P8D9I6r5bKsVktTBYsUr+9HVOlCCZQoHnBIbS9g7E8AyI6gW4PCBlIPFV/aKzUrR4zPK7mtal/w43GXi+CtpTE8FmRoP9UigIRv5dgPw5B/4rXM4xPZApwbkYBiyexQRt5GiyhcMcreBqzEYaiHdO3u4G7yTTjBfBKnl2nijwf4LU2XykMI2tOWtoO3IqXtGe0PlGTJFarjlOiWCqZPF8sJuFgO4vnPqYiItGkXQn0hPN+r6idUNBvz0wQj2dW+4T/1moQTcf77EMQ8AmUcZ1VSyljVFS14SOCFuIGHH1Jrh9zoKI2JPp1zkJxflBNlPJAnzGHts/4IKeZPUrDIGf9D8W10PdD6WWOjxHd94T0IUvUJnSHAtZIef0tkxopvUrBZR1c2Z94SHUGDQvJJNvn6FTe+Uy+zJLWi3fzIloTmtr7DmBP58Vm0j2p14k6UvwkY81obb33bTVVyfyXpt2r00CmjrQEwDq2AwwSE/+VbiFtugXEMSPHKHjzDwKarN3VWXEH17A6LLDoceLE17wXBV6vZcgRkiZDLFsuHAqidQZ/wpNPGqaFy7dAz/vSqHPs4o76X4SQmXeIYVvuY0zsX/1l+pQlRl72ZjGR4DuoXqddEl+03Bs6iORkyYKvPg9rRpuFfWVe+GRHQVjMffQwrGvguUnOG3Lg3mRBMT+A73tBdGoBZUyvUPXGU6ZQYv3y4aItFjQ4zaFjEIbdXdihGgQa15dYzepABT+1klxWKr6QWTCr1inYv9hiyd2Wbo3YmrWi9vBXMDnF8f8jGpgc+LNrr3ZIVXTKvCxec564+uAGr2h1pc7x9hnMXALsEsgeax6aD7Gx3YCR6ALpzEKvdzU
 +H2FSYLZ
 OuLoNbkM+oeQAB/9ZhladFsKEqtV90Kl+yidAfGqXy4NBaK4IM5bGWnHchMfI/Wm9yv1u2yIFPpDSK/HU7hWwgDR/l5hYZdvsNmsuaRSee9bnBAy5AIFlUFFF3Z2my6NEcZxdmZEy7mvlxfwx7QOdoBtkddiOkeBAen56aIRWTbUXPXiarjGpF56PqRzf5uf1zYHAHhaJNlcn/7WF7vGZWQQbWGCAzoIGx2Iv941cL8CkTuzo03mL4rh4AE93ZqDh7/CzBvfqtlFKb/qmRyAcg3kejMmrCD6Ww00LVgCb52u66GAEPIVUODnVlNuxhSgek5inF5UJTbdih6Z1TzWI3O4ms6gQFNAgzDfREWBSiMtQeopd9bxofbfRwFFjL5q/tjlcoTQXk2FM2OzJ057lsMlF0T9PezC0p2Tp2ry2FBHX1Lcg5TrW53NOk1wrzjKb7Zs0idx+MldxzWX8CeLsU3NT+lE9DBIBeulKR9wxOoR/KiogRzyThQkBeDlpiIi5ZemFTijF+ufdM5XScaZiMQaMK0NldrAA0IJ/o99T9d7QwM8NJ28mxbEM4GmdYAX0WiZNAcjMfUWzn52XV2+0BVgSmFFpOitdGw6E1jROF5vEmSVqr3B61QjETAw7FknfgkrxL+nmMfgb9VJpVJjfX8OpqmPjq0kAyyyLUDhXbWbiLUftjJB1hi82I4PRxNqnCi2Lvuz3/IrwCpmVoPeqWyGauCr3ocU8bpp7mjX8fHX7QcqwLQvQ2wu4TKlfp2ufOMZrtgdPs4b32qqH2ax/ujoiwh1i/EzzZI28pFEtwm7Gta0LV4iNTZrPRY918avHUvsy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/slub: unchecked kvrealloc() NULL return in
  test_kvrealloc_zeroing()
- [Medium] mm/slub: ineffective tail setup in test_kvrealloc_zeroing()
- [Low] mm/slub: large blocking vmalloc spike in non-slow
  test_kvrealloc_zeroing()
--

commit aa403bcae795a87c00faf678f4b29aa8316e1363
Author: Sang-Heon Jeon <ekffu200098@gmail.com>

lib/tests/slub_kunit: add a test case for kvrealloc()

This commit adds a SLUB KUnit test case verifying that kvrealloc()
zeroes bytes beyond the original requested size when falling back to
kvmalloc() with __GFP_ZERO.

> diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
> index 40427f7edf4cc..acbb53e1255bc 100644
> --- a/lib/tests/slub_kunit.c
> +++ b/lib/tests/slub_kunit.c
> @@ -324,6 +324,32 @@ static void test_krealloc_redzone_zeroing(struct kun=
it *test)
>  	kmem_cache_destroy(s);
>  }
> =20
> +static void test_kvrealloc_zeroing(struct kunit *test)
> +{
> +	struct kmem_cache *s =3D test_kmem_cache_create("TestSlub_kvrealloc", 6=
4,
> +				SLAB_KMALLOC|SLAB_STORE_USER);
> +	void *pin;
> +	u8 *p;
> +	int i;
> +
> +	migrate_disable();
> +	pin =3D kmem_cache_alloc(s, GFP_KERNEL);
> +	p =3D alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL, 64));
> +	memset(p, 0xff, 64);
> +	kfree(p);
> +
> +	p =3D alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL | __GFP_ZERO, 48=
));
> +	migrate_enable();

[Severity: Medium]
Can bytes 48..63 end up zero before kvrealloc() is called, letting this
test pass trivially?

With init_on_free enabled, slab_free_hook() zeroes all 64 bytes during
kfree(p), wiping the 0xff pattern.  Under CONFIG_KASAN_GENERIC,
__kasan_slab_free() quarantines p so the next 48-byte allocation gets a
different object.

Creating the cache with SLAB_RED_ZONE (as in
test_krealloc_redzone_zeroing()) fills bytes 48..63 with SLUB_RED_ACTIVE
on allocation regardless of init_on_free or KASAN quarantine.

> +
> +	p =3D kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO);
> +	for (i =3D 48; i < 64; i++)
> +		KUNIT_EXPECT_EQ(test, p[i], 0);

[Severity: Medium]
Does this dereference a NULL pointer and leak the original object in s
when kvrealloc() fails?

CONFIG_SLUB_KUNIT_TEST does not depend on MMU; on !CONFIG_MMU kernels,
__vmalloc_node_range_noprof() delegates to kmalloc_noprof(), which warns
and returns NULL for KMALLOC_MAX_SIZE + 1.  On CONFIG_MMU, vmalloc also
returns NULL when KMALLOC_MAX_SIZE + 1 exceeds totalram_pages().

Because kvrealloc() leaves the old object allocated on failure,
overwriting p leaks it and crashes at p[48].  Consider skipping when
!IS_ENABLED(CONFIG_MMU), storing the result in a separate pointer, and
cleaning up p, pin, and s if the allocation returns NULL.

[ ... ]

> @@ -517,6 +543,7 @@ static struct kunit_case test_cases[] =3D {
>  	KUNIT_CASE(test_kfree_rcu_wq_destroy),
>  	KUNIT_CASE(test_leak_destroy),
>  	KUNIT_CASE(test_krealloc_redzone_zeroing),
> +	KUNIT_CASE(test_kvrealloc_zeroing),

[Severity: Low]
Should test_kvrealloc_zeroing() be marked KUNIT_CASE_SLOW or use
__GFP_NORETRY?

On 64 KiB page kernels such as CONFIG_ARM64_64K_PAGES (with default
ARCH_FORCE_MAX_ORDER=3D13), KMALLOC_MAX_SIZE is 512 MiB.  A blocking
GFP_KERNEL | __GFP_ZERO allocation of that size consumes over half of a
default 1 GiB KUnit VM, risking reclaim stalls or OOM kills.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-slub-calcu=
late-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com?part=3D4

