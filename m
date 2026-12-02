Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63394606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/TB3/bz
Received: by kanga.kvack.org (Postfix)
	id 7E5BC6B061E; Wed,  2 Dec 2026 08:37:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BCFA6B0630; Wed,  2 Dec 2026 08:37:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D2886B0631; Wed,  2 Dec 2026 08:37:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 401BB6B061E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:37:41 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CCFE6802EC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:37:40 +0000 (UTC)
X-FDA: 85499145480.02.47A7388
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id F1BD51C000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:37:38 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/TB3/bz";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796218659;
	b=YpFiVurdp4z8ZM2DQViNzzmsyL/qdW27gspg6L6chzakI2mQXwRIpg3rhTT9ieyNSoiASH
	IGrsCFo3d2Boat3Fbx+LMjmoGh65fMrlHDbVF/1edhbv4KULNpdsYfyqtOfE8mBsE3XniY
	lomExhRUGlKLHQIwwXObK41KBinaAnc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796218659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2hDiGq7jSgNcgszfeZ2X9aDULK3oaWu5xqYXuOVznis=;
	b=lYJOKxbOnwpmtQXNIt2ZglRAHvnozD8vQpJoZr4+aAKp3Z+Vssjlj0ooZRK6CdidI3WNoo
	jX3YL5QlaOPym/tBgZu0iG6GyjfXXliT64XpxI2YnhQIIchJ6wkMfCUInmPdCreTz0vRmK
	Rzc5YdiBhBAplBsxpDnZYgJ6ZO9jC9I=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/TB3/bz";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A8E243866;
	Wed,  2 Dec 2026 13:37:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E4D1F0089A;
	Wed,  2 Dec 2026 13:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218657;
	bh=2hDiGq7jSgNcgszfeZ2X9aDULK3oaWu5xqYXuOVznis=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z/TB3/bztxHVq7vX+hpT5Y/FrvTtA07PKCGjmwzZRAx3k/O+zsKqAgLBq5M98Hb5x
	 1r0Mp+pGuiP5smL9OhRL+foQ5NNvS2bQ+Lsgn9t7ToX4eUi3jMvNLEjxsR4FqtLTUe
	 4tha4vmgKGzMpqsuV6Icl1H3bUJdxbHhQrZ7rsE+Pd7elrZ8p388A8/+GSLjjzVRtb
	 q4sV68uvO0LserOH0ZAbuxykWIqXz2NUOYwro4Np5gf8sCvoEUvMEq3Wn3jphFCuHx
	 1aWlx/yyro7Nwrv1yffZgv2dQJr+ttJ3snUqV7FyHHIkmIgp+SvPXi5jCgZMHZrnYZ
	 EAQJkWUCTJeFA==
Message-ID: <42981348-b693-4374-b8d7-3520835ebb5f@kernel.org>
Date: Wed, 2 Dec 2026 14:37:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: compaction: skip DMA-pinned folios during isolation
To: Harry Yoo <harry@kernel.org>
Cc: Jialin Wang <wjl.linux@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Khalid Aziz <khalid@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kas@kernel.org
References: <20261201154606.548937-1-wjl.linux@gmail.com>
 <5cda167e-4e2b-4267-b6df-a85242684de7@kernel.org>
 <aw91lU_1m__NsxVN@thinkstation>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw91lU_1m__NsxVN@thinkstation>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7yyxizyzgtp1qa54nrqnoh4bu6jc8w6g
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F1BD51C000E
X-HE-Tag: 1796218658-473990
X-HE-Meta: U2FsdGVkX19jddoYQFiHUA//KX4S4g6tpxMqut6h8JDFe545c++xAABXSd79gI+zaiKCJJ9ws/nVBpLat8ECWVxJVXNukPThiF4DXKOl1MRrJYiaX5p0GcvigSH+RM9Ic8l9ymP45SDiIKeJDbE+FlkS1KvxEtDMz2VClshxLCrz/GItWUteg7zsrKeA4DzyfAXWm+ghK97B8gErb5NlmqaIr3kMdgiTNtVQVSKVO8v6jkEr5N+GDuuBfiZMWiuhelfjM66XpdKIoOH+TLfQi+gku6Ilyynt3giKg2Dc9XEIVu7PvYTGIn0JRFpAgdBFV9P17nf/kJNst6hrk/80gsoE+PqEQVrTkgI4qAJ/S30SFp1WDHtin7JLX2YfNRDUpgQ3FTLS5mR3JcvPYlyXi5m0ZLZcz2S/lHu8FthVIJFCl5A1/J84B8HdzRBBLUZO4Xj7k6FTrpa+rd1tdpa1e9sBmxMvdUa5plGDp3fxDA0uBR7kqVTCd8zkQ5PWiENTK7Z9K9s49bFYMOPFBbi33J5nekic6i7zETILK7Y+AQfMPFlZIXBsi4T7bbQmPww3D5unOXS+HJ9jWeYqj1Y74lKM812b7tzuDwjnSYEY+hkLxLC1lUvIft7vD/JAyaD0gOSoVbDdV4uRuyifIMEZ1xELybo/YeazxWJbMS1jQrAi/etsYw7nQ5oSb2v7RMG4LKWKd43pnGAoVcyVaGFYpFHqxpf27IeWBojCjfsVZG2649HqOSaofHUj9z7p86KTc9vjF/+LQLC9XW73FiMsKG7sP1QBiQ8pukmfOchCdq6puZXBlbgdpIFKf2RjJ7+TlN1SPbtML/ZPmQloUbqbC2IZt/0Gn/p7n8A3JqmMXetjN11yjPLrM6Se1cLeWueXyFbxPjr4MLeDQTWtB4+uGGsGajZF8P1vXdjO4+zJaWTtseJ3XnbbURZmepnaU6gxdsL4leGOIOGS6cwxZES
 5I2JZF0D
 G/j4y4sK4cVDpdOMhVFGfjvV7PnaXP/NVopd/MhIoPXFkk9mv0o7NV1/n6XFZJi4N1U+2rE0RiAks3oTWSmx9biuLioD3RMZR8F5XYmFIDmPvI39xTs4y/kaTXsklKAfwVgEM5p8MLnY8y8cwYShf6mrBZjPa1JIQA+Lj2GqO4Wx7BzsHFDZNvys8Yw3ExR9dmCdObWyC1gahtFbzuCb2NCpeHkWqwZ07L5IOpLxQG5LuIY/U9mXc7nIZS5mGMO6a1tZP7WIb+i10Tb332PISck4Hi95W9tJDhwgM25qQy6px13UfWEEOgld7dEhSEF3HyN/jTEYeieDX3kRLqefaRw/aCsB85JfBcs23OcHiy+3RyuciOFNFEXTQK+YuDBPLIhvj7NatV3FxazqHHpxHz4nUHDXjppDEynErMUdPeZqSGE+BaFnbctPV3d4dJpXMfcfBkDxuRKGdQQpi0OywPPXl7V7/vyJ2rlFR+X7fefy7QepfS7+9vRj/2wFUtAHYozNToYCSUgOY6a7/e5PcH3pr9KFJaWw7HKh029OFhQUF76mwoHxqtodZqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 03:19, Harry Yoo wrote:
