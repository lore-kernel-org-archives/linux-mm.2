Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48295606A330
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 00:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mro7GgCw
Received: by kanga.kvack.org (Postfix)
	id 454026B05B3; Mon, 28 Dec 2026 19:38:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42C106B05B4; Mon, 28 Dec 2026 19:38:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31A496B05B5; Mon, 28 Dec 2026 19:38:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0CC7A6B05B3
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:38:54 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 397A2C0451
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:38:53 +0000 (UTC)
X-FDA: 85595160546.21.D7E8852
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3B806120004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:38:51 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mro7GgCw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798504731;
	b=Av6b7DqcQScJ4J/hia+11lBqb2t/Ggsnm3gBm1NtqNDMzyqjYsqnfli4XLo+tmpn4E7y8p
	UXOiIwuEgBac7XfYjl/pTpwHcYVoz0fBfIrW/HS4Zlb47ncrRJp9sMnXB3ZSso9QMar+WF
	qLHW3b3UeRzrchjjCELM/12z7ouPkBE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798504731;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7lA/mFgkZwd6vEeJ+8d4QPsCinxMbcEEyi5MzOLy8u0=;
	b=i8aHozJiRU7xzVWrDiolxD0mjdKg5VoYUvZwEbkvcaAHfXHvSbBmOwZ1bVKS05KH0GCUdp
	gvd33JEn7m/mQOi4aDVgkfx0NDQMeab+6KH9D5MmgxBZ5mQpJ89boo6HgrFyvfKdc7MM91
	JbISmbMlb6QTe1OAhH5dAH167Kc49fU=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mro7GgCw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D7ED361173;
	Tue, 29 Dec 2026 00:38:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91EBF1F000DB;
	Tue, 29 Dec 2026 00:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798504729;
	bh=7lA/mFgkZwd6vEeJ+8d4QPsCinxMbcEEyi5MzOLy8u0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mro7GgCwav161vYrE7plJR04eVsQRY0hN2sraPDwP1RLPWO4/JasB8mX6qciFfOeg
	 KmndgfLiX6JnW5b20FjenBiuKElkS/P58j/T0UCJEZsIAmBZZ4Yn5e4V7xJDgOg/od
	 Scnwqe9HGPhlEJgR6iUvlC2fKaprzvf5QVX/DDMOhn1T89IcA54x2Yz0eaBACQdYuo
	 frTFMXu3LWgTZ5N2JxMI7fIn41sW4przt6drTV+DYx3x50AVCSMfcX7LT0hgkfDfP2
	 5kpRn4g3sLJGanA08CbC5UywcaDQdTCChxhY28SMte4WCfylHZtP67QekoJmEpYbec
	 7gVzUJ/db5g4Q==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id E30EA198004A;
	Mon, 28 Dec 2026 19:38:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 28 Dec 2026 19:38:47 -0500
X-ME-Sender: <xms:FAEza3dCiISWVZj_7QwfwuI3h8a78dYtAhB08En2fRj9uojJmyRjFg>
    <xme:FAEza-7Ry-TZElymbLwn_0VypkZlUN5ruNTaWH2-27iuItIkHho0CZlNNmu9DK5xj
    9s2fwwLwhbtcMHVteD314G5YGgyS3k-xQQ15v3MyNL8OAKcwKYvEOE>
X-ME-Received: <xmr:FAEzaz_nynFvg0v1X03JjbLJAvh8-CqTMpZuX0SvJRckUEEcO_XZF25RTw>
X-ME-Proxy-Cause: dmFkZTEy7egWdqLv6datj9IpRHXgZ4BZ8sl0URkHB2Sh50xUD2UcS7W5sqOhdWGqV8TgOI
    wT0/m1nRYtFN81dEBAhyWqREBemiBg+7Rrr25jila5hj8wwtzTf9uBh8Q2nGi0+oYn2aPj
    GYHlr4Yn0BbX0OcF+OKBqfDcxIUl7YMlHf/Eiz742+BauTEaD3t8TbWpfIDqm3P+RQHyTo
    g4vwYvA2a6Nltop7uYbPzbPkDkdzPT8iVKiVciPMaDoEY8IDTIR4QuMf33CNbGU4Fv6f75
    jaHXZZHvxBPpiXaTU6bKCuBLW9JN2kWgtCYZrarTkPQ1vig/MU0R8eD6kKOsaPvCMCy5eA
    NLUGNfdGkyI+UTKn/JJwBwkv1TmYllax7KbOS/OXMFqqCa3wdLhBcGz9ozboZ0dqDTgyn9
    GU7LdKW7BVJK4XfKEu6TKaWhOt5FivarfyeoGXIicSZNJZESXm4MsgLfBRezgrWfJ4HlwG
    VZRzsVnsqjHYcCPYa8CURFeDe3Cuon9MkGkEEKZt7wRQ5q2IH4oXgxoNR28VfQ4WyAmOru
    8C9kxICy0TrYoejWL/YL5josum7nrj8IZpJyor9RQWkosD7J39PUGTtjFlQwn796IUNgD0
    cYYIBcRx9XzqTzEkGqdNh2UPQDP2I2UorcTA6EGUb5/QMqBAkAMGqY6XT+dg
