Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC3CE606A33F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzLKeJZ8
Received: by kanga.kvack.org (Postfix)
	id 8E9A76B05B8; Wed, 16 Dec 2026 10:48:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C0E96B05BA; Wed, 16 Dec 2026 10:48:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78A366B05BB; Wed, 16 Dec 2026 10:48:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 08B786B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:48:42 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 69B78A0362
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:48:41 +0000 (UTC)
X-FDA: 85550278842.22.1BDD1E7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9B362180004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:48:39 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gzLKeJZ8;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797436119;
	b=aoItkZ84WNVtPYZHljzB/333vXa0gKK/ZVbiw3vGBwEY4PErLO3xEAX2BT3TYH9g6jNWsm
	7hWT8g6ybqUZgF8nByzmyjafhCitfSXDkkc1e8Ie07u8fVfOtvuH63RYEfkMlevIK2UnZg
	QsJ0PjsYWejBUBpfzlDPGRA77klEi6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797436119;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=38HS+UHBJoEvoGPBdJlToYkBKn0SBB5Mm87MzaAs6pY=;
	b=8XNafhecTSoQB5xIrBsUcRsu/xWHqYHIB0F1QstwdlQwrX9cWJ7UUls6ipvS45rfBzSiWQ
	NbPgVmoI0a8WtsabEx1RIe9PbeFpBE4WONesq4dvtTg9sXp9byoqOuxIYLIloNU0Tb9IXr
	La6hBhP4w7IDyE/UZ5IFxhLNspRAgZY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gzLKeJZ8;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6FBFE432BA;
	Wed, 16 Dec 2026 15:48:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE231F01562;
	Wed, 16 Dec 2026 15:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436118;
	bh=38HS+UHBJoEvoGPBdJlToYkBKn0SBB5Mm87MzaAs6pY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gzLKeJZ8rh1NlNodUpf8CW3seRzinJ4EGrkg00FSrCVC7Fj1o4+b7Gqjk/gF+HWNL
	 FR9rwHbNlDVHSTiBXO7GQ7Wq+RHTMLLSuGREZ/xj36VBiGqriy/syAtwtEOy8SfdMO
	 AiVJcfAgGH7iZgBh5JCv12/1io3I4t1SIBtTMdiBmTumrPSDCXcgc6xblqvhxVu7O5
	 SP+5SJPImWa2yoXjP0+pp4L26BIiP3+61SqOhs1vKCNnNUt0dO603+dzDD3KH+D74h
	 jl4SSE9pAUwFiWfZJH7H6DPwzgkaOLrpnFLOJUt7UTe/ryRw/aMlvbJRSqU74dcIC8
	 Ia8XG6xym+p5A==
Message-ID: <sashiko-outbox-273358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] mm/mlock: cap mlock_count at 1 for batched mlocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, =?utf-8?b?SsOpcsO0bWUgR2xpc3Nl?= <jglisse@redhat.com>, "Felix
 Kuehling" <Felix.Kuehling@amd.com>, "Alex Sierra" <alex.sierra@amd.com>, "Alistair
 Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Chris Mason" <mason@kernel.org>, "Josef
 Bacik" <josef@toxicpanda.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261215-some-more-ai-fixes-v1-1-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-1-e6449ef993cc@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:48:36 +0000
