Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B6C0606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U5FPqGRI
Received: by kanga.kvack.org (Postfix)
	id F03B46B05D6; Thu, 10 Dec 2026 01:43:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E65AF6B0714; Thu, 10 Dec 2026 01:43:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D54886B0715; Thu, 10 Dec 2026 01:43:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B76496B05D6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:43:11 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 46877160658
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:43:11 +0000 (UTC)
X-FDA: 85527131382.14.EC4BAC0
Received: from mta0.migadu.com (out-11.mta0.migadu.com [91.218.175.11])
	by imf20.hostedemail.com (Postfix) with ESMTP id 341741C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:43:08 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=U5FPqGRI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.11 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796884989;
	b=dVpGh7cyOJ0/WSW0Mk5WO9wjBZbPBeZjveVEIs4hTBdBENwPM0Cko8ZCyicpQ1SLuBfWda
	Iy1dmHHI7IBrXKtmUtm31KVY5qfxIb3qqEPNu+i1PnCFv8jm/wIG+sB7xmKKeHn3pbxHqd
	3bo2lDiiDNWZrEoNs/xKY7gkBgTr1oc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796884989;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g/7D6+qa7OWWYU1C9M30/D+zSNoD5ZH7INC8X9/VE1A=;
	b=ic5xknJrVT9XlZbDCM3A5Xl4EBvMhjZj+Rvez6deow0r9bjLtR6O4Qb0uzp781Z+2PQgLp
	f5+OwY3McGyfEAWVdXS+9vNOnzJjNDyrn9QXJCXCZl6hXh5Fu6Naz2GVy8gS7ZvDxt4VSp
	AT6AKL+dFWBcZ2yYwW8kZ4VddyvPKdE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=U5FPqGRI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.11 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fWoJQ2TuUd4QSaAiAqWSJnkHdq3fzqCgNymO5TrYKHE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796884987; v=1; x=1797489787;
 b=U5FPqGRI+83JPrWFRUzOqxpv3btCZGcQw+F+xUfxvCoGjUHw6OTcJKzY2+H+Ue0lmM0rpL0C
 lBnUQTu4CXkh+tOvLVhrdjtDuX+b+7nNudXjXM7Ek6SdzX+QRYzPAKFtaWnqujOLt/TO+cnYefQ
 OVjGFbA3soMynbKtxfvjt/fo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7768a47fc19edb8f;
	Thu, 10 Dec 2026 06:43:07 +0000
