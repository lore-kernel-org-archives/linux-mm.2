Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9AA2606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvsXLnkJ
Received: by kanga.kvack.org (Postfix)
	id 2A15A6B05B5; Tue, 22 Dec 2026 22:21:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2517F6B05B6; Tue, 22 Dec 2026 22:21:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18F4A6B05B7; Tue, 22 Dec 2026 22:21:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E11DC6B05B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:21:57 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 38B2C1A04DA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:57 +0000 (UTC)
X-FDA: 85573798674.03.71358BB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 51780140006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:55 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QvsXLnkJ;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996115;
	b=ccCe4Nbn7rEwO3R5IwtIT2+1I3dYjxiOMbZ54yqN3dCU4awSM2i1rXocsOVrSd2TI7Gx10
	NRM970lkXdy1VvtJ/Gyqaw+oBvpVVvsvjzH1SDODibAlIDlYITdjYDKEODs/EC6cPgLi1P
	Ne3as9vLPPL6CyNXJW/ng18MvyUzlL8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996115;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oHgX5uLHBlUZKH3ClB90bck+Bjj9PtTFv3qIs3f16ks=;
	b=2uwa3FuWi2Mi7BJSNANilJKpywyafgVIcJmaw50Z2gXYO1kKlIlyoSTIX+wfwusztE3B4H
	MovOdjv2CJ9wdLffHcsfmN/CJxuLFFIHUIHSQDhj0K5dyYD5gMyGTMa8m9vgb88LAz36AB
	386A1OP0NT2wzb4Y3gYtk9ivUQS9FtU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QvsXLnkJ;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A981F43DAA;
	Wed, 23 Dec 2026 03:21:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5827D1F000D9;
	Wed, 23 Dec 2026 03:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996114;
	bh=oHgX5uLHBlUZKH3ClB90bck+Bjj9PtTFv3qIs3f16ks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QvsXLnkJC3k1+IAdN8NjPYfoBff0622ImuhC556a+G5BTa4JDk3GalJg5Ez1pLs46
	 5SJAbyVW8twY5RWTtvwK6rJPjHmyKcZd+4xgpBmmwqjpCmp6ufpv1rzVAeteboFM9Y
	 Dt9FyAR4KxQrhAyiUWVMXEBzB4JNpilRk4F00dIp69QOiFbkCH/aAxOhAXeJn2vwdc
	 papzMiCH0dZTHKkoqbQCB9jNna9S8wuw49uPWciiawQgDAG76a9cy3Fcq7XrJQBb6H
	 bfYg7fo3U9J3j7QZqo9/KO4a0evWWhwVTg1MJ6b9ai9ZkF9WbNT/TTZaA8BcMBoaKn
	 vSp2tir4St/7A==
Message-ID: <sashiko-outbox-285345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/45] test_maple_tree: test mas_empty_area() resuming
 from its first slots
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>
In-Reply-To: <20261222031645.121343-8-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-8-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:53 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 51780140006
X-Rspam-User:
X-Stat-Signature: jdwrsn61qymadnps48m6ymrscgm8oidh
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797996115-530180
X-HE-Meta: U2FsdGVkX19C2IjEKxvB/pUU2K0YqUdVK7PHnXhGGW5F93niHnanIxpTPCSw+ucKyUCUEsf5D5RMqC/RE1MahJ1VM+b/5+Byg945V6T9aOlt/yMu1U8wVxtfgEZsN8Gm5HdW5hib0AoMWmDXy8GzNMiGArccsKLpqdS+WqOYgIsnICwUa6Ijgco7N0VmUd/AgfZRV9HYaJulZx1g1z1h0u7JldYbT4DqoN4pa40Iv3w8j3wujseVzBwtcYBqcDA6tPkTjaBHT5WrwcjP6lg6uJ+jIWVFl3gGYQpxHwztK+vJFnH0WOBUzjM+ST1Ti/x15YY7T6RXVHYOI+/9I9Zsd/EFrW42HViPdFYRXR/7ra73lxzRNOIe31Pivrqtm1FnB0QknSUlK43ozbo40j9+jB4I+1Q/uoNBOizUaiIRGb66RPHfhbTCNe5EL9oyLCOlKPA5S+P9F6Ejn/MhCywWbGKYMaN7kEZeA083Ge7qtidV/XkfoQMBz2yvB8mqG2X2fyUfzzwcQGF0uaLgLs9OSrZDvM1vnQiBVU8M0AGj+s9jUagOH5jDWvP8k7J2sCChNNwJu36nJwECHjgnnHMdEPURHBxcFUosvFKpAIeQWCEU4AKL1ptxgDe1GJeCMKpjz704LuwXGF6XgPOwq9SvQCX6HpXPrWytM0G810y+YF6GHYtBcmykAFSYpYNKQsB9b4l4tOiDtLgxSABqf32puClSCPvMbSEN2Fb569JcdO+/jQaGbDiIShZJtGuiyT5FqxKx4Ukrn7NR7OTL/6bfbBdU6NeYJ42WP98D0X8AJTTdA6Sle+BedEv/kr0a5j8Fh+im4Z91tkyZRPvjS2N6w5jHOTVPeuV3qcCihmRdjimmgYhARw2ApBA70aEkcgcajA1W6SDDkqynY1tTwbHVcohlk0hFaYrfNcuzMgWgAwhWCO02rqS5inJ5sl2Bo4CDqpXsul175cAHGmZE3wV
 46UVUe92
 Sp+N5JTLkwN+c5eMBXz6bPcXLRH4ig5fKI2aDVidGpEFrWB2ibw+p4prnNH3s96sfDP5R1pIl+s9k2KGKr57mBqtxpQXyPwWD2s+fL9T5sa8bAaFqZ9i2lmmc/xyrSp8SGyVMAnCFqsjHwZDrl7bvM4dOJMT6S9jXvevGv5fGLxF7FOrDdNOWg4ToHDEdKgQJzTBx6rBd/fzt0AjyqlYH331vN11+J20vX8kJhQsaaVBmiXBu0XzuHB48v1GZAxCn+GbTWEJDwcIHdkWzNbRah8wXCX5BnLMhdBi11PZLPEiOtGARvioMAPulirMIXme/G0wRFPzQA36OsQYkR0/Q5t6twkqRr7ipku8G8RiHGr0zR8jlrxyk7/3tnlm2T8xVRZ+LJtTCjUF4DBFQUYfQl9HmiC4BfXW6VSN1Oslujg/7ujXCV7WwsDUgx4GWISJsAjAEl/tAw1+mtqXZ9OOQ91LYhXEhDrHnVhkF6QXoe8IUVzC9rqqiLJturfUZpK5+bgf4Z53iXqjttcBCDehtIHi0z4kSE17bfsdfNs6clv/GQC/y1c4lMIkEhCrDuhv+aS27VPOf5UgslwImSJA6ySDqXAf23jGsZRsBzSsGfxQUfIhmcxYQA6BI8G90bc1fiCTtbnMY3W7XJ70YxBVq/GTupLUbKMpKlEtKqj27t4utf6Dw1W+dbTDbdZSu6jAitgJqgUjtnGIR2+QrbR8piEad86Nw5UGbBjUvc5iaC0/qLaNIzMybKBFTI3JPJdsNSjhL0n9RuEv+Y+e0cI8zI2b3iYZ+1CSu7nPl2ZAd539+AJee3DvsgLY1ZxEKvmpcMcpox5szl/kfS4TX4iiP7xDy1DMhuewNBtc5OjYPXpu9b1Je2XcJIj04YPk0ipnLTB9gDWIRNF4AnS0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] maple_tree: unrelated blank-line deletions bundled in
  test_maple_tree.c
