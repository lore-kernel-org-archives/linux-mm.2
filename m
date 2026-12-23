Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 082A2606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmINKe9Q
Received: by kanga.kvack.org (Postfix)
	id 365346B05C0; Tue, 22 Dec 2026 22:22:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 316C66B05C2; Tue, 22 Dec 2026 22:22:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2538A6B05C3; Tue, 22 Dec 2026 22:22:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A46E46B05C0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:08 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E2E42A04CD
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:07 +0000 (UTC)
X-FDA: 85573799094.03.36C48EC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0F56D180014
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:05 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hmINKe9Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996126;
	b=JISbvCMa0wzn0qOnoA4KefKbdPOhgLcFS2t24q3kyRr4yZFtKjtMUQoIm9Nnl8XOMzNHCc
	EREJsRt+nR9RZFeFkc3msBYA6glWzo87nCfNVPEoodrI6zPBI3I9mGlwd5Ok5cs7qkZe+B
	XkUdRJBXHNiQysvuzhzoo+WF2L8PkUk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996126;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hDoBE2zb0c3mC2hAwn9WAQIlJOJyJpYurDVHJAB4WYY=;
	b=lXIqQ5pIzpjmrMGNbZUnmhqNlBWldziv/ZVj3ABDTT6FygzoRTQKGDMKSkTeKyNq3ls3yL
	qPzf5tWWavfi5YwRfT6QVNM8DeIKHflN3zKLx9ziu24XtBNRqidDENOVWzc8yEh8bgYEOP
	cekYwbgoah7+PXWdaMpcspBbTkj6Fs0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hmINKe9Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A835A60A6C;
	Wed, 23 Dec 2026 03:22:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258681F000D9;
	Wed, 23 Dec 2026 03:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996125;
	bh=hDoBE2zb0c3mC2hAwn9WAQIlJOJyJpYurDVHJAB4WYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hmINKe9QFHr0dPyWM4aZjPNYxo6aRfMUBMx4j4cO51DZLO0+UAYE0oGxciAMFuarD
	 uVocTr+lJ3SaWRbnZXvr3mClCbW3kgrJGgu3BYFYk3dtnah0b7Ad6/q3M/u781XwzG
	 efB0WXO7xy+SEMkERf6haiE3Cz/JQ7c+RHAI+E6p9xXKGcuQVpnHnsRvYDluaxbItG
	 v5hh4BBuVHrDbUxWGL3VyLmW/Q1jZvXtypikfFfVCdRyqqJFBco5eqXVKz9gzqU4xg
	 5tiNVafD8r/cax/K2Nx+83WM7D2dXC458K3NztaK9MMSwaXQwcN7u2pgZtqTkRK7HE
	 O4f0caRncL6Wg==
