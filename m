Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 685B2606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHLOPrO+
Received: by kanga.kvack.org (Postfix)
	id 1DB6B6B0660; Thu, 17 Dec 2026 16:11:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B2C46B0661; Thu, 17 Dec 2026 16:11:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CA2C6B0662; Thu, 17 Dec 2026 16:11:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CF8336B0660
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:11:31 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5AA938043A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:11:31 +0000 (UTC)
X-FDA: 85554721182.09.74C8076
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id A8801140012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:11:29 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JHLOPrO+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541889;
	b=BN1wGlCR6KimKBivG+FYc0kqbHYVPACgEG+RWOEnk/TKJANBas7xsc+9OGDCiz+M0QYM1T
	59vaNDgy6gQlEw59L36Fbhi8pWKKm7rJ8ViKgGWORxDltA84dlXtG4UZJiaXeTa2hzWLCm
	xWo5WzRzg4bnyi7i5beiK9vUzCdnlxQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541889;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0eUbH9dxX7qXUlxBoy7Md9dfUW/PX1evNEufgB+Vby8=;
	b=PHKecE/C7ARkH7iPkIriu3UUBjp9YbAtlYZen+H28W9OWzLXEy5NJyU+Jqu9PTUpB1uaGD
	U3Yj1xzg5Cd11lGCnUfxc5ZzExSL7wXArjaLa4koKyELHbWi7I9FlirCbAz68Dr+y5de95
	XLBmFTYc6DG50VV6pIxyIqGJM0xNisY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JHLOPrO+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9DF5605D3;
	Thu, 17 Dec 2026 21:11:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04661F000D9;
	Thu, 17 Dec 2026 21:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541888;
	bh=0eUbH9dxX7qXUlxBoy7Md9dfUW/PX1evNEufgB+Vby8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JHLOPrO+TaaoBllFcbSBxd9jryuwG3Mdl13P1GVCOJAMbXYgEzdWmVcuK9KMRV8bH
	 UIwxwAjaU0aAa3PeGMRW2wmMQQ43kkBVashRxkZKiuXVzfiHVxkzTdcdgDF0ta6Bx6
	 vSRyT4bHxHET9UZCQX4juO7ucHugY2qm/NXe9VYIvz8i+G5g9qBjrx9vgqkD9aQLs5
	 tiG9u060KYNVOyJzsuEv4rl6pFNW29KPPdKRBFr1QkEX8p8cobZkzjclHDNgAKzzCc
	 rmWUXK7x0mC34K8KURyqL810p3xHLoWFKUPtchjw4KkfeefkF4OfSMBKQ4hh+JZKhX
	 H8StDlSdjCjow==
Message-ID: <sashiko-outbox-276225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 1/6] mm/damon/core: publish report queue slot
 before advancing tail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-2-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-2-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:11:27 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ai3xb3uspa46zr4bctfbtzq6q1h6eoba
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A8801140012
X-HE-Tag: 1797541889-61616
X-HE-Meta: U2FsdGVkX19zNYfMLogjH1S+609MOzWhag46x9L4ORvv817HR6sauEUtMhHncu0Pjubv9/AxKi0nHtPKWPJxMXeMcdUHf4N0xUridKUylK/W1SayIomVy2Yp9S6pa9flzodxmVVPyqpiKQ0YDKIAPUjecB41/g0Jxm+aJnNXSxwKuezKD5ReJqTXXfq4leD3C1sVY6rPyozT3N1eXv5872Zrdyi8iCl21pexf+DejXLyE6b5T1EoRxi+DbXDyLtIgGbGNj7qVWu3qsUQ4urBtp7EtqJyPrqMJ8DPMh/RdQ4zqvw6sME35p+snY/hLEnAhFlsN4ukgIVPcfNVn3c/GkbtKXbZtSJ2uaQlOhFr4IeWzijgRaWYqOrzn733t9WaOAnSkqverhrtSeRcy2yBB80gkxKaY/mvmNVdqcGuvyfU0bt5WLWs8QmLa/idz3wC6UB/XaxJf4kqPVZ8NrSDyd95gFvna++JG1jtVEnfrHhLahJRfWNd6z5d0xkTv4plqehjf1VizyEYkTMj7E9BwF9aYxSrbhpZ9RxBKfshR6qdrERNApI1HbFpItS0t4Qip3qFYkCYnkKydGcwSMQFcsTzwWik3kJAlJG3txpto66HS+gZGTD/2AF0eDYD5RsJACC+yXhSlYZC/E37fbk7ibZSMwmBHWBAvaE9yM0GNnAdfYXVWih3/rVbNpnfO7EW4VK2DQ3z9LuQ4JOK/L4ojk4pUP7adOt09N69DHoD+Qs4v06C2foZ/B/qjwhEajYYsfkhOYo3xyzBQAVk58HwtXg1h100ojg5aCDyHLHEOZWty4I85JZw6H57QI7s0/6crm3WwprA8xmVjoZP6S2zGI4lymxjdXstCsDlYO0lfBtqtd4EXqADuPIboa0kKLZRl6lT8Y8yr7UMqeC4OF9ih0uoFSp9+E+0s9PxvRKtpDxmmCaf9LEh/sQheM19AgEj9TiYRTEzsRXYnrqOxpU
 YxfBxZ4H
 4Uy2oxMkCX5JMMMmncmbYt9e+bBcGlRz/E9yoHt7frv2kES7L3oEj2vHr8bW6pGurqKog00rzVL1yRZTH8xARZTC6zH0f0xXthabPl1brkArGxJ8Ac9mmfHbeJiPxyEcQjQOvdV3VYuCNwqFTuMb8VpIxukD1lWUm/5PZy2kAMFNAADFIbxPSoGcS8lGX1COFq4Qy3wV0/Z9kuP0Puq5C47zeFOdGYMrJ+I9jgMPIuS1RMn8ZBugFGXM5Uu2bOV1OYv4EcJJyuU5MKNHSutFm+j4pnh1m302U3Gy0m9logcStIjPCHK9sjZzPkQJdXH5dQO+gylAy7sN0GSDu9XkY/ez3URHDYJlO2uqGiEmoBCvpXQuUo/bT1blZxSGIs6oWWAaGeIL8iNgpc5sIbRm2odAGusNZ3xiNFmf8bP0beC5kRU0z2zL0Shn9BxunzMvva39WBMKNf2vVNhY8/QgiRSpQD6Jb41sz/zKqC8BLxO5moMhslo94sR/DkkWIlmSFt4Xfg0kfUYqxM+aI00et9CXQnHUDZqhFNZ5u+22rHLdLZrQrON7U504zTbBjzCCZWDkkzK5a5akcEnWfhpLryg5jFGQhwumUcFvoDnAimk8KTojDOeLf8VoX4+clKeeWdm1LyLUH9P1cwWtSRw3r264kZU6zIQLqH1hyEiI5eTHJLP6SJdia6Xyyofgq5rgRcF5RUSS7O7n7D6OtZS7hejAE6rwTYw/paLtvtyPxCiNkACH6uCOfz2jIZ+RQctDQtJwBsy6LbLSBiDNWAOiXCWE0DQ/Wo8a/vJrWNVuT9YhCj6b0DKP0zDYh3Mi91NyCAZX9hT/lJZNyzhtQZv6EiFpN0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/damon: queue->size guard fails to protect NULL or uninit
  reports
