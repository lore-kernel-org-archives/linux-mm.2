Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E34FB606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ns4rq7ps
Received: by kanga.kvack.org (Postfix)
	id 193EE6B07CC; Thu, 10 Dec 2026 07:14:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16BEF6B07D0; Thu, 10 Dec 2026 07:14:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05A856B07D7; Thu, 10 Dec 2026 07:14:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D06826B07CC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:14:58 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 61C861206BF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:14:58 +0000 (UTC)
X-FDA: 85527967476.03.1F628FF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id B55E740007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:14:56 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ns4rq7ps;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904896;
	b=z9uCoYc7wkW9Fjr8Yh35kDbF/syKQxL994/cZd9i4mwoGjV/D02qm0jyw0brizRRJH4ne8
	IalvdpQR4hZ7YezHQcP6ap6xjptwr0p3BUTWBc+1qFS4BF77M8WuwO112ckGG9P+EqgEvS
	qTyC1Eyl8RZ+jzi1EiuTn0CMqmA5g7U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904896;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RLjKb7aDj4Fj/q535TSWleRE+31HDg6PAY0vvdQt1+s=;
	b=NOn0D1EgGa8dF2lGlwx3SCBxElVCdwzgYEHNKnJuT/KnC5OL6GKJ29kTLl5CVkOhgzrpGR
	sFhnHuXZh8hBQu4T6lgng/tRae0rUs9WSnBDCorVFCWhNKnFverHo13LJzQbqzCxX7tm1F
	xRYQdem8hO6u7zU0gsx351Kjzx67ZKk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ns4rq7ps;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4805E61941;
	Thu, 10 Dec 2026 12:14:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E65E1F00A12;
	Thu, 10 Dec 2026 12:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904896;
	bh=RLjKb7aDj4Fj/q535TSWleRE+31HDg6PAY0vvdQt1+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ns4rq7psqCgCbIMQvVWhIPMT8LFMNjpPY2XzCTZJCgB7SWIlTjULe2RbLH0aESROj
	 ZPaB2lwej/AbNb7V7n8JOIf4jGEiy5zdDv4Psw3vbJaHtkHreuyPrF2ajaHKmCFHhj
	 xW4kzLLO8V+48juBK/y+MNT0uLPTRrbFjWUYGPxOWvDjK/RsXoTihRMDDvbqi4oDpP
	 91/zn3ZwyFt5VhBBOk3cR+97xRACm3n6PS2CBJHodF8VzpUGJHPS0QmPfBvmEWOQ0P
	 Hs19IZjOIQMR4pDiYNYPbvW6IzFZEwo9d8W0mikqBhgiELAVDTr9N/GcPUjGlY0mNQ
	 9gxKHFump67Jg==
Message-ID: <sashiko-outbox-261005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/page_alloc: keep IRQs disabled across pcp refills
 and flushes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261209121436.2496758-1-joshua.hahnjy@gmail.com>
