Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FB64606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9hHkcLa
Received: by kanga.kvack.org (Postfix)
	id 3DE5E6B05C7; Mon,  7 Dec 2026 16:42:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38ED56B05C8; Mon,  7 Dec 2026 16:42:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A5216B05C9; Mon,  7 Dec 2026 16:42:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 066996B05C7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:42:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B70D780B09
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:41:59 +0000 (UTC)
X-FDA: 85518509958.30.281ED09
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 1E816140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:41:57 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S9hHkcLa;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796679718;
	b=t5yNMFbbDTt5CuIFH/3HtKyZqlChyTEgLy+Fw1SZxrUqFT3g1ZUqPkMLb3uhrHQZqNnwOW
	eAscVfOS5r0rrt/1wjnoHqfhvUwoHxQJGRbyzJtdGsEgQbzB9ddvre2Y9p0rBZ2QyJQNom
	2ZFA5hqZiLCef8LFxShXaqATaMDR+80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679718;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y4b/snfVdMGgRsJ7xzFTOXUoF4YdgVPR4eOShFAS9UA=;
	b=SXDtEv164+8xVZzadAbsPwWEJKKy0GANqpiv3R4A2To3w11qQllcSV5MT8AgRIMKbHt7cY
	2iWme9zlrA0u64mjTbtrMjZLt8TC34ZjFebtmURM9XVwA2UQ5XGj4+weGLcC2Ex1e4mCF1
	6nkG8uDdCTFK6Ly8NCPo08xG53BTbb4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S9hHkcLa;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4608240623;
	Mon,  7 Dec 2026 21:41:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59FE11F00936;
	Mon,  7 Dec 2026 21:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679717;
	bh=y4b/snfVdMGgRsJ7xzFTOXUoF4YdgVPR4eOShFAS9UA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S9hHkcLaXzRPSdibn/EjDlbn9e2RR0nb3yCslufkcpgGB3BW5yQCwSl5Vp+Lc8SSu
	 Mr4T/QcJUDFJ/AkbmrM9a3MxSQ7a3Qyii0pHx2PsEB17VclNd9wAI9BvpzwvajxUxi
	 NH4OEQts6xKI6N65O4adPNVmwkatLuqEf+6wAqfbCDz3WU9ZcZQahddBfuGWHFcqfx
	 NSLBAVMxL/uQxPsNEVQW35Bhh/G/XtNtzaAObcm0AqnCUc+XvXp15iuOX5yuQXuNib
	 IL4LAT9kcz413VoKpQv75gc/co2jsX5jQzbiAct/2/ejnKflODBDzlJ5E2vuseV9fj
	 ot+XjtJoGWx4A==
Message-ID: <sashiko-outbox-255194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] mm/cma: honour memblock flags in multi-range
 search
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Alexander
 Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Frank van der Linden" <fvdl@google.com>, "Tarun
 Sahu" <tarunsahu@google.com>, "Samiullah Khawaja" <skhawaja@google.com>, "Suseendran
 Bhaskaran" <suseendranb@google.com>, "Changyuan Lyu" <changyuanl@google.com>, kernel-team@meta.com
In-Reply-To: <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
 <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:41:55 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 1E816140006
