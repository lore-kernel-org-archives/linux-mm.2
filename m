Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D296606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEq+HIGs
Received: by kanga.kvack.org (Postfix)
	id 34CB86B05B3; Thu, 17 Dec 2026 12:52:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 302626B05B8; Thu, 17 Dec 2026 12:52:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 216536B05BC; Thu, 17 Dec 2026 12:52:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8BC3C6B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:52:55 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 04EA91A03A2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:52:54 +0000 (UTC)
X-FDA: 85554220710.10.CA59D9E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 2FDA3A0012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:52:53 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mEq+HIGs;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797529973;
	b=p6VWc1KoQJ1fmXJ1SOw6yoANzvQglnncm3K36QQqTYPgU6BVJ3nk36BHeC5WVw3JtOpqUW
	ht/jxIDP+gc87TIq2ZP6KYbbQslHuiA3B/xVyp8jLJDSSchzQdyG3LxVdLnpe9YEwBEYUH
	juVwGQdbj71Tf9NvdvsoXdvjA+40vrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797529973;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K2Ex31YuUA8q5jJqzgRmEeURtjDWZeG9cQPx0JGvLGg=;
	b=O2yfQM/v/lHNEMfmBxHIVEcH8PL0KaEPGtntGhKKg9VAEFaUnR8pw3ZWNd0mG5t8UUOiga
	tBQ1CBAWzGI9UyLpZ9oCiDsrR1qX+pRxJPj+mMI6RTNypsOjZvlVW+/541Qsal/wxI7Mgj
	XQ6a96+oqud2sCVHDqR49PWsgL9UsrA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mEq+HIGs;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 269624046E;
	Thu, 17 Dec 2026 17:52:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01AF51F000D9;
	Thu, 17 Dec 2026 17:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529972;
	bh=K2Ex31YuUA8q5jJqzgRmEeURtjDWZeG9cQPx0JGvLGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mEq+HIGsSVkG/kNHaDDpRm3/5Ct4axY++G2ZMFWF10Aq2/xruy9wN6do6mvVu7xXO
	 MtSCqQC4qUkk6WoKBhdJMX97uuFTiQSdxEyV/2ySn+5tQdO0ofPpHfOhYUNbS9Wfpf
	 oot3NunEnd4lHTWxreFWUFf5G831DsNhJ7e9huzkqFy5yABV8tgej92URas0FYnGDj
	 V5dLR+Z07Kay4ujRxOo9x/MhbtajGPVsIdoWpL+cNGsDkI+ha6GUYpNZ9GyeF8Q0nz
	 mnFEILNV3qH4Lvlq4vNGxmthMHjmI4YAwLWdKBlpL3uJlu56780rdXAu+yjbTduo6O
	 QwEeBKG++NozQ==
