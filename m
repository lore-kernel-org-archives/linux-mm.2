Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 905B9606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 11:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqem3v8m
Received: by kanga.kvack.org (Postfix)
	id 711456B05B0; Tue, 22 Dec 2026 06:29:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C1AA6B05B1; Tue, 22 Dec 2026 06:29:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B6736B05B4; Tue, 22 Dec 2026 06:29:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 330C26B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:29:13 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B0B31A0287
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:29:12 +0000 (UTC)
X-FDA: 85571397744.14.CBB1A0C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 01FBE14000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:29:10 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fqem3v8m;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797938951;
	b=AgMANZEpI84PcfWkpdt6kKQI+VuE5aBxzpJPkC64Bt8vbHNNFltyyVY78dlBr7Sn0QUd3/
	Roh0EM4NmoKuRQGHgoeBaB9hUe7VNBWsHmgulNexvbJwdQoBNTFK6fqqG7iSAZdvI3IEsa
	XPxGkKVA+jtLAERSEJgUV0MWuPqxFIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797938951;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OPJjNsmR681iEltx8H9mzH3yZjXlL8VzM2EgDccuyqE=;
	b=3dwUHUjmlPmsAfLmHC3Z1IK5Vc5sML9/Rzis734EGxl9QviS23g/kZWw9CACNIvCNf/VSh
	uh2vURSxScyFewY2NPgx7+RnYxCPfPdduRyxbKpgCPeRWydg83pz0+ptNquxcnWrmaAIus
	YvMXohp+9cmGMJnT090Nbg8SYRsrfiA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fqem3v8m;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC063612C1;
	Tue, 22 Dec 2026 11:29:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26F081F000D9;
	Tue, 22 Dec 2026 11:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938949;
	bh=OPJjNsmR681iEltx8H9mzH3yZjXlL8VzM2EgDccuyqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fqem3v8mfUhWOSdGyUbJROinV3+kJ0hobIdNy4oQixgchVeY7ep2WnUE5QMPMMLLb
	 xFuJlAe2ZrLuf95gUcn5OzazW55pVZBjBmEZrU7ZDk3KI+tvqNzEVL1AfRo5Cpz1/7
	 MZ4Qm7XzenTIYmJFzM0vs3Pc3g1yS2g3aHhc9Tqm29rN8OR7Q6AYgp6jwtO5D8t8Vc
	 jFscCXy2K5YLtPXEvlRLb4UIq6berUR+7vImzBYhAKZGQpiIqyOWEHDXopW6Lr1eUN
	 f3a+aAFYZ8LLkxILdf80terFuJi4/605LI3T2y4sGPq+W2XUcg84GYC7tYg2SfUKLs
	 ucXPtHuYhXviQ==
