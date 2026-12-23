Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A4C4606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfLzWhc6
Received: by kanga.kvack.org (Postfix)
	id A694F6B05BA; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1A5E6B05BB; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 908576B05BC; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 693886B05BA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D2D171A0586
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:02 +0000 (UTC)
X-FDA: 85573798884.07.3652271
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id D80CA16000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:00 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VfLzWhc6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996121;
	b=gALg4/V/vdHdEH9KCC+wZNXgQwLFT5h1szxfgoNmMgPZYh/1tVSPvoRZGnZ1Y2JafV1uNP
	LS9MpuhesL7CnjOlbaOJSE8WQFdpOf/to0iBAbNV0nGkZkrcHwXco8e8pK3izy/65pyKmr
	eepjmzW45mZJ0Tvgmpyviv52rHJSnQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996121;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N4zcp5IOERCpQQJl3Zjy3Kfoxe2J4+jTf637TVdcw/o=;
	b=GvviWYeXm7vTK1pmjfnY6MryXnwXNEqmNMyKjXazV8USdrsTbYqIHtotLA6smVe2r2WRul
	SmESmIbxl0AiPJLBhh5BzGta4DTJuv76DEuV/Y7ICF5/Lt7/dJZZYvhuiwWWI+c4BQPMQO
	xBLB8yg+4mbG6DfMBbCo07HJSFx/Crk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VfLzWhc6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 355124224A;
	Wed, 23 Dec 2026 03:22:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0FD51F000D9;
	Wed, 23 Dec 2026 03:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996120;
	bh=N4zcp5IOERCpQQJl3Zjy3Kfoxe2J4+jTf637TVdcw/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VfLzWhc6iUgePPCiwLhtFKhnwPDvZ8fxdh9WD3H5A2Y+b5CoZk03y9gYLOMAVFQru
	 lebcjvScvts7bOw2CcqJ2Wpz2O/G5MJr5VRLUnV70p+2RV/u+wXzU5JoSHHn4NvrZD
	 fT5Jr8BNBZdJAbFSnAXeG/SXnUULmnaVVKy5/InbrBqcG/pXLuWTAV09pWEdxJDWJU
	 umhNiTK81OwatfUvkhOB2LMC6AJrJ8r+HWfHD6HkyFf505VP0OH+xX/FNhpXKpKPFJ
	 KMOjUWJJlGBaPC/ZI9+PQI4WgUwCRTZCpFO0FRFmDaYI5YSIcTUoucAZvO/ojksbBA
	 Cwe0U//NajNhA==
