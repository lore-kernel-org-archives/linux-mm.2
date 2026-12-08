Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 442C7606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLPH+44H
Received: by kanga.kvack.org (Postfix)
	id 6948E6B05B2; Tue,  8 Dec 2026 00:44:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 645756B05B4; Tue,  8 Dec 2026 00:44:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55B526B05B5; Tue,  8 Dec 2026 00:44:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 34BE86B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:44:27 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 013DE1A0AAD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:44:25 +0000 (UTC)
X-FDA: 85519725732.04.BDE0780
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 61A4B140002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:44:24 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HLPH+44H;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796708664;
	b=m0OB8yKhSMCexEuBbLPI22LDXDm0XxSEqDc2DS2RCZ7RxS8y8ETybe09CQl7XCs1XQrmt5
	P6AgKY6yEX3meABcJ1MjVP5w1LQOvz8xL5m/76idh0+LsJ3xOT34Hde2Inw3PmBY7aPHhO
	cHNikQdZbDwftvkIsFL0baK5zyEQWDM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796708664;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w/kbQuwSwYzW62E9YZPhHvCXq4/bgGKcqmRvHa/UjZQ=;
	b=jdFYl1DptrTtbJuY1NcG/lBROeIe8t+1WT1D6eXyv96e0L3ugKKdP+zwsXTODRNpT0ya2d
	KNZwlICQXK45Z6TNppK6Tbl8lr5PYEKiCeLXlccm1JtoAAgIYvQYVqf8LWG7ewHXSEFXH1
	mScJ4TbqGu7nVG/OWN/ipjnZVI7D+Jw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HLPH+44H;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 948CF61382;
	Tue,  8 Dec 2026 05:44:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6881F00936;
	Tue,  8 Dec 2026 05:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708663;
	bh=w/kbQuwSwYzW62E9YZPhHvCXq4/bgGKcqmRvHa/UjZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HLPH+44H8Uxe/NTs2Rjfkr8vZuXjq/RMKvv5c/LPtm8MUC1qYNHFEYB+zlxMvx/sz
	 cZuczVpsNcedE3MrI7SnN0Re+3KNOXZtWVpxr7RNOM1WAZT265N88ME9n28uCj2sGF
	 S9oLb6AHaO3OLfxkDdQICnHXK/5/7erDENMe4yt3YnNOh2mhk4FQ5ujTH+/9lJeNb3
	 butHiPYOS59MuuL+E0kPfkdkJMqjfGPpjFS6OSf6pvOepcWto2nb4WjMV2jTSuBTmr
	 7iPL2ibr3UA4eSiRhNI2XXchkh6KdQCFmPBtYY967xdxhSF8e7kzAQh395lI6660NJ
	 Bc7CS+to8qE+g==
Message-ID: <sashiko-outbox-255822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v0 2/4] mm: migrate: Add
 promote_misplaced_memcg_folios()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bharata B Rao" <bharata@amd.com>, linux-mm@kvack.org
Cc: jic23@kernel.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, ying.huang@linux.alibaba.com, dave@stgolabs.net, yiannis@zptcorp.com, kinseyho@google.com, joshua.hahnjy@gmail.com, yuanchu@google.com, linyongting@bytedance.com
In-Reply-To: <20261207054318.416224-3-bharata@amd.com>
References: <20261207054318.416224-1-bharata@amd.com>
 <20261207054318.416224-3-bharata@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:44:22 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 61A4B140002
