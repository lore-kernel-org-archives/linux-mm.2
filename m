Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB7BB606A687
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZ2OmdVA
Received: by kanga.kvack.org (Postfix)
	id 7A2B66B05BE; Wed,  9 Dec 2026 11:26:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77AE66B05BF; Wed,  9 Dec 2026 11:26:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B7EE6B05C0; Wed,  9 Dec 2026 11:26:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 47F706B05BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:26:21 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 44AE6C03E9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:26:20 +0000 (UTC)
X-FDA: 85524972120.22.C63CB00
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9BE528000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:26:18 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VZ2OmdVA;
	spf=pass (imf02.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833578;
	b=mE4reUXLBnKr7QRFAWQrP+PDJGOw8bYDO4RUewTnicou6A/TWsGD0DX/rsDbKFHTCqAF8i
	47z1eZwjtpNCBi7pGJh8aWvdolu/lxiZClTRwmzmdeohkzePK7hLJCPtSKQynmVIKgTA22
	SODtdENri4c+qooEO/bI6ONaJaex6uE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833578;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ugyu77fD7HMXk3OLanRYAGUtn0Fk4csW8E5WH/3QXhY=;
	b=JKVPVRi9s8PpdAjtC4KF6VoZBUjEUPzABxssIII7AH+5hQW3MB9JutuZ8di/wDB+peBSYU
	YKol741tTiNuJd/z6En4WT8PAwEdrCr+//QSZ+lXOvMKNbFjdj8ZMpbj/ZxgOpf/zMf7/N
	3miHcBI3vX6Q1u+bbc2NtxFLV56nQ/4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VZ2OmdVA;
	spf=pass (imf02.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C6069625EA;
	Wed,  9 Dec 2026 16:26:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196331F0092B;
	Wed,  9 Dec 2026 16:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833577;
	bh=Ugyu77fD7HMXk3OLanRYAGUtn0Fk4csW8E5WH/3QXhY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VZ2OmdVAjlU3J6QQeO+qqLR3uxVgYZ7yftDdADET6TFvvXSZtDIwqikqbuy7V4TK0
	 RGAFL1ToiQ8zZoSlR51RMx5LeoPZfON6xOYicoaW/ZrTI0OXJVuj3+HrFVLHBUurpY
	 A8t9h7a2wem6y6KwWsz87ZGUQmkp6ecXMsMgzcMsG2I3zLteupzF9+/JRmN8mhzHGo
	 970tMZJ02PZpJh6FrQpq2RrNqt8io2kk0Q19eAo7RmfGGOEzbOBAQUD5w+clCMGbyz
	 TB8+7TNgITxD672PV8/dP09Vl5DOLsCL6LC7Xl/LHRYgXm9I2zstnwVOzx3gxh43tf
	 xqKmGyE9Lccug==
Date: Wed, 9 Dec 2026 16:26:15 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>, 
	Rik van Riel <riel@surriel.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour
 ALLOC_NOFRAGMENT
Message-ID: <axmArzXLaEZevTQ4@thinkstation>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-3-kas@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207182441.2810512-3-kas@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9BE528000C
X-Stat-Signature: 5mzmfpgdj4wzz8hmzdifagy4j59xcnsc
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796833578-774411
X-HE-Meta: U2FsdGVkX1/TgoWgwYGHIarkIl+uY5B0KDZ/O+3xZ6Zk4TiSDvS+ikSUKpljTE6zzj6tC3uaSOkxLVTzpj5MyCppyxgFwIlcrvolHcnyL+K1KlgehjwAA9Em/NuyelYoHo3EW/0vILMFpWA7dMkPX0h+AMj9CLXLjbXcMPmtDtjuSZ/f30PsVfOMrzTfz1/gu+DckYF11itD/Eo2GxZZYwjq9fBqDHFq0TG5IB0TMB4NSCnKXlFQCmdO/IkScZ/84flIjoJjo4NUMSs8ORxE29mqUPqlpGfev0Ki8tbyOo7VFs9Vc6ZyRmV9RGikIf7zzeTdJg441apLxmDm1U+oHlOZJv0AA+lSIogtX5O8NgkooVo0Rw5VUi4AEXhn/xx6mq29O2lyAiGITRdJIIEnKzGeMZfKIwu73/yHnKH+sxCVOTUGmW+tGH0zbU5Vzmj5t7PeUx9/9zOFIocM+pcqrSdcyLTNigTItkBvoMspbxYJ71gLBWmLejdZzrWiHrCws/PwICC66tGKlsp0xcHoaLHJ6xF9HpcALzYsfcR5qI/OdMsh4OgCiMFBAbknQiTaAG+MsFyBHXTh1MTznMWy6l8LRy4rDFmIxIN9240GI3I4UirReN5dxCRECXgZ6GC3P55gH6/4oUDHJU7nBL/wv8mdY75ssh+JQGm7kbbDsXaceCSS5adL7/B2SUPu8mjEvY1727aRuys4X2G7NFN12YkGerFCZgQYRExcJnOvfjBvZnCv2Dd+oejCGitX5SBZjfUPBkxVTQXQ5WM55LZXpkh/dyIF5p7jljjuNSKS9silt5b/uTk+ev8S+9gVrpckvfiKMUv97bWVKuEan75qkhghojL+Wpn0AKzgGHidU38J69rvEVbBe7eeNKIZUjjiQuH7SCOfj+4Id5IZFYYHrboiiTlyJrfuEMtP/JoOQBDZpoaD+LxOGAVY9cz1PaP4pQWL5n+wY5xUNNjLFVA
 ae3wergp
 wgX102KBIjeSGDd+uwrLghxJVZ+uqrvT5LA6f0F7dl2r7cpg2MSBwaEjDzeYZ7pfB5SY5HHTA4qGlOUJoMllNBfrzriolNRBob0K+BjteRwS3Z9qf6Di+waX2/HOHISgIYfHtP/8IMyvsU2Y9HbKBQ4XTJiBa3pp7gvSqtWjwdQwop9TDWTg+y2xgtL0O5R90MEpqm0dPwGlPna7DdX4Fbdhzzm5xYKdXUratmFOqKDTWePdsWsbH8XDgBzbCH1Bxhnmc5/6hshjG54SbRkJIG0ooNz9m/wg3wC/BtIsGJejIEjAKXEQ183yXcfaDAKr9yfzVCIYIRafl55fwfnDgpoR6MmalYKVCNYmy3GfztyomzHe8515O5mNaw0cqhKbH/8dRyqNO4MlHhf3jrgitJUh4PCC4TbQK40bgKhPydNjRvoG7yLEXyKRufignwn5AoCqJl2YrUauXeDfJKcX2TnwHSjaNeUYIvfE58NIVqcQcAl7q4ExBTcK09N8Y+r2r4/TIS/SDSfVsCbeJ8Yxv68Yv92/HDakJz5JFCaYswv6/lq5Ka9Un+FpNdDYSmVC46HpojoaIf7vyvckbG9lSR72Cg3vwBGcMRSfO98YYA/k3JeI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:24:37AM -0800, Kiryl Shutsemau (Meta) wrote:
> With defrag_mode, slowpath allocations carry ALLOC_NOFRAGMENT until
> reclaim and compaction have failed.  A request below pageblock_order may
> take a page of its own migratetype or claim a whole free block, but not
> steal from another migratetype's block.
> 
> compaction_capture() ignores the flag.  Below pageblock_order it refuses
> only movable blocks to non-movable requests, so an unmovable request can
> capture a page from a reclaimable block and the other way around.
> 
> Under defrag_mode, order-0 unmovable and reclaimable requests compact at
> pageblock_order but capture at order 0.  They take the first page of the
> other type that compaction frees, mostly pages it flushes from the
> per-cpu lists.
> 
> This is the mixing defrag_mode is meant to prevent.  An unmovable page
> in a reclaimable block keeps the block from ever being freed whole.
> With slab churn on a full 16G VM, 9 to 58 pages a minute are captured
> from a block of the other non-movable type.
> 
> Pass alloc_flags in capture_control and apply the rule of the freelists:
> under ALLOC_NOFRAGMENT, refuse a page below pageblock_order from a block
> of another migratetype.  A whole block is still captured, since the
> freelists would claim it too.
> 
> With the check, no such page is captured in the same test.
> compact_stall, compaction failures and throughput stay within run-to-run
> noise.
> 
> Fixes: e3aa7df331bc ("mm: page_alloc: defrag_mode")
> Reported-by: Dev Jain <dev.jain@arm.com>
> Closes: https://lore.kernel.org/all/2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com/
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

>  mm/internal.h   |  1 +
>  mm/page_alloc.c | 10 ++++++++++
>  2 files changed, 11 insertions(+)
> 

-- 
Cheers,
Harry / Hyeonggon

