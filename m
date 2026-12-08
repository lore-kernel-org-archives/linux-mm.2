Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0431E606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QofhT2DB
Received: by kanga.kvack.org (Postfix)
	id 2B5A16B00EF; Tue,  8 Dec 2026 08:43:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23F626B05B0; Tue,  8 Dec 2026 08:43:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1073C6B05B5; Tue,  8 Dec 2026 08:43:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DFF3D6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:43:40 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6E45A120C13
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:43:40 +0000 (UTC)
X-FDA: 85520933400.10.10D16C1
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	by imf11.hostedemail.com (Postfix) with ESMTP id 142D840012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:43:37 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=QofhT2DB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.25 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796737418;
	b=FupUnVD1WPqS1Hr7xcLsGNfCng7B75B3GjLTraR3FStOWdXCHCq3pJj8zm3EPUvlhPhoTO
	zRRaOMJ9Oi91v8ah01swxxK98sOIXafUywbsv6pWTfN1HCQUlCf4OMxhSP+sutjI5uJTwt
	D1oDd8PQrXExpXm76UvgVR0l9r1G6bc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796737418;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gfjqpcx538wn6Kx0elEkFLYsUsJH9mv/TE6UtumDRuk=;
	b=YxNW2EbGX8QBAxw7h1bBVYPvhs/LKiQ8Z3OU6JzFyBQVKBrDqPPhn+1O12Ap9ccImKPe5s
	K+TbHYiU+IsMcgZ+Vkbc5jB9Yd/GQ94RZ2isdf2LphKR6QWlWKOniRjfvpA6njhag/skxr
	nPu4VUWoA5N9r0ya7goodVDmpAtlwB0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=QofhT2DB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.25 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=gfjqpcx538wn6Kx0elEkFLYsUsJH9mv/TE6UtumDRuk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796737416; v=1; x=1797342216;
 b=QofhT2DBl0eSlFFoRr4VlMdRUZsUwVqZF8Pf29H8GShLWwwU5E8E9ZqDfCfgZorHBLRY7g3C
 kvX14d0eMnWkGeeH34AaDXlOvmGSsS9ZZqwDoAhC3OtryrxjI5Kj1tG+amTPBBNS3ixZ6lKNVQd
 RRYV3RdAZ3M0P9nNYSchDJrc=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id d3391512f8eefd25;
	Tue, 08 Dec 2026 13:43:36 +0000
X-Mizu-Trace-ID: d3391512f8eefd25
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Muchun Song <muchun.song@linux.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] mm/hugetlb: always wait for free_hpage_work in test_pages_isolated()
Date: Tue, 8 Dec 2026 21:43:07 +0800
Message-Id: <20585B06-00BE-4934-8711-085DE164FD82@linux.dev>
References: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
Cc: Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Ge Yang <yangge1116@126.com>, hongfu.li@linux.dev, linux-mm@kvack.org,
 Hongfu Li <lihongfu@kylinos.cn>, stable@vger.kernel.org