References: <20261209121436.2496758-1-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:14:55 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B55E740007
X-Stat-Signature: 89cifad3inxmcgf7dnbu6b86584ujg3q
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796904896-20633
X-HE-Meta: U2FsdGVkX18WT+6tmEXZDN9lDGh3cx1bmmY3dTGW0V355EBUilTDjIDFj8BqV04neT6QvwGYuE8Adxdq/rZsd1I1314sxQ9dmbIIrjoEgytNsHMeq0x/4Oo0gNG3m/+HJUdnW9voV3DWVne2p2j0MWYH2cwuUXPO7HJYsXRIzPSeIKnmpUe4UlQCtQPTnRCJmRy/n7ZiHjE6ICcbHkmQkq3VFe4tRmmOEC29BXocBlPQL0zK+LyzJ1vNFI9uYDC+rmrObvvoZ8wB1q3yh9CkaLmx9S1O4x5rfY+7kVDSLuSxLgDWmTT+zHscsHTvwuV3a0d615uN0U0Aku44e7UxTqqTfW6nmQ/Wz5hrQjL/7Q4IQVV52H5DUz3stgopEaHyZsOt8Jb09dw6PhgLkaMQNIpQEEMu/aK3Z5+GYWRXg8JVi76Nrwf+hx+lKLMLdJdN5YKvtcbmOgw9RZ9rS/QkuEy9QzAc/UgCPG2OkAjh55yBInEQga43OfkUCY/u/nGUUritcnc79yMiqZc0BwG/xhaEI8NKWbdehaITUJHyj90vVxnkH0AqZEH6iZ+fJoeKgIVDVl79wheZ3fd2jA48fSAVTl8jTH9705D89Z2uz6LAcTPVnh1HfvjFQBmAbYk6ejfAbAH0KNNOFEjsc7zdH2VRLH+pldNSTIt8fsW8WXykC5yCQ3MP62s5GCYipyTwMwkLY2SG3/TH+3yhZ8ylAecxs/e47fqeKuGYLM9sq/a5ZaJmpEaDavP2HsaJIWBYwONlDAnVtV0PKftTIo3eyX/Q//fuCljMECTZn0LRE/hun3PDIhihsH97nlyn4p6Uhr9CpNhdFdqzKsa+aZhGEO5r+/raWAsrcYC3x8ocWj4NscG05VBjH6VOPAsorw6ifkqSsEQ4KbW/B6nuP58aQfl6WsyP3exgCBDUZLQYvpS5F5N08UvSydyNbwn10nvSsdS1TmuH1Fbl6IGbHcX
 DR5i1mGT
 5qOzROIFXr4g5wXt17xxdlBA5a+CK5KWjWBVhGa+9SIn755HwKxRjGmlql6P6aF7zl6tKRPCBAfEh5ZYv45iCToxyYkdZ3Ms+DzU79P+V4q6e2NgrEvXlAbvH3DQxJewKJ2nHqfKt/KW62r2iXvaRzAVBPa9LHbAhwqT6OezrbdKbUcGOqLfEiqKp1tx8AjhIJBHJnhWlhZSADm4HSLb1aHgWgO6GDvMpwm50kungmWSkq9eFHL0m5U1t7qEegdQ4NcnFjJ+h1UPrYc3RQKL1zpRiVJozn+Q6mTOe77L6SITujwYYYzVCXec+OTjVEM7HpFsoLVAHFoGalv+wlxc2crhnHGom5EBao5hlevpCM9dI6KXPtHrSC9zaxZWwte84fCVJtbfz6xSXrFuwVISgR//JXGo5t4G/uRQmEqfF54ZJd6Vlcu0wEF8XGhcMGxn4Yf8tEPJrYdzYVBfDESkzF2TtMXmtcLEd0+X9XhcNg51pz61V3jFQkr9fmDBPkmGpC5rWhNJiLpH1fho5roe4qTTrI1v9N/AxQUBRF5KkQwk0c1Q4sDZzIwQSY0n9aVcc8BbaNadFnuIKPceR98yY8EU+/QQeHmHdihbyvSa2nfgke0Y4nZDKxSR8oCcAaZKlTSj5l20+8W95t6vcRA21pxIaVkZKnwwm1Iwedxih87zX6YLNLsawYyudg2vtWpeMhmkZSbggMyKBvZ4ukL+1SujUsFKDoxy5kRChWzSA8YtRTld+0FAu94NWEXEgmGUiaNVicgvcIokHlZmwCeLoYAdpi9J+T89hY0MCQn92RRrxyyblw5z4adaKK1vVJjeaJAT3Lu409SRXIhTmISvoU5rzbQ9LgJD0hjUZzpx3OBdIv7itFCMHWSjqvG87feHpBWDXc9nfOIpccl0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: free_frozen_page_commit() breaks high =3D=3D 0 invariants via
  relock