X-ME-Proxy: <xmx:FAEza4wFquh0tfK-IviF9x1JPIAI_AVUc0sRTKxqwG_ozNq6FIrQDg>
    <xmx:FAEza6GB3Fq1dMTensFD3wOuxTKT9bWJ5eX9w06MBXrsLeNMbNz9PQ>
    <xmx:FAEza7NWqAuWSzZY5spwAPBZVKzv1GZvBMtnJGpXTCYSWHWKVyavtQ>
    <xmx:FAEzaxfDbbJ-zyLuJe4t9F4YVt_A2hAPm2i6_ZT2ojmIEa0UJd5B4A>
    <xmx:FAEzawRy50jPlezCfsJcPK2GysVZxU8ckfvK6E2E6N0X4PSt5R3m6Z4b>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:38:43 -0500 (EST)
Date: Mon, 28 Dec 2026 16:38:42 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Pankaj Gupta <pankaj.gupta@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Tom Lendacky <thomas.lendacky@amd.com>, 
	Farrah Chen <farrah.chen@intel.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	pankaj.gupta.linux@gmail.com
Subject: Re: [PATCH v2 0/2] mm/page_alloc: fix lazy memory acceptance before
 watermarks are set
Message-ID: <azMA0aGB3txCpPiH@shutemov.name>
References: <20261211131648.280549-1-pankaj.gupta@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211131648.280549-1-pankaj.gupta@amd.com>
X-Stat-Signature: fy7yg3mtbnq5ubpx34twn59wmu6e9sso
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3B806120004
X-HE-Tag: 1798504731-727889
X-HE-Meta: U2FsdGVkX1/fjxDY1te02AZVvOHbeNivNpW75oaMabaC+TRVd3MeF492FsM1n5in5bGT0XeW9n2YUeOls0ud3Hejqc+zkN5d1wpFq82QW2r+sdMRBT0ctuBzXJ+Jh0intw4/h0vI6X5o7esmiABIbVu97deM3kCAq89nkeqt1JBmrHR/QWgW08sy3UQqzi9Zj85Fcg/2Stodb2cAGvgxW9PqzA6otRICe2Uhckb1A+2xlL5e91lDEZy6LAgMlv32m53SPbLGeBQrZrzTW0ISOa0pmyvt7iC18y5wfl8p571WLwdwA73KWtdPkk9m1cJu2dK1IHTIOf63mzObf5ECCdus7v+4YCVAFC3I6L9TXl1WjG6rgiTBAdkcsMUrKmzQ6fjyBqq5d6jBqM3e+NBYmHTqgNjzOwECBHLWHfAiHd9giIlLk4dwHBRxmExSSjD1u1aGmBihFZEIisxYwgRYlu76RwjzcJmuMFDAKTlGNsl8Uef1kx9cPiPVfT2yPbrabbN4pLGLeQLjHNduR/xosrrbkRhr8mLqqrxciOteQ39kRxI2LRyvBMhIfCXQuiz2q6JzkLIR4uv0dfK+s4k+kbSYcHHBI2FgeZ1BQBLuTsAsAtpAzTRpLXdQdxby/I5zm79U7bZ2GWr4Lu0Eie8NBzc/W8A9YyIu+B87ptI37dgfvlH2WaqcKhXwdtw4g8WngAQcFXDxmgomSi/Ku7XJvTrtIV0dc1/9+N3btn0mLN3tE2ETh1omZ+jK8qbBYCJPtYXESSD5+wo2MQ5SWsR/2sj+JnlytzoKmoOIoJFkA+XWnWYLs3iUW+iPTfizKTu7yfU0tO4TamY+Cgrny4m+E3rCJ+LxyudeoncsuFBPJRx3Ru6eWfQsxNnx6AbyNj9ici810i6EGAGFKyKsicAH8FdnfFHeg4+CxXmxTe31dHemaN+t0HKfz56rx2xmT+/VH9yJFv11egQa68VXovh
 kTQLKQzB
 Y2PI2ENA4uoSlaI5s4lSnQRZSTByJ1Qx7GzJxOORyUaobzrSfWKgagF0ZE4C20iLdBKk5gN58Ra3kTr3LflOuJF+I+ixeBSgXwBOins6lPK8s5EXkCOV+OYKQgNiwlOm0cai1qIWnQGNbeV6EunGDoQefjOJgX/7bYtcBzyQK4nRWMfG8bITNlN4xOQMjv6i6HsErJPYCUhSu/E23Xpa/WcMHVgYU0lbQ0ZpAON8i44NhUdpTt+yekspGenDeGavXs2pxXzUG2DKMcAJzy5iWBZCNv8UCuUDHMkreDBhWMy30XM0xu7/SJu3zdUJ5lgkNMUwylIsb6FWANsPa60n/CSR+OlfgpTEB3QusElngW2hNb/ZRhVZcdD0zHuGpvg9tpLfH+5gx57HJCaolRO/elLf6iZ4vHAZrM1kPaZ/LIskKHJsvq3xff+CSxdDbev7klmBDvlE+qG5Tns9UMCB+8e/v6wx+94f19LTBx90BfNk5BYUgAkD3oPtrPHFm2qjLr1olaslR3GtGuTvy1Ww/8q/azLVp/zPp5NJAmGA1A8i3u0ZQhNNajUuxnZxJuZt4frjTz3pPh2/TEWu81J4J5QxJi507WFRQ/0Rkt9LMgaRLRD5atnXapZ/fKWh2GG/yXdEf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 07:16:46AM -0600, Pankaj Gupta wrote:
