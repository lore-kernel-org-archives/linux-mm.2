Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87680606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zsr3/D55
Received: by kanga.kvack.org (Postfix)
	id EB2226B05C2; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D007A6B05C3; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C164A6B05C5; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 68A096B05C3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:10 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 85E461202C6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
X-FDA: 85573799178.18.17F4783
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 43A3140009
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:06 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Zsr3/D55";
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996127;
	b=ZZEsTXEAUf2AMB60H7I2V2zaOvatjB7E+RUMhp04KtIsVAn5LnCGg2j3L9F9x5VH9CGwUU
	/9o683FXMRoPngon5Wb8DLF9uJRfiW/H1dZl6wdfZjw41yhLEx+xCns3Z092zgKGW9/n/X
	2Vgyiq+txV8HBIPElleM1xOotK7OEHg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996127;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iyj71yj0J3Jpcc+XksC8P7/8mgUXUq5revl+PgjUgx8=;
	b=r+JwlYiK91dw7nVsgQBe4bx1qQap54bUiKU/4Dpqe4TybKLIkBg2JLNxbfLy1qqHQy1Dfs
	mnhya94PvVvfotzNTo1nUk1rWUyOEWdRVS6KaA1VFPIjNdHE1Svp7Bxcq6E66USyrDpra7
	P5GyqSNiXCrhCdiQe3d/wuZ4j4mzB2g=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Zsr3/D55";
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5FB0361174;
	Wed, 23 Dec 2026 03:22:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C491F000D9;
	Wed, 23 Dec 2026 03:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996126;
	bh=iyj71yj0J3Jpcc+XksC8P7/8mgUXUq5revl+PgjUgx8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zsr3/D554jeuZEBgE5uQESHqNBXhcmXknhA+NJeBHodct0OdWPkrXS5vsVxH2iEZo
	 K6lu9BXdY9vWc2duZI7wX2ORRjqNaLG30yR8f6bFpCUiJ4GKdLUCG92rmFnXIvN74D
	 Hnmx8i0Khfou/Zf449FbW25XhZioll2XKk+iodP+Qzubimi6qznQVOq9HKCAn7ojyi
	 GBYuSaFihlaN/eyn6vwq+5gd6WJYU6V4m1ElDboSJsrZVK83YAeEJHsFH42QILtBuV
	 lHEWculBHDSNGn3SM9z1LpchVrM8VQexsvZL/iZUxvESo8xp0/Pyw2KomugGWmAWDm
	 wAVT17Q/7LuNA==
Message-ID: <sashiko-outbox-285369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 31/45] maple_tree: test mas_preallocate() error handling
 and range restore
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, "Matthew Wilcox" <willy@infradead.org>
In-Reply-To: <20261222031645.121343-32-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-32-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:05 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 43A3140009
X-Rspam-User:
X-Stat-Signature: 8zue1b83cepbhrmofbjc8dknwau54ehb
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797996126-875188
X-HE-Meta: U2FsdGVkX1+fv+bLmBjNo8IMS8LUrKlg3dgnLod0Dg0BQQykRfTK9H/0l8C89Z5+BTiapeyQDZ5p/OwM9L9ICRCeLmAVIqzQ8nyrWi7TxF0K4ViFhmK5B9ePprDI8WaX/VPOslEc4DORxs+2WTzZqS54X1r5Pwa7H3PzM/N+EwPHN/4Ev5kzwOwlzPyowptVR++Gr37+6qMRveFL6w4mBwH5V9bahYtB+Nl9BUZcbMyZB7nluAGgAK/ohFpT+X3edyQfFLtht93YqlyLQSFeHx70pBgzyYBj1huEjZjn+4ps3+I5gyX3BKxcux2ITnZThGjLfPdMU4EWMTkUNbwpQmm3F+lSpldhvSC/2FTknZ1b0f+c0Tm+K/ufAqscLt4RyPDVeryMlDJUDjr4X4iMukf4i2G6iXmU6I0SOSETr7Iov+5xGh3bSArs3kVqrvl6lBR8bTQVM7Jo/yqGaZkQfUnOKeB7P9MySvodeILjyUBQS2H3qrxkR/DLubbAllU/TwWMH3vWyFCjau0ht+s1HhJ2rQDqZdOmehLM1zi8UYPb60ABmy8s2PoZXISZZvSsj4whc7hhRlRKXPOmaGg2fSXUD/RjDu6LkyxhKj4RrrU1DnTK4ALOdlThpiwL89Zf5bHHUYf/Jv1DUix2LoLTOcBnxU3AK7rKinsIK/AFeFWtNUVERzRnmPl+rB3ovpLIxUH/NVvR2MrITzOCvRlq8kZVOAhza/VBg7h2H3E0/1t6kojwvmB2fVHMcOxSuesvRcpXf17sj7yriMSeW1JMabosE/Z5tWqZKooaKF3KxPizaVpeudVozh0aeDL5tBZRZrTtr/9jacRV3+ZDtjW1e/PiJJSsz6oRCwLE11suK+0RSp89ba0NP8XX7LF4TxKgz2I8VeX0NusVjiVFKreH9J35oQcgBSZTXj/aAIZGC5MrSxVLTR5ngfEF6dShBgcnR3sSNqoA6xan0v/YjgY
 +zq2+Xi6
 PZdXgW5L+lfZpG6ljeJOixOHZ34JGleQ/g31sHbehSUcJapMC3nf7cKboQvNOSDQiNEkeDT7eacuIS44eyx+tMRcH4z9muUcIPPwLFbuoLbQWCljJ99/7vOosnGXTXIfg3Z588DMAucgxKG/4fvwuNxN5h9eKGwJLUrjR9Iu6kCpjKv4ZcTTM7G2aEFwLuiR791QtuNdQ00UeGcZe+DYFhEoDFp4st9zUq3Blo3ewQeg2emdnHa8t0IW+ZHoDH1be5DM76cqHu8fbyiCP0DBl1GS5vMMkKNY0/kiN1u6s91mTui8iVUU7yWEPXvfjCvBurgChUyg12h0ZYc2XiAM03ngDrNy1yJk9vkVezsmA0JRMuwexUhbnDW4viqZpIP75arsdbOl8yV+nQ3rq0NcZ8Osn5CpO11Ck3KyK9ih0vOOlM0awRBfGMrizyONbmbNMjBG1BK8cvdJlInrQmhACUPxto9ndnOGuzv/+abRgOjvLeWO3kRLowKpR0uO3avUOJdvTlyauqSnw1GYHyVSrKCY9VBHOqMToCuHDuhorgy+JnH6/JIoAbRrnrB+lzgUHlnBjdi7Oroff2s8t8kRZu9HoKSTTcyCWO+IUklwO6qnCQmHsuDgR7+3l7vOxZVj+GXFmLsfhGWL68yoqLa5SwLUQghg2LtR9SV2wtm05GTUPNJM/AZbhWl7AGviEfK7zFXg7rg7VokIqO95PUlHxsBft2FrDdjsuvVnKLjtKTkQryRxFHF8nePShm5aaRzjjSlGiLaQc6rABWZ7BlUbYzGzhSo8vbMevVGDGzRqXWoG6f/M05Ol8QQUfDVFvcwkf1EgBHU+46efpb3sJiXmgVPDSREU/n+k1Rir689m7VOP7zzfj22KHrtWGkYg4pmxA8f+Sf85c0zBjm38=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] maple_tree: check_prealloc_nomem_restore() never exercises
  range restoration
