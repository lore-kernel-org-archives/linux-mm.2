Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A620606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvBFEg44
Received: by kanga.kvack.org (Postfix)
	id E965A6B0956; Thu, 10 Dec 2026 15:21:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6DF36B0957; Thu, 10 Dec 2026 15:21:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAB456B0958; Thu, 10 Dec 2026 15:21:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7C8746B0956
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:21:28 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1902640816
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:21:28 +0000 (UTC)
X-FDA: 85529193456.01.BC0FA0C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 5FF95140003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:21:26 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZvBFEg44;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796934086;
	b=FoHb5AFDrnSL2IIsBPeNbbyi2Bm4DJPqktSSr8CVlhs8My8ki2MjMEtTq5aXDWpa+5tiW/
	qnXWagftgEiQxrTnrcRlG5LNilauoRU4aHEEhhU3lX1JfKR1xgcLhg3joLHE982egUMH7C
	Ej9A52tZxNJRRwr2OE0FZtbt7WjhmQ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796934086;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ld4YQ+1et9/m3LIi9xzGiPJqR6ziouwYJ4AbbSa0v28=;
	b=LPFEZD+xPgUNBPpdMO3o4J8lfWju/+heesxcmSz8z59i+t0O58fFiIb3tgIGZ93lYI6AHT
	Rky4PZvEHNFFhFqpSj/t4SwqkAfjvsovOH94SzTWUWjGilQl2ErH9UExMiBu6I2T8AQmeL
	3Dg9C+8O9Ck+c5dSs/lVXCvAINb5+d8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZvBFEg44;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0015D61B3C;
	Thu, 10 Dec 2026 20:21:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96DD1F0092B;
	Thu, 10 Dec 2026 20:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934085;
	bh=ld4YQ+1et9/m3LIi9xzGiPJqR6ziouwYJ4AbbSa0v28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZvBFEg442IGutsi1c/qqw1MXg3LJH0D0lxEJzJKoodqHtcMNsJFX5xhiqLGnKnzF9
	 TVpurlK88HwVw4T6LM1jex1hGtQy/kSQDYTjiY+tn5rfdsd9GNa6pVleA1t0raxt+e
	 s7cF1bmAvchD9X/RBj2OqOzU6YEGJe4NIRTtxSd5dMYbWYhTDP0KiGSsGpMtqIdbbX
	 tpOLVYQcxfu9nrGzijMb+4Gc6Q3+eWIhI/UTa9FlgqmP5s9kf0T0SOxTiNAK3h0k62
	 iTMGb+5Jn6NsQmmaoy0jsxVX30V+V5rNS61KKX277FmFcoHD7uB4eqKvRKKlBK+ejg
	 V/PQRfAMz/cuA==
Message-ID: <sashiko-outbox-262001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
 preparing the new page
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jan Kara" <jack@suse.cz>, "Kiryl
 Shutsemau" <kas@kernel.org>, "John Hubbard" <jhubbard@nvidia.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:21:24 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: acfsc16u7skedx8wbau8tmxmsttnhst5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5FF95140003
