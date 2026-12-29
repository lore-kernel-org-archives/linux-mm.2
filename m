Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41931606A68E
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 00:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nezRgyXg
Received: by kanga.kvack.org (Postfix)
	id 4CA296B05B2; Mon, 28 Dec 2026 19:35:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 499A26B05B3; Mon, 28 Dec 2026 19:35:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AF326B05B4; Mon, 28 Dec 2026 19:35:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 07F486B05B2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:35:34 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7309DC0451
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:35:33 +0000 (UTC)
X-FDA: 85595152146.23.5012F07
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8D383C0012
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:35:31 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nezRgyXg;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798504531;
	b=zvJMMvvdA2FxUmIgmJjExX0ET5z1/JuVzydMtKN5O4HeI/jqZN3jrp9EtAg3WZhzhOd4g9
	BgMSLkCUDOjUT94ezaVAukId9xnmPX8L6re7LUSZOVKcHYFjWUR3PtTg5qhf1Hqj1dCodB
	HpvNMkixUWKQDmhYPHBo5oCq4DYTMoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798504531;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lj9it6y5XDyLvPZmMhn3P+TWDbshgNYhy0VrDd+zzXk=;
	b=WLHJthOJhwT6/2NOI6BtBgb39N6zRJOL2zd/igZMAZaXh88ueFgBYNA5AMSjfM/iNR3ubT
	6hjA63JNeJs3b1JZfyTzWS6KvD7fY38ZFQQ+nYz6bPWjGW/CjVYoyOi3CqZuWSiADteElI
	D7MtIiNPhZPD9PQwbsPPfHN1tU/okz0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nezRgyXg;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1D9944398
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:35:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97EA21F000E7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798504530;
	bh=Lj9it6y5XDyLvPZmMhn3P+TWDbshgNYhy0VrDd+zzXk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nezRgyXgL6SGhhRVdatZ3WSiE4hOs9D15JnrwRRn8uEnC0egxOKWdbs06UJ/nhkxA
	 hKK7a7MzFzReHspikfHoL5xT4u1iHo35UvXixQLjlOsTYMgHXlZSnS+QnPI8DBUbBX
	 dVs27gB2XDsRoUmAMOtqugsmRTJ7gdUf1Q50vRUgxhQt2RYU/nIN1e7e107G61IzQN
	 bLemPUIdrOwQua22vM4iSBxM2kpeioiT0BtaOpWedz+CoyU8JBe9JN6yFBuL6wVCfe
	 qJBZ7kgd8ULjfbMPqIbQNCCqg9nr7SeTgKDEpA++NKi9+qCvFd1AZgn9Z9opN3aHrW
	 JaQvGd8uHfhjg==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94f7bb4890dso947407285a.1
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 16:35:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE20UgP76/9DyqYqGK+Sc+60QJutiG/RM5wGXvseR6DvSPonnWQkLK9CLa6YER5nb8tl8ra6vrKow==@kvack.org
X-Gm-Message-State: AB4q+uG6RbebSTr5CSahVer7dVUqB95x0gdC2spz5L3lyObSok0S213E
	J2Bd1wtUe2L3kGMNi3fZbYQDrQhkgHZYFGvJoNXUP6rYCLNd53JticteSqdV0kSvYGAV+DVRGi0
	pJ/hIxsLckelSNaWzesRlIs5DTbt+Ijg=
X-Received: by 2002:a05:620a:1a1c:b0:955:7112:6f8 with SMTP id
 af79cd13be357-9562ba34656mr4282582585a.71.1798504529974; Mon, 28 Dec 2026
 16:35:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com> <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