X-Stat-Signature: kfmf7u74x31qs3b67k4wfrjiw8pg97w5
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9B362180004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797436119-140948
X-HE-Meta: U2FsdGVkX1+3LuzH9qMV9MzQj80xqTBtNg6TfmueLW6rKmr2M0bDYTH/XKdBs55N8MF8H6cd6Flzs0Ia6pY1IL+p+t3upeDRQfs2pSp+EviS9sOsRGzHf1kxmSolJMO+b+Jw4LuHsh4QPPOp9h0WE9wv4krOV5k5PxOXgibbkW3tJIg788f0BVeLe3gOE3DSDDmFTHZ6uwrR1BEaASLE+tFXLmk+odhOla+hY+I1XNLoVrLWYDyzbeV6dq0oEV572v+MUfCZ3t1DZGse38qCUof1ZhGN3eu25EcBxdxRjVvHn5gHr6sa/ivuks4R1UUNGE8MADLHFw1anQEu2p42LVr30PdrAMU57Kl9JCD0Cb5jMhah0D6ywwliW0G1JEhpC20+OIzV+KDenLHKbgHjnn6sfSeuI7klAJ9swHLYtYXgxJv69+ksQldhBPeMCG1n+On3DrzMKhza8H2LGTijR6SfTUwkzT203bEJmf6vFpLp3cRmYh5rkDrBUouUIp4dhXeTZ54FC5vOZAD7qjAjJH5crL0qyMOriMOhg5/oUawwCG7ToHPBQUaVSLjv65TPqZubKoqd/HvnmWfy+cuASSdsD6kuai8HpqSe5oNT/XWglKZM8vJUz7YReWM5yT6MpDgh+QGon3QfjW0btYKLZDAKRATQHz7bTavvl+sMR/+N4Icb0kJWBJfxeHUS1YEj1dOF8AWPBAJ9vHw/nw0wdKpIRr0rM7Iv13EzovKwbrap1nMktFjkL81WoX7zpAPUcEEWZ7i6tp9U+jKycBxKkvAQIwOyajCj2TlMcNWva464GbYOhefM54miSSewRZbJCa0wxMEHE+HyKvQ7pgVQFlIbETqr5VfLZ/eHdk93mjGezP8IUzcxMm075lSpA+eimqPa3PAqPBBtv9488oxrJfep2ma7FdAykFDVW+J4rDFCT2tyKjp4bO+XNQIuKn3eyM0oisyUVRk94hCa5MD
 WN1jl1VA
 ndiYEdH7E3GQTQD1CYkOFcQo5m+yqnVVAiuu63x6yEoYLuEIJkFAa/uLVzjiKqJ8G8ac19NC7J4++NQ9/Hv1U0hkuGpEDQXubyboGWwz+qbl91749Gx599YL9XgzD/xlAfP+SfDaT5PikFmwz52E9YcE4ioNR4R7SS4jO0XlxVtFVia/nzOCZ64XrUUoGMZASHHHHI3rCw9l0NS46h8RFmFp5cBKNWXp0VZ4XIOBLdGNRx/KsJc6XwmdfVwzYDEX+HMGDPCmB8Y3H8r2xDI48yNyyJb2yjhqfUSrZatbuM9aNWiqTIxZ2jjROFQKOKOk+SxrbUtdYuel3giVuMzSGTh5ny3O473y8cWWIedbZE8bTdBpSxzlwXmglEKiOsHr4sAizsnUmwMPSSLq2jH4gVfuPDINlWSBu3ro12NPBxyqart9k4SLUbws1UageYgM9QzG0tAHPf631/i5pTQZJSVdfWDCypsjKxkIgexvOZfritG53zA57etScXuXYaTDq46h3i7M16BnSJ1JHuScaRoH01W4FQsaDFL3GlgrNVEMHs++nvHlD8tau+FX5dVWcte5ubjYdXBdN+B5fZodcFujV/euXoqi8geysb8yjMnzHmvb1kHwybU2nP3ewEVMVkWGYgTzDPisVEr9Wngvl/5aQsnMEIaxTXHsWXMS2t1qTuNwezLK7/6M0o/uuNMOg0ZIOEP1DYmC5ihYMBujimPo7fCN8U9NH0pl1JontKAKovfspktujfWgMhGIOUtKzwkyqdVaDZo9UEiO4BP6diNO7fDvt/LRgb0PQqWJf/hH+ZaYjxMsV58Z/WKbUzfx1VG4T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: mlock_folio() still double-counts mlock_count via
  batched/direct race
- [Medium] mm: mlock_folio() disables batching for unevictable folios,
  amplifying lru_lock
--

commit 2c17bea3d0183b727dc93539dd288006e615affc
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

mm/mlock: cap mlock_count at 1 for batched mlocks

This commit prevents batched __mlock_folio() calls from incrementing a
non-zero mlock_count, and routes already-unevictable folios (as well as
folios that would drain immediately) through a direct unbatched
__mlock_folio() call in mlock_folio().

> diff --git a/mm/mlock.c b/mm/mlock.c
> index 1c70a78293944..819ba0466b57b 100644
> --- a/mm/mlock.c
> +++ b/mm/mlock.c

[ ... ]

