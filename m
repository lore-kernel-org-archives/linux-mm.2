Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56C25606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4JTdXvB
Received: by kanga.kvack.org (Postfix)
	id 4553B6B05B2; Tue, 15 Dec 2026 15:09:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 406696B05B4; Tue, 15 Dec 2026 15:09:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3438C6B05B6; Tue, 15 Dec 2026 15:09:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B07736B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:08:59 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5010DA7D7C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:08:59 +0000 (UTC)
X-FDA: 85547305998.04.078B472
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id B5D6B80016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:08:57 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H4JTdXvB;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797365337;
	b=mXKz8YBjfeFy/b4NJ41z4S5Ceps27tEO5Fp5jGMFiOPmCI0nZCCvM6sVxgoOH+ce58ZkfP
	iNen1PYR/ptv0OGrxxIDaWtIQO9O2h9Ah0xbhcKn4LBojLWrI8d/9PGqX/dVpzVteBbq7K
	rk5BZrYoxQl6L3sTa7KKYzSd1AhxYMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797365337;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v4IKhZYcXMYsV/SPK7AIrFQ9NbXg/dhueEFOwe/3OoE=;
	b=Ne7kpvMNFB5E7hSgC/buQZOQQiBX+v8XqNNd15+2Jv7wmOSStEXoHVEfN9vKsIKPAcclQk
	MT8GU2ry5IaBzDEJL8qAO3A1kUdylXuFqBhUB4qklTIeLM7CMHXGu+kpPZ7YwhNY3G8fqn
	miOP+bwyWO+TfIXIZdKy+ugmCXxNVyc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H4JTdXvB;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4DE4A612FB;
	Tue, 15 Dec 2026 20:08:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4870D1F00936;
	Tue, 15 Dec 2026 20:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365337;
	bh=v4IKhZYcXMYsV/SPK7AIrFQ9NbXg/dhueEFOwe/3OoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H4JTdXvBLZx4/zH/knhtXCkrEx7u2klxc4GNlUTD/lh2BB2tNV5tQlnkAtMLVRhgn
	 +/LxmZT5SrI31yBg4dAf783p4Z2JgciYYWPc9uz6nULVxTcLiUsZSeBT+TP161GPpe
	 7k8Gn/ZVpqv/sPKfrk6Rzr/2XHa50LAiJfm/DK/P7eIjJdx1JJEdibG2kI3NL2wtFh
	 gGUROLBQwcU2P+2BPiswhhADMCLGMMW6IZq4wACYSIjwkTBUOMmAhYOdQRCqMwbdoY
	 GdCcG/u76wfnkpvP06aIRTqe0uMOOPgZF7jA3wq6BH4R+D4XpwWQJw4LREsEPptry2
	 +hPpHeaZBA86Q==
Message-ID: <sashiko-outbox-271424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFycnkgU29uZyAoWGlhb21pKQ==?= <baohua@kernel.org>, akpm@linux-foundation.org, david@kernel.org, kasong@tencent.com
Cc: axelrasmussen@google.com, baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, hannes@cmpxchg.org, kaleshsingh@google.com, linux-mm@kvack.org, mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, weixugc@google.com, yuanchu@google.com, yuzhao@google.com, "Kairui
 Song" <ryncsn@gmail.com>