Message-ID: <sashiko-outbox-285363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 25/45] maple_tree: stop mas_nomem() retrying on failed
 sheaf refill
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, "Vlastimil Babka" <vbabka@kernel.org>
In-Reply-To: <20261222031645.121343-26-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-26-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:04 +0000
X-Stat-Signature: 1d775j937pc1tqz91taap7o6a4b5nie7
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0F56D180014
X-Rspamd-Server: rspam07
X-HE-Tag: 1797996125-60236
X-HE-Meta: U2FsdGVkX1/dEE0aNzKVkIl6PaUdWD6zNq/m1aKSKzcWrcZRCyo6DU6VgekmxMi0h6JMTwUqfgZBSKCqUB9DmrqMp4LahbAzf3n5OZAqczfnVJ6qbnVWxEWaoM8xKy4VhXcK1QBKvjtj87/gviswIQgvuDuwLC2BbSB45SqN7uQ/2aGtSdw+MxbPAiRRl7RQ7XrecGg0dSByoivAkUF4Y22ImRWWsE1xRIvKK1Ob+7Xj4ROofLHG1uxcrmWzqy8E4LEIaOcid84A5wJ/Y5zeoaRbY9NdRyzoIvCJ8vSO/veZOtMKerh3Y3XbkNEuy4BLI16KG25WXF4aPGmUzolFKL1xEiwXpzcGTqDZ+1JXsMqECwE++zfKNhqlvb2ioZ3UBs24DDEW1RNgNpnftA4LyGR/apo8m18fHc7iUT6yJwQuIP5KmSQ2MgEORIGP3RdRocB4YWTQG9XWtNRyBD/6cMbJkYMWZRzCVRABJGF2MP2sqf8mY3xjYTcX7s7V5odx+aLGGbD1Gm/SNbWhuxH1WGaFR0N7D56fHlKYZh90SuZ4r3QLfvAlrOvBJrgDCa7WV4FcS0I52uBDTyuiI/DEzrka0loUG+lbkw593N5mE8YbGyeERKXrlqmbvOK0qBjvEydjGQs2RNIF/pGx3810djMzHhnoFFp94yaHTjvf7FSlkSMEUBgrCBCam4Vn/5hUk3St5fdfdo7Dor6qDJVtcQSgjBmTwZiNcso/EVdBZY4+KPZrhD4ph2grx94I/h3yAtp6n75FlJIxn3AlLU2YBWGXi/NK91r3vTF6lrxhfXuKL/4DReZljAYd4poc5hUny8fBzFwBSXrJyFW5ZwkiliztJOc8Gw/ZuezMLHCEIZBFIR3OKeeScarxAyuonB2azHdWkOw89aoB0zRE58rYw3EXwHsRoEJmp3N/hZW+zVOlt3j4TXfjHFvt24y6/GcN2FA5Sf9P3gFUSLzosGC
 ObI/V+kR
 AiItcDxJQSrfjAAf+B+Rql3EQEr6qt8Z2a0egPPxT3iDO8ilfMli/y2+73aL7fZHUHU3Li0Tr/zkJLc9+fLuxhw2JET0QACvVAiTuFgO39jRgeY21mGSubuHNiNCU4BZq47ojJs7Wkit2hAbPEkKJo+Pat+8ENGBhyz7O3X8NHIEN+5flVNyoQg6DdbdNQ1kpnAD8dobnJjAIU+uvI455xuhNkAd1n+xhMi1J5JlnX5udKgJwDWkYGl6usv66nNES/2NZSrmhYp47rDTOPDBDt1O7aYd60FqLZU344soctjs7g+tXR/qF+FZsaV+VXHEW14czLKo1FdRY/97V0v6M3VCGTdSx38X7O8665s5AMpB+iJjtGEmdJOu+B1SYuiDqPGnuFgMjHbFE+CiWz3hiqsyjwB6NUPCwuBI+8SeXse1Tfpj2aTlDelbM2f9ELM2mtoca3nkeKzmNJVQLDwUJeT0+34DzVF1ysbGL0OKZxOnTjoLDPuGV9scebkCLn2yE8xZRbFUy6zE1SpV7GbkMh6Bu2f1bGVY1VJyAhJ3NBH+hAUAUH5LKe2/a/w87sgx6qz9DygZnKei6RxRScZrRWtFgCvP0DJEFGNi7WpgZasW7SfoSDwIIWogBNa8zI7oL2HABYLA7IDljldXvYhDAMRsIdLuYqJBp+ej4agMuzzwvurP2xFmx2U2Caicb7IJwFk20RW1J3idl5HGAgmHEJuSJtRwDwncePJ2AiH1v87eBVMLYES77HtN6ByymCxg8x8nBiIQFl+0c2LdbkQfQ81s7YwJIHTSm81euQzeM8IrdYyIQCfhw4yNmtMGilRyQ3WP59g9qOCqCqaA8Sy2u0AEmgtD2HfQQ9W7sAzrfXUD8vM39EI2iNOPHcM2u51xr6GRb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] maple_tree: mas_nomem() fails with ENOMEM after sufficient
  sheaf refill
- [Low] maple_tree: mas_nomem() kernel-doc and inline comment contradict
  new return
--

commit 3d89bf6cfcf8b3c25503db69338b4e7e7e119710
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: stop mas_nomem() retrying on failed sheaf refill

This commit clears mas->node_request when mas_alloc_nodes() reuses an
existing mas->alloc, and makes mas_nomem() return false whenever
mas->node_request is still non-zero.

> diff --git a/lib/maple_tree.c b/lib/maple_tree.c
> index 19c2012238217..a08e10162d920 100644
> --- a/lib/maple_tree.c
> +++ b/lib/maple_tree.c

[ ... ]

> @@ -5823,7 +5825,7 @@ bool mas_nomem(struct ma_state *mas, gfp_t gfp)
>  	 * not happen as we try our best to reclaim.  The user would need an
>  	 * external lock with a non-blocking gfp in a low memory situation.
>  	 */
> -	if (!mas->sheaf && !mas->alloc)
> +	if (mas->node_request || (!mas->sheaf && !mas->alloc))
>  		return false;

[Severity: Medium]
Can this cause maple tree writes to fail spuriously with -ENOMEM even when
mas->sheaf already holds enough nodes for mas->node_request?

When mas->sheaf is a regular-capacity sheaf (32 nodes, e.g. reused from
pcs->spare with fewer than 32 nodes) and mas_alloc_nodes() calls
mt_refill_sheaf(), kmem_cache_refill_sheaf() calls
__prefill_sheaf_pfmemalloc() -> refill_sheaf().

refill_sheaf() tries to fill the sheaf to full capacity and returns -ENOMEM
if it falls short, even when sheaf->size has already reached
mas->node_request.  mas_alloc_nodes() then jumps to error without rechecking
kmem_cache_sheaf_size(), leaving mas->node_request non-zero.

Previously mas_nomem() returned true and the retry succeeded immediately;
now returning false aborts the operation with -ENOMEM.  Checking
kmem_cache_sheaf_size(mas->sheaf) < refill before jumping to error in
mas_alloc_nodes() (or returning 0 from kmem_cache_refill_sheaf() when
sheaf->size >=3D size) would avoid this regression.

[Severity: Low]
Should the inline comment above this check and the kernel-doc for
mas_nomem() be updated to match the new return behavior?

Both still state that mas_nomem() returns true on partial allocations so
the retry path can allocate the rest, whereas returning false whenever
mas->node_request is non-zero now stops retrying on any partial allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D25