X-Mizu-Trace-ID: 7768a47fc19edb8f
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 06:42:51 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Alexei Starovoitov <ast@kernel.org>, kernel-team@meta.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
Message-ID: <axpJa_FxsGwO-9Gk@fedora>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: soggw696e37owezafwpq7xr8e4pr5b85
X-Rspamd-Queue-Id: 341741C0004
X-HE-Tag: 1796884988-258635
X-HE-Meta: U2FsdGVkX1+HQrGpCRDJ8jPwg04ISaaO2gZVUCOwsxAaoEya6b3CCcy7I9ngsNOrfD46rUyyq8FygbyhxPdcwd67JWEPR9LuqBjtTmVymfEm/Ff14i4uAB35CBUG676q7c85ZMVZZjvbyaAwCYa1AQFne2tvukseuYwUjaiiwpMMYEeaZmQ6vxNTOXK/ChP1IDMQT+YdZ873F8aE2/hvQnzFVXstDJZph31vL9J4oPaxdG6twJ0uMNdf62qZ0CceEO7mAFZZ7Zkqp3eiyxTeBs7o6Q+spjojYf2KSWZPRnLB01VxdQkNJz4zuetLyX9oGPPZnRYiqMW6TgJYsWhSPmJw7gAELpTlDMMA3dhpm38/vD2y7wBKQ8R1L6OtSAGJI11iqN/ANqS1HpQ9XPUFnXdvy7B5FsQgsIusE79MPQZWly/mwI6nNjlIMSbxYB3slE7guV5kuWa56oaboNfGBA2syD+3VTi4zkdV4BDyuICcjNcPEUKEIIPowBTi7yQD7EO4Juq+XLEuJX+YMFYlbcMTUB1Y+llTNtEELmMk6HPwadyX0zs+wvhRJjYalhCX+ag7LiTlRGnkpVgWHQ1lj6SjaXpCdoXfuMwAcbgItikGaU6fbzIKWQlfYTJh6YMo6H7bM4nqYQPR/2rwyY+uu8F19SgQE02kq4Phwe0cDzM6UlUFIgLj7pHe02wqXDfEP+KvMR/a0Ji+G8TinrMJMJCYEuK+yxLKKqZ/1dsRLzEtN1pRIFCZtKD91f0hSRc91Hxto2xjoFnFtKZt3fagJgv2n8BQP+CuDMSw/7tTMGOpZDCcKWBtCtvqnc/M62TASD7FVE7S7iz+oI2qZ5UFtzuBZxNfBpJjZsEsm8JeJewakr4cjLRvWEQeBExhWaAxHHptnCQjlubXCv+h6Fz7+xA2SpGO6vbWjEj6+HwR+T8M4AcAn9k8tmFIQrl9kOEUNKZbHo6OwBcAFNhLTaO
 MUccfguy
 YmH87qjiWD7qEtu6Fi1VmKMGMpOxlTzPPXuwNC6c8HyEum2ZP14WUn40tXK1cAksSN3OG+I+4EfziNYglqm1myhKCPLCmDLaiCmKXfVqA78Uwq6vsL8DmI7yc/h8Xq7CDFqXqiWSQV3WdSeYk431p3yboG6fnPd7nE6XFH1cvSw+TytZE7GoNlPFAozS2+wbyEJVnptc5VLoTA8R4VppaAQIdhOfjW0y3rUToBm2FvWsLKC+LI4jTj2IzbMXIYMjZvmFlyob3aztNbviFA3okj2jgyHGDuGaWk6OPOfweGRLf68Gmhf/TUcfz00rU4BTj0jLaP2Sovnp4qZxlx5zYB6lSHuVu3fwg94L2hLOmg39hFLu02UDnRh4ZOaoQ8Dm961NOQYEwAzzJujw6gvGM++RSWp29dRo5A5mLj+HaH8sC5r1eBf4ZsQl1ZJOnyuW/Z1X8e0IdOvSGCeRR0hGnQBF86kZpl5VEQ196i68NomPR2SoWs/nVxpbuA0V9A026NtaEOq8zr1TiVTrkr8745MtRQj6NjCazvaaAuS89s57fHOpm+Y8GGLpGNVGGnwj9BELSl3AEKJnaFICAkk9GNCFEMMS0ZJ7G03RFa/AlgtuOVnlRZ7n4UXL0ONVddsJOHnA8E6lyVtNGb3pE6Cx4kKLrvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:36:35PM +0000, Harry Yoo (Meta) wrote:
> kmalloc_nolock() allocations may acquire a spinlock (callback_lock)
> when checking whether a NUMA node is allowed in the cpuset:
> 
>   kmalloc_nolock()
>   -> ___slab_alloc()
>   -> get_from_any_partial()
>   -> cpuset_zone_allowed()
>   -> cpuset_current_node_allowed()
>   -> spin_lock_irqsave(&callback_lock, flags)
> 
> Calling kmalloc_nolock() in the critical section protected by
> callback_lock produces a lockdep warning:
> 
>   WARNING: possible recursive locking detected
>   bash/125 is trying to acquire lock:
>   (callback_lock){....}-{3:3}, at: cpuset_current_node_allowed+0x8b/0x1c0
> 
>   but task is already holding lock:
>   (callback_lock){....}-{3:3}, at: arch_rethook_trampoline+0x0/0x60
>   [...]
>   Call Trace:
>    _raw_spin_lock_irqsave+0x3f/0x70
>    cpuset_current_node_allowed+0x8b/0x1c0
>    ___slab_alloc+0x334/0x750
> 
> Fix this by not calling cpuset_zone_allowed() in get_from_any_partial()
> when spinning is not allowed. kmalloc_nolock() is mostly called by BPF
> and it does not have much to do with the task like interrupt handlers.
> 
> While at it, restructure the loop to avoid complicating the if
> condition further.
> 
> kmalloc_nolock() can now take partial slabs from nodes outside the
> cpuset of the current task.
> 
> Link: https://lore.kernel.org/linux-mm/aw7BfOwVJ0ghUIHT@minisforum
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/bug/linux-8c5a158f-912b-470d-aec0-8abe8a5d329d
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  mm/slub.c | 37 ++++++++++++++++++++-----------------
>  1 file changed, 20 insertions(+), 17 deletions(-)
> 

Looks good to me.

Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