> @@ -83,18 +84,26 @@ static struct lruvec *__mlock_folio(struct folio *fol=
io, struct lruvec *lruvec)
>  		goto out;
>  	}
> =20
> -	if (folio_test_unevictable(folio)) {
> -		if (folio_test_mlocked(folio))
> +	if (!folio_test_unevictable(folio)) {
> +		lruvec_del_folio(lruvec, folio);
> +		folio_clear_active(folio);
> +		folio_set_unevictable(folio);
> +		folio->mlock_count =3D !!folio_test_mlocked(folio);
> +		lruvec_add_folio(lruvec, folio);
> +		__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
> +	} else if (folio_test_mlocked(folio)) {
> +		/*
> +		 * It is always safe to raise an mlock_count of 0 to 1.
> +		 *
> +		 * Otherwise a batched mlock may run after its own munlock, so
> +		 * undercount rather than double-count.
> +		 */
> +		if (!folio->mlock_count)
> +			folio->mlock_count =3D 1;
> +		else if (!batched)
>  			folio->mlock_count++;
> -		goto out;
>  	}

[Severity: High]
Can a stale batched mlock still double-count folio->mlock_count here when
racing with mlock_folio()?

mlock_folio() sets PG_mlocked before checking mlock_may_batch() and taking
PG_lru and lruvec->lru_lock. A stale batched __mlock_folio() can see that
PG_mlocked, set PG_unevictable and mlock_count =3D 1, and send the racing
mlock_folio() into the unbatched path that increments mlock_count to 2:

CPU0                              CPU1
mlock_folio() /* queued */
                                  munlock_folio() -> __munlock_folio()
                                    clear PG_mlocked
                                  mlock_folio()
                                    folio_test_set_mlocked(folio)
mlock_folio_batch()
  __mlock_folio(..., true)
    folio_set_unevictable(folio)
    folio->mlock_count =3D 1
                                    mlock_may_batch(folio) /* false */
                                    __mlock_folio(..., false)
                                      folio->mlock_count++  <-- 2 for 1 map

The same double-count happens when the folio is already PG_unevictable
with mlock_count =3D=3D 0 (for example on an AS_UNEVICTABLE mapping, or whi=
le
lru_cache_disabled() is true), and with a delayed __mlock_new_folio():
CPU0 raises mlock_count to 1 and CPU1's direct call increments it to 2.

When the single locked mapping is later munlocked or unmapped,
__munlock_folio() drops mlock_count from 2 to 1 without clearing
PG_mlocked, leaving the folio stranded as unevictable until it is freed
while mm->locked_vm is refunded.

[ ... ]

> @@ -235,6 +244,14 @@ bool need_mlock_drain(int cpu)
>  	return folio_batch_count(&per_cpu(mlock_fbatch.fbatch, cpu));
>  }
> =20
> +/* Can this mlock wait in the per-CPU batch? */
> +static bool mlock_may_batch(struct folio *folio)
> +{
> +	/* If unevictable, mlock_count is maintained so update it directly. */
> +	return !folio_test_unevictable(folio) &&
> +	       folio_may_be_lru_cached(folio) && !lru_cache_disabled();
> +}
> +
>  /**
>   * mlock_folio - mlock a folio already on (or temporarily off) LRU
>   * @folio: folio to be mlocked.
> @@ -253,10 +270,16 @@ void mlock_folio(struct folio *folio)
>  		__count_vm_events(UNEVICTABLE_PGMLOCKED, nr_pages);
>  	}
> =20
> -	folio_get(folio);
> -	if (!folio_batch_add(fbatch, mlock_lru(folio)) ||
> -	    !folio_may_be_lru_cached(folio) || lru_cache_disabled())
> -		mlock_folio_batch(fbatch);
> +	if (mlock_may_batch(folio)) {
> +		folio_get(folio);
> +		if (!folio_batch_add(fbatch, mlock_lru(folio)))
> +			mlock_folio_batch(fbatch);
> +	} else {
> +		struct lruvec *lruvec =3D __mlock_folio(folio, NULL, false);
> +
> +		if (lruvec)
> +			lruvec_unlock_irq(lruvec);
> +	}
>  	local_unlock(&mlock_fbatch.lock);
>  }

[Severity: Medium]
Does skipping the batch for already-unevictable folios regress
lruvec->lru_lock contention under the page table lock?

Previously, mlock_folio() batched up to FOLIO_BATCH_SIZE (31) small folios
before acquiring lruvec->lru_lock. With !folio_test_unevictable(folio) in
mlock_may_batch(), every already-unevictable 4KB folio now acquires and
releases lruvec->lru_lock with IRQs disabled individually while holding ptl.

In mlock_pte_range() (up to 512 PTEs per PMD) or faults on shared mappings
under mlockall(), or on AS_UNEVICTABLE mappings such as tmpfs with noswap,
this amplifies lruvec->lru_lock acquisitions and IRQ toggle cycles by up
to 31x and extends ptl hold times.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-some-more-=
ai-fixes-v1-0-e6449ef993cc@kernel.org?part=3D1

