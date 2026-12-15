Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DE11606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 04:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPXKZFBM
Received: by kanga.kvack.org (Postfix)
	id 74AEC6B00EF; Mon, 14 Dec 2026 23:19:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FBE46B05B1; Mon, 14 Dec 2026 23:19:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 610636B05B2; Mon, 14 Dec 2026 23:19:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 022C56B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:19:48 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7B2C1140213
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:19:48 +0000 (UTC)
X-FDA: 85544914056.03.DEA6970
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id D53331C0010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:19:46 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NPXKZFBM;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797308387;
	b=ZJHzUkMwkx4mmfncveJOz0+c4XRbKWcMgiVKDl1+a/1nePjf9L4QxAFx8Jl48FOC4+lqen
	51p7RaAySNptHq8M7PYeimYU8r78Gl2c11zfTm3EPoQ4IAT1v/k4FNJmUqBIIfLq3nJQr9
	FBzQU3UygotFA8L5Ekr3dK9FG9FluNA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797308387;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+VqqMgs81e6jxpYbgXWmnx7fG/L6nIp+oUMAquz0muQ=;
	b=sncDRdpmydEolhpnoVyY7dtd0pYFbbjFkW3W6flTQ6lu43/v2Hrktr4jErOaBSaIdrPeP0
	yINuknap1q+LCn3nP9UCRamCk6hpwlcWaefn+ARSegKPgPWhlhnh1cRDSEeorOtNw5Z4Dl
	pqXbX25D70PIOTjygdWfkLwro4U1N0E=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NPXKZFBM;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 54A9561387;
	Tue, 15 Dec 2026 04:19:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EBBE1F0156A;
	Tue, 15 Dec 2026 04:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308385;
	bh=+VqqMgs81e6jxpYbgXWmnx7fG/L6nIp+oUMAquz0muQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NPXKZFBM57EOa8hNuVNw3EfrP58c2ARX5OfAMKxawvm7vij+Iw4Z4WVu08RP+r0Qq
	 LjQIUELVlJo7Zk023aI1qelVW4G4b3M/4fnuFHG7U8u5ZdIQDBqeJpthaZsJNieUmS
	 I8nowpqHjfZtrTFHiqIB5VTU+lENR0A9O1CXcZmln702gmmDG/DVj0SA7vshMg6Byd
	 gqSvDtYV0bCZzsZdgSZ9gqGspNDS20RPbwrD86SqgfuruVWb/lUAB36IBP1kLOg+RR
	 ATGz/3YaQ+cVDMsQ4nxcMewFLilDzwgUJG+ywbvFT3iwCD8pp5skzPU1xzhAr+GJUh
	 sFvws3kFLvKQA==
Message-ID: <sashiko-outbox-269972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] libceph: use alloc_page() for ceph_pagelist pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Merchant" <adityamerchant08@gmail.com>, "Ilya Dryomov" <idryomov@gmail.com>, "Alex
 Markuze" <amarkuze@redhat.com>, "Xiubo Li" <xiubo.li@clyso.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Viacheslav Dubeyko" <slava@dubeyko.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Tal Zussman" <tz2294@columbia.edu>, "David
 Howells" <dhowells@redhat.com>, linux-mm@kvack.org
In-Reply-To: <20261214041917.2370-2-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
 <20261214041917.2370-2-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 04:19:44 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D53331C0010
