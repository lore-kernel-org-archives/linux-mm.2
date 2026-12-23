Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 447C4606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKV317vk
Received: by kanga.kvack.org (Postfix)
	id CB4C76B05B6; Tue, 22 Dec 2026 22:21:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8B476B05B7; Tue, 22 Dec 2026 22:21:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7A126B05B8; Tue, 22 Dec 2026 22:21:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A3386B05B6
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:21:59 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BFE8180563
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:58 +0000 (UTC)
X-FDA: 85573798716.14.7CFBFF9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 12BD81C0002
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:56 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UKV317vk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996117;
	b=SlyYVdgHIsp43gIhbO+gsEgKaCBErKciKV3K95lFLVdOvwLhK1TvjA5Cc/2ATI0XGNPM+O
	OAS25SioShzsTonQOsicD1H3mJMGQyIHfEFNKCM559Dk09iL6TyyO0J0r4unJzqbMmZM09
	7vBbP+TGnaeAdzP2c5QI0O+YKa18DvQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996117;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6vBNAAK6wy6MuwvpJT2Ho7fdB+sA54QwC56FgDV7Kbo=;
	b=kFBKwsce0sWUZojBCxVcSnHicKzg9/tb7uIVj2mkKPr4lILyxQ/Pdp8BVV1WtN2jE3gotq
	J1SNstx1R4k+bkmZG4buNkyJfn5vWZx6HQoQFSV9w6rRgyVoJLh6//+DGzMXcbCzFRvCD/
	0KsrwYY9juUrybROgDp5AtlIeGRxAFg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UKV317vk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 113C941693;
	Wed, 23 Dec 2026 03:21:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99931F000D9;
	Wed, 23 Dec 2026 03:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996116;
	bh=6vBNAAK6wy6MuwvpJT2Ho7fdB+sA54QwC56FgDV7Kbo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UKV317vk58JMrg2FQUEphhsvVCxky/aAv353ybYjfjgBBVPyntgdXv/gvLGsUeAbd
	 SAoqSFCKcQnyVtQ3awAKpxWHQKdwPVjisAV/B9fEkHSG13bkZHB7T5CKTcAU+20X/K
	 VR2ks62ftOx++Ksxk9uRXIZ7QlwJMcl1rYjbAm+k6nCsiOO8Gtug8+zhReNOSgIedv
	 HKqca2Wy6EGnjUbmKfIb9JqprLew5KHVFnhzCnIA+uqYrXUR6tMgsCjJkwCsz5WW72
	 BgLmUl2fMGMW4HucYr5NCWHGg4v8UOMDhjNCjzgBsIRxpXFPuym9YBGhD4OWcNFt/Y
	 Zhk6jSi10KDmw==
