Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32E6B606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amZwrvTP
Received: by kanga.kvack.org (Postfix)
	id 2E64E6B05B1; Wed, 16 Dec 2026 03:43:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2968D6B05B4; Wed, 16 Dec 2026 03:43:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1854B6B05B5; Wed, 16 Dec 2026 03:43:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D0AE36B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:43:38 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2591312094E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:38 +0000 (UTC)
X-FDA: 85549207716.13.72F5086
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 797B940002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:36 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=amZwrvTP;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410616;
	b=5gzqCgdPux6WqsV00HT8xaMJ8O/dbGeg8kcJywMviW4DEg+ZxJH9WIlpGEkxYbFebblaeg
	6PmUPDdOabuYiQJVngKZmuHzfszrE4mi927Nt0a/uB9BlyGSfZVrvyAHhR3v/DJ++3a7Jw
	rqV09dRNYCWIeEMMNTzXcNAIbKKxBCc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410616;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=br86K9XoEFYL/Nn+1z94G7I401dE1pnvPoNu6qn/Ig4=;
	b=mzinejhuKHZIQ0apj2iVsd1Ltny/h4yx1CoXi3Zkv4ZsF4uOwacA6/h24u4TXQIxQiHa6G
	RK3IJi4UHx0Ytb1K2Y3Q5K/aokMgRpWHZ+2fTcEPECK/BRjXWkVhVuYpAcY5fHuUOERQ+d
	VKtbaVx+5SP4hUHxs71Kc9Xr6n6+vSs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=amZwrvTP;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15A2861B41;
	Wed, 16 Dec 2026 08:43:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438991F00936;
	Wed, 16 Dec 2026 08:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410615;
	bh=br86K9XoEFYL/Nn+1z94G7I401dE1pnvPoNu6qn/Ig4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=amZwrvTPpKkVTQ6MgvxokBUd2EVYQCROqFKxJepVI31VGVclv0iXOWQXdkHTqKHFt
	 K/TrDJR4q1HkCT6CnG8PyNNc9pXFQiM8YRYuejaBXAEdpU/fMyp5hpQoCrBkltJJOG
	 xIfVfcSLS1wykU387CMeX8USygCD3EfIfFrpfF06rWINT0Gg84iabMjFY0WPrlf0GN
	 ajAnSzwkcH1DVvg+cP/ttEE8TKi6Mi4zwFCmLL7SRX8MsjJ0y1vHCPPka2IzKxriv1
	 dqxRc9TrWip6YKHiSE7DJCDQgZExOMxBIhZUZGSLxPyJVMB1iRJuc/hCm6GwMPQvzW
	 /dUU6swiW5GDA==