Message-ID: <sashiko-outbox-284196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/slub: cap the number of sheaves in each barn
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junseo Lim" <zirajs7@gmail.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
In-Reply-To: <20261221112846.17064-1-zirajs7@gmail.com>
References: <20261221112846.17064-1-zirajs7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 11:29:08 +0000
X-Stat-Signature: ahhc9958p3s4rm9rge63q3qryamripfp
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 01FBE14000F
X-HE-Tag: 1797938950-493092
X-HE-Meta: U2FsdGVkX189aKgXRLit+VqdOba/eJ++DbSMNGf2R7XlkfcDHUhztNxM2oxKOqsj5hbYPcLdadkxIOHWy1bwGoox4l+6I7VqOAowRppwzk6X7Kbxkb+phVXXZoXJn7Y38LRsVztwYl7oQH58d65nMuWY1UhBT5BrPXsp/vIDqQ5rAw2YCW57AYriuhh3RXkwJEqy73mLrZyjluiXntSMmX7ECUPnoacwYksX8MUptuic0qBgCvTxaZ5IheodAnFt7nL3WjHab0oiQ+A4bc0R8g41sNCy4T0Lf7fcIh896JK7KPfK4AUPvE7742FfiOX9tqswWLKpVUAJ8A/U40BUm0+8wNUB4u1RmGimV/eoFNHEJwDDlTDDHMOA+1z2giCYFHmsOMaiR4MYhlQhl9TNEudjo1Ya3sWGOEWtKHvuZ5R6zid9Lp5yo6Z3otuh2XgRPVoLBbbx1qirDdKuerkbvDN3Nkcw8MGDqLejU1uORnHP6x6Q62ROc6ozT6suJMYRZ3QZLF4KnLMqoZl6Aignj3Y3hBLkn3ESHLNwtSjAClpjOEEBgTCEH2hVtlkanqzz50J1d2fAHxvuajz96838MdgN/ftquCLSSCC211akiFtuf3oSxCrYhT5zaqwo8FVT7cmMmN70duLSHb3lr5qNRetj0sMwJYQGhMMK+Q9l5lc/PDUOQby0UhbXZYeIxLA4+BLmhXJDXDJhUwQIbdv2f91hdKQIpTiYcJ5VQRyIl29M93H0YI2zfwNqiqazatYcKx1aiAVPkqtGDT4/Ja02nXDpa6/WO55mPsO2sgyPDHsTE9pkNZD1L+3RocOCJGlgIQ+W8I2AWqtJ85fLmwXdxXfoSVI2nXsuRXs8RrkASzs4LOLWmrH+yL2kHNnldnyWstD6r1AFRZhYc4MWI+WQKMndFxhdxr36hEMj6Ym2cDtootsto4X0XbBl1CRruXcHx4cw5QBmltqT88tn55B
 MqIJxMC0
 5F3X26Yz8HhFcq7Snh6S+pWNruHmtyxQd4H8AGZzp14KgV53ac2qKJ7iEM5Edyq9/1Dj1+5czmqOQQHsu9Q+ZRW42GUDunUN9JxJ0OImfiBPElvnGrMgg1u6Ucifwlz+V078opntehWOaZa7SOiQXCb0g6uikno+R8Z6YGYCRJnkokqKf5wj/9YYyp9lyBuMd0gMOeQE3eEqDfYjUpDcuu2Y5LqC08A3yBlzK3wP1n5AC1o/EjB3HWIIlAIRcMTVHOm3w6Kqfa7ew71oT7UWklDAnBAIHXQxm+nbJh1GmeVAg0UiheOylVluCSdl8++uWa8ukEQCubz261yb3Q2u7EQ2hA2Y2NMdlhDTVDriEBCATUFWfMZvgf+/0FJ15eGzbUFAotod4aG6KZ+C35+b/qL4KtBuJkYWCNwqArpjX3yWIb0RztxnATiK1+zp1VUH+8y1pEnCH9/Apx/aPx4ykgfYAxfpldDQqsQkdOHfRutt8yXXiLn4SNeTMmn0XcL4S3VyepEKFMk8GhbpwpV2kj4vgjXFY79k9wRm81DASYn2TrjNKKvsT3ZAKbMg1DxeewvYg7BioZv4gt9AHUU0eWUcTbag3El6xOAyRkm9SLjVX8srtXkremyzHmNT7e6xcpvG1ExVP2TQ73ZKwAeVRP1NZQZpjk0QMmO0yyxWn06fBZ35HAQ3onrVT0n22Umv2O6kK+YnOcJadbK7JRDaS6etP84bjOXv4yEvWvPQj+JyC3a3KwiR6MS5xg8kLBv390B4OxX8S7wbcKNY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm/slub: dangling pcs->main and pcs->spare in
  __pcs_replace_empty_main()
- [Medium] mm/slub: combined MAX_BARN_SHEAVES cap starves sheaves and
  thrashes refills
- [Medium] mm/slub: rcu_free_sheaf() pre-checks ignore barn cap and
  bounce barn->lock
- [Medium] mm/slub: flushing and freeing excess sheaves under
  cpu_sheaves->lock
--

commit 4848c6ec40a363f29faa6405e5e8350d8ee7bca5
Author: Junseo Lim <zirajs7@gmail.com>

mm/slub: cap the number of sheaves in each barn

This commit caps the total number of full, empty, and partial sheaves in
each node barn at MAX_BARN_SHEAVES (20).  When a barn is at the cap,
barn_put_empty_sheaf() and barn_put_full_sheaf() free the returned sheaf
instead, flushing full sheaves first.

> diff --git a/mm/slub.c b/mm/slub.c
> index 185f9ce61a5e0..cac34b62ed689 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c

[ ... ]