> Lazy memory acceptance should accept memory only when it is needed.
> Since commit 800f1059c99e ("mm/page_alloc: fix memory accept before
> watermarks gets initialized"), a page allocation accepts one
> MAX_PAGE_ORDER page (4 MiB) whenever the zone has unaccepted memory,
> until the zone watermarks are set in init_per_zone_wmark_min().
> 
> Patch 1 renames cond_accept_memory() to accept_memory_to_wmark().
> 
> Patch 2 accepts memory before the watermarks are set only when an
> allocation cannot be satisfied.
> 
> Testing
> =======
> 
> SEV-SNP guest, 19 GiB of memory, 4 online CPUs, 4 and 255 possible CPUs
> (QEMU -smp 4,maxcpus=4 and -smp 4,maxcpus=255) before and after this series:
> 
>                                 4 possible CPUs      255 possible CPUs
>                                 before    after      before    after
> CONFIG_DEFERRED_STRUCT_PAGE_INIT not set:
>   accepted before watermarks    3.0 GiB   20 MiB     13.6 GiB  48 MiB
>   unaccepted after boot         13.6 GiB  15.0 GiB   3.0 GiB   14.8 GiB
>   boot time, total              5.4 s     4.4 s      11.0 s    4.6 s
> CONFIG_DEFERRED_STRUCT_PAGE_INIT=y:
>   accepted before watermarks    1.0 GiB   16 MiB     2.3 GiB   44 MiB
>   unaccepted after boot         15.0 GiB  14.9 GiB   14.2 GiB  14.8 GiB
>   boot time, total              4.7 s     4.3 s      5.8 s     4.7 s
> 
> CONFIG_DEFERRED_STRUCT_PAGE_INIT reduces the impact, as most of
> ZONE_NORMAL reaches the unaccepted list only in page_alloc_init_late()
> (Kiryl). It does not remove it: page allocations between
> page_alloc_init_late() and init_per_zone_wmark_min() still accept one
> MAX_PAGE_ORDER page each. With the series the result is about the same
> with and without the option.
> 
> The alloc_pages_bulk() changes in patch 2 were not exercised in early
> boot in any of these tests.

Thanks for the numbers, they make sense now.

Do you want this in stable? 800f1059c99e was tagged for 6.5+. If yes, put
the fix first and the rename on top, so it is easier to backport.

Either way, for the series:

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

