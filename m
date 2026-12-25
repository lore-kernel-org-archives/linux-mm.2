Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39ABF606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 07:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcryKtqE
Received: by kanga.kvack.org (Postfix)
	id C25156B00EF; Fri, 25 Dec 2026 02:56:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD6296B05B0; Fri, 25 Dec 2026 02:56:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEBF86B05B2; Fri, 25 Dec 2026 02:56:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 491BA6B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:56:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A1F351C4721
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 07:56:40 +0000 (UTC)
X-FDA: 85581748560.26.ADFA86E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id E9C9C4000B
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 07:56:38 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DcryKtqE;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798185399;
	b=GuIIatkpXwnRECsdcijO41rkbSqbxSbL2ltyjQe3ooKjzXNEOS8aU/6AVjJO6QZ6BxZ/vF
	sLi5t7vJ66TyAfoimptXboJ+QiUNWLEVmVChQ5f0Qhpag3CfrPvvR/APeyFrYHu4RH8vmr
	alq+/FJsyjwAqX1JXBIMVVBw+Z5TUUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798185399;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ey0BzqtyjSEEaJUprNZfG8EBtcqJ8SkmF+yNGXPm4Ig=;
	b=3de9Og69LWCXxkKjoRvhrGfw9qlQCSUDsvK90UVKd0JK3h4jwJapOF7ALmTrHhMnSDk0PK
	tdCk6w0QXJ/0AjPCHe4MrlKfNCm1RuCNrj4qQZJWv3v4mQ93pK4rmFRjjLRG2aPP1ixMaZ
	Tl3i56xVtAjTHZ84WgyRLxhbT4ZbpMo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DcryKtqE;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0350541129;
	Fri, 25 Dec 2026 07:56:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59F271F000DA;
	Fri, 25 Dec 2026 07:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185397;
	bh=Ey0BzqtyjSEEaJUprNZfG8EBtcqJ8SkmF+yNGXPm4Ig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DcryKtqEbhIBuwb9dzOfy9wPtM5bugKY25vNDQnUfBAB2Kh38B++RNKPmgmdHHO/J
	 qXJtPsYzlx4UO9oKdvCJYlF1a65ikfQWqHubsIUPOKvrBQlOMWavvf0iCifHSrqcvT
	 N8mxhnFIb5gAdrkWxZVHFAUkTVM1bAQck9N8Pk3oYtyPpBLic8AO5FmeiH/Hpi9q0+
	 c2VyZTPMvUkvX0/QbYMDGdDSuB5hNENMV2JhysG3v6/UN4Ka4CZv1olmTjZW0ALhFk
	 fjPYtr9jz3ntmFEpOOcAtBXKhu314q5S+tpbvKhgh+2dZileCwYvfvF1SXLhzo9xon
	 /4EPkPvf3TGRw==