Message-ID: <sashiko-outbox-272549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-5-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-5-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:43:34 +0000
X-Stat-Signature: 7gp9ptowoqtw4mh389aaa7b6oy14k1y8
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 797B940002
X-Rspamd-Server: rspam01
X-HE-Tag: 1797410616-204305
X-HE-Meta: U2FsdGVkX1+u+BJQeCK7RAVJ4mMHiTGeKy7/+x86Hs0GjO4GlWORLKFAashjdGGUoi8SwEOp+tI6y6pxTDtd+MHCtbeNnX5Ja96lPv0+ZvF5sq3v6rDWvG1/EFmcy+lmW+A77mJhucFQsZQ6yU/n4VChzGuINfw1pJBNn0a+omfCkuFjXToAfhFgg2pOuu0HV0J6/wVEh0hwfLA4q7d5Qrd7jPO+NANdsuafDw3tOD7ydJlPkQJDkIGjJrvTN2AziSLriAXsUNlbxPHvSAjch8pSwRQp7qEr2wfRxaLAAfJeD1XwwS2MYfP2pClQRrTyQpDEpj7G0DBTir7JFaq4rJMO7VU7vWVmZ41d2r1csQTTeLjL1TmhXizWR4/cBMI/aEdlmFlW8ev8bBAn7LGRyjpCzY/a2cM2ZXvey3JIbS6Lczlaxobr5yZyTDllTmSt0+Tbgn3WtHhA+bcdVteJ6jED61c3g5xioDgHKEMHSH7NQxBZypCxvZKdJZ71LkbZkDoxintaelqQpFHKxFskAuKHTh8Q8WjNKO2/0dLSHaLLbZeYA1+j8xX1qzl3Vxy6I4TyGI+M3B2RK1Bf7zfcBVrmQmZFB3aPtdEOMBsBLVugCIYGS9nYr7nWVME8T09zVLU5/2blK5gr+QChYeV0UJUuqoqTgfit312VbFRzpIP65bauGjjPcXiU5CALBZ43XjHb2E1TgEq9h5eECY9zx/76dgtL2nZMU622ildTmMRlkJVXkYZzTquKdL7eB3J9OAJzU9TmS0rk4RbVicxjsZa7DPVzlZpgU0Ezw1vdw9ESUyUrwqEjc2oo0cJAr1gfDr8z5WgAabh75Z6N6MsLoXbY9ZxOqFflclkoqCL3tgB2ZrjP/zLTqMgUyf89rTd1IX8r2XdFjIqFpas5t/NerUE7oEH1tmfvkjlb3ZW/V1USvnu1YoSNwVNsHAXTdcTYnVB6Nt14C8MiCRr97I7
 WViyeroR
 xZLZPjTJ0E5AM8qYPLQiJqHr14jOLesP7B/rM61FqKA7Pdkn4LUeqhY050aZkCbQ2d2dKyAbyQ2I2ppZmhs2xbRiydn6yFHeroDTi0mEQGus02oTYfMkrUho7qwnCmRi6Ja0275lGWx6+o0L9A4PkQ1u5O4ljkwOKxhp0TWPuSIoOkjwcPaSzL8wzh+66egKIfsgVepuTSM+s0pa/GAbXCc2zzQLD/bahCCalfcIpKWWmNA85sK6QWgUyByE55zV1pV8sNEQ9Ri4oEZclwaA6EHIrGZOLq3uAnbINzh+KYgWg1jNkd/ET4XmotcJE+q2dFghUeXvOBUYnqIqP3jrhcB7w988pQPVozlOcowyomBUD4Rm2OJUItH7U5yw9165R8deksTIGhiN5WFBKgQ0JZWmIE3qch2w7WIz6s6Yoj+pNiK/LKztubkfVs0hSwSLvE6ysxeXPzA7uLheVDZAYxLHnvA9+wxZOH5E66RDguqy/EueNko5SzmD6WPdzFn/sxHrsoPo971bjVqSFHr4elIC4Z+2kCoOjQdbHHq5EvqB7QTEATpOBbSI73/Izx9BAqzHKamGFzI/DVLXy/SibkLDD8MJZGubRDbh+NC74QgAbOZ76Svh8ECvQ76zh10j56TorKw2dKFUzZpn750qvD7CA2y5hDJHJ9W4MoMjMGuRQM9Th2Y+Hfeb78nKVpUVWJFeBNn/rmnrtMTyNlk3WN5nJPD8ave8OqA+mck/7Y/AFWYz8WzvwfgLbwpR107mCrIwb0f1oCV8I2Mudpv7FEkd8TSPF7g7+bVSTPWxeOnv859JLGmvvedmjIop4Viign+cp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: zswap: partial-batch xa_store() failure skips refcounting
  and accounting
- [Medium] mm: zswap: batched obj_cgroup_charge() defeats obj_stock on
  64KiB pages
- [Low] mm: zswap: split objcg and pool ref batching into separate
  patches
--

commit 98d5a2edab47c9a9c3aa9b95f5814a7284a24132
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched objcg charging/referencing and pool referencing

