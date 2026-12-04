Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC369606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP/mK/Ny
Received: by kanga.kvack.org (Postfix)
	id E45646B00EF; Fri,  4 Dec 2026 04:47:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1D2C6B05B1; Fri,  4 Dec 2026 04:47:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0CB66B05B2; Fri,  4 Dec 2026 04:47:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A5FF56B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:47:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3AF6A1402D2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:47:47 +0000 (UTC)
X-FDA: 85505823774.15.42055C3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 78357180004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:47:45 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NP/mK/Ny";
	spf=pass (imf24.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796377665;
	b=ipTZIENWmnqh9ctqR812By/iBkaOpSD+t7Cl1n23Gphzh948dCsgP11yaoeigf8B1ljw1J
	rpY6E/cSspx8hMpwG9a5SUJPj/xp8w6SP989SeZYMh7Z5vSnvuS7XBLjTLxHI4VQsWQdyT
	Taoj3zj7yyKiu5KbFT57/lxOhF1b+Jw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796377665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SMkWVsGyjwmNq8rKQAJm6h7SUPwG7iS3J8P1R0X074g=;
	b=8Tb6NFg2bzfn5JCmqqqihBmcsYDkUVPzM+8iprzhbGeeUeN9T8y6U33EfsJBJSpHSkPwdI
	FaFxH+L77tP6Pg6ZkFIepp9zb+RivcG1CIPqiHVXtUmP7/jcuoSZobukz8bT9cd1fHLc+T
	ve8i9jWHfFE3o2BfOteO9Wvx1yefbB0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NP/mK/Ny";
	spf=pass (imf24.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E6EA261103;
	Fri,  4 Dec 2026 09:47:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B571F000C2;
	Fri,  4 Dec 2026 09:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377664;
	bh=SMkWVsGyjwmNq8rKQAJm6h7SUPwG7iS3J8P1R0X074g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NP/mK/NyE9fN8Gf4KsocnMszqzpNkE4308NWGtw/UGW9s7IET6niK4Hxx/0EFOQEk
	 ke0zxaMSyR9cLbWnIwQAHMNMVy4mwKXCXtape+5iBIyXx7nm0L7QUVDGQLr9vEQVfQ
	 1lEmdmfPZa8t8zZOXjC08JAZmVPqX8xFHoV38niI4NCG0PwAR9f62gKL9ih/YaPADE
	 ponc3QPcNowoTAHDQkj+l5vW/zJP0GXs4GudDxA4q/M9pDIOwDbSY3lhcsX+2l2UNF
	 DVk8z14wI59wsBe51dRzEdEviLg0TkUFg5kcaDWNi4CCpDaUTd8xRXjZwotyGsqStC
	 KB9nLq7h4tQ2g==
Message-ID: <5807d8b6-0206-4f29-a0c0-c49f294ed352@kernel.org>
Date: Fri, 4 Dec 2026 10:47:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/compaction: annotate data race for
 zone->free_area[order].nr_free
Content-Language: en-US
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>,
 Dev Jain <dev.jain@arm.com>, Zi Yan <ziy@nvidia.com>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, stable+noautosel@kernel.org
References: <c2d7ae8fa2bb4eda87566a19f945d11e.1@linux-foundation.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <c2d7ae8fa2bb4eda87566a19f945d11e.1@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: p1se6obdyyoro3c9rtdqbwsfhkfjsu4i
X-Rspam-User:
X-Rspamd-Queue-Id: 78357180004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796377665-175651
X-HE-Meta: U2FsdGVkX18IyNzfWgcvixCPqlXV4u4/Dp52Ip2lvA2hRZl7XQ6q4GvdoIOv+DgeR19vbCGFd5//ZqwqwuHEqb680dRno5FpDEt6pAter/bPAfSSevZ9ur5uul8Mmn/omo/NA40y3UoyALR1NRh1nL78/nCx/d1/IhCUpD5S+FDwtwQBDwOqJ81Ey9E2s2WivQEPPJ/0cduKNvPDo5OcJK+8PVPEfCtFor4Ys3RKnUnzFa3J/rCprT7rYw72HANMNrul2nOSldE3bu2Wuyin5Qk8OuAdMsXcVdSKZu1wl6209GpRfLcyFbpnzLQEdVDK3lP3iwffeXpuUAA5caR/jYQ+AakCvsqlWXZO6wcH2FYbXH3gwx5o95AF/xfAWH2f79ji/Pkf6R6PgzHh/bXdgsG7vtEZQAm352UnFQmo1MIggP6f1nFiUfKdCd1pJU3nY9Ad2pFlQkPIJBycHA/6FjS5/+3HwpG9uDPD4A0X2zBu7pRos/qux4G/kEN9inF0/d4/pVFafsCjIrx9E345/5CpRB8kRN5VlmftMqjjpO1aqEL7irvdrE/d5DBnC6hD3tFIqOgM10+eN8zU/0wE/m1DJzQZj9J1MYj86xSE6JkSbf9o0CuuDZmRH/K+mnDQ1LTmVi52/1NxdacpIuMUM5ZTnGg90QXRNwDMz7hFt6wz5JlQHu2ZANrF/NW+f/GO/rO5tRu0nJri4KuUeIjHtKFA9HqWOFK/Uv3v6QV3Av2gHnmSt6N1K2mNMBAqBldGq5o8aE03t2Wah1CejSvoa/iPfVzadifDMvSJQJ7snbZnwPRWK+QnWOIETgih7OuEGLWB8haqeUMcTOjY/OpgCi0a9NgdQGlykrNaiM+GuuC2M3TTPwe7rIyovsWmPjb8MUgEVOgs6aaxnOGN6wtp4k07wmOMegEEIRCMVYexAKFAICJxCYnqw0+FM07rruPua2ybiWV/Z23RJFL8Hoz
 kahFFqvI
 UgO4gTS9v/TQfV8gJB/d/HBAuPB8yqklYAMJ7IdQDP9wDn8ykn1kc9Cep3xjq2muo146yk+quhQzKM9fWMRJNkcs6smSdmTjtU0BtH1IkntZw/8e7snKL0UZIo+7HQj872F2OwGnFxP7ptHqhpNePmbJSOsjFE0ppYVsOlrPHyd6VAyO5Jp1pW8j+WML3AZ+xeuBqRXoOD70YgXJG8eVE4KR0al/QO/sS6nAUBRIb6sqorcK3Mk2eGGrdqmh/bu44SW9SYyKIljnoo/TPnI2U7lrE2CZoPC73BejlLfSdNZkk6fGdsYuh80o06w7p7Mvc3l4LgHX+ajmWoM8MIe+7o8s2qXhvWdpmq6VNJSz4NhXjUoSn9me6AnsEusoQdRlWs12Oz9jYtDy7GtDac4bXiU+YbI+d9Zf4I7F7ZJfMu0ja4neA1IcCBeGEcITsBEuOBiiVBbzmvV4SVrT3DpuZVaX6uM/trgf6d+2KqLlqtHdXxuOkIvHND6yHuysj9czcc4HT0IvDnAi2VsVzC7R0+7lDGM73OmsDbzF7q+qbo6UcVXHb7vJE01SZg4pRlE7zJxxHcwy4IFTIlXPMuGLpHGEy6J5jy7A3NVZ3zOjZZPssqV1c6GoP2naa70gN8eZUmXMWk43qz7uXk4VjlR1I0Th2Hxl4hgDtwvMzC7/Msc4LBraSQWMz6JGirbCVqRf+YxOhdqVzJwjjET4OjymN80RawtOjWcbOQoGPFH6/3/1wzliko4lfp8j1Rvt8YsGwy7cg57kaONf/rvZK5M0cgAydX6yoakaOKqABaW6iX1ty9OVXdJVtgukdbAgIgFxpfHS8bT7Tke1PQO70esMtfDoY4mrb9dbSctvOdfFvyu0syKElikaC+2tdwz2OWUba3qG9VdqUMc8XSOmRwv82yTWqvfR5MqABLKS9a0LNpnwK2xt5mpFBRVIXVryBpBJqVgX9MSE6McBP7GtLzRXhDSk1eq9a
 BY4lcagE
 0JcycYW/Qh/sGkLIRJV0CpnK24KQQycAck1lqEMbsv74ooqzdX6kaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:47, Andrew Morton wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> KCSAN reports a data-race on nr_free which also exists on mainline:
> 
>   BUG: KCSAN: data-race in fast_isolate_freepages+0x284/0x1550 mm/compaction.c:1589
> 
>   race at unknown origin, with read to 0xffff9894ff3dcb60 of 8 bytes by task 179078 on cpu 12:
>    fast_isolate_freepages+0x284/0x1550 mm/compaction.c:1589
>    isolate_freepages+0x52/0x650 mm/compaction.c:1722
>    compaction_alloc_noprof+0x36e/0x3e0 mm/compaction.c:1850
>    compaction_alloc+0x21/0x30 mm/compaction.c:1880
>    migrate_folio_unmap+0x7f/0x820 mm/migrate.c:1177
>    migrate_pages_batch+0x37e/0x1200 mm/migrate.c:1762
>    migrate_pages_sync+0xce/0x560 mm/migrate.c:1928
>    migrate_pages+0x8c6/0xc20 mm/migrate.c:2037
>    compact_zone+0x539/0x10b0 mm/compaction.c:2660
>    compact_zone_order+0x1b8/0x230 mm/compaction.c:2795
>    try_to_compact_pages+0x20b/0x630 mm/compaction.c:2851
>    __alloc_pages_direct_compact+0x98/0x2b0 mm/page_alloc.c:3722
>    __alloc_pages_slowpath.constprop.0+0x452/0xdf0 mm/page_alloc.c:4401
>    __alloc_pages_noprof+0x28a/0x2d0 mm/page_alloc.c:4794
>    alloc_pages_mpol_noprof+0x1b1/0x470 mm/mempolicy.c:2270
>    alloc_pages_noprof+0x7a/0xe0 mm/mempolicy.c:2347
>    io_mem_alloc_compound io_uring/io_uring.c:2848 [inline]
>    io_pages_map+0xb9/0x330 io_uring/io_uring.c:2892
>    io_allocate_scq_urings+0x231/0x300 io_uring/io_uring.c:3933
>    io_uring_create+0x29c/0x9c0 io_uring/io_uring.c:4091
>    io_uring_setup+0xb6/0x100 io_uring/io_uring.c:4203
>    __do_sys_io_uring_setup io_uring/io_uring.c:4230 [inline]
>    __se_sys_io_uring_setup io_uring/io_uring.c:4224 [inline]
>    __x64_sys_io_uring_setup+0x66/0xe0 io_uring/io_uring.c:4224
>    x64_sys_call+0x1816/0x1d90 arch/x86/include/generated/asm/syscalls_64.h:426
>    do_syscall_x64 arch/x86/entry/common.c:51 [inline]
>    do_syscall_64+0x70/0x2a0 arch/x86/entry/common.c:81
>    entry_SYSCALL_64_after_hwframe+0x76/0xe0
> 
>   value changed: 0x00000000000002f4 -> 0x00000000000002f5
> 
> nr_free is only updated with zone->lock held, but fast_isolate_freepages()
> and fast_find_migrateblock() read it locklessly to skip an order that has
> no free pages.  page_alloc.o is excluded from KCSAN, so the writer is not
> instrumented and the report is of unknown origin.
> 
> The race is benign: a stale zero only skips the order for this round, and
> a stale non-zero just finds an empty MIGRATE_MOVABLE freelist under the
> lock.  Annotate both reads with data_race(), following commit af1c31acc853
> ("mm/vmstat: annotate data race for zone->free_area[order].nr_free"), and
> say at each site why both stale directions are harmless.
> 
> No functional change intended.
> 
> Link: https://patch.msgid.link/20261102081919.80625-1-hui.zhu@linux.dev
> Fixes: 70b44595eafe ("mm, compaction: use free lists to quickly locate a migration source")
> Fixes: 5a811889de10 ("mm, compaction: use free lists to quickly locate a migration target")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Acked-by: Zi Yan <ziy@nvidia.com>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Brendan Jackman <brendan.jackman@linux.dev>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: <stable+noautosel@kernel.org> # KCSAN annotation only, no functional change

Thanks, took it already yesterday from the list after our discussion.

> 
>  mm/compaction.c |   14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> --- a/mm/compaction.c~mm-compaction-annotate-data-race-for-zone-free_areanr_free
> +++ a/mm/compaction.c
> @@ -1601,7 +1601,12 @@ static void fast_isolate_freepages(struc
>  		unsigned int order_scanned = 0;
>  		unsigned long high_pfn = 0;
>  
> -		if (!area->nr_free)
> +		/*
> +		 * Opportunistic lockless check.  A false non-zero is fine, we
> +		 * inspect the freelist under the lock.  A false zero is fine,
> +		 * we just miss this order.
> +		 */
> +		if (!data_race(area->nr_free))
>  			continue;
>  
>  		spin_lock_irqsave(&cc->zone->lock, flags);
> @@ -2031,7 +2036,12 @@ static unsigned long fast_find_migratebl
>  		unsigned long flags;
>  		struct page *freepage;
>  
> -		if (!area->nr_free)
> +		/*
> +		 * Opportunistic lockless check.  A false non-zero is fine, we
> +		 * inspect the freelist under the lock.  A false zero is fine,
> +		 * we just miss this order.
> +		 */
> +		if (!data_race(area->nr_free))
>  			continue;
>  
>  		spin_lock_irqsave(&cc->zone->lock, flags);
> _