> @@ -3210,22 +3211,38 @@ static void barn_put_empty_sheaf(struct node_barn=
 *barn, struct slab_sheaf *shea
> =20
>  	spin_lock_irqsave(&barn->lock, flags);
> =20
> -	list_add(&sheaf->barn_list, &barn->sheaves_empty);
> -	barn->nr_empty++;
> +	if (barn->nr_empty + barn->nr_full +
> +	    !!barn->sheaf_partial < MAX_BARN_SHEAVES) {
> +		list_add(&sheaf->barn_list, &barn->sheaves_empty);
> +		barn->nr_empty++;
> +		spin_unlock_irqrestore(&barn->lock, flags);
> +		return;
> +	}
> =20
>  	spin_unlock_irqrestore(&barn->lock, flags);
> +	free_empty_sheaf(sheaf->cache, sheaf);
>  }
> =20
> -static void barn_put_full_sheaf(struct node_barn *barn, struct slab_shea=
f *sheaf)
> +static bool barn_put_full_sheaf(struct node_barn *barn, struct slab_shea=
f *sheaf)
>  {
>  	unsigned long flags;
> =20
>  	spin_lock_irqsave(&barn->lock, flags);
> =20
> -	list_add(&sheaf->barn_list, &barn->sheaves_full);
> -	barn->nr_full++;
> +	if (barn->nr_empty + barn->nr_full +
> +	    !!barn->sheaf_partial < MAX_BARN_SHEAVES) {
> +		list_add(&sheaf->barn_list, &barn->sheaves_full);
> +		barn->nr_full++;
> +		spin_unlock_irqrestore(&barn->lock, flags);
> +		return true;
> +	}
> =20
>  	spin_unlock_irqrestore(&barn->lock, flags);
> +
> +	sheaf_flush_unused(sheaf->cache, sheaf);
> +	free_empty_sheaf(sheaf->cache, sheaf);
> +
> +	return false;
>  }

[Severity: Medium]
Can enforcing only the combined MAX_BARN_SHEAVES cap starve either full or
empty sheaves in the barn?

After rcu_free_sheaf() leaves a barn at 10 full and 10 empty sheaves,
normal barn_replace_empty_sheaf() calls convert full sheaves into empty
ones 1-for-1 until nr_full is 0 and nr_empty is 20.  At that point every
barn_put_full_sheaf() fails the combined check and flushes the sheaf,
forcing allocations onto BARN_GET_FAIL slow-path refills.

In that same state, kmem_cache_return_sheaf() sees nr_full <
MAX_FULL_SHEAVES, refills the sheaf from slabs via refill_sheaf(), and
then barn_put_full_sheaf() immediately flushes and frees those objects on
every slow-path return.

The reverse also happens: without a MAX_FULL_SHEAVES bound in
barn_put_full_sheaf(), nr_full can grow to 20 while nr_empty is 0, causing
barn_put_empty_sheaf() to free every returned empty sheaf and pin nr_empty
at 0.

[ ... ]