X-HE-Tag: 1796934086-691863
X-HE-Meta: U2FsdGVkX1+52arLGv2Ih2Zqhcr5o0z4SvDHyz7+X0s/1rCSxdqXKs6iuY7p8KuD9eu+tD+RLJwtyCcge3nSt73J/ozF5K/8HtosdNcmvkXxkp1WS29mLXV/kjJFRj0cTA/QjkVHwntLIh5f4IBrJenUuP+sLwn4u+thCKAI6faQN/gWp9Is/8/FVlTaq0baQoavdTEdG8oi1JwMr6tLXBQ3QG5GDTGXenDNlejesYsDxWNOpLPBjV+pbA6pcwZMTucBOKJWwfVUatc8XsugC6nHJhcyLZCUeApsjGf97XIeC2IQbxDBzugNrM+qxrFUxXAt5eCVhv7tfn7muGuZkbyZQ52XMTYcZjhg4/6aC4qDLiApAUdUdB9K5G1F+GdCHi8mvgsJL1iDtnbo1Nc+aOe6xM70e1W6maXopb2ydxBNnopWe3N5q+0xrZQYh3lLnb96OvvpATzF6WKX1qNiqErs2elWhE8jja1mASWGXiUHBO8LJGO5bqN+vQqtO8RMsSz1n4Bb/WIYfY3IgpfCfbbjp/jNukZnUSxuNqk8tuI3wQRrFi4SqFd3/M5x1DA4j66YgAZ/dmXNsdHYd4/R4LycOTGGeAkLPdh5pXqVS1DaC0t5RmaKrFl0dZyl0mFCgw3Xb/wGO5IdyAkf6RvcHX+ccx3A883DXpKC2BW18dMPZfqLWvpWqVWB0OyEFh1HkZbWEHyBVDwvcPNaP5C4MrIw5hUJb8fOo4X1yYkG7SRDCSGfP47ZLMiXTcOAaq3bTPFbzTs8QeeTbH6GukABP7CM/17RSJXxuCUKeFfLfEXuzEPM97k4X0v+40/BWVtRz6SsbXS1x4XAcvfB6bw6XW7UlQ6zbdXOOdjqrrW4SFqTPhxdXGxBtilYzV+PzJlVsKJfx/DzdYrTsKdiwZc5OaglVftIEsVtTqzN9S23QqoRa9+v3WUqyT1cCDOIbqe9yg8tg0wRJGxC+1Uoor+
 bb3mXJKz
 Akr0nFrlyQrQLO57LZpGrKWn4dTWeBqp1QrJgE7mv3txdcPfHVTpBVc2OxIo8AF0mNspNS/iy7rO0+mjSZgHqP7mMMvSDZSaPIGTYMlo/hkTkSyVf0izOKjrsnkmUmrmJBr0LRRlEDMDtMsCaKMyHWeoihKhLcrSzFrAJjEzkIap7zVg0bs7jY9jgKeVLWVdPL7rtHza7zQrlV64r4OmmFZIiF/DEpQLcsIu7oZ2gKFASBw43adj1ZhBuy1QQ1m1OuWYSKAA5zQjXyqXsbalyNXX+J+pIRW2F0jlspUBHdnGPQLf+VT920qRu8dFEKSgDh4JMvHjZoQIwHnVDWVyruZDLiQdVCJ6rVKnEFEsXcOIa7hAV+BNpk/ubVhFXY8A1JXer8DkssxMoZcI+uqbtaZCDZUlbXJXpajAUFlMUwoEn/oJB48ngP6lP+qgI19gr3AfdlYvUNgTZf/Euv5CcnvMZhGjA0DtO6QnClbE9qa6IraK7hcjyuxvSARoaRtyNmR2CFNXn/C2MyHMOTvdIDWjwQULh3lAkvg9sf+HyqZQgUab0T1XiUhINZnM/p8vpvaXgEyB65rqlJHE6zEl+qalrd/3KCoKT7R/xU9bZT/DJ5c3f9Bum3Ol11nfgslW71cIeto4bYE2ROc6Ichfa/0uDlN86hwB3vf0pLWZXhZlaABorrxrJ1bPWlK9s0NdrHji4wlWu+xeCFzA69WWjrDGXxoyr6G4Mb/UTm76vLx20vyYTBZqPVGNCDDRLIrFLHOe5O/RefbqDaTYKZHsYwkq+GgZ4tak3qTL/cO4sExQs95kUXjep5odfaixKy1uzVqZ7Ry5lpGaqLh45NmYqugXC3lIKmUBnRLkk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memremap: missing Fixes trailer for zone_device_page_init()
  race
--

commit 0fe9df9c77058272dcc59ab1ebbe2655fbce9e20
Author: David Hildenbrand (Arm) <david@kernel.org>

> mm/memremap: call set_page_refcounted() after preparing the new page
>
> Let's just be consistent and prepare the pages before exposing them
> to speculative refcount users like GUP-fast. Nothing should be
> broken right now, so this is not a fix.
>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[Severity: Low]
Does this actually fix a GUP-fast FOLL_PIN race on large
MEMORY_DEVICE_COHERENT folios, rather than being a non-fix cleanup?

Unlike device-private folios, large MEMORY_DEVICE_COHERENT folios are
mapped by present PMDs (e.g. via migrate_vma_insert_huge_pmd_page())
and can be reallocated at HPAGE_PMD_ORDER via zone_device_page_init()
(as in lib/test_hmm.c:dmirror_devmem_alloc_page()).

On architectures where TLB invalidation does not wait for IRQ-disabled
GUP-fast (such as arm64), a concurrent gup_fast_pmd_leaf() with FOLL_PIN
on a stale PMD could observe refcount =3D=3D 1 before prep_compound_page()
sets PG_head and initializes _pincount:

CPU0                              CPU1
zone_device_page_init()           gup_fast_pmd_leaf() (stale PMD)
  new_page->flags.f &=3D ~0xffUL
  set_page_count(page, 1)
                                    try_grab_folio_fast()
                                      folio_has_pincount() =3D=3D false
                                      folio_ref_add(folio, ...)
  prep_compound_page(page, order)
    __SetPageHead(page)
    folio->_pincount =3D 0
                                    pmd changed -> gup_put_folio()
                                      folio_has_pincount() =3D=3D true
                                      _pincount underflow <-- ref leak

try_grab_folio_fast() takes the order-0 GUP_PIN_COUNTING_BIAS path,
while gup_put_folio() later sees a large folio with _pincount,
underflowing folio->_pincount and leaking folio references.

Should the commit message be updated to describe this as a fix and
include:

  Fixes: d245f9b4ab80 ("mm/zone_device: support large zone device private f=
olios")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-set_page_r=
efcounted-v1-0-9608eebc4f7d@kernel.org?part=3D4

