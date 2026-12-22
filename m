Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55889606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 22:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVdA6VXJ
Received: by kanga.kvack.org (Postfix)
	id 61A2B6B05B4; Tue, 22 Dec 2026 17:03:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C3166B05B5; Tue, 22 Dec 2026 17:03:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B2616B05B6; Tue, 22 Dec 2026 17:03:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 27B7A6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:03:35 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9674CC14C1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:03:34 +0000 (UTC)
X-FDA: 85572996348.05.612BD58
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id C53FF40006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:03:32 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YVdA6VXJ;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797977013;
	b=PWmes2MzccoK2d7koO5jsucS7n0wnuwhqNUazkLj0VjqUn24XfHFYa84eevFGWlfgA5ZZA
	V/6oLmZp804ASD9D9srChgBSoZfqKdliorzmT4qxK+zCtUGf6I7MkATuoEcgzkNtd6IYtT
	OZP/bg4wSfIq544nt2npCr4ujJ9QZO4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797977013;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PRjl3tI2450PnR+a6F+8O3Ybhh1SiDi5urNRxizkPug=;
	b=5lJsYk333NOLWdnVES5M4REqATiXyaH21w3AwfoVGTA6VM6c5UTELWQd2+1/lAASEznu6U
	YFpFdQM7SnpdCI5oAbzbkavv3LXVvw4SiFRqxNfQVpR/yQklQNhctXDg+uXMQnDO8mNKaN
	P2aJANG4faL5c/EstdpO6BkfYNZs64I=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YVdA6VXJ;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF6DD4467E;
	Tue, 22 Dec 2026 22:03:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13061F000D9;
	Tue, 22 Dec 2026 22:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977011;
	bh=PRjl3tI2450PnR+a6F+8O3Ybhh1SiDi5urNRxizkPug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YVdA6VXJNZYVs40CcyLBcIrSeELgjNw1deUez2DTqvAjskxCZKjz7mMqHQLL9YFpk
	 S0lhqjWEDYiOSSc4HSww3yhDY5VRVjMrd70lFypf1499H2iVCwrLwNYaYMixnvdyAt
	 kAC3pwHHpQ9uSCWRtPI3hpG5YSjuoX4j8chvob8hRFokPddrVLA/1aNy5pZfeS7I16
	 DtEgfVWTBhIBb465ihENqTjoBLn8M3GDlIHeOBjnDqo2cwT0H1ss8io8jEPCQ8p8bx
	 C0+7nGY4dJdOjzXK62FLJgfFis/EKO5GWe9w6JEmDjK33J3kXBM+LQH0yQK7MdOtqe
	 A9AWuHgWWEZnQ==
Message-ID: <sashiko-outbox-285070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/filemap: queue non-exclusive folio waiters ahead
 of exclusive
Reply-To: sashiko-reviews@lists.linux.dev
To: "M. Grove" <mgrove@airmail.cc>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>
In-Reply-To: <179789045501.842117.5512830944167265831@airmail.cc>
References: <179296822701.680532.8543194155713536453@airmail.cc>
 <20261029194048.5faf664d805bff08d3001e29@linux-foundation.org>
 <179789045501.842117.5512830944167265831@airmail.cc>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:03:31 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C53FF40006