In-Reply-To: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: iPad Mail (24B156)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jodqnijzu6q34jby1fez5trup5def4cw
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 142D840012
X-HE-Tag: 1796737417-903512
X-HE-Meta: U2FsdGVkX19CU3Mhd804FGY3gSz5DR/2mFgA/XMljWuYxmSVrQCG9du0mDAlqnItSfBzF75KnVXZyen3K4hoCHtWzQevjhdgcJII5aOgiqe+sgkzG6l6SrKnIlQCxzE7EcPb5rUIvAl68L4CzqHB9BOU/lYb4gWT50/Nq1W9wCZUkcYWBbsc5njxt8cAVStRDqEUUds77IArl6neUpUhF2S+uXBgJJNp8zd7ZYHTCBLNHU2WOcr4wCItt5O3KLgvM7gU2Q6pihVDYJLqmnqlUTbGm9AhuN+0iM6SWivgmL/vJKcjqt6sMjux45YXGj2BngswATkfIZXq2oo1/TH4yv4J06uFBXR5puzsQEw6tSu7bgzxMKSO7At9n/XzdNyRlCq8B4cLVv7QGOMx0EW03stSrC/eKS2AWXI9e+cpWcR7QYGDTVb3nMI4CJx8E2ei/NCNF2KiHnYce66gd++1KiLccRM/oBWuRHk/z0ivpo7zCMSi5Tdt+BnYkMr1PaRaQnQFVQRR737YiokRD2wc3pTS8ydy2QZiPsU6L4Ax4jyFwE95QPdkZMGKhc3oT6mSToG3jjpXe18nvjLrtOwvfQLq+zYNMdFLS1V1oGK+YUOxGBE0E8UMM3W10oj+bN3HOPJTAGhfckhmf7jkfpUT2fLCncUeUWO8UJKIpcnvTpR06ZKOL6Qfz/1a9/9MC195Np/OrqP4luRopfUdd3fB6V+CvlbbkpXqOQOlHZnxYjrF2xsvkruYA7leMe1i/08dF1s/ut19PJ4qBBE11v1cDZGil4H43EGh4kiaMDFcu+O72wpLdly1KSY65/JOeg3sOrQ0vGWoHXu4zdLJuUvXyD14Uj6cvb46JXKKYmyHhuOD/pB2xQxBE1DgLaKFzp+8+k3vT3vbNCNh6ZtWE+Kyy/+wQ05O8OZh9fFZPiQ2hpFQpmwRY8nSkHzPyaAcOtyoho6gf6PYucWkcns4Y2v
 mM2nCust
 L4UgxUZoZ2ff2mpuH/MqDT8tovjWefOyFGJm0lAg2e9sVyDbkM7Gx5IcFmX1336iOtMOz+WNO+7uBGaF6lZxOVqATcma67+g8IdSyT0F3YMYb1rTUnnapvREDBUk8SKlji6H+2O529Bl05EQJCob9toFq7dGiXTMqMmiZQDUzc48DASQjfuGFMVHBs55YB2TGVjESaAjYLaYGRohLkSfKUR1VlddeJFQQcU3bR/KmTGlXvvjWOWF7zH0Bl77CNdl4HejmeZfxv38f8fNV/xaFWHHyXNOiIE2UMNQxY4KiqLUfdgeAxcp0QxSCP1yInnp2HRtakBST8hlE1X8yp4uGOZwXfI9cwBEAIG3cOVPqP/JuiPRqHPCvbd9lXK7M9bCguzH+Znvmj10nvDtLwb8Kl/rDllsYVlXXYmM5cQh2+MbPcPfYLh200W1jJWQ1UxGqwheB+vMXNxpKk0dL9VePm6MpXUsZho4HHlBr4cXCpS6/PQjBHIsu9llZYsPi4HwBmQKhROKuTzflmCqBGV0M8QKjmhcJykWbpp7zBi95u5pCWbZZ4T9+Iese5IrQZhqZOOabROTB4tmQVPfbd/xxDJdEsNZgUSyJLFk2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 21:15, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> =EF=BB=BFFrom: Hongfu Li <lihongfu@kylinos.cn>
>=20
> wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work)
> when hpage_freelist is empty, but free_hpage_workfn() calls
> llist_del_all() first, which leaves hpage_freelist empty, and only then
> walks the detached chain, restoring the vmemmap and freeing each folio

vmemmap restoring may take more time,

> with cond_resched() in between. The list gives no indication that the
> work is still in progress: while the worker is walking the detached
> chain, hpage_freelist stays empty and the folios are neither in the
> hugetlb pool nor in the buddy allocator.
>=20
> test_pages_isolated() can therefore run in that window, find

so the window maybe large.

> PageBuddy(page) =3D=3D false for the folios that are still being freed,
> and fail with a spurious -EBUSY. cma_alloc() then returns NULL although
> the memory is already free.
>=20
> Flush unconditionally; flush_work() returns immediately when the work
> is not queued or running.
>=20
> Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks=

