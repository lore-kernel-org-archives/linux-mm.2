Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43735606A687
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LB/GwYC1
Received: by kanga.kvack.org (Postfix)
	id 2D1836B05B1; Wed, 30 Dec 2026 21:23:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 282C96B05B2; Wed, 30 Dec 2026 21:23:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1991E6B05B3; Wed, 30 Dec 2026 21:23:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DD0466B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:23:22 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4BD3DC0D05
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:23:22 +0000 (UTC)
X-FDA: 85602681444.21.3C85656
Received: from out-125.mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	by imf21.hostedemail.com (Postfix) with ESMTP id 346961C000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:23:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="LB/GwYC1";
	spf=pass (imf21.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.125 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798683800;
	b=ahooHECKMr/7TtKQY2RpWgpEFLNL54fCQ418ufQ+QjGJUQ7MRVM9BdeT3j8Rh51AucxK4p
	JQvKpKB9/nAPjnTDiZ+0+Wsn9ayOX9tApEJ5OvG6wtUMtZJCllpueZV7T+egXPhUggLYxH
	NMuBasEz+W6mGW4B9mREaoKgVYIKqfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798683800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n27KmBkSKyYZZV4LF097U+mOdp7GI0t0w43Iqelw0B8=;
	b=PHz3zOvCWqIAAizQIn/u13sZdDW96jyGkBfUFVIvrlcn3TxfKloCNg2ReyKouTNX3VDvIp
	aovElznIqvXmJkFWlEntrnAiTBeYATOFdQ1YgUcqQFHlONn5a/f16m3HFbHoZ6jWHqXoeK
	FFXZ1OmQMk39aM39IPqTcxC57MeIkuM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="LB/GwYC1";
	spf=pass (imf21.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.125 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=C3PXiQBU+AwQsF/D+m1Q7KkHeNDkk+O5u22+A8ucYjE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798683798; v=1; x=1799288598;
 b=LB/GwYC1WHUBPMrFHZZVzQ1oXJKm9rJBgwm+piGFxS8spGLP3shSoCgeG+4XFNFNv2ieQ8I0
 piZBu4cF7L1dCTljG1SGG1ncOZ8Kn314gOb/bs7P1mno33esfKJwcBRBRyPfQUcGg/x4X8nPE02
 v9Jxej804RQHgPbpMKQw6B/g=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e9fb05587dc2daf4;
	Thu, 31 Dec 2026 02:23:18 +0000
X-Mizu-Trace-ID: e9fb05587dc2daf4
X-Migadu-Flow: FLOW_OUT
Message-ID: <72dbba7a-ba5b-4b7d-84c6-3ac277ede157@linux.dev>
Date: Thu, 31 Dec 2026 10:23:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH 0/2] mm/compaction: optimize fast search freelist handling
To: Cao Kai <ck@hitmux.com>, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hui Zhu <zhuhui@kylinos.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261230123826.288731-1-ck@hitmux.com>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <20261230123826.288731-1-ck@hitmux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: nh98n9h75e64regbbr33ajm3gxkft6yd
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 346961C000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1798683799-797711
X-HE-Meta: U2FsdGVkX18DpGiVZ71ESMi5tbHKiiZ0hoZfr1QKB0AZoVCm3L9q44ajHR397b8tF5TMn/KTxAycVH6WxYl5AiBMd5yRx8ZVyLcaoz2QT2yuzqkabec7zfNbBs/77QOr9UW3VyMM+KVBnCQM+XciwlXHUA/Mg8kRuKiTuyXecL9JZW5ZHBabNd2VsON8b1/B0D+4vWMo5nVAwI+vKIoC6MkzeQ0m5+qxvg5sP3DXog3id34kCL1y9pd/lGIp0iyACag9V50Ed86a1lTNeQi1cCJIq8QwF/g6DMv6ed9y1OAUgNcDKTWCqPQuQwVfCokSVay91USJqpRGl7aqcgxrc2cDbglbwxVePfzqSlbuOKsP0sgsz+IAECbjd7hzJOX9KuweuS4LYBzTCdPUzjGq3XMdCJ+ZtqjqM2vU/uaGcay2pWYXWfDxVMybzKg9InBsHyZL/FvX5SVdXdoHrWYAIOgZcpJkmvCoxMtXmSzO79c3pqo+5ojB55NFzNT07Z1W/9XyOEsQkdV26T2jIfANd5jq8/2S48nqYw9B6HPBZlrUeACeSEFmQ04SyafEtijjvIiz5oB1FQWxx6FGsO8RGlw7KMiPnHIfSGOwxnxdUydCCfxYa+Xr/+ocNg/bQEF7S+2FAzKqD6sYnV0Df/qZnn0Gz0/MsRLAtWoYFX+Kg+Z/PAA27v/O2qYv00uK5GSy6uLk9v3kM4TZK1dZn08FYVxFF26jQtZoH/iM5DDocBXtZs8o1ES7ZdgV6kcQIWn92+ugv/5ebYF8C5nmP9T00jgI9jdfGoJ7BNSTD+Um3XjGzoAVPbuyPU5yvwSBTBO1WeVOqcWvFII5vR1A9FmwOYQZNv/bHXahEbF2HDbMM1sAP/8liIDBJEppWR7Osk5r5BZNmV0HjrPnqqY9S6PaDWf2wkwnOS4if6IJLdb1roO+Vs+fWr8nGFHbyags9wGSykB5i+DHt61gBz9F90o
 IdMnawi0
 pw9GuNxyFgW6oCtfpbHrj8D0TpQKM9dHV3IZvlK9YVpC51Z67HkZ48tiPl1PrANRZNWFoWXK+B9eC8gORELmgCKt566FR4rojaYyPKDH11xB3ujx41TWSnm5xJAToBAZwXcsQPbulHud4UtnStIVZNUwiYqCuCVGtZNNVSexgIVUlvz0HkdmcJxKRJxEtZOojSAQBJViEyDB6xNhP0qOW+UxuYaYBItWl41YCacMQZ9pkp793RHlhh8DSi/ET1I86Ks+cToHXnAMfSGln0uHfDPOIYwa3cjP8onPHtO7MQvymY1YIJ6vaxv8XkGSJLlfByjWva70TuH8CxhV3rG9KYTqkq6k5ecllKGDgbatX0XUCIno2aT8CyYNILvqkUO+4H+GVEXUHVb3YYf6nr5cSmuRYeFLxoYGfnpWlMKtXERRIAbFBKIphz+yjdg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cao Kai,

2026/12/30 20:38, Cao Kai:

> This two-patch series improves the list-reordering and lockless freelist
> pre-check paths in fast_isolate_freepages() and fast_find_migrateblock():
>
>    1. Guard move_freelist_head() in fast_isolate_freepages() against
>       being called with the list head sentinel after a reverse scan
>       exhausts a non-empty freelist without finding a candidate. This
>       eliminates redundant list_cut_before() + list_splice_tail() writes
>       under zone->lock and closes the transient false-empty window on
>       the freelist head visible to lockless free_area_empty() readers.
>
>    2. Replace the lockless !data_race(area->nr_free) pre-check in both
>       fast_isolate_freepages() and fast_find_migrateblock() with
>       data_race(free_area_empty(area, MIGRATE_MOVABLE)), preserving the
>       KCSAN annotation while skipping orders whose MIGRATE_MOVABLE
>       freelist is empty even when other migrate types hold free pages.
>
> Verified on linux-next (next-20261221) with W=1 builds (including
> CONFIG_KCSAN=y), pahole layout inspection, and 1 GB 4-vCPU KVM
> fragmented order-9 THP direct compaction tests: 30-run interleaved
> non-debug SMP regression checks (baseline vs patch 1 vs patch 1+2,
> 0 kernel splats in dmesg, no THP success-rate or latency regression),
> plus custom instrumentation showing 28.0-56.7% lock avoidance in
> fast_find_migrateblock(), 1.9-4.5% in fast_isolate_freepages(), and
> redundant move_freelist_head() reorders eliminated on 1.8-7.6% of
> locked order scans by patch 1.
>
> Cao Kai (2):
>    mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
>    mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock
>
>   mm/compaction.c | 15 ++++++++-------
>   1 file changed, 8 insertions(+), 7 deletions(-)
>
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54

The lock-avoidance numbers are helpful, but I didn't see any end-to-end
performance results -- only "no THP success-rate or latency regression."
Do you have throughput/latency measurements showing the actual
improvement, ideally on a higher-core setup where zone->lock contention
is visible?

Best,
Hui