Message-ID: <sashiko-outbox-288025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/mglru: unify scan batch sizes across eviction
 paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, linux-mm@kvack.org
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <20261225070727.135310-1-hui.zhu@linux.dev>
References: <20261225070727.135310-1-hui.zhu@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 07:56:36 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E9C9C4000B
X-Rspam-User:
X-Stat-Signature: 65f7rjif95tyyrokj7iuekh933gjqzo6
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798185398-798292
X-HE-Meta: U2FsdGVkX19TkxVB5BqrNRzLUoNiMXYUph/oM+jexITw2qcuv4Z2uJN2ufW7t/d/tZBjbDF2537vg6HlEHW4EuRB7H9z4+hn2che62zg608PaK+AOQzoQs+RUbcv4be7KgzB/v1HrT/N/sS09yXu5RUbsQJhpGJQdgUnIGAAgsN0jfYnF+KlMWth2mF6DnyJ5Wr+C1bVA2nTUmRwxJN84TEXzBsa9FOP1lLU+7hbCzCZRnCCjLiLhrfgElXh+Ju3h5iqm9/EpW4KEHCfmo8HeV9iwaqIrDAmGwBZ1hFqGKy+xOicqZ6H4I9+tKyf29Z7a+JHkAo+teYuqe8pYDVqj4Vng7RxfYmCkVG+IBAd/IGJd/cOLlhNtPrfuNba6ELtPSkWuf5zNd4zizg6l/YeGDcnWrOG7QSqiwmTY3Ru5JmzgGxl17P7lwSrKXX03WYiRKpplDjmIKKZMb5v7HdiCwtnBKfkaP1l5KjxNZZDe7ATLvVWVbXWIs+P6mijNldqRI1+3Cm5TVnKUqYPMsigWja1jiPG0fEwwbTNbW7oK5tRZCrN79cooYWqZqBKXonwVjGAKB6X2LI86iR7jwkVT17gIkD1riRxQVpN13JrsqJn+D25w60smBuzBfKMjIuvqVm0fgR6qgD9n9jfpXxL3hxhUKoWaSU+5zruEOw9+aXnmuh6TO9ZQuhR1uth+P9CjtaTKYXONNqOYBE55wOXDERRoQkhxOPu28wBRojlYxY82bPNE8ivHlCi16sQWqewYoYbGUUqhDOGEefu1seDo6xJCST/UKzeAB+xoFZVMWYhcFagQ5uj+t/5LbmRA1Q8yMnbOOFFEbscGwG/PaWAI0ZQWecsuWxMvVmPw580P/li5plHEJscRSiuR8ILQvca12+JmjBDdAq39VTeZ3yfLupDQmkXpF+2eYy1sCxquPZpemH/zPfyGZwZXqK9wjqgPcfT4eUoiqWE5QEZrWr
 0jhOdIpD
 Zm3Ui708yXhZpHIKNhJa8D0+1KztUfVZvQBMWcBYT0r6giND6MgUttyTZ0HFIbLfbidA9mYzLQuIv1loj8PhhIg9kR+6xFM44M7+Mc+PYFp1GeRavEd2irlgg+pupwSH9UWT33lb1s3ONacQo7XafcU1g09NXwiRG55NrgsbFyQAC2O75apVvf3GVw/fcUgaAUB+gS8CRU2ZPj8r3pKCyNjJuJ07gzAan/zGbYl9jPKu8s/B8CFoZPliCgJ4X3AtPFqE/Na/pX2IO3jE4jhwdwZ+vbi6yfL/G6/Su+mmm6cRMHP/osSXnnRpXy2CpZz1du9GBvkhinuxZnUzWBpseHKsI7SbKaXNBZiNGP/55xP1TJJ1ROMR7zzuMTLqfFnVgIQe3iSmN3tO2hUilNch2R8qS+AO7a2/TWvSqs8CwrPUfVjWNezU4pCSKTgDrK/iFKfWKNaVdrhfEzdaE9gHIoFcuKM2znAiRI4L1cKhyAQ5v/ArL6thzUJvC9rN5IplvZWzH7oiji78K06iVJgL5EDKj4/RWt9HbzzRW1+/e/l4MO3bd1cCN6roxda1b8XbPKnHX5dRdaNg5/yRoa8pIaispx05viXr6RfNtucUpQP0qifanaH6zJKM7JxrOTSxJgNq9gZJMR/TC4DbeCbOWl4w/4KGcT4Z0gFw748+rmawcxwUxfMLqPRx39KN6oTrnk4E7yySMj+Kt89FGj5TMv7fwP8VhO8T0aEQsLSV7xibtnmGB+4fwOS+cRQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mglru: MIN_LRU_BATCH cap shrinks isolated batches in
  run_eviction()
--

commit 478bb2ec7a9f3d71b2edf0538c9db38deab1e25e
Author: Hui Zhu <zhuhui@kylinos.cn>

mm/mglru: unify scan batch sizes across eviction paths

This commit drops the max_batch parameter from evict_folio_lists() and
hardcodes MIN_LRU_BATCH, reducing the per-call scan budget in
run_eviction() from MAX_LRU_BATCH to MIN_LRU_BATCH.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 1d4c8219814ce..0076a9f4b7a77 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -5627,7 +5627,7 @@ static long evict_folio_lists(unsigned long nr_to_s=
can[], struct lruvec *lruvec,
>  		if (!nr_to_scan[type])
>  			continue;
> =20
> -		batch =3D min(nr_to_scan[type], max_batch);
> +		batch =3D min(nr_to_scan[type], MIN_LRU_BATCH);
>  		scanned =3D evict_folios(batch, lruvec, sc, type, swappiness);
> =20
>  		if (drained && !scanned)

[ ... ]

> @@ -6366,7 +6366,7 @@ static int run_eviction(struct lruvec *lruvec, unsi=
gned long seq, struct scan_co
>  		lru_gen_balance_scan(lruvec, sc, swappiness,
>  				     nr_to_reclaim - sc->nr_reclaimed, nr_to_scan);
> =20
> -		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, MAX_LRU_BAT=
CH, NULL))
> +		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, NULL))
>  			return 0;
> =20
>  		cond_resched();

[Severity: Medium]
Does capping nr_to_scan at MIN_LRU_BATCH shrink the isolated folio batches
in run_eviction() when the oldest generation mixes sorted and cold folios?

In scan_folios(), remaining starts at nr_to_scan and is decremented for
every visited folio, including those handled by sort_folio().  With
remaining capped at MIN_LRU_BATCH instead of MAX_LRU_BATCH, scan_folios()
breaks after 64 folios even when only a few cold folios were isolated.

evict_folios() then runs shrink_folio_list() on that under-filled batch,
multiplying try_to_unmap_flush() TLB shootdowns, swap submissions, and
demotion or free passes instead of coalescing them across MIN_LRU_BATCH
pages.

Each outer iteration in run_eviction() also repeats
lruvec_evictable_size(), lru_gen_balance_scan(), and lruvec_lock_irq()
round-trips on those smaller passes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225070727.1353=
10-1-hui.zhu@linux.dev?part=3D1