- [Low] maple_tree: MT_BUG_ON() double-evaluates mutating calls in test
- [Low] maple_tree: uninitialized loc read on failure in
  check_empty_area_resume()
--

commit 41ff7fa587fcfea76e45b2f46b89bf4c4b1ce6d5
Author: Liam R. Howlett (Google) <liam@infradead.org>

test_maple_tree: test mas_empty_area() resuming from its first slots

This commit adds check_empty_area_resume() to test resuming
mas_empty_area() from an active state and allocating the gaps in order
with mas_alloc_cyclic(), and invokes it from maple_tree_seed().

> diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
> index 48e08dda4952d..499cd24e54781 100644
> --- a/lib/test_maple_tree.c
> +++ b/lib/test_maple_tree.c
> @@ -202,7 +202,6 @@ static noinline void __init check_dup_insert(struct m=
aple_tree *mt,
>  	MT_BUG_ON(mt, ret !=3D -EEXIST);
>  }
> =20
> -
>  static noinline void __init check_index_load(struct maple_tree *mt,
>  					     unsigned long index)
>  {

[Severity: Low]
Should these unrelated blank-line deletions be dropped from this patch?

Twenty hunks across untouched functions from check_dup_insert() through
check_state_handling() remove extra blank lines unrelated to
check_empty_area_resume(), adding review noise and potential merge
conflicts when backporting the regression test.

[ ... ]

> @@ -3917,6 +3894,33 @@ static noinline void __init check_restart_no_node(=
struct maple_tree *mt)
>  	mt_set_non_kernel(0);
>  }
> =20
> +static noinline void __init check_empty_area_resume(struct maple_tree *m=
t)
> +{
> +	unsigned long i, loc, next =3D 0;
> +	MA_STATE(mas, mt, 0, 0);
> +
> +	for (i =3D 0; i < 1000; i++)
> +		mtree_store(mt, i * 2, xa_mk_value(i), GFP_KERNEL);
> +
> +	mtree_lock(mt);
> +	for (i =3D 0; i < 1000; i++) {
> +		mas_set(&mas, i * 2);
> +		MT_BUG_ON(mt, mas_walk(&mas) !=3D xa_mk_value(i));
> +		MT_BUG_ON(mt, mas_empty_area(&mas, i * 2 + 1, ULONG_MAX, 1));
> +		MT_BUG_ON(mt, mas.index !=3D i * 2 + 1);
> +	}
> +
> +	mas_reset(&mas);
> +	for (i =3D 0; i < 1000; i++) {
> +		MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(i), 0, 1999,
> +					       &next, GFP_KERNEL));
> +		MT_BUG_ON(mt, loc !=3D i * 2 + 1);

[Severity: Low]
Can this read an uninitialized loc on failure?

In mas_alloc_cyclic(), the error paths jump to out: before writing
*startp.  When CONFIG_DEBUG_MAPLE_TREE is disabled, MT_BUG_ON() only logs
and continues execution, so a failure on the first iteration leaves loc
uninitialized when checked here.

> +	}
> +	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, mt, 0, 1999, &next,
> +				       GFP_KERNEL) !=3D -EBUSY);

[Severity: Low]
Does MT_BUG_ON() evaluate mas_alloc_cyclic() (and mas_walk() and
mas_empty_area() above) twice when an assertion fails?

Both definitions of MT_BUG_ON() expand their argument twice when non-zero:
once in if (__x) and again in pr_info().

If mas_alloc_cyclic() fails or wraps unexpectedly, the second evaluation
runs it again, mutating the tree, mas, loc, and next and logging the
second return value instead of the failing one.  Storing the return value
in a local variable before passing it to MT_BUG_ON() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D7