X-Stat-Signature: uwu9t6a5tnzhin194ogm58wnm5p4zrqh
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796708664-16185
X-HE-Meta: U2FsdGVkX1/4SAQH19FgKWinpKXlBzeOOxhr5DchqjlNd69SLOztNowoEU7DM9x8iUqcBCB/sSPsQDFGCILDw7R7V5olw5YHasntMJgdHWU1AsKlSKprQ4aHWE69+L0MdTEQGbLh/yaRIgaaCd2C8V1m64kGi8MLJ82JTr+UhztCpYx58TkXyCfGHg/QDSMkg08H2lRHW8Yzz7Tt8d1YL51oA5hS1YvxSdkv7DDN7j51fO2slb/elJoS92BN2SfjXRkFNN0gRwBaI1NLKlRZVw00vwFxqdlIAdsdqzbdyGeTjJS2h1Dc1HdC5swMtrG+7D7HNCgRGNiafpEP4GN0xplh8VJatm+OOvTNdPO5OA1KBVW1BaoC0SCUsS0PZsQzw2isi1QPEGynxUkFcjs98INAGh6zBnXkI/hCy1LQVz7QzOz04+AWksIx5K0xBlncRd+2YDrMIw8BQP2v+B4CMNEmcwfvVa0uwJXRrdIigFWYabRcPa9c/dYwSPTnDD6pR24A+s+OaFmV+RKd/ur0pkmDasfjeQUiDQBSSMY81XBFrlXJtjQ4Ro/FE6sAg1YsktHwwuHG+rcsJz3CDbb6zEG6gIFhZMdtte07Bry1hgLY4aKdPJdY44C9Smraifa3JXo67YwlRm6vlGebsub3t0V3RxwhuXF3VI5gYo5MvMM46mvftAtIPPNf0oGa0yB5fkrB8WY9Ir1vWRf/021X8+vauOqNxxCX1MGoddeTRrhxMu8FGYBV/P5zNQEWutlK4Y/QcRzMPOtKtKYmCPqRyecFpISpfb4/6j19dgE77Z7/n1W3Qh5oPuHat9ngi3FRdLMNEC05Fw+XotJxYZtErP8hpKEwY4C2YnWy8uUIxl/AqdT2a5G0yLjuDhqf3JdfaJaiZSvkE551VHwolLhmBBPaD9Irw5trwwjk2NW1Fsl0TA1iWzJcD/KrjMnzs+VN3Nf1eW6YrR0kFVEhT3g
 B6+xra6R
 xhfUOfAxoKoMEpaODEkwhiK5syLkQ5qLTJZhMPd0h0bgZkW82cIjoM7+u32OLigaA1pbsfGtURdgCWE4ENelC4CS+Ej8Wr5Pbyf1h1LbtNxf0f7Ije4MU6TAA4s9fkOo9FbPFwTlWQRAfTR8Xuj5pczx6BpLG2jNTOHcFcVmLx8JeV1V467UHQzRY69zsY3vp0z4qWqDTdkD1A1ovGlY7XB/ma0DwBpX5bGhvMkmG7CBjg/4LrdMJ5rUTGdUeusw4ctEuMrorz9oAsGBYFVCNDw5i3x/GotTgWIOoJNr0GC2x2T3ujZUnFlGIzHhQQ0GwLRYfF9YbzmiSw0fBvEc/LMJTQej+0oIfK7ku4mG5tOD+1qx3nV03DkfxXHuRkgiZ2tNfkWhJnB/vOqhAkOyslzDxQe50iWoqJmkd5J5l5zpdnTXzj7wceSI1+1uOFZ6bUccSD2OMCga4EyVcZ7cWhs+oSsxEUQY4qImlUAXjZC9CT8bnamccgfl/AtG6mHOLEXWB/Ve/GBxLrctkiBEgSSI0U9x14dMh2XSlb/3PnPOoSYh9WHlIZEvFLo4BFLmeDJyRmtCCJVwrCKWP7cyl47OrRzAse20kwuwm2sT99uyoB3XBGra2qYPXiJCyA2xBmhNTDvT9VA4jU+nv9lmC9ICilK37ynxUX6hgnTLCwpLaQnfxlfyEL0Dxa7mKL/oX0X0bZR5Dkoz/dueHHPwJB0SoEXHDC5HXU2UTOqAYFKHKz92tVcfMJT8XAx7AcVfjRo4RlHVgvM4tlO/ntBQUJT6eyGPsBix2b2Pnc8fRnMS/Hz4L2fZv6Z9FV9b2uF2H53HCNbxmgmvyyxHZeTpNOJXffRzQSmUEy2RqFviqHwv+nC5L2O07Gw5dF42vJRbZHUQvdprK26eqtSDxEL78pHr9yL5bx1YcSbopq0RmCJ41z5V822cy7nLW8NTnNmFeOzpz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: large-folio ENOMEM aborts batch in
  promote_misplaced_memcg_folios()