--

commit d339fdf8ed588ce647f52b4aa8f7be445308e8b5
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: test mas_preallocate() error handling and range restore

This commit adds check_prealloc_nomem_restore() to check_nomem() to verify
that mas_preallocate() returns early on ma_error and that mas_preallocate(),
mas_store(), and mas_store_gfp() preserve mas->index and mas->last on -ENOM=
EM.

> diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/=
maple.c
> index e0b06f739cfb1..1c9f41bed7eb8 100644
> --- a/tools/testing/radix-tree/maple.c
> +++ b/tools/testing/radix-tree/maple.c
> @@ -35840,6 +35840,48 @@ static noinline void __init check_nomem_sheaf_re=
fill(struct maple_tree *mt)
>  	mtree_destroy(mt);
>  }
> =20
> +static noinline void __init check_prealloc_nomem_restore(struct maple_tr=
ee *mt)
> +{
> +	MA_STATE(ms, mt, 20, 200);
> +	int i;
> +
> +	mt_init_flags(mt, MT_FLAGS_ALLOC_RANGE);
> +	for (i =3D 0; i < 40; i++)
> +		MT_BUG_ON(mt, mtree_store_range(mt, 10 + i * 10,
> +						10 + i * 10 + 4,
> +						xa_mk_value(i + 1),
> +						GFP_KERNEL));

[ ... ]

> +	mas_reset(&ms);
> +	mas_set_range(&ms, 20, 200);
> +	mt_set_non_kernel(0);
> +	MT_BUG_ON(mt, mas_preallocate(&ms, NULL, GFP_NOWAIT) !=3D -ENOMEM);
> +	MT_BUG_ON(mt, ms.index !=3D 20 || ms.last !=3D 200);
> +	mas_destroy(&ms);
> +
> +	mas_reset(&ms);
> +	mas_set_range(&ms, 20, 200);
> +	mt_set_non_kernel(0);
> +	MT_BUG_ON(mt, !!mas_store(&ms, NULL));
> +	MT_BUG_ON(mt, !mas_is_err(&ms) || xa_err(ms.node) !=3D -ENOMEM);
> +	MT_BUG_ON(mt, ms.index !=3D 20 || ms.last !=3D 200);
> +	mas_destroy(&ms);
> +
> +	mas_reset(&ms);
> +	mas_set_range(&ms, 20, 200);
> +	mt_set_non_kernel(0);
> +	MT_BUG_ON(mt, mas_store_gfp(&ms, NULL, GFP_NOWAIT) !=3D -ENOMEM);
> +	MT_BUG_ON(mt, ms.index !=3D 20 || ms.last !=3D 200);

[Severity: Medium]
Do these three -ENOMEM checks actually exercise range restoration in
mas_preallocate(), mas_store(), and mas_store_gfp()?

The loop populates 40 disjoint ranges separated by NULL gaps, so [20, 200]
spans 37 leaf slots.  Because MAPLE_RANGE64_SLOTS is 16 on 64-bit and 32 on
32-bit, [20, 200] always spans multiple leaves and mas_wr_store_type() retu=
rns
early before mas_wr_extend_null() can modify mas->index or mas->last:

lib/maple_tree.c:mas_wr_store_type() {
    ...
	if (unlikely(!mas_wr_walk(wr_mas)))
		return wr_spanning_store;

	/* At this point, we are at the leaf node that needs to be altered. */
	mas_wr_end_piv(wr_mas);
	if (!wr_mas->entry) {
		mas_wr_extend_null(wr_mas);
    ...
}

As a result, ms.index and ms.last are never modified on any of the three
failure paths, so the MT_BUG_ON() assertions pass even if range restoration=
 is
broken or removed.

Targeting a single-leaf range that touches an adjacent NULL slot while still
requiring node allocation (such as a rebalance in a non-root leaf or a node
store in an MT_FLAGS_USE_RCU tree) would exercise mas_wr_extend_null() and
the restore path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D31