This commit adds obj_cgroup_charge_zswap_many() and moves zswap pool
referencing, objcg referencing/charging, and zswap page counter updates
in zswap_store_pages() out of the per-page loop to run once per batch.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index f077e59a339fb..cfc888ba912fb 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6348,14 +6348,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objc=
g)
>  }
> =20
>  /**
> - * obj_cgroup_charge_zswap - charge compression backend memory
> + * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
> + *                                from compressing a batch of pages.
>   * @objcg: the object cgroup
> - * @size: size of compressed object
> + * @size: total compressed length of a batch of compressed objects
> + * @nr_pages: # of pages that were compressed to store in zswap
> + * @nr_incomp_pages: # of incompressible pages to store in zswap
>   *
>   * This forces the charge after obj_cgroup_may_zswap() allowed
>   * compression and storage in zswap for this cgroup to go ahead.
>   */
> -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
> +				  u8 nr_pages, u8 nr_incomp_pages)
>  {
>  	struct mem_cgroup *memcg;

[Severity: Medium]
Does passing the full batched byte size to obj_cgroup_charge() defeat the
per-CPU obj_stock fast path on 64KiB base-page kernels?

When PAGE_SHIFT =3D=3D 16, struct obj_stock_pcp's nr_bytes[] is uint16_t (m=
ax
65535), so any 4-page batch averaging at least 16KiB per compressed page
has size >=3D 65536 and always misses in __consume_obj_stock().

Each miss then calls obj_cgroup_charge_pages() followed by
refill_obj_stock(), where stock_nr_bytes > U16_MAX overrides
allow_uncharge =3D=3D false and immediately triggers
obj_cgroup_uncharge_pages(objcg, 1), causing charge/uncharge thrashing on
consecutive batches.

Charging whole pages via obj_cgroup_charge_pages() and passing only
size & (PAGE_SIZE - 1) to obj_cgroup_charge() would preserve the obj_stock
fast path across all page sizes.

[ ... ]

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 8343d0505b47c..66c6a1ae42bda 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -1668,6 +1657,25 @@ static bool zswap_store_pages(struct zswap_store_c=
ontext *zc,
>  		zswap_lru_add(entry);
>  	}
> =20
> +	/*
> +	 * Each batch entry is successfully compressed and stored in the tree,
> +	 * and further failures will be cleaned up in zswap_store().
> +	 * Next, we do bulk accounting for the batch: grab refs to the pool and
> +	 * objcg, charge zswap memory, increment zswap_stored_pages and
> +	 * zswap_stored_incompressible_pages. The opposite actions will be
> +	 * performed by zswap_entry_free() when the entry is removed from the
> +	 * tree.
> +	 */
> +	zswap_pool_get_many(pool, zc->nr_pages);
> +	if (objcg) {
> +		obj_cgroup_get_many(objcg, zc->nr_pages);
> +		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
> +					     zc->nr_pages, nr_incomp);
> +	}
> +	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
> +	if (unlikely(nr_incomp))
> +		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);
> +
>  	return true;
> =20
>  store_pages_failed:

[Severity: High]
Can a mid-batch xa_store() failure underflow pool and objcg refcounts and
zswap accounting?

When xa_store() returns -ENOMEM at batch index i > 0, zswap_store_pages()
sets store_fail_idx =3D i and jumps to store_pages_failed, skipping this
post-loop block while leaving entries [0, i) published in the xarray and
LRU without pool refs, objcg refs, memcg charges, or counter increments.

zswap_store() then drops its own pool and objcg references and calls
zswap_invalidate() -> zswap_entry_free() on those i entries.  That can
drop pool->ref or objcg->refcnt to zero early (leading to premature
teardown and use-after-free) and permanently underflows the refcounts,
memcg zswap stats, and zswap_stored_pages counters.

Later commit "mm: zswap: Batched entry initialization and xarray stores" in
this series unwinds those entries locally, but this commit breaks
bisectability on its own.  Unwinding entries [0, store_fail_idx) in
store_pages_failed or accounting for them before returning false would keep
this patch self-contained.

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], should objcg charging/referencing
(obj_cgroup_get_many() and obj_cgroup_charge_zswap_many()) and pool
reference batching (zswap_pool_get_many()) be split into separate patches
with separate incremental benchmark numbers?  Bundling them together with
the atomic counter batching prevents independent review and separate
performance attribution for each change.

[1] https://lore.kernel.org/r/axcHGVsHU-iawF6f@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D4