X-Rspamd-Server: rspam03
X-Stat-Signature: 8snuukh7g3h14ugz8qd19xpkg4nqhcki
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796679717-201576
X-HE-Meta: U2FsdGVkX1/JBiJyT0ANY/2UbrTwJKejqjuwV0harpiopU0FNn49aXAfbAZj9NbJGdlfSOTXhJNcqBDiGsNBg28U19ZDmeUEHs8jlhprDKoiYRaQk8EspwAvJkaftrv4frsclLnDIWpRFxmZsvlEZA9kxBnT9rGjCOT9srT3Y8ncnHx+Un+fVadztjBJOMr6x9cjzZX6uRPp/UO1Kas75txfvt2VF4boQtbMJ2n6Yey3fByfY7A0JgGxURsStMQ9pU/ESSGDi0Gj/LoWdKoowUSfe2c3+ttVyVUGXfoZu35Wz+fY7L7YlOeD5fzuCY/9wyRRbmHL9P5P46Nm0ssJC9sFgjl5aiy4LbtPYm7nbp1oKG9IhP6L0j8PdufCKvzOGZoLj0MXhCHHcvi0u7lmA8rvAKw/XCNtVfH2WELeZkSujeSunWFHLotNKVNnxPBnh9CWCCE7hSR4VGpXJJq32TdRG3Rn8BiYfadhP+Rrz6D/bleKI4RbEPAXiX8Hfud3po3U1Oq33tMcDb6w6YW3pVDUd3MndmDT9V2p8N87FCKHc0/K/H83Repj/wDhbxUGaL3fiNQ1ETaam6tHveR03AgNPSU6YhwfWafKQFGDi07uilKRtuecnyHs7ZSJounijw1BYTEJt/CqjXkD5MQzkXKbbvquhCiOmViaUuPl2TVY801O1+t0FFH7ohy4t1nPkEtTfSqvxtctdS7Q5cUnU7PgGWndza3MnRLTbpqO8cmM1C0VXwYRW4lg8F+YGDesRG2Denov7xrq7OGtCVbHMnscDUJsEaJPLRrYx3lJDNmYTgAKxsY4nP01A01fRxfq7iJOBU1J0czCYR9SJJ6WcAgZnNuoozrUpy7CJL9ZEyBSHv4vb3Nk/FHqOBzmQ9s5xCl84H0/blipSyGu5YqbtD6Sm/MviH+WuQe1hZ0TTNs2GBlbPyfI7GiZJpZn6ZoeBr4Icttlf9cLokAgpGv
 iRU9Vjik
 kyIUpwjM41O4sVGTNt67YDSWTRDkMjTsGZ59m7T4AENdDY6LYRNXzk2kL5qOqJF5+mFqFn7Vuficb48z8mbfz9h3SSVEyLNzbkP4wVuP4ZbJ/W8orOueN1uDsBiHfGGmglVDfIP2Uo0cNacPSdS2bgfJr7ofEgrESwZHtxq7RU4jbkdCJQcP3ZFG4ko5oOeonxP9VtZ3ddY6fFJF9ZXEWg4e3DNCJ/yHpx3Gye0odbLdjdqeP7bbMOwsAYslOk4mLuATdyPu1dD73sp5PbDSzfX4wdMoRNfEgsZJ9bb5RgEEv6ESswlkmsMJ1Le25wicYmSw49hCPoBvUkXb4oe5MlUuNqOWn7J58BUNUiJGm9roswH52/q3ifu4yaztPOl5al0UccG75GlNqLx42ryRYluU3NOiER6dKwraE/HpQhLGE+uazr2lzCpkHv+Cg84XLO2nq4OKd+5H/i465wdz8YlVEF625gcrP1vmfCF4+NIb+kTtAYvLP1rCbA8mmfz57uDsK/NJ7eBGX++bXAN8LdfnAJ6iHTP8srXq8N5TwPX3wdT8SQxG0VelPotO1Wl/OkHQVgbHzxyCQWr2vbLyRRQkPJJ0cdYRT4jBcefZ0A/pPzUJmOvo0bLDg9RJl6NEo78A+carfFltFLK95wPl5YoAKbh6lLceZgQb/TN0gaWzGxpdyAQCc+MiFC9HT7fZGVJ30jwpiagOlUZM7nsLfWNAed0FJ6zm0xRyg9XXC3dtdTI3VgrOHKQ2eHCO4IjwDd2v7zLAi5LJVRpl1hgNXp39c+65oqKV3Yw+HBP3+o8lOsGzL7HTOgxiERZ2vkLML0hWH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/cma: missing author Signed-off-by trailer in commit message
--

commit 6a5dee08a51370cbbc299a2e3375a657051a4ef8
Author: Suseendran Bhaskaran <suseendranb@google.com>

> mm/cma: honour memblock flags in multi-range search
>
> When single-range CMA allocation fails with -ENOMEM (for example, across
> a memory hole) and falls back to cma_find_free_range(), the search
> passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
> choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
> mm_core_init_early() while kho_noprsrv_only is active and before
> kho_memory_init() reserves preserved pages in memblock.reserved, so
> ignoring choose_memblock_flags() can place multi-range CMA areas
> directly over KHO preserved memory.
>
> To fix this, honour the active memblock allocation flags so KHO
> preserved memory is skipped, excluding mirror-only filtering since
> free-range iteration does not fall back to non-mirrored RAM.
>
> Found by code inspection.
>
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> [cdown: update changelog for pared down patch and reduce to flags]
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

[Severity: High]
The commit is authored by Suseendran Bhaskaran, but the trailers omit the
author's Signed-off-by.  Should this include:

  Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>

before Chris Down's Signed-off-by to satisfy the Developer's Certificate of
Origin?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796592593.gi=
t.chris@chrisdown.name?part=3D1

