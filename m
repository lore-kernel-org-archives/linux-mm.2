Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E83F606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 00:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POEhOZOz
Received: by kanga.kvack.org (Postfix)
	id 5870F6B05B1; Fri, 11 Dec 2026 19:21:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 538206B05B2; Fri, 11 Dec 2026 19:21:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 426BF6B05B5; Fri, 11 Dec 2026 19:21:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0A8776B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:21:00 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 76514160A69
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:21:00 +0000 (UTC)
X-FDA: 85533425880.18.11D457A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id AFDED180009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:20:58 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=POEhOZOz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797034858;
	b=UHew9geKLXLiLCaEEFu1z3cs2HjToRi1BbYOSRxlwZkJmT27ZEE58fEKs8De98AyxRTOhr
	kN5U5+5XuOG/P1FfYCMIbtdooJYVZNRHqc/1AT9AMkrqzLMhIkEDs+gJJkvQCrb/CLtk5F
	gTuTnUTLyviO1AwQgAgYhdFsCwlXrIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797034858;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+wJDiRSwqlL5GlqCnvn+yIud7jI+6jceTDpKVwdSUpY=;
	b=nmq/D+pSdNELn3rzPRwypjL9oCylfNVA8o2xfNJ/Rp8zwVr1ZJoXmsA5dwifxcnIhYrXK/
	Ew6FSWU5QyDV3civF5VkCh4dYsG84UAn/0ozno24wTgPp9eXgEz9bYzNd6j2uGh6bSyqCl
	GdCq+GUef8/BAGHO1Jd0//DxQXXJhiM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=POEhOZOz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 58679618C4;
	Sat, 12 Dec 2026 00:20:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E13C1F01562;
	Sat, 12 Dec 2026 00:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034857;
	bh=+wJDiRSwqlL5GlqCnvn+yIud7jI+6jceTDpKVwdSUpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=POEhOZOzBFUW5lq/rsdMl102tB5uksW3zw0UPiazL7BpS8d8+pWxCjJ8HN/mLyS2V
	 FIES9K5GgMMDE3Asp8nawt2sGqtB8YRMEMGtVpBfZudPQYax1mdwAcrU3hLdaltytZ
	 rnVoCqXEsCgtHjOROMLeNKG3gEfKSDYno5dTX08lVf41bn3ygnMt4FeZt5rkKRJLQ4
	 4zBHhxk9Z6ShIEJmHr199VxnZTElOLtzgubCpO3qW/d6yLC2vWlFHwvN2e1vztj0o/
	 MaGBDZ6leHkzlwGVv1vWqgbduGA3YYv/ek2vgE7fm2vDg/Sg1oPmnDPzS3pA65IjfR
	 1/n7dp70i6YYA==
Message-ID: <sashiko-outbox-264782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Xu" <jeffxu@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Alexander Potapenko" <glider@google.com>, "Andrey
 Konovalov" <andreyknvl@gmail.com>, "Dmitry Vyukov" <dvyukov@google.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Marco Elver" <elver@google.com>, "Boris
 Brezillon" <boris.brezillon@collabora.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Chia-I
 Wu" <olvaffe@gmail.com>, "Dev Jain" <dev.jain@arm.com>, "Ian Rickards" <ian.rickards@arm.com>, "Jann
 Horn" <jannh@google.com>, "Jeff Vander Stoep" <jeffv@google.com>, "Jeff Xu" <jeffxu@google.com>, "Kees
 Cook" <kees@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Peter
 Collingbourne" <peter@pcc.me.uk>, =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Tomasz Figa" <tfiga@chromium.org>, "Will
 Deacon" <will@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Miklos Szeredi" <miklos@szeredi.hu>, "Baoquan
 He" <baoquan.he@linux.dev>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Allison Henderson" <achender@kernel.org>, "David
 S . Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, kexec@lists.infradead.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
 <20261211002027.1385448-3-jeffxu@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:20:53 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AFDED180009
