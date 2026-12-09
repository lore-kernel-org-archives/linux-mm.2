Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C5C5606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0UJCm9R
Received: by kanga.kvack.org (Postfix)
	id 4B2806B05B3; Wed,  9 Dec 2026 09:03:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 48A606B05B4; Wed,  9 Dec 2026 09:03:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A0696B05B5; Wed,  9 Dec 2026 09:03:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F3606B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:03:24 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9388080412
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:03:23 +0000 (UTC)
X-FDA: 85524611886.08.4F5B932
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id C2D6514000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:03:21 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h0UJCm9R;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796825002;
	b=hWU6R5WIYnQBsQ63hSy8YBKNKVsXPS1lxTlWSGmWGOtBijB87uhZ4pDVnux7d2wtV3PZ6i
	lHzCkoQBkDlC0Oa5Hx9mYVr6cnnTq9G1pwxIyyUzYF/ntx/U/m/O2DTB824aSne0mu3kTZ
	PGQ8qUnKO3CEt1v81H58BpwHw8LF/xk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796825001;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bS900zSyIXYyR7BJQ2VIoFEgWbyWjBGrbVYiDUZtyxg=;
	b=svWpMdQirAi8gkuxUwdzpjOoQAnkDm2XiJ0wg3+cwBoRADnzHWu6UzeorxfXpPRDYyxOo4
	eph27VubHGb52uOtDCfa6xLAISXt5grfA7HpYXCf4karIZiI744CZ+11+GGy1l5HAOQiIH
	cTaTBJeM+WdYE3dFRGyH1ph69661ImE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h0UJCm9R;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E315941289;
	Wed,  9 Dec 2026 14:03:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895601F00A04;
	Wed,  9 Dec 2026 14:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825000;
	bh=bS900zSyIXYyR7BJQ2VIoFEgWbyWjBGrbVYiDUZtyxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h0UJCm9RTiBtUk2jSb7KqrQjuW0LdQziB4yKCyvquhCe4iFtFoIB3B1OlLetvrdO8
	 3JhpSkR4SdVLo4d0zC2ksTdm+BwdJkIZEUsaHOf1QwfbSz1k+u8ncGIiUMAI1tEoMk
	 qp69IaZ8hN/Pj9EybjHmWsNRZmHW94c0xRdW1Dqzi5LsvqlElTUfteTn+aSEr3H0Z4
	 ZDa/ZrWgJ756unPTZm0W166NFeGCLpK8Cq/tbFAQo9fUBetCHGJFQYzoECeSAypj9T
	 SGEEWMvFrZaquv0fPLzLMr/2E6RcZaarMm/OmJgLTS36Ml3Vv+adLjmTa8qZozOLxR
	 bb0DNHh29pkgA==