X-Rspam-User:
X-Stat-Signature: 9d7p7eefkznct4i8814rfpw136cqnj1k
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797977012-742628
X-HE-Meta: U2FsdGVkX1+ffMNFcAeCzol8EOxhCnSn/Q9Zu14jx9yCMpzvgvzU2KxIHXXj/gcva4k6U55OF1qrYeeQCv1UgE0nBhcCtc+0DU25VRwLJgt7Yy0mx+ZYw+lY74KVOpd67WFW2zIL+NKMssfRZooNrNZxE37BlAdNdRuRAvVSP4uWPF0Pc+DbZbO4ztoq/Lpg/gGCspyCSE3FR3rmx+lyn4EbA9Xxox79aHXO4UlIH5Ukn4sdsOF+958ZFTjlhBDLDicT2YDmj1ckdCYnvI3FfAvSN4TB8dLUfqZAPEZiZTMvybfcoLrYc1wrQacfK2Nej/vb9nmUMdG3qKkAGTT1pczSd7vQppPdpOmXur6Hm5nG/xfe99cnCSIOApfHe3Rk86RnGtnSMSK5YzPBQPHxulTavFPoOb0cW74nsu3HFQCbPRkMBGspgZx2QMFKU6fBLV1ZeCJFijLG7dYTd5mhlWE3G5Pm6QweK1Ha5uKyLN9S56T7lMSc3v/HtLRI01aBtE5eIYdH8IVKpidcLFBJ5trqJ35afVQIQC8VWTjBI5wfern5D0nFR0GFQCTMT8w92oHLhMXiqnE47O946Q3LdoaPDbet3m6V8u7g6W87A/fUn2rsFU4SwahnMIh3v5f4znD8enkdRZArY2h1x3/5lb+dTC2RP2r6KpYdoGsNsJjdxvgpP4RjBfJi6xb1dzIbiXFlSkvyPbEynv/F5PBBiVtZBK7AXQIonDSxMdSvbsciNJgit6a+POeMgWheoDFdVVF2Nq97Gfz0Z0gKWsLcogmHJaSBhzcRZc9K9ucL9RTTrNKMY3LzWtny/PFiE7zf6VQ6QUdH0EyM4gOkBu0ptw8lFrZC4LtduCVgTfQmJj0x0Lh+BFm9DScfgYs7K+LI5gGxO0hyNbnWot5vXEvQUpSy7TQDV+9RQK7f58i2ubZW3UZk+BGr7DkaBYKrVsKPqCXSj9tYyhmNEbNBB3h
 +HrcSD29
 mRbEvc4K2ET44/jlQGmef2jEPBertk06IQ0b3dbwQiQNAf4GxQALdpw0mn5JnmZD3oLKK5Q9DTX+ZoYp89HHpyz4mYluiS7D62FO/oF0hHkKwX3W6XMD0W3dIl4DpDt9SgOMLDqzL9n9zHJt1lydkUqdu7Z95ZQVxzETophLxPNnepmFhh0h+xCuLtBjEzqyjTVBaqLCPq7YkSvFwPvYn6KA2LqhY0knnBe2PiglYLlgB7gzbGWJyCzUM9MD2+nb+s7EYuIZ+omNrhpXgC7hvjQSegpFYRPi7I+LYmhNzD3Pg1kTTzp15EsXCP6iqzKO9n+t620i1yn7VkiU1FE8AV/lCquRIVbbywkhT37miHR9YxTHugiznikOeS0ybmIX5a0ahX9Fzs7vzEN8RULYaBxj8VxVyMRdeP6J8tMVrpK5pg1TxTPVy1Mpmudqbd9Upt8NEanrnnuPkHXIQLHcI8kVecmYnDsUQ4hE3ExEc80ebU/mDq3MGeVyU01o7KxPLIOYvvYZCQHCfu4gjZxTHoBRVpPRO9KQ4R9JbFa/UABctqHLTa80E6w/jYWYFp/EV6F5srE2QbnahwLJEp3qr8sENFRJeWS2bbfFYV80ibc8mRxd/3nmE/LHlIyAUpe2kk1YeqS82ufoU1Izh2UH/3DeaDUCCF0IKHbU7KoGPS0+rUQ9XZZFOzvgmw7p1KInsmDzNmMgjFmAgx24YuykQYfaPiouolEPdKVXgOruDKRGFO5HDNG9ZwInxPRuh97lXMQtki7BMVgfT3xs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: head-queueing non-exclusive folio waiters breaks fair
  handoff
- [Medium] mm: commit message and comment misstate folio waiter wakeup
  behavior
- [Low] mm: __folio_lock_async() omitted from non-exclusive waiter
  change
--

commit f779750de9093232384b972defd440b32a45e362
Author: M. Grove <mgrove@airmail.cc>

mm/filemap: queue non-exclusive folio waiters ahead of exclusive

This patch changes folio_wait_bit_common_timeout() and
softleaf_entry_wait_on_locked() to insert non-exclusive folio waiters at
the head of the waitqueue instead of the tail, keeping exclusive waiters
at the tail.

> Fix: keep exclusive waiters at the back as before (they keep their FIFO
> order and are still woken one at a time), and put non-exclusive waiters at
> the front.  Then the wake loop meets every non-exclusive waiter before it
> can stop at an exclusive one.  This is done at the two places where
> non-exclusive folio waiters are queued: folio_wait_bit_common() and
> softleaf_entry_wait_on_locked().