> On Tue, Dec 01, 2026 at 06:48:01PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/1/26 16:46, Jialin Wang wrote:
>>> Migration fails while a folio is pinned, so isolating it during compaction
>>> wastes CPU. Currently, isolate_migratepages_block() only checks for extra
>>> references when folio_mapping() is NULL (anonymous folios not in the
>>> swapcache). Folios with a mapping are not checked, including:
>>>
>>> - shmem folios allocated by cudaHostAlloc() via
>>>   mmap(MAP_SHARED | MAP_ANONYMOUS) and pinned by the NVIDIA driver
>>>   with FOLL_PIN | FOLL_LONGTERM;
>>> - shmem/memfd folios pinned by VFIO with FOLL_PIN | FOLL_LONGTERM [1];
>>> - other folios that can be long-term DMA-pinned, such as swapcache
>>>   folios, ramfs folios, and file-backed folios pinned read-only
>>>   (without FOLL_WRITE).
>>>
>>> During direct compaction and kcompactd runs, compaction repeatedly
>>> isolates these pinned folios, unmaps them via rmap, flushes TLBs, fails
>>> migration, and restores the mappings. On GPU hosts with lots of pinned
>>> memory and heavy high-order allocations, this makes direct compaction
>>> very slow and keeps kcompactd at 100% CPU for long periods.
>>>
>>> Skip these folios early in isolate_migratepages_block(). To avoid
>>> hurting other workloads:
>>>
>>> - Do not change cc->alloc_contig (such as CMA and virtio-mem).
>>> - Only target FOLL_PIN, not every extra reference (such as FOLL_GET or
>>>   short-lived pagecache references). Checking for any extra refcount
>>>   could skip normal pagecache folios during read(), or folios with extra
>>>   references that can still migrate (such as AIO ring folios).
>>> - Add a helper folio_likely_dma_pinned() instead of calling
>>>   folio_maybe_dma_pinned() directly. For folios without _pincount, it
>>>   uses folio_expected_ref_count() so a folio mapped many times (around
>>>   GUP_PIN_COUNTING_BIAS, i.e., 1024) is not always treated as pinned.
>>> - Check folio_is_longterm_pinnable() so we do not skip folios in areas
>>>   where long-term pinning is not allowed (such as ZONE_MOVABLE and
>>>   MIGRATE_CMA). Any pin there must be short-term.
>>>
>>> Also move the !folio_test_lru() check right after
>>> folio_get_nontail_page(). It makes sure folio_mapping(),
>>> folio_likely_dma_pinned() (which may call folio_expected_ref_count()),
>>> and the anonymous refcount check only run on LRU folios. If a page is
>>> freed and reused as a non-LRU or typed page, we will not inspect its
>>> non-LRU fields or risk hitting folio_expected_ref_count()'s
>>> WARN_ON_ONCE().
>>>
>>> Benchmark results (8GB VM, 4 vCPUs, 5120MB of 4KB shmem pages pinned with
>>> FOLL_PIN | FOLL_LONGTERM, 50 x 2MB GFP_TRANSHUGE allocations per trial,
>>> with fragments memory, mean over 3 trials) [2]:
>>
>> But what about short-term pins that are long gone until you actually try migrating?
> 
> Forcing all long-term pins to migrate pages to an unmovable
> pageblock would probably help here?

I recall discussing that a while ago at LSF/MM.

I think there were some concerns around added pinning latency and unpinning
quickly after (long-term just means "possibly unbounded" in practice, not
actually how long it will be).

Because once you unpin it would be misplaced.

-- 
Cheers,

David