X-Stat-Signature: 5pcsen9z46thfamn191uhtsx88fuipnk
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797034858-454381
X-HE-Meta: U2FsdGVkX18tGHWlR1nnKlHsr6WsIa4GXtDemVfXw+nxMCBdQhD7yvTT6uawyAIRDBXXxihOWtx4AAXKOj9i/ImsKtRB7OYPVggct+ms/s4jioXx0euYmYX2yh8P7dIyuvo5SkHqghNIPRjTkdqUq3ZQ9Ixg6GKXIGle5TvoeSqKnnMC3Nfl4iGLQxJn68RQu/FPFmACScii0ckdEZ2TO8Z0u7xVkDfYRrJAR52GklmZicVnhtgrMv/Qi2NhR3NDq6zkm6CJXXhXHlTQ/XYKeyTvW29/gUbMzySBFvZP0XJuL96t4HwRzFmIw5aHBxC26No2tlqo59yU6muO6hyhIFrVKwXiY6FUvt4USur2CYzG712t/xZ62V3DhedmDyRrO/SC3In7fWSMAzoqECsSljZk7otki4qWslBPx6d+VDkd3CQBqY8jJr6HWN9unT1jdqgxONx1eDVTGqbAdTdUrnnL/Ii9lV8NgFOdG87emk4ETFvlVFrVJd40RYnzL2l5IPWpvmMtrKVgd7NFzunw/t2wXX+2PXG614DVrw5R8LHjvFW5zXpdmz1AEHQik9X8JSk7ADdZrhQXzGuvPnGm7rVhNmFA05L+/P5ODm8ovDyghEYH/UvWiQZ+TnVTebyw7DVhdfz8bz/29i0BYNzQbRWV1F0YLaW/I5lPjilwG1MzlHVzquKxwxczydoC3vvAaYJpDhrqQZusYy1utpYfcg8at1k+oGHAVjFYECUiqPx1eeEpKquqt/rh6Y5LG2L7unQ472TC0dxbJlUla/IiBYIIG8pj9zbZx2AZJd2CRnrM23hUgwSAvSV0zIOlume7y+KI6ABpoOmjFYfjjI4CTpdkMoFmsDTCJwhiNJQXf5t+Sybn3IVQi6F7lmIFiF7FcGPqFMdeInOVq8iZj2ECzJOleIWkazt5vn9BjyT9/DvjrakhfZ/qSoarE5QUmIl+GJ6mBBDMh9Hk4Lk+sGu
 Xe9FAAg7
 D8QzwrYLyCNtJHqVfZY5WeN6HEC45L+vrMy8mTqoBLsCs2q7v4gRPLL7HLyf9oNaXXncBogx2oHHiOKkHOtvmOvQOyFh5nEmq0d+I2CyRUq1qfSqn35ZdE5wuOouW4G7tIDZTefVG5iWcC8ypJynOw0f1ejujOJScLXClP3WEPI+uCDIMCAdiOjbWG6mryy+D+36Rew4WRSac/5ZS8wScYgyeQl7Bxe6NQCxYtSUarWKpo7F0YuftEXcDE3Mi4DRXfttfh/WORqJ3HdkZ+S4ggJrVYvz9U3Yo8kHcVv1z0+vnwF/i7HqUPdp6wI35Ch0BAxXUAJFDgx6lOHBvhQM34Ikb094+pcchP6vH0OEbe7YDdPXbBDeq004cRewikDRszPWtXkztHJMbwsNwp/HepMcoWXr0mgsuulvKBNshIwDaqwOHxtA6e7GjNEzeEljUBd9cdFuRAG3T96FqS+unf5JSmeiO31ZhCPmc0INHKX3XCoARlN9/WGWr5f3ZpNGoN9XYyMtjqT6mMlsvMBlDu+mGE7SqUu9mUJK5dJq9XrSt0djin01cRMqSgQtabHnuwrCdFpOFvaJ7IcmbYUsrbUoTTG8W49OMKKKl5msG/lyw0J35PdXGY+cWhOONA3ganyd+d0Z713oyhcYtKF7wWRK/LUQcLTmhbSgrcs9N9w5KmFshKhzXccTlFpxkmXN5fSxmT2q3dvoKQG7ZRKCVix3pBc8O5/txi3tdRUVn9CSJMjMMuFjwPLpTFX1WT3MAUAMJuzEfyRnvVvN1AlwRQwHSXJMk3D52aj8z0vgnlKe90G9V7ORp6RjPATZ63J63VuLjkCo5UjHnQz3efnIQFX5REdOUiKMWQym6wMqqV/Lir3OBoaRzKxxauBnVYejut0/cf2laoWdFX8M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/kasan: page_alloc_skip_kasan_helper() does not prime
  non-kernel page tags