Message-ID: <sashiko-outbox-275828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] mm/mlock: cap mlock_count at 1 for batched
 mlocks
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
In-Reply-To: <20261216-some-more-ai-fixes-v2-1-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-1-547e9a8dd805@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:52:50 +0000
X-Stat-Signature: wfdeu8fifpg8gwrgirbt1uoxqadku4jj
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2FDA3A0012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797529973-358109
X-HE-Meta: U2FsdGVkX1/qrphj56gA8Op/4ycrTHrsH7NbEVAqGVHi4NvoNLfE9I7fkXPgScJLyqhhXn6JfEAFiBnrh6VA4zENOhajKdBeu+LHNsuK3qyvQxg0eAZodIsWGu+3U8p8tbw3KXqnrAN48fzxep9l425vw+ZmMWsuv1R/fY+Zvs61hyq/raKG0zufWhe9c33ldnVTEhAiYf0UJ7COXuIJvMVstA52ICa7AXeRiGNNx01ria1mVGhcMqmVDurgZri/4EVGDb4+aImcazy9Qi92eWPCiyL7LH0TBw86Z2Jjy/c41+6h9w/Glta8VVS12VydwqQDLZt+QSgYBuoZjM12hnSOyRIRzMtf/MVOgQPa+MH9bKroZprZ8HWNqaCEAT+vGdzPzOxCAst6+hPRkJJjQX0/SGybpkkNAoZjgg5R+nRK2tYUodpT5nCVmsX51rrbzEAQJ2X0LjYkD9cV8IDb0bSK+AdtPukMHLHgevtfchKjLZU29W6hnROO5IcCmnKWIpS56bAu6kMNGRTmgMHh0Lr5y3GZokek4RddAUH+l/+ydYzxlkBllqVhb4Mg3lFSKapVqnB7YTneZdmr3tXdkNBDCiNg4T4TFTLwP88yOPtqz+aG9r2KA2RV0ZfjHXSw/Dv+65sqE8jHoixC4chNOV+soSuJFzyW/8KMehmVCdsw4lPWCVLKLxNCE03pyMAZxDGotGbAFpDQcbK0NZsnB1x0G5kIQGazarNUVgtwYwn2378dBNgwqghNmB3kNvsJr+IFQbgcn6LGkoAb6F595NfU5KGrtoBBZYDw1dhmg3clBP6kmS5JPTSEWvb3srEOwSaMZ67SxqhCnmb36fIlJBhaiDY+REDOvzDWR4rKoll3nFRxSwAOx+Ya7rSalCAjnjahcOF0mHHe9LYMALqtgfPGavGL9nUyFxSC/jZMuZyAsp2BFFOu6oVVw5yv3NBKnNn6K+vnGKRsmRdHwgu
 jIjRf6Qj
 vzBA1Bm2yz9Lpaw4trd4bTD78zWA2iEzM08ULOKgTT6GfmbZQy/f37UdhLmtAyOMND6MoPj1YPgmBwW98FdIZ39L0Fe2WOtGbhAsE6cWkY0A8fC++ceW3YRZvJxn2rvve+homrLo8IlAR/fVrJ0D7tTGAnp5Lfrh4jEPVC6G3cI6aLuc0PYA3fG2WUvwBcRpz5wOdcdzKcVGyzTDQlWZhv+cG0H+rsNZo10bJCHbOa/moucbt9bLrcfYuGPGbcZXBSX/Yn+PdTBgGtyZyg1bKgoGZR4CQJJZHeeWfv2p6CQsfxqx4rF/VV9djlA6BZTN09dV5RNHZyk517QgZpuF7fMMA666CgVq47ewjjJQKDliepRPxQs16oSLGNuwNU9gPQrncFbca7H61oS3gdt+8jdujrF7Lo+zvAvh+beOE40UIrpItjdHhvPid+oJ0Gp74bvnkqgINXYbiw/E8ws9MN7Fg/KhrDxLoxrSLkiMaJyeS2BB7nr1ogUZR6hfhNWkC09RK9qpEgZpdO/yy6EUVrcoyfz7SYOx+x/BG96f8/y7AQ7CeWvW0rFn0yw0Y5vo5sUKmq4q84hFCobmkjMCZYW/UhoBeBrEfhBgwYeo5+ZXP3HraGtpiGd3aZiCrwLldYdrpmql1+YcJ6cyPbg0ZOggGQ8YcTjwJT5r31tE4B5SyCCkCboZH9TIwL7ldhIVwv7dCEL+OjtAvMtuFKWDMck4CqJ/sAgE6HykYHSJ5qGHtrLUqHs+01spWfV6Zh9iHW7SoZYW9BMfqilVtu9JvcNEK2m+r3U98BJam/zSOqY6pCX4W3mKPM8za31P/pE0u2qBi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: missing release barrier before folio_set_lru() in lockless
  __mlock_folio()
- [Medium] mm: unconditional mlock_folio_batch() drain in mlock_folio()
  collapses batching
--

commit ad289dfa7b979de8a8cf45042ea93d3be046cf68
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

mm/mlock: cap mlock_count at 1 for batched mlocks

This commit prevents batched mlocks from incrementing a non-zero
mlock_count, bypasses the per-CPU batch for already-unevictable folios, and
updates mlock_count without taking lruvec->lru_lock when PG_unevictable and
PG_mlocked are already set.