- [Medium] mm: racy VM_WARN_ON_ONCE memcg check in
  promote_misplaced_memcg_folios()
--

commit aaac2b6bc298d424b3dded60a27305eecc70af78
Author: Gregory Price <gourry@gourry.net>

mm: migrate: Add promote_misplaced_memcg_folios()

This commit adds promote_misplaced_memcg_folios(), a batched version of
migrate_misplaced_folio() that migrates a list of isolated folios
belonging to the same memcg in a single migrate_pages() call and accounts
the promotion statistics to that memcg.

> diff --git a/mm/migrate.c b/mm/migrate.c
> index 72624f81cc7a0..99a191f6ddd71 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -2807,4 +2807,65 @@ int migrate_misplaced_folio(struct folio *folio, i=
nt node)

[ ... ]

> +	first =3D list_first_entry(folio_list, struct folio, lru);
> +#ifdef CONFIG_DEBUG_VM
> +	{
> +		struct folio *f;
> +
> +		rcu_read_lock();
> +		list_for_each_entry(f, folio_list, lru)
> +			VM_WARN_ON_ONCE(folio_memcg(f) !=3D folio_memcg(first));
> +		rcu_read_unlock();
> +	}
> +#endif

[Severity: Medium]
Can this VM_WARN_ON_ONCE() fire spuriously during concurrent memcg
reparenting?

LRU isolation and rcu_read_lock() do not stabilize the folio-to-memcg
binding; only cgroup_mutex or the lruvec lock does.  Each folio_memcg()
call performs an independent READ_ONCE(objcg->memcg), so concurrent
cgroup offlining can race between the two loads even when f =3D=3D first:

CPU0                                CPU1
promote_misplaced_memcg_folios()
  rcu_read_lock()
  folio_memcg(f) -> memcg
                                    memcg_reparent_objcgs()
                                      __memcg_reparent_objcgs()
                                        WRITE_ONCE(iter->memcg, parent)
  folio_memcg(first) -> parent  <-- memcg !=3D parent, VM_WARN_ON_ONCE

The same mismatch occurs across folios with different obj_cgroups or
source nodes as memcg_reparent_objcgs() updates them one at a time.

Separately, get_mem_cgroup_from_folio() maps uncharged folios to
root_mem_cgroup whereas folio_memcg() returns NULL, so mixing uncharged
and root-charged folios also triggers a false warning.

> +	memcg =3D get_mem_cgroup_from_folio(first);
> +
> +	nr_remaining =3D migrate_pages(folio_list, alloc_misplaced_dst_folio,
> +				     NULL, node, MIGRATE_ASYNC,
> +				     MR_NUMA_MISPLACED, &nr_succeeded);
> +	if (nr_remaining)
> +		putback_movable_pages(folio_list);

[Severity: Medium]
Will a single high-order allocation failure abort the entire batch when
MR_NUMA_MISPLACED is passed to migrate_pages()?

migrate_misplaced_folio_prepare() -> migrate_balanced_pgdat() checks
only order-0 watermarks, so a fragmented target node with plenty of
order-0 free memory still allows large and order-0 folios to be isolated
into the same batch.

For folios with order > 0, alloc_misplaced_dst_folio() uses
GFP_TRANSHUGE_LIGHT without reclaim or compaction and returns NULL under
fragmentation.  Because migrate_pages_batch() sets nosplit =3D true for
MR_NUMA_MISPLACED, -ENOMEM skips splitting and aborts the batch, causing
migrate_pages() to stop immediately without trying the remaining folios.

A single unallocatable large folio near the front of folio_list then
forces putback_movable_pages() on every remaining folio in the batch,
defeating batching and starving order-0 hot page promotion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207054318.4162=
24-1-bharata@amd.com?part=3D2