--

commit 3bbb94d3e38a5c8e6c9c44161e4d735495f683b1
Author: Jeff Xu <jeffxu@chromium.org>

mm/kasan/kunit: add page_alloc_skip_kasan test

This commit adds a KUnit test under CONFIG_KASAN_HW_TAGS to verify that
multi-page allocations with __GFP_SKIP_KASAN reset page_kasan_tag() and
page_address() tags to KASAN_TAG_KERNEL across all sub-pages.

> diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
> index f34163e19bd68..7a19e8b825876 100644
> --- a/mm/kasan/kasan_test_c.c
> +++ b/mm/kasan/kasan_test_c.c
> @@ -380,6 +380,44 @@ static void page_alloc_uaf(struct kunit *test)
>  	KUNIT_EXPECT_KASAN_FAIL_READ(test, ((volatile char *)ptr)[0]);
>  }
> =20
> +static void page_alloc_skip_kasan_helper(struct kunit *test, gfp_t gfp)
> +{
> +	/*
> +	 * Allocate multiple pages (order > 0) so we verify tag resets on
> +	 * sub-pages as well as the head page.
> +	 */
> +	const unsigned int order =3D 2;
> +	struct page *pages;
> +	int i;
> +
> +	pages =3D alloc_pages(gfp, order);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pages);
> +
> +	for (i =3D 0; i < (1 << order); i++) {
> +		/*
> +		 * __GFP_SKIP_KASAN allocations must carry the match-all tag
> +		 * in page->flags, and so in page_address(), not a random tag.
> +		 */
> +		KUNIT_EXPECT_EQ(test, page_kasan_tag(pages + i), (u8)KASAN_TAG_KERNEL);
> +		KUNIT_EXPECT_EQ(test, (u8)get_tag(page_address(pages + i)), (u8)KASAN_=
TAG_KERNEL);
> +	}
> +
> +	__free_pages(pages, order);
> +}
> +
> +static void page_alloc_skip_kasan(struct kunit *test)
> +{
> +	/*
> +	 * On non-MTE hardware or with kasan=3Doff, kasan_suite_init() aborts
> +	 * the suite before any test runs because kasan_enabled() is false.
> +	 */
> +	KASAN_TEST_NEEDS_CONFIG_ON(test, CONFIG_KASAN_HW_TAGS);
> +
> +	page_alloc_skip_kasan_helper(test, GFP_KERNEL | __GFP_SKIP_KASAN);
> +	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER);
> +	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER_MOVABLE);
> +}

[Severity: Low]
Does page_alloc_skip_kasan_helper() reliably test tag resets on sub-pages
when the allocated pages have not been primed with a non-kernel tag first?

Newly initialized pages already report KASAN_TAG_KERNEL from
page_kasan_tag().  In addition, the first helper call frees an already-0xff
order-2 block onto the per-CPU list, which the GFP_HIGHUSER call tends to
reuse immediately.

If post_alloc_hook() stopped resetting tags on sub-pages, this test could
still pass on fresh or already-reset pages.  Allocating and freeing an
order-2 block without __GFP_SKIP_KASAN for the matching migratetype first
would ensure the pages carry a non-kernel tag before the reset is tested.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211002027.1385=
448-1-jeffxu@chromium.org?part=3D2