> @@ -4830,9 +4847,8 @@ __pcs_replace_empty_main(struct kmem_cache *s, stru=
ct slub_percpu_sheaves *pcs,
> =20
>  	/*
>  	 * If we put any empty or full sheaf to the barn below, it's due to
> -	 * racing or being migrated to a different cpu. Breaching the barn's
> -	 * sheaf limits should be thus rare enough so just ignore them to
> -	 * simplify the recovery.
> +	 * racing or being migrated to a different cpu. The put helpers
> +	 * discard excess sheaves to keep the barn within its total limit.
>  	 */
> =20
>  	if (pcs->main->size =3D=3D 0) {

[Severity: Medium]
Can barn_put_empty_sheaf() now leave pcs->main or pcs->spare dangling in
__pcs_replace_empty_main()?

Unlike __pcs_install_empty_sheaf(), which swaps pcs->main before calling
barn_put_full_sheaf(), __pcs_replace_empty_main() passes pcs->main and
pcs->spare to barn_put_empty_sheaf() before reassigning them:

mm/slub.c:__pcs_replace_empty_main() {
	...
	if (pcs->main->size =3D=3D 0) {
		if (!pcs->spare)
			pcs->spare =3D pcs->main;
		else
			barn_put_empty_sheaf(barn, pcs->main);
		pcs->main =3D full;
		return pcs;
	}
	...
	if (pcs->spare->size =3D=3D 0) {
		barn_put_empty_sheaf(barn, pcs->spare);
		pcs->spare =3D full;
		return pcs;
	}
}

When the barn is at MAX_BARN_SHEAVES, barn_put_empty_sheaf() synchronously
calls kfree() on the sheaf while pcs->main still points to it.  A remote
CPU in has_pcs_used() can race and dereference the freed sheaf:

CPU0                              CPU1
                                  has_pcs_used()
                                    pcs->spare =3D=3D NULL
                                    pcs->rcu_free =3D=3D NULL
__pcs_replace_empty_main()
  ...
  barn_put_empty_sheaf(..., pcs->main)
    kfree(pcs->main)
                                    pcs->main->size  <-- use-after-free
  pcs->main =3D full

Saving the old pointer locally and updating pcs->main and pcs->spare to
full before calling barn_put_empty_sheaf() would close this window.

[ ... ]

> @@ -5997,9 +6017,11 @@ static void __pcs_install_empty_sheaf(struct kmem_=
cache *s,
>  	 * We probably failed barn_replace_full_sheaf() due to no empty sheaf
>  	 * available there, but we allocated one, so finish the job.
>  	 */
> -	barn_put_full_sheaf(barn, pcs->main);
> -	stat(s, BARN_PUT);
> -	pcs->main =3D empty;
> +	swap(pcs->main, empty);
> +	if (barn_put_full_sheaf(barn, empty))
> +		stat(s, BARN_PUT);
> +	else
> +		stat(s, BARN_PUT_FAIL);
>  }

[Severity: Medium]
Should excess sheaves be flushed and freed outside s->cpu_sheaves->lock?

With this change, barn_put_full_sheaf() and barn_put_empty_sheaf() call
sheaf_flush_unused() and free_empty_sheaf() synchronously at the cap while
s->cpu_sheaves->lock is held in __pcs_install_empty_sheaf() and
__pcs_replace_empty_main().

SLUB otherwise keeps __kmem_cache_free_bulk() outside cpu_sheaves->lock, as
in __sheaf_flush_main_batch().  Running bulk slab freeing and kfree() under
the lock extends preemption-disabled windows, pushes same-CPU IRQ callers
to slow paths, and lets kfree() recurse across kmalloc sheaf buckets.

Returning the rejected sheaf from the put helpers so callers flush and free
it after local_unlock(&s->cpu_sheaves->lock) would preserve that invariant.

[ ... ]

> @@ -6193,14 +6215,16 @@ static void rcu_free_sheaf(struct rcu_head *head)
>  		goto empty;
> =20
>  	/*
> -	 * Checking nr_full/nr_empty outside lock avoids contention in case the
> -	 * barn is at the respective limit. Due to the race we might go over the
> -	 * limit but that should be rare and harmless.
> +	 * Checking nr_full outside the lock avoids contention when the full
> +	 * list is at its limit. The put helper enforces the total limit
> +	 * under the lock.
>  	 */
> =20
>  	if (data_race(barn->nr_full) < MAX_FULL_SHEAVES) {
> -		stat(s, BARN_PUT);
> -		barn_put_full_sheaf(barn, sheaf);
> +		if (barn_put_full_sheaf(barn, sheaf))
> +			stat(s, BARN_PUT);
> +		else
> +			stat(s, BARN_PUT_FAIL);
>  		return;
>  	}

[Severity: Medium]
Do the unlocked pre-checks in rcu_free_sheaf() still avoid barn->lock
contention once the barn is at MAX_BARN_SHEAVES?

This check only tests nr_full < MAX_FULL_SHEAVES (and the empty: path only
tests nr_empty < MAX_EMPTY_SHEAVES), ignoring the combined cap.  When the
barn holds 20 sheaves with nr_full < 10 (after barn_replace_empty_sheaf()
drains full sheaves) or nr_empty < 10 (for instance 10 full, 9 empty, and
barn->sheaf_partial set), the pre-check still passes.

Every subsequent rcu_free_sheaf() callback then takes barn->lock only to
reject the sheaf without changing nr_full or nr_empty, bouncing the lock
across CPUs until another path drains the barn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221112846.1706=
4-1-zirajs7@gmail.com?part=3D1