> diff --git a/mm/mlock.c b/mm/mlock.c
> index 1c70a78293944..709253abbcb43 100644
> --- a/mm/mlock.c
> +++ b/mm/mlock.c
> @@ -58,12 +58,37 @@ EXPORT_SYMBOL(can_do_mlock);
>   * indicate the unevictable state.
>   */
> =20
> -static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *=
lruvec)
> +/*
> + * It is always safe to raise an mlock_count of 0 to 1.
> + *
> + * Otherwise a batched mlock may run after its own munlock, so undercount
> + * rather than double-count.
> + */
> +static void mlock_count_inc(struct folio *folio, bool maybe_counted)
> +{
> +	if (!folio->mlock_count)
> +		folio->mlock_count =3D 1;
> +	else if (!maybe_counted)
> +		folio->mlock_count++;
> +}
> +
> +static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *=
lruvec,
> +				    bool maybe_counted)
>  {
>  	/* There is nothing more we can do while it's off LRU */
>  	if (!folio_test_clear_lru(folio))
>  		return lruvec;
> =20
> +	/*
> +	 * An unevictable folio is on no LRU list, and having cleared PG_lru
> +	 * nobody else can touch its mlock_count, so the lruvec lock is not
> +	 * needed to count another mlock.
> +	 */
> +	if (folio_test_unevictable(folio) && folio_test_mlocked(folio)) {
> +		mlock_count_inc(folio, maybe_counted);
> +		goto out;
> +	}
> +
>  	lruvec =3D folio_lruvec_relock_irq(folio, lruvec);
> =20
>  	if (unlikely(folio_evictable(folio))) {
> @@ -83,18 +108,17 @@ static struct lruvec *__mlock_folio(struct folio *fo=
lio, struct lruvec *lruvec)
>  		goto out;
>  	}
> =20
> -	if (folio_test_unevictable(folio)) {
> -		if (folio_test_mlocked(folio))
> -			folio->mlock_count++;
> -		goto out;
> +	if (!folio_test_unevictable(folio)) {
> +		lruvec_del_folio(lruvec, folio);
> +		folio_clear_active(folio);
> +		folio_set_unevictable(folio);
> +		folio->mlock_count =3D !!folio_test_mlocked(folio);
> +		lruvec_add_folio(lruvec, folio);
> +		__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
> +	} else if (folio_test_mlocked(folio)) {
> +		mlock_count_inc(folio, maybe_counted);
>  	}
> =20
> -	lruvec_del_folio(lruvec, folio);
> -	folio_clear_active(folio);
> -	folio_set_unevictable(folio);
> -	folio->mlock_count =3D !!folio_test_mlocked(folio);
> -	lruvec_add_folio(lruvec, folio);
> -	__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
>  out:
>  	folio_set_lru(folio);
>  	return lruvec;

[Severity: High]
Does the lockless fast path need a release barrier before folio_set_lru()?

folio_set_lru() expands to set_bit(), which has no release semantics (on
arm64 LSE it compiles to a relaxed stset with no barrier).  Previously
lruvec->lru_lock provided release-acquire ordering for folio->mlock_count,
which overlays folio->lru.prev in struct folio.

Without a barrier before folio_set_lru(), the mlock_count store can be
reordered past PG_lru becoming visible on weakly ordered architectures:

CPU0                              CPU1
__mlock_folio()
  folio_test_clear_lru(folio)
  folio_set_lru(folio)  [reordered]
                                  __munlock_folio()
                                    folio_test_clear_lru(folio)
                                    folio_lruvec_relock_irq(...)
                                    folio->mlock_count--  /* 1 -> 0 */
                                    folio_clear_unevictable(folio)
                                    lruvec_add_folio(lruvec, folio)
  folio->mlock_count++            <-- overwrites folio->lru.prev

The delayed store then corrupts a live evictable LRU list pointer.  In the
reverse direction, lruvec-locked writers (__mlock_folio() slow path,
__mlock_new_folio(), __munlock_folio(), lru_add(), lru_add_split_folio())
also call unordered folio_set_lru() before dropping lruvec->lru_lock, so a
concurrent lockless __mlock_folio() can read stale LIST_POISON2 or lru.prev
bits as mlock_count and strand the folio as unevictable.

Using PG_lru as a standalone lock for mlock_count needs release ordering
(such as smp_mb__before_atomic() before folio_set_lru()) on both the
lockless fast path and the lruvec-locked paths that update mlock_count
before setting PG_lru.

[ ... ]

> @@ -242,21 +275,35 @@ bool need_mlock_drain(int cpu)
>  void mlock_folio(struct folio *folio)
>  {
>  	struct folio_batch *fbatch;
> +	bool first;
> =20
>  	local_lock(&mlock_fbatch.lock);
>  	fbatch =3D this_cpu_ptr(&mlock_fbatch.fbatch);
> =20
> -	if (!folio_test_set_mlocked(folio)) {
> +	first =3D !folio_test_set_mlocked(folio);
> +	if (first) {
>  		int nr_pages =3D folio_nr_pages(folio);
> =20
>  		zone_stat_mod_folio(folio, NR_MLOCK, nr_pages);
>  		__count_vm_events(UNEVICTABLE_PGMLOCKED, nr_pages);
> +	} else if (!folio_test_unevictable(folio) && folio_batch_count(fbatch))=
 {
> +		/*
> +		 * Count an earlier, still batched, mlock first so that this
> +		 * one isn't lost.
> +		 */
> +		mlock_folio_batch(fbatch);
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
> +		struct lruvec *lruvec =3D __mlock_folio(folio, NULL, first);
> +
> +		if (lruvec)
> +			lruvec_unlock_irq(lruvec);
> +	}
>  	local_unlock(&mlock_fbatch.lock);
>  }

[Severity: Medium]
Can this unconditional drain collapse per-CPU batching under concurrent
mlocks?

When multiple threads concurrently mlock() or fault a shared file (via
mlock_pte_range() or __folio_add_file_rmap()), a leading CPU sets
PG_mlocked on folios buffered in its own mlock_fbatch while PG_unevictable
is still clear.  A follower CPU hitting those folios sees first =3D=3D false
and !folio_test_unevictable(folio), drains its local fbatch without making
the current folio unevictable, and then queues that folio into the emptied
fbatch (nr =3D 1).

On the very next folio in the scan, folio_batch_count(fbatch) is 1, so
mlock_folio() drains that single folio immediately and repeats on each
folio.  This collapses batching from FOLIO_BATCH_SIZE (31) down to 1,
amplifying IRQ-disabled lruvec->lru_lock acquisitions and folios_put()
calls under the page table lock by up to 31x.

Checking whether folio is actually present in the local fbatch before
draining would avoid collapsing cross-CPU batching while preserving the
local double-mapping behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-some-more-=
ai-fixes-v2-0-547e9a8dd805@kernel.org?part=3D1