Message-ID: <sashiko-outbox-258873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junseo Lim" <zirajs7@gmail.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
In-Reply-To: <20261208140254.6380-1-zirajs7@gmail.com>
References: <20261208140254.6380-1-zirajs7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:03:20 +0000
X-Stat-Signature: su5skdtifhepmzmoaq668qbkzprgadgh
X-Rspam-User:
X-Rspamd-Queue-Id: C2D6514000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796825001-616048
X-HE-Meta: U2FsdGVkX1+/u5a0E7Dm1TgEUdxIPf/qEi1MT5tAJr+6RLBOpATgoFM3KupPt1bGWdx6S33ZTbjDF7VTtW8UXJfnDizJ8CXAcZkzkU2EQeiXcPPJq9xUwWw3fcnMduoo+Yus05IjUNksJ3P+O/2yuFndp6ROGPuyGDDjm63GrXTeoBud0LN31fyeuUPSiiqpFtut+X+W9hhNWHfx+rhpK6P+4N6oYsAwmulZkGOm90oz11mLsmx9IUQJ2Cby24WGyxI0TOQukLI1MIlRr8Rze+v3uITTtu0NB7XDfW62jWkLWYaCWcW4FE2E/1cDkoqGUUhN/eDvUZKAphJ0A+Hupxyf3NEBy/BxVE+FHt/+jk22uh2suPXSoVsRWDfm0EpwsmFCRsfdHlLvb2ImJhXPydL2KHnzs6QyH73cjyjt1mB+PpWgj/RXcPoixcyNSJrRIymNQeJ4TBRK5T8Yz+vHbQDc4VoPxD2zcpmLgKlcIeD5AUuBhNsIHH6gs6OzDrFFQhSKJxMIdKgDQ3bR+zx0T0yynRmbxXpJMqM+6FjPRnEIr+ejfXGkKIREcasM0IDuczpNdsr/4PzvLzc0JEi/QwNVExTfwvGMsCz5neMzIUHlj4ywQWhLIB1g0e5ySKifwmATR0nh68qAxxuZ6JQwVTz861kGUE1MI8dwSXgB6yIA2LIkq8HyE5xo573npDvZCAx9e33GOB7MmzkzBZj1I3H9CVM684b+PxPRHgUKuKyA7pvgm7Sk7bbSvVG/P6e+/D2NAnqYHRY27kZR8b+xTYl1CPTEDYA39chrMGvFMMVABbQgLLu0iZnLPUEuJqWj0rYco59jwO53unHq7kg2Ma/PRe6keAdmdmFVhN8UU7fRsOWnsyNgCNSVgo3q9tM0yeYW1OsL7Ys0mLzCPd4cJCjf8cV+SD5YM+XbnE2i5gzYvLbj2I/Jdi1vjzhBHw394iO3O0NZ9VAF2VNndU8
 SME9CXXr
 eHX+SUfGyFYlMR8eACh1MzP7twrqxh0TcbaaIuOekQ+zntftSzm1hABhH+TPuWaXhb/AlbLs+pP/ox4nJoQYJw1ryF/FZnpNb+un3N+SD2sIqcpgwS5D5Kr35nR8npDcCKhVFSUWiCQFoD0PwQXsAx6ZiPrpAugyqa05dyw/5D9Ezh7MCuuppFmcEYnKEU8YHUspYeockP9T9DdKd1UHura4qNrqbCgsbWTPNJiagkW7eCTHeunHXAwtBt0Rg8ZhfsFrOZR+QL77L9FNqG1qfZHhw+uvFvLFUNX08pbbx8WO0/ktE6dRnYIlF3sBbv1fssz8xDnQvqwI+/+rcvLtxWUDH0RdmDmscA41nACqQL+yn+qh4sIMqGiV3xJOUmSWZ7Cg2YnovZNDGmWBP60SDneXbwjVHgM6n0wIwBFlC/7xczAOOlOg/cZxULsCPGvHO2JCj+J+OX1tEQie7Viq0ILC21db1O2p3OPZSqrHKfBAJj/vkMDvYwpkXNbng9GMj5ak3VRMxD2Kp+qWPpm51V9SMHxNxGPCXFsvMV0LJd5BqqaudIzYMMgtUUaDHNjtI9n+33Nk/vUPMKtIRaYmkraHbPP8lONb+dMI/M/SGmCpvOFFs9Uk922o8OdkUlDFKmAgsNv8Ekpe40EMGsbWIwuxm/nDX76XcuIN9U4kzbnMcUdC0cN490uWTLNprCjGHmjvnkVzfgRyUEd8vDsZfw6Tao1YT2LGTNyzDhy/rpu2X50WvmdpL1B9ASRi+6eH3fsbieSdEnLflCDo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/slub: incomplete nr_empty check in rcu_free_sheaf()
  bounces barn->lock
- [Medium] mm/slub: flush and free excess sheaves while holding
  cpu_sheaves->lock
- [Medium] mm/slub: barn_put_full_sheaf() lacks MAX_FULL_SHEAVES limit
--

commit 59ae1aa418a20b92f7ca637d18544794465545a9
Author: Junseo Lim <zirajs7@gmail.com>

mm/slub: cap the number of sheaves in each barn

This commit limits the total number of sheaves in each node_barn to
MAX_BARN_SHEAVES (20) across full, empty, and partial sheaves.  When a
barn is at the limit, barn_put_empty_sheaf() frees the excess empty
sheaf, and barn_put_full_sheaf() evicts an empty sheaf if available or
flushes and frees the full sheaf.

> diff --git a/mm/slub.c b/mm/slub.c
> index 185f9ce61a5e0..d39054f6c79f1 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c

[ ... ]