- [Low] mm/damon: missing Fixes trailers for report queue concurrency
  bug fixes
--

commit 9cde8357f694f0ab75b173e9d16cfd4236d1ef0e
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

> mm/damon/core: publish report queue slot before advancing tail
>
> damon_submit_report() stamps report->jiffies before acquiring
> queue->lock and increments queue->tail before writing the slot, while
> damon_report_exist() walks backwards without a lock and reads the slot
> fields after read_seqcount_retry().  Once the ring wraps, a concurrent
> reader can start on the oldest slot being overwritten and stop early on
> the stale timestamp, or observe torn fields if the slot is recycled.
>
> Stamp report->jiffies inside the queue->lock critical section, write the
> slot inside raw_write_seqcount_begin/end(), and advance queue->tail
> with atomic_set_release() after the write completes.  In
> damon_report_exist(), read queue->tail with atomic_read_acquire() and
> snapshot the slot fields into locals before read_seqcount_retry().
>
> Also return early when queue->size is zero so callers cannot divide by
> zero before queue initialization.
>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

[Severity: Low]
This fixes concurrency bugs in damon_submit_report() and
damon_report_exist().  Should this include Fixes tags?

  Fixes: 00ddb525d45b ("mm/damon/core: introduce damon_submit_report()")
  Fixes: 9a4b9d065801 ("mm/damon/core: use damon_report->seq from damon_rep=
ort_exist()")
  Fixes: 69f4e0096203 ("mm/damon/core: make report_queue->tail atomic_t")
  Fixes: a0785a457720 ("mm/damon/core: make damon_report_exist() lock-free")

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index f0506aa22b28f..911d7737c7b5b 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2710,21 +2710,34 @@ int damon_submit_report(struct damon_report *repo=
rt)
>  	struct damon_report_queue *queue;
>  	struct damon_report *dst_report;
>  	int lock_old_val;
> -	unsigned int tail;
> +	unsigned int slot, next_tail;
> =20
>  	queue =3D &damon_report_queue;
> -	report->jiffies =3D jiffies;
> +	if (!queue->size)
> +		return -EINVAL;

[Severity: Medium]
Can this guard (and the matching check in damon_report_exist()) still let
callers dereference a NULL or uninitialized queue->reports?

damon_init() sets damon_report_queue.size before allocating
damon_report_queue.reports and before initializing each slot's type and
seqcount, and it leaves size non-zero if allocation fails:

mm/damon/core.c:damon_init() {
    ...
	damon_report_queue.size =3D 1000;
	damon_report_queue.reports =3D kmalloc_objs(*damon_report_queue.reports,
			1000, GFP_KERNEL);
	if (!damon_report_queue.reports) {
		pr_err("report queue alloc fail\n");
		kmem_cache_destroy(damon_region_cache);
		damon_region_cache =3D NULL;
		return -ENOMEM;
	}
    ...
}

A caller running after an allocation failure, or concurrently during
damon_init() (such as from an IRQ or NMI context), sees a non-zero
queue->size and hits a NULL pointer dereference or uninitialized slot
fields.  Publishing damon_report_queue.size with smp_store_release() after
the slot initialization loop completes, paired with smp_load_acquire() into
a local variable in both functions, would close both the error-path and
ordering windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D1