Message-ID: <sashiko-outbox-285349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/45] maple_tree: Make rcu free testing tree shape
 agnostic
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>
In-Reply-To: <20261222031645.121343-12-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-12-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:55 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 12BD81C0002
X-Stat-Signature: pcccbqjhyiq5z6xcp64nskfje7xjugst
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797996116-317777
X-HE-Meta: U2FsdGVkX18PlIhdw76sMu/i4iF6dCzt33ecKOijDIp5WhitDwenAl3pnjsFn5U+Cj5Y5Ri9oYxxl5brH3FGj2QA5XA4irMi4+WrkSFkAkC+3IC3Im+pCfnu/9XyI3xwy0cPxsQ1c8kwlJNtik5nQjbeYR0xB9D0NEPlner0YBIQTtKz5dki+usRPtMUETbwxuq2oQ/0zmEiguzMrU0n6eRCYYZGPKktncbT2yNMpRsxclNiiSLQf1do8CmcsRfRPvukjrJ3atoQpX1jmEQ5MIz63HymPO8DflVh8jZgpddhhQrgkMqb7qQfUXoa18MRCcz/tdxT5CuaLdbyKPrh91dU1S0DM2R263/SnJTZpiyijOXmOaEVg4Gm2LYzBRkBenT+kfa186N5J/VNylO/SbhVKJv72GG+zznwTYVekVk3W/fH8KY/hLCTHAvtW2dYvr+LK/ELY9WwCNhW9tMVIFvGWsp7SiPkYuggr2u1VlckWUNv975P25tKGrpLdg6eutAMzvi7U//QtWGu4RiyLpz7+0z1OHNrkkZfvCmVHtc8/gOL+e8ZymTBaMsyT1EcNCeSpQx5il+Q/iZ64Luy6K0S+fpUgGO3/S3dWtMNhwJxfFm4ZW2+YEYyK0xpwUgYTHrH9gHYYPX5EAUD2CuE7oj7IzKzQeJEh8JhPKqBnWaZtTEdqBBIoA/DulxN97Jo4MMtadH+5+JbNWl+1QFA9yR3u3nWEYNG22b003LTfO+1e/YJlSXxuCtowsfG52hE+jHa1h+eJ2P40nl0vdEayvKWmo1eAFMDUmquR9np0poPRlxyFVm14eLlW6gCL55C9pv3/REyi1BaxaxcA42iytxV66ZEOxgQPF60QnbhmeVT7oyoaPZjlotx3JrXl4TTW51mrwLonvCFeTreLFsYqIbwcFqk58vnATWJzchqKz/c6BVJLYnijUr9m8wgMU69+n7D+I0/qbCwJ4xpXX6
 AfIPoSht
 Z52ua98tUAWQQXG9Yw0RrRad/uWXEeKToEt610W5oH0k8Z0SnoEc+DV1wLrGMnrf3j09jpeeHXrEOhTJdvLVpofQnQtrcbLY019gWipVsvs9TRSYCh5BeRhfiS5RMVtLqk8Pe4KIYkNviazXWPDgg7AUxwby423WW0fpZ1CQLWiY5eNh5DLZBHN5gur9x8MqhNic058DmziptmQXtOSxBBduYtGnBmmbQr2ObxSEQ2MuGtw2nTeB+lWKNhO2HcLxV/6eF+QYOHy9NYJ8zoFw3/J5LJW5epwkywMGkKdRI/5dS0tMai6KN9PqnJiL0Nfw9yAAQmcYZUwZITECJ7NrQ0VZ1iA0qdjvnPBU7ToToXuYYx46vjjJ0HPwHX6iDKO2GoLlylNJouQ6a5Vsv73zyOX1q/ceqffZJ1eJO47iG/IgPoynNT9TfBH0IRC0mYQDpnKhaHsVi6101ikKa/qafWCr2m3/uCWpP2JsNODiMZFCI0gsGzjJQRnE5kAy1mW3IT6rTF8SPdzSNBI+jGZYFvC22Mkr1GXo+X/pRkJ6uQkyDkA24Fu+M+pZErf8UOi0DEfBNt3NVx4bVNqIjypE+ljuQMro4wDqVTgykhaVt63jCPHegapqkGxCzLwNjf3o4Ur2DpnomnrS69sRutsfB8guY1Nii6h0/cg2BML4rrwqizfUZ5OeUoY/vYb6M2pQGsPOU7ioOVhjHzsEdTK3H9k78cYkb59dhGrDpR4/XK1uoibz/8A9N8GREnuOOj78CxwF7SLHrYSkTM9lzWcGJcQKGvLumaBZJXb89LxDwUOJbUzeHEXaSgWJyd2Lk29FbpDu8xe2RuS30dPsr1oLvWg6nOiacv6mQv/IYK87cjkv5Npao8Qm48N/sxD+TSIrDJZ9Bv2/e13iN5VFTcTRlN5f+pZPAk1Wedk7h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] maple_tree: unbounded loop hang in check_range64_in_rcu() on
  insert failure
- [Medium] maple_tree: GFP_ATOMIC pressure and spinlock holds in
  check_range64_in_rcu()
- [Low] maple_tree: quadratic duplications on leaf rebalances in
  check_range64_in_rcu()
--

commit b0b084f7c032db72a215ead89099208894aa2770
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: Make rcu free testing tree shape agnostic

This commit rewrites check_range64_in_rcu() to grow an RCU maple tree
along the right edge to height 4 and duplicate and destroy it as the
tree fills, instead of using hardcoded entry counts.

Link: https://lore.kernel.org/all/20260916-fix-maple-tree-range64-rcu-v2-0-=
0b09de37eb69@cslab.ece.ntua.gr/

> diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
> index 1c57e8a1484c6..36b315a6811d6 100644
> --- a/lib/test_maple_tree.c
> +++ b/lib/test_maple_tree.c

[ ... ]

> @@ -3945,6 +3902,51 @@ static noinline void __init check_empty_area_resum=
e(struct maple_tree *mt)
>  	mtree_unlock(mt);
>  }
> =20
> +/*
> + * Duplicate and destroy the tree under RCU at every upper-node fill lev=
el while
> + * growing to height 4 along the right edge.
> + */
> +static noinline void __init check_range64_in_rcu(struct maple_tree *mt)
> +{
> +	unsigned long i, grow =3D 0, dups =3D 0;
> +	unsigned char end, last_end =3D 0;
> +	struct maple_tree new;
> +	MA_STATE(mas, mt, 0, 0);
> +
> +	MT_BUG_ON(mt, !mtree_empty(mt));
> +	mt_init_flags(mt, MT_FLAGS_USE_RCU);
> +	mt_init_flags(&new, MT_FLAGS_USE_RCU);
> +
> +	for (i =3D 0; !grow || i < 2 * grow; i++) {
> +		MT_BUG_ON(mt, mtree_test_insert_range(mt, i * 10, i * 10 + 9,
> +						      xa_mk_value(i)));
> +		if (!grow && mt_height(mt) =3D=3D 4)
> +			grow =3D i;

[Severity: Medium]
Can this loop run forever if mtree_test_insert_range() keeps failing?

When CONFIG_DEBUG_MAPLE_TREE is disabled, MT_BUG_ON() only logs and
continues.  If insertion fails persistently before height 4 (for example
under memory pressure), grow stays 0 and the loop never exits, hanging
boot or module load while calling mtree_dup() on every failed iteration.

This also makes the post-loop MT_BUG_ON(mt, mt_height(mt) < 4)
unreachable.  Breaking out of the loop on insertion failure (or bounding
i) would avoid the hang.

> +
> +		mtree_lock(mt);
> +		mas_set(&mas, i * 10);
> +		mas_walk(&mas);
> +		end =3D mas.end;
> +		mtree_unlock(mt);
> +		if (end > last_end) {
> +			last_end =3D end;
> +			continue;
> +		}
> +		last_end =3D end;

[Severity: Low]
Does checking only the leaf mas.end trigger full-tree duplications on
leaf-only rebalances?

When inserting along the right edge, push_data_sib() repeatedly
rebalances the rightmost leaf into its left sibling before splitting
and adding a child to the parent.  Because end <=3D last_end fires on
every leaf rebalance, 75-80% of duplications have no upper-node change.

On 32-bit, where MAPLE_RANGE64_SLOTS is 32, 2 * grow reaches ~61,500
entries and triggers ~8,000-10,000 full-tree duplications and over 120
rcu_barrier() calls, stalling boot or module load for seconds.
Duplicating only when an upper node grows would avoid these copies.

> +
> +		mt_set_non_kernel(UINT_MAX);
> +		MT_BUG_ON(mt, mtree_dup(mt, &new, GFP_ATOMIC));
> +		mt_set_non_kernel(0);
> +		mtree_destroy(&new);
> +		if (!(++dups % 64))
> +			rcu_barrier();

[Severity: Medium]
Can duplicating a height-4 tree with mtree_dup(..., GFP_ATOMIC) under
internal spinlocks hit spurious -ENOMEM failures or stall the CPU?

mtree_dup() holds both tree spinlocks across mas_dup_build(), keeping
preemption disabled while allocating and copying up to ~517 nodes on
64-bit (~2,054 on 32-bit) without direct reclaim.  Under
CONFIG_DEBUG_MAPLE_TREE, a transient GFP_ATOMIC -ENOMEM hits BUG_ON(1).

Batching 64 destroyed RCU copies before rcu_barrier() also pins up to
~33.6 MB of deferred slab memory on 32-bit (more with KASAN or
SLUB_DEBUG), and the loop has no cond_resched().  Using an rw_semaphore
with __mt_dup(..., GFP_KERNEL) like check_forking() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D11