X-Rspam-User:
X-Stat-Signature: u3qkxe4rzzsx6zoczfsgsh3z85sj5md8
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797308386-62911
X-HE-Meta: U2FsdGVkX1/J0bnsWQSCVhbkrJ3W4USQJWfwxjtada0jEcGGXhBoUwNLvfnjspXGas95JcjTW7XgwKLD7MzrGaI23ms4FPaDmYnv5KoWwxC37J7joGxy00QX734wnPw94EDt1AYeY8sBTOKGmj73f9vZuUDrR8QilkEVVKsytfWaS3JmqUeCOt7NPICPYJM46oVatc0dLGf3UaHYEuJshN8OKh3Ok3GNpryvWshT+tM0pOnNendQ/AcqFQ32sO9wgWDBeWgUjfrnITqh2bYgZtEmgAd1CyUuXu0HIrifjHk6L/6+hI5O3oou2NZKMR1nYLDZ6gw7jKv7d15cTuNMvry4bIY0hXnqws/tbGqNqok/chpYRmCler9mNXAC2fGVt4Kq6vesGXPEsJOt2H1QIc0O97qW9h2f46fPulBEG23xbKnHNL1qvznPr1OS1xvP2Jzdp+ANfYoXDkZOtLWr3Pn5Jvhvp9yatFajgyvKsZD1Letf8WeblVy+fG8dokri6f22nSrCiLa64MAjxNaefh76/CSQBY2u3Wxd9Yy/ud/gwT3aCIbfkP1GEDmpWHJPVdsQCzTJBqtU6qAcu5B8tllVSRSBO6ljIuqVW2gxHRfRxQJCiMI0VptxgV+mtluxp5K0OVid9FYv9PCORsqjVVXBUffn/l6ZrgRI/H2snZv2TfHaAJTtblAUUuUJI305f7kDjn/cCQuGUD3zSWcQ+o/TS9LkhmYtxep3aSvZAHTMrl2LAYHREsn0pb+YUnWClWQjtBUbUSDxg3w6znxmcJq94WrSEAA2/JEm28dQGn6mz+XHiZsLz34dViUSybVTskxDaiGnaSl9FnCb7GcpYUAfC+V3u8p2Awdk9IOBdfuSTCpbhhlSIUaFAFuVFkjowmqEteuTbukKSEQyeSGrX8vonX8qvTXkp+ljgY0krYB/hdpVu00SqUq+xHKvSIVkJnXG6CGj28/JyOG2+o0
 rpJl8VTM
 Rr5nUlPe+H27EmWEklpI9LVBG5et1qNGGJhysQRyZvsLwTOghhIQNKoVMDpir+NoVD58GEqA2r8YStiixoX+pA0vZyJHSVxM9oYk8nU83bDOGMBXOpYTUx2toStOF6MJbTFXvBaWgm+ha+m7Rs/Hhqlk5fvk0IhX5yBfa4DfMwvnGOYcMRIS2l3o/rua9reh4UG67fPVSoU0h9UxLi3t5PzFgiCZorWOcwvJgeZrmA/mIgUIrUBMP+IwXolfXlglPbV0u6RoUWNl/dOc1hXI87UfFzeHPjksa3Vv3zrAnRBXz4y9H6sulqYx/WRbkb2OdZtn0zffbLHCQizioKp07DJD97GN8JkIBAvF15LzlS6TTy5ovUsFYltxTHU5bnjkGFVC7I5jdniR1cfY4v6VdXqzkLe4TRKYASvrMcyCmdRx1Q42QCPEApRKa2B4rG6ZhEQ9+iwxeogrSMj8vpdfwpCVov9cx6pJ3TeSRW69vM9aRYQzLCo63eUw4ypr/G3P7GqUrgsoLlN0bE+8PtGr2AmjG29Fseb/NE9Nz4GtYSz40ZonvwmbLCuK2/7usgCDCTmVQBWCRNxN2Dshk92IBRzpzgrIGq8cmZsw+fmBl+gjKT0DRIob0XH28DJVYCnqnriBS++gA7ll5as3WVgJIylkTn0WPjdVymlgIssHY1iddZUGh3UKCiF0cpy5/l/wA0TIhlWmus+OXz+sUjxPO75Y3DENqqxCX5yDr4Unh/DGnXn759ZMjn0ukpxENW3YvDRh+dfE02IOio5W0m6oJtvEYG/h2dUSxPy45eZZlT/ZTZjODtxeYqaj+nRxOSEWD7v2mByQXkByRLd2lrRIqYI0fbvZxEpeDCuU50vjIBAfMgB4kDtG9VyC0HPCzQZeA34wG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libceph: unused linux/pagemap.h include in net/ceph/pagelist.c
--

commit 54cf126eb4a7cc8cc852688819afb65b3a29ff33
Author: Aditya Merchant <adityamerchant08@gmail.com>

libceph: use alloc_page() for ceph_pagelist pages

This commit replaces __page_cache_alloc() with alloc_page() in
ceph_pagelist_addpage() and ceph_pagelist_reserve().

Link: https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@co=
lumbia.edu

> diff --git a/net/ceph/pagelist.c b/net/ceph/pagelist.c
> index 40847d873cff8..f848dfcf60cc9 100644
> --- a/net/ceph/pagelist.c
> +++ b/net/ceph/pagelist.c
> @@ -56,7 +56,7 @@ static int ceph_pagelist_addpage(struct ceph_pagelist *=
pl)
>  	struct page *page;
> =20
>  	if (!pl->num_pages_free) {
> -		page =3D __page_cache_alloc(GFP_NOFS);
> +		page =3D alloc_page(GFP_NOFS);
>  	} else {
>  		page =3D list_first_entry(&pl->free_list, struct page, lru);
>  		list_del(&page->lru);
> @@ -107,7 +107,7 @@ int ceph_pagelist_reserve(struct ceph_pagelist *pl, s=
ize_t space)
>  	space =3D (space + PAGE_SIZE - 1) >> PAGE_SHIFT;   /* conv to num pages=
 */
> =20
>  	while (space > pl->num_pages_free) {
> -		struct page *page =3D __page_cache_alloc(GFP_NOFS);
> +		struct page *page =3D alloc_page(GFP_NOFS);
>  		if (!page)
>  			return -ENOMEM;
>  		list_add_tail(&page->lru, &pl->free_list);

[Severity: Low]
Can #include <linux/pagemap.h> at the top of net/ceph/pagelist.c be removed
now that both __page_cache_alloc() calls are replaced with alloc_page()?
Nothing else in pagelist.c uses linux/pagemap.h, and linux/gfp.h is already
included for alloc_page().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214041917.2370=
-1-adityamerchant08@gmail.com?part=3D1