In-Reply-To: <20261214200839.47372-1-baohua@kernel.org>
References: <20261214200839.47372-1-baohua@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 20:08:55 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B5D6B80016
X-Rspam-User:
X-Stat-Signature: okd5z34uhinm1hwwxysqm1orkzboyn9k
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797365337-340217
X-HE-Meta: U2FsdGVkX1+x3zIOEDWdSS4qe1YFEw/25rf6Bag1/6Pvn5tT82tISxdfw/VrWibiHgquovcFIIkTH84h/PrahkVMpibfW85V7MVQ5T8MfENnCiXyztxd63Q5jgH6QAyHM86kYGyN25fib0osNKV/3El19m5SOYBIQj9D+KhC0gGLvOFQ65eXjelkoFZwFhSz4VWEqQdikBpcwLYqHRwVZlTyLN6C8/e/5FRgqDjfXb5cTV82TebicvLi3HtJI/nBs9qg2cZFxYjJvsxtMnIm4etnc9o6vRV7HEZBWADqb9ZjaWPqeLucz9UHgg9EesEDzT7pZNfPJr567DnS9GLqOqvAAjFRygVljQd4MgkzYxuMdfdYqQD12EjQFXOk/Zn90E0NupnwKPEl5heMJuzTfcZaaNLS6PGSMJyIeassL3h1SUwW/1CpmMIg9FULQqeG63lci9ZeYERxTTadpxdK/9C7q0MFJ0yOYeLxkA8yke5buVR9LEcU+nnveDoVZiw8m/IMymQJXNrpHUJTY5pxate5gwXE5NrVXc3I2CYLNA9Pd3yamvyHHN//wELXGIL+3cmNTexOtOSGOjET19ZSgAgtn12KVSvOX2TaGJveHzac1i1ByS9QC8ry+4FVanQGZ3D/twiVBBz/+sDgtm4+QOecnDq2A+hiBanC/GCWV3hlCRTxp3hRrkf7OZ4ojX/VFdkzf3W6PFHV596BmxgHzGvhw4uF2dGr/XN815hFnn4XwXev786g1UHHMv4YeFqwPpf3fkUvS4qqNEW4pCXrooW4VVFC8RxMBB9mzuA/C/e+Nn+/UzXfSRb0BA/e5uQmzZU/B2F//QLgHArdlSWNAhP8ZuhrJj0SIOzzLs0kueMwpyBMV8d/kic2P/6ivJtvUYcOm29B+JFIA9/UKttVRwjry4V6q1YjTC/O6Fx9QDwDoACOc7ljtK90VYedc+d0MJuHFjBvKYWrju05gme
 PbJcws1k
 NXHgyZ2Wn3NuQMvoupZ77ZZP4x0M7VQo9RzShVRzJlRyoFly2O/UhjjCq8IhBtynGjoxkhf+nNeaQtV0RlK0BdnKNvg9X7o7n0dZdmcQdqrPNUS2WiqdHvmOEQnfXgRYHY51BKjHqGAJgDcvn3s+3aCN95lgVlrdr+pr8ZShz7sCG76yphbk3e2uCB17ZRKbG5x9jKH/As9JUcLXS2hFRzwB7O8QI2iqsVLmClxYIGr1skKNEi07DQX2S9vqmvwYcNx47CRhHLmmS6fy1CCQOclYZFrEAKxoUsONJfCqsMMC2Z/I9u9VODdaJXi44woEM2oCVI8XUr9i3k2l7A0o0VH16x2dFfFef7xfVHlTqd3XJDUlRL5d7Ai404P2Tnks8/tXY62/Yqn9QP2RYWfxjVkyjGTyDgmjjah5G8SRlgP6vwScYiuKAn1vmHLfEcw1TpAPKJEjRT0XRNZHHx4+EI5k5aIGbXG9vnSLXhoQWN5az1YiCLTa79RvTwzfa4YHThWSJh2cdqRDF3hvTIXBchP/dxiUG8d092h9RGtOYOkFvWnD+XXdIW+n86GL7dlRTDLUJ9ZqPQyJHjw5s0LPCpkQH+igtmcviavAoNROYS5+XfCR2wHaOqYIpLDrZm+EWJOnK5TAu7gP/txkCg58OY1pxpdI3nWhQU3/hOhxoPntY99OGvXFiSUlOUh83UEqrumzAf7FRjoQ3UCF5Df8YvjN/taAQW6Q3kxwQX62MSoUo5My+ujqm/cyMX+Yi+IlyFKNm9jf6qc1CKlVYMKDSjYyq90ogySRVnGSw1dWrXV4bUuG/xKNDd91QkrO1+EECzJv/CXzD5Q8rFa/g+8xAnQsO7eDeJccTlxhW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mglru: reset_bloom_filter() still called under
  mm_list->lock
--

commit 41252389b5f30f865dd29f091520c58fce3a247f
Author: Chris Mason <mason@kernel.org>

mm/mglru: Fix a potential memory leak in reset_bloom_filter()

This commit updates reset_bloom_filter() to read mm_state->filters[gen]
with READ_ONCE(), install a newly allocated Bloom filter with cmpxchg(),
and free the allocation if another walker installed one first.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index d4f7ddce9b7e0..9088e0d1a58a7 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3170,7 +3170,7 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>  	unsigned long *filter;
>  	int gen =3D filter_gen_from_seq(seq);
> =20
> -	filter =3D mm_state->filters[gen];
> +	filter =3D READ_ONCE(mm_state->filters[gen]);
>  	if (filter) {
>  		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>  		return;
> @@ -3178,7 +3178,8 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
> =20
>  	filter =3D bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>  			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> -	WRITE_ONCE(mm_state->filters[gen], filter);
> +	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +		bitmap_free(filter);
>  }
> =20
>  /***********************************************************************=
*******

[Severity: Medium]
Is reset_bloom_filter() still called under mm_list->lock in
iterate_mm_list()?

Commit eeb21d22a3e1 ("mm/mglru: reset the Bloom filter under
mm_list->lock to avoid a memory leak") is already in this tree and moved
reset_bloom_filter() before spin_unlock(&mm_list->lock):

mm/vmscan.c:iterate_mm_list() {
    ...
	if (mm && first)
		reset_bloom_filter(mm_state, walk->seq + 1);

	spin_unlock(&mm_list->lock);
    ...
}

Because iterate_mm_list() is the sole caller, mm_list->lock still
serializes all calls, making the bitmap_free(filter) fallback
unreachable.  This also contradicts the commit message's claim that
reset_bloom_filter() runs after dropping mm_list->lock.

Leaving reset_bloom_filter() under mm_list->lock keeps the spinlock held
across the 4 KiB bitmap_clear() and bitmap_zalloc(), adding contention
with lru_gen_add_mm() on fork/exec and lru_gen_del_mm() on exit.

Should eeb21d22a3e1 ("mm/mglru: reset the Bloom filter under
mm_list->lock to avoid a memory leak") be dropped, or should this patch
also move reset_bloom_filter() back after spin_unlock(&mm_list->lock)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214200839.4737=
2-1-baohua@kernel.org?part=3D1