[Severity: Low]
Is __folio_lock_async() a third site that queues non-exclusive waiters on
folio_waitqueue(folio)?

filemap_update_page() calls it for IOCB_WAITQ reads right next to
folio_put_wait_locked(), with wait->wait.flags =3D 0 from
io_rw_should_retry().  It still uses __add_wait_queue_entry_tail(),
leaving those io_uring waiters tail-queued and contradicting this claim.

[ ... ]

> diff --git a/mm/filemap.c b/mm/filemap.c
> index b529d7511cbd1..d34d00a2ee26e 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1295,8 +1295,18 @@ static inline int folio_wait_bit_common_timeout(st=
ruct folio *folio, int bit_nr,
>  	 */
>  	spin_lock_irq(&q->lock);
>  	folio_set_waiters(folio);
> -	if (!folio_trylock_flag(folio, bit_nr, wait))
> -		__add_wait_queue_entry_tail(q, wait);
> +	if (!folio_trylock_flag(folio, bit_nr, wait)) {
> +		/*
> +		 * A non-exclusive (shared/DROP) waiter must queue ahead of
> +		 * exclusive folio_lock waiters: the nr_exclusive=3D1 wake walk
> +		 * stops at the first exclusive match, so a non-exclusive
> +		 * waiter behind one is never visited and never woken.
> +		 */

[Severity: Medium]
Are this comment and the commit message accurate in claiming that a
non-exclusive waiter behind an exclusive waiter is never woken and can
sleep forever on an unlocked folio?

When folio_wake_bit() stops at the exclusive waiter, wake_page_match()
sets key.page_match =3D 1 while the non-exclusive waiter remains on q, so
PG_waiters stays set.

After commit 8ccb6ded6a47 ("mm/filemap: don't lose a folio lock wakeup to
a signal"), the woken exclusive waiter either acquires PG_locked (even if
signaled) or another holder owns it, so the next folio_unlock() wakes the
non-exclusive waiter.  It is deferred, not stranded forever.

> +		if (behavior =3D=3D EXCLUSIVE)
> +			__add_wait_queue_entry_tail(q, wait);
> +		else
> +			__add_wait_queue(q, wait);
> +	}
>  	spin_unlock_irq(&q->lock);

[Severity: High]
Does head-queueing non-exclusive waiters here (and in
softleaf_entry_wait_on_locked()) break fair folio lock handoff and allow
exclusive folio_lock() waiters to starve?

An exclusive waiter escalates to WQ_FLAG_EXCLUSIVE | WQ_FLAG_CUSTOM after
losing PG_locked sysctl_page_lock_unfairness times (commit 5ef64cc8987a
("mm: allow a controlled amount of unfairness in the page lock")), but
remains at the tail behind all head-queued non-exclusive waiters:

CPU0 (unlock)                     CPU1 (page fault)
folio_unlock()
  clear PG_locked
  folio_wake_bit()
    spin_lock_irqsave(&q->lock)
    wake_page_function()
      wake head non-excl waiter
                                  __folio_lock_or_retry() wakes
                                  fault retry -> folio_trylock()
                                    steals PG_locked
    wake_page_function()
      tail WQ_FLAG_CUSTOM waiter
      test_bit(PG_locked) =3D=3D 1
        return -1  <-- handoff aborted

Because non-exclusive waiters keep inserting at the head, a stream of
concurrent readers or page faults can repeatedly steal PG_locked and
starve exclusive waiters (writers, truncate, reclaim, or migration)
indefinitely.

This also reverts commit 3510ca20ece0 ("Minor page waitqueue cleanups"),
re-introducing O(K*N) thundering-herd wake-and-resleep storms when K
exclusive waiters and N non-exclusive waiters contend on a folio.

In addition, folio_wait_table has only 256 buckets shared across all
folios and wait bits, so head-queueing places long-lived PG_writeback and
PG_private_2 waiters ahead of exclusive PG_locked waiters on colliding
folios, increasing IRQ-disabled q->lock hold times in folio_wake_bit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179789045501.842117=
.5512830944167265831@airmail.cc?part=3D1