> @@ -3210,22 +3211,53 @@ static void barn_put_empty_sheaf(struct node_barn=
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
> +	struct slab_sheaf *evicted =3D NULL;
>  	unsigned long flags;
> +	bool stored =3D false;
> =20
>  	spin_lock_irqsave(&barn->lock, flags);
> =20
> +	if (barn->nr_empty + barn->nr_full +
> +	    !!barn->sheaf_partial >=3D MAX_BARN_SHEAVES) {
> +		if (!barn->nr_empty)
> +			goto out_unlock;
> +
> +		evicted =3D list_first_entry(&barn->sheaves_empty,
> +					   struct slab_sheaf, barn_list);
> +		list_del(&evicted->barn_list);
> +		barn->nr_empty--;
> +	}

[Severity: Medium]
Can barn_put_full_sheaf() starve the barn of empty sheaves by letting
barn->nr_full grow past MAX_FULL_SHEAVES up to MAX_BARN_SHEAVES?

Callers such as __pcs_replace_empty_main() invoke barn_put_full_sheaf()
without checking MAX_FULL_SHEAVES, so concurrent refill recovery can push
barn->nr_full to 20 and evict barn->sheaves_empty down to zero.

Once nr_full reaches MAX_BARN_SHEAVES, barn_put_empty_sheaf() discards
every returned empty sheaf, while __kfree_rcu_sheaf() and
__pcs_replace_full_main() miss barn_get_empty_sheaf() and fall back to
alloc_empty_sheaf().  That reproduces the same sheaf_alloc/sheaf_free
churn seen with cap=3D10 until allocations drain the full sheaves.

Checking barn->nr_full >=3D MAX_FULL_SHEAVES under barn->lock before
evicting from barn->sheaves_empty would preserve empty-sheaf headroom
while keeping the total capped at MAX_BARN_SHEAVES.

>  	list_add(&sheaf->barn_list, &barn->sheaves_full);
>  	barn->nr_full++;
> +	stored =3D true;
> =20
> +out_unlock:
>  	spin_unlock_irqrestore(&barn->lock, flags);
> +
> +	if (evicted)
> +		free_empty_sheaf(evicted->cache, evicted);
> +
> +	if (!stored) {
> +		sheaf_flush_unused(sheaf->cache, sheaf);
> +		free_empty_sheaf(sheaf->cache, sheaf);
> +	}
> +
> +	return stored;
>  }

[Severity: Medium]
Is it safe to call sheaf_flush_unused() and free_empty_sheaf() here while
callers still hold s->cpu_sheaves->lock?

__pcs_replace_empty_main() and __pcs_install_empty_sheaf() call both
barn_put_empty_sheaf() and barn_put_full_sheaf() under
s->cpu_sheaves->lock.  Existing flush paths such as
__sheaf_flush_main_batch() and __pcs_replace_full_main() explicitly drop
s->cpu_sheaves->lock before running __kmem_cache_free_bulk().

Running sheaf_flush_unused() and free_empty_sheaf() under that lock
extends preemption-off latency across bulk slab freeing and nested
kfree(), causes same-CPU IRQ or softirq callers to fail local_trylock(),
and allows nested kfree() recursion across kmalloc sheaf caches while
stacking cpu_sheaves->lock acquisitions.

Since each helper discards at most one sheaf, returning the discarded
sheaf to the caller so it can be flushed and freed after
local_unlock(&s->cpu_sheaves->lock) would preserve that invariant.

[ ... ]

> @@ -6193,14 +6231,16 @@ static void rcu_free_sheaf(struct rcu_head *head)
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
Does the empty-sheaf path just below this hunk now bounce barn->lock on
every rcu_free_sheaf() callback when the barn is full?

mm/slub.c:rcu_free_sheaf() {
	...
empty:
	if (barn && data_race(barn->nr_empty) < MAX_EMPTY_SHEAVES) {
		barn_put_empty_sheaf(barn, sheaf);
		return;
	}
	...
}

When barn->sheaf_partial is populated by refill_sheaf_from_barn(), the
barn can sit at nr_full =3D=3D 10, nr_empty =3D=3D 9, and sheaf_partial !=
=3D NULL
(total MAX_BARN_SHEAVES with nr_empty < MAX_EMPTY_SHEAVES).  Every
rcu_free_sheaf() callback then passes the nr_empty check, takes
barn->lock inside barn_put_empty_sheaf(), fails the MAX_BARN_SHEAVES
check, unlocks, and frees the sheaf.

Because nr_empty never increases, every subsequent callback repeats this
failed lock acquisition.  Checking the total barn count locklessly before
taking barn->lock would restore the fast-path bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208140254.6380=
-1-zirajs7@gmail.com?part=3D1