Message-ID: <sashiko-outbox-285354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/45] maple_tree: test write heights across mas_nomem()
 lock drops
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, "Matthew Wilcox" <willy@infradead.org>
In-Reply-To: <20261222031645.121343-17-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-17-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:59 +0000
X-Rspamd-Queue-Id: D80CA16000F
X-Stat-Signature: g95ewpwyipfm8gzrz7jzr99hqxgfehnh
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797996120-975112
X-HE-Meta: U2FsdGVkX1+TczoqsUqI+zX7B0HnQOH4K72AppS0qPjHcLOc2XkxZ749zrHY5i/+9LV3Nzl35sDjYVqJA3zag/uOWaqwuFqUYLAm+v1PXF3GBwDnpGoOqeiv7RAix6jaUCXNlEee6KE3RDdxaYHLlwNi4iu4aaXV87OGy8HtnUZY0oKe800QX87ew9E6mVX542S+dI7zKyFdDWGS8/mNDz0UdJ1+gd/CGTMRO4m2StqZDpCvzc+y6OGNvnUEoDvZTBBFTdCcLNeOX0jn87R3KxG8/BDjW2CWeUdY4m8Bdl6RBJPF7lAPkag95rXfFIQxHdTSNEWUSReGlFxRbHh4LJeESSD2upeSnAeSlQWlCsuIh0wiiXVxLrYUPB6DuoLlEDGqh+AnO8u5AH+ghCZ2t3XQWy+/PLmPcGBaGk3+hQ2w/w6E5oO4xM7jTpXTH/3XYd4ipweHW0v/YH9CTaJCPVxjrXU042CAIbhx/OAA2be7BKDxElHdUXRFq2SlYFGnBq1zumo+SvxuAvTk8NSE5/fxEq8sN8gqp42Mlp/stiQFpZTpI2AFEr89e8CbNcu8TasbYiBecqv9wR+WgQaK979yheWbPjrIKWHIwYbCsOFGpYpfIsYIQMoj08L3pl4tqNxAHfyWuDhn7uHMSLJGOn/mnBNpRHGdgXblusUHzL53Pg8vHTZaEPmuRT+IqtE0t5+WMIh31QfSHyscZ2wuQIN8r8oqfixzF1ofAZTDs22skHRnilfamktDHq7dE25ZaJphCk48NdMOxuE6Wq2sKyKAgiw1PqTrPhaLbiEk2Dm3aLGrpABa+xozYA56Cb25HCpSt63XZEypbNHEtim+20lhwnvVoAJoJPzpq+tI5VhdjxIseEWLKZjspvrvlv6+llVHIVnOCafc2w4H63Hps0a52JH7fYASTtsmAYa2bipm2m7nTjHkTxD8iSO54vmG5WMR7Wnph20RjZuieMi
 PPWDI/yB
 cFCDuAni+09t9FOFgRYV3YME0f3evLTmDWb2dKYSlHU0WQnvL8DrNNqCtLT8DVj3M+fxWt+zq6r6dtokIUvr+CddVHowcWhfAdNfcsVuOrzLj8ykV970DXuB70d6QgxyJgVEQUyK+d/rMg7oXEgCSNfE3r2Re5jQoG2s1XCaGJ0RieRbxjPLSe7tonoid1cMBfuBGETDpvt3SfFWG2Xe2Ron1x/Y0h33uMy1WNPDo9xsibyTWquneel4ndZ3/TmPIobmdHxeRPFeDk07Qq6BeHOBHHAfIQALAHCjESejAqkMDCTKtdW7nRUOh4XkIroiacHfYMk2IrtsM9Nt5fQzpMZVUTqxwZ0YxjHjnCou1ZxplyS0cqBN6gs8Dc9VUlQY/ayNB+tqAoUsiPzTfruitKCoF7+yGnu8wJ/ZuaB3OwnEaPf4Ng0HerRgFeYSJP489NR/XW/eeXrkfleHQC9Xf8dT/D6hVF4DgxBuElntI4L6F08iGvktjltKP/a4YUe3O8YuIpGgu0gXo+aTZCnosJ+WQo7VXnStWo7/+GSMklatkWPUdRoh73QOaGXJTBlh2i15DzWmP5qfGF4UwGRW5GrA/IdPrgurpNg7m+y6TEBgUZrLCf0b5pnFLc5cSezT9NuN1+T7aM4BLd1p408FyU0dybVnPAXqndfaGZBSzzsYt2b3LAF2Sv3uYToSEtaqq6yMOnErikjf7P2o718AXpqNn/s1UbavLWNXhy7UnN8Xq5mtzy3VlcT8aIPYGL5Zvq1zJAPK4bZ7IfPOS7DtCCbsu9iQ9AcKGcV83E8ggJAoj2EeP60j+95DuCSW7aaZtWwGSVsFOxrgOccPBj5xba7WqdFcGgd9D9j4/BgvUqN8dFeCubuHmwqseYipqzEe0Q+ukyVroacN30xE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] maple_tree: subtest 3 in check_nomem_heights() passes
  vacuously without fix
- [Low] maple_tree: unrelated blank-line deletions across 10 untouched
  functions
--

commit 20cde4a7cb64e3f72a8c403574e59a8cfabd1879
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: test write heights across mas_nomem() lock drops

This commit extends check_nomem() in tools/testing/radix-tree/maple.c with
check_nomem_heights() to test that mas_store_gfp() and mas_erase() recompute
vacant_height and sufficient_height after mas_nomem() drops ma_lock.

> diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/=
maple.c
> index 2d15951917c45..787aa184faadd 100644
> --- a/tools/testing/radix-tree/maple.c
> +++ b/tools/testing/radix-tree/maple.c
> @@ -87,12 +87,10 @@ static noinline void __init check_erase_testset(struc=
t maple_tree *mt)
>  					     15003, 15002, 15008, 15012, 15015,
>  					   };
> =20
> -
>  	void *ptr =3D &check_erase_testset;
>  	void *entry[2] =3D { ptr, mt };
>  	void *root_node;
> =20
> -
>  	rcu_register_thread();

[Severity: Low]
This hunk and 17 other hunks in tools/testing/radix-tree/maple.c delete
20 unrelated blank lines across 10 untouched functions.  Should these
unrelated whitespace changes be dropped to keep the patch focused on the
new regression tests?

[ ... ]

> +	for (k =3D 1; k <=3D k_e; k++) {
> +		mt_init_flags(&probe, MT_FLAGS_ALLOC_RANGE);
> +		for (j =3D 0; j <=3D k_e; j++)
> +			MT_BUG_ON(&probe, mtree_store_range(&probe, j * 20 + 10,
> +							    j * 20 + 14,
> +							    xa_mk_value(j + 1),
> +							    GFP_KERNEL));
> +		mt_zero_nr_tallocated();
> +		mtree_erase(&probe, k * 20 + 10);
> +		if (mt_nr_tallocated() >=3D 7) {
> +			k_erase_target =3D k;
> +			mtree_destroy(&probe);
> +			break;
> +		}
> +		mtree_destroy(&probe);
> +	}
> +	MT_BUG_ON(&tree, !k_erase_target);
> +
> +	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_USE_RCU);
> +	for (k =3D 0; k <=3D k_e + 120; k++)
> +		MT_BUG_ON(&tree, mtree_store_range(&tree, k * 20 + 10,
> +						   k * 20 + 14,
> +						   xa_mk_value(k + 1),
> +						   GFP_KERNEL));
> +	mt_set_in_rcu(&tree);
> +
> +	ctx.fill_count =3D k_e;
> +	ctx.ran =3D false;
> +	mt_set_private(&ctx);
> +	mt_set_callback(nomem_erase_unsuff_cb);
> +	mt_set_non_kernel(0);
> +	MT_BUG_ON(&tree, mtree_erase(&tree, k_erase_target * 20 + 10) !=3D
> +		  xa_mk_value(k_erase_target + 1));
> +	mt_set_callback(NULL);
> +	MT_BUG_ON(&tree, !ctx.ran || mt_nr_tallocated() < 7);

[Severity: Medium]
Does this third subtest in check_nomem_heights() pass vacuously even
without clearing stale wr_mas.sufficient_height across mas_nomem_nofail(),
leaving sufficient_height recomputation in mas_erase() untested on both
64-bit and 32-bit builds?

The probe loop stops at the last entry of the first leaf (k =3D 7 on 64-bit,
k =3D 15 on 32-bit), where mas_wr_walk() hits mas_is_span_wr() at depth 1
and returns before updating heights for the internal child.  That selects
a wr_spanning_store (allocating 10 nodes) instead of a wr_rebalance.

Because mas_wr_walk() exits at depth 1, only the root can set
sufficient_height =3D 1, requiring mas->end > 2 (at least four children).
Populating tree up to k_e + 120 creates only three root children on 64-bit
and two on 32-bit, so sufficient_height is already 0 before the lock drop.

Even if sufficient_height were 1 initially, mas_prealloc_calc() requests
7 nodes for wr_spanning_store, which kmem_cache_prefill_sheaf() allocates
right after nomem_erase_unsuff_cb() zeroes the counter.  On retry, stale
sufficient_height =3D 1 still requests 7 nodes and passes the >=3D 7 check.

Selecting a wr_rebalance target instead of a leaf-boundary
wr_spanning_store, or growing the initial tree to at least four root
children and checking mt_nr_tallocated() >=3D 10, would exercise
sufficient_height recomputation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D16