- [Low] mm: rmqueue_pcplist() relocks with IRQs off for ALLOC_HIGHATOMIC
--

commit 26fae14f1e3f228032772bab36fb5c5d89d5e64c
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

mm/page_alloc: keep IRQs disabled across pcp refills and flushes

This commit drops and reacquires the per-CPU pageset lock with IRQs
disabled before PCP refills and flushes, and disables IRQs across nopin
PCP drains so that interrupts do not contend on a locked PCP and fall
back to zone->lock.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..b5a09f92be5ce 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -2903,6 +2943,8 @@ static bool free_frozen_page_commit(struct zone *zo=
ne,
>  		return true;
> =20
>  	to_free =3D nr_pcp_free(pcp, batch, high, free_high);
> +	if (!pcp_spin_relock_irqsave(pcp, &flags))
> +		goto out;
>  	while (to_free > 0 && pcp->count > 0) {

[Severity: High]
Can dropping pcp->lock in pcp_spin_relock_irqsave() break the high =3D=3D 0
invariant that a disabled or boot PCP is never unlocked while non-empty?

After local_irq_enable() in start_kernel() and before
setup_per_cpu_pageset() runs, all zones share boot_pageset (high =3D=3D 0,
batch =3D=3D 1).  Because page is already queued on pcp->lists[pindex],
unlocking pcp->lock with IRQs enabled lets a local interrupt see it:

free_frozen_page_commit(zone_A, &boot_pageset, page_A, ...)
  list_add(&page_A->pcp_list, &boot_pageset.lists[pindex])
  pcp_spin_relock_irqsave(&boot_pageset, &flags)
    spin_unlock(&boot_pageset.lock)
    <hardirq>
      rmqueue_pcplist(..., zone_B, ...)
        __rmqueue_pcplist(zone_B, ...)  <-- returns page_A for zone_B

An interrupting free from zone_B hits the same window:
free_pcppages_bulk(zone_B, 1, ...) pops list_last_entry() (page_A) and
frees it into zone_B's buddy list.

The same window affects zone_pcp_disable() (used by offline_pages() and
__page_handle_poison()), which sets high =3D=3D 0 and batch =3D=3D 1 so fre=
ed
pages are never left on or allocated from the PCP.  A local interrupt
can allocate an already-isolated page from the disabled PCP.

If a remote CPU holds pcp->lock without draining (such as
zone_pcp_update_cacheinfo() during CPU hotplug), spin_trylock_irqsave()
fails and the flush is skipped.  Since nr_pcp_free() returns 1 when
high < batch, the page stays stranded and livelocks offline_pages().

[ ... ]

> @@ -3398,8 +3436,14 @@ static struct page *rmqueue_pcplist(struct zone *p=
referred_zone,
>  	 */
>  	pcp->free_count >>=3D 1;
>  	list =3D &pcp->lists[order_to_pindex(migratetype, order)];
> +	refill =3D list_empty(list);
> +	if (refill && !pcp_spin_relock_irqsave(pcp, &flags))
> +		return NULL;
>  	page =3D __rmqueue_pcplist(zone, order, migratetype, alloc_flags, pcp, =
list);
> -	pcp_spin_unlock(pcp);
> +	if (refill)
> +		pcp_spin_unlock_irqrestore(pcp, flags);
> +	else
> +		pcp_spin_unlock(pcp);

[Severity: Low]
Does rmqueue_pcplist() need to relock with IRQs disabled when
ALLOC_HIGHATOMIC is set?

When list is empty and ALLOC_HIGHATOMIC is set (e.g. high-order
GFP_ATOMIC allocations), __rmqueue_pcplist() returns NULL immediately
without refilling or taking zone->lock.  Gating refill on
!(alloc_flags & ALLOC_HIGHATOMIC) avoids this extra relock/IRQ toggle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209121436.2496=
758-1-joshua.hahnjy@gmail.com?part=3D1