In-Reply-To: <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 08:35:19 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com>
X-Gm-Features: Aa3M54r1NKTUFIw5TSsahSqZthNykKe-de5yZyuSiaoVqidyhH35lvwtrIkFW1w
Message-ID: <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Rik van Riel <riel@surriel.com>
Cc: Matthias Goergens <matthias.goergens@gmail.com>, akpm@linux-foundation.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: d9gb3tnskcocj8xujin36576dictsck1
X-Rspam-User:
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8D383C0012
X-Rspamd-Server: rspam01
X-HE-Tag: 1798504531-448995
X-HE-Meta: U2FsdGVkX18beZf7sufhrCLPQxsdbQGt8uFF0fX2OZA6Sc/qThFI0cVFCCynbyXpnj3Q64Qn961phPX/sIDnZ5U9T4VAbqSiD0hgirQ1mmJOMiTF8LBBQsWpp3tkxNgIQqDmJdijU50fx4c80cFC8NEsDPnfUPzID87t/Xa0LoOC2S5ibpkdl6Gq6m8xLGncXudPZiE0+Y1VgHDGeeWEzJBhBsaSuG/w0GeHYiSAi60naIa63+LoCzL5XpuZUqWGCWfBqjpHkvkESjq1ALO0kuDguKIhjUfNH+V/PRFId6+bujVwLy9xxQIQ1Lsinv+l0XPGCDpVHkoWmKYcH7jLv4ZEcKGJ+q6jePtQFf2yxBLkRRZJUjtMLB9DaSsGSUR8Nwn3TXoDjFP0HrOrQ2DGll9XoapO/kdGWfX3Ap+DRcXkhM3UKwQm7aPlOdfu/wzOjUZzue05pJsSDdeP0gEPuWxQcTP8JB3akqIkVL+HqhGkvJg5FRtnfXUTqdNXRqYYWAEC3CrnDGD8k4chW991CTW2ZTUdzl1zh7YqD3H6Nd4F8OkWk+vAtCnsv4KwG/NV4jodCKHMPHp8epI7G/I1KKL78eMyQZCHVOuvQqcdQfVHEhuK0ZsSwUwD9QMqu3QQMdHLfS0Xzrmr1IhKNE/5cCnGfUIgCnnt+YCl6WTHYxtkRHNQ9V00MPZPgAlZVj+YPwjBVlRWBVgwYJGV5lZ7lJ5v0Yy8esPMPZPRja0z+TeeFQdwnyuFsz3v1xRJl7dYeSfI6ZZYuYBBUtJYy3ZpYviZ7DpP1FFNFfXEXg+bKyVIxvNGZAUK+sFqIGJOOOa8NXcQ9tQBxFj074hvKqj2Vz8C7/AyNxEtQt4PSDGt7i//cPeNtuFDjGKN5sdh8U3QBFkPEhEuKAgZySlYrF4ZtueK7O9xVpTEC0UICTmXo0/tv+ntsyke4y4ZXypEFTXAdGRtErUvM2Qmzn85KRz
 TEYDfe1o
 zb1VzRBiMGm1mQQJ+Xx5qRpehl/rNDV0uwzjCDKAjCcBPGm0fj9FstRyAxnZOciBDhsBeIEU14aQwDB/qeJ6hHXEhNtAXdBFSCCS9NgdjJYbqBVmVh8FgSWPzsHmkqaKw7UZIDgqsPfRLu8e3BZzykN9jeoqe8tkXnW3QSlvLv9kwIzaq4c7dWySLV9jRYRHEoSh1n9YGWpgWVikvvwmsgzzN118jvL0bAonRXwkIzMDV7kn7+kLDiqcUOECqH7Aq0WnNvNE43WDM69XirWIhSS6nvVroeJPhMoE/PAKMq9P9263mzQstYMvr2t8hNB9smQ/o4XblR9aq1sTLb5bGJVz/PUyrx01j0UOu6u8sdKPZmxhvq8Pexax9ZeMurW5fO9MPvHrNq78FzmUDgsR7zrjIbNRrpn8G/KHl6eEOg9MVNaNno5Y1Alcd5CZZa8D/Lp79scKoTG2JVZmv7a8A4abst20leyGLd1Q9Kqwxy3XgVWALOgN0uwdapAx7wzIUNOh7mKSrJjlaMQ2cQj7o8dFqr761z3RZyXKwH3xj3v1+nBcPJjkIrQLpJ1Aq1YUaNC0uaTl1RsZBItVYqkFVIvW9H0mDiXPM2d7axJnT2I21GPfSdTuCF5dn3dOSNiRF2SmWPJMz/udKPmA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 8:01=E2=80=AFAM Rik van Riel <riel@surriel.com> wro=
te:
>
> On Tue, 2026-12-29 at 07:54 +0800, Barry Song wrote:
> >
> > However, the fix might introduce a regression in workloads where rmap
> > lock contention is rare and we would rather skip contended folios
> > and quickly reclaim other folios. On the other hand, adding a counter
> > to detect whether reclaim is stalled due to rmap lock contention
> > seems like overengineering.
> >
> > Could we wait for the rmap lock only at sc->priority =3D=3D 0?
> > This would address two concerns, at least to some extent:
> >
> > 1. Unnecessarily blocking on the rmap lock at priorities 2 and 1.
> > 2. The potential impact on kswapd, as pointed out by Sashiko.
> >
> > Would priority 0 alone be sufficient to fix the issue you reproduced?
> >
> Speaking of rare, how often do we reach priority 2, anyway?

On Android, we see this quite often with CLRU, partly because of
mem_cgroup_flush_stats_ratelimited(). The delayed stats updates
may prevent us from recognizing that the inactive list is running
low. As a result, even when the inactive list is very short, we
may fail to replenish it from the active list.

Consequently, we may miss the opportunity to make sufficient
reclaim progress through partial memcg scanning and end up
falling back to the more expensive full memcg scanning.

However, reverting the rate limiting would introduce its own
problems.

>
> The kswapd thing needs fixing, but priority 2 might be a sane
> threshold for switching direct reclaim to waiting on locks?

With MGLRU, we don't have this active-to-inactive replenishment
issue, so I guess we are less likely to reach sc->priority =3D=3D 2.

That said, I think we might want to avoid adding a
current_is_kswapd() check as well. It may not be worth the extra
complexity for such an extreme case, where almost all reclaimable
folios belong to a single anonymous VMA, the scheduling time
slice is artificially extended, and all vCPUs are pinned to a
single host CPU.

Thanks,
Barry

