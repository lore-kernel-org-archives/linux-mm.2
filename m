Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E367606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lHqHBgQS
Received: by kanga.kvack.org (Postfix)
	id 873316B0749; Thu, 10 Dec 2026 04:00:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 824096B074B; Thu, 10 Dec 2026 04:00:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7120A6B074C; Thu, 10 Dec 2026 04:00:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4CFBC6B0749
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:00:30 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8BF611A063E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:00:29 +0000 (UTC)
X-FDA: 85527477378.26.B9921C8
Received: from mta0.migadu.com (out-3.mta0.migadu.com [91.218.175.3])
	by imf16.hostedemail.com (Postfix) with ESMTP id 55ECF180010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:00:27 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lHqHBgQS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.3 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796893227;
	b=4szYjWl9UVLy5XOkTKYcq+3QfeNNcpJJnHOPJSInM/W5CUo6gCPe79VfWloeMz/ia2LWy0
	authoW6BmLODinEhI/RMoLXsIbjSw60NvLBBga2CVQpNnD60Bwv86pO/lh7HUc5P5YU6CV
	xRt9QCuBSy9DEcLRe9Tw6xlw+0ouW/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796893227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OLn4Y+/WJz0K8/ZusIxrEl4kZJ/TrS95PblNVHQarkw=;
	b=REePPufDs6OJjkrM1zwoZSQaKj6xkKm/TtzDIk2JTnsEQt27QIYi0jLMR82FNS6J44c1ZZ
	vIjlCw5V1g9qvoI3wttJQHso1aZU+eerctQT3cibyRGLKnc3cgtoMfvk3whmKz1Z65/w1e
	pY2J73jzs3CxtNr+BGT/iBiJmV3LDqg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lHqHBgQS;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.3 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9wAT5MSFfEn0WfgYj56JMXeFV7kUfEEN14jlPCr5imc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796893225; v=1; x=1797498025;
 b=lHqHBgQS+raJFoN6ReIhTs1OC/z+BgQV7gxgGsgyplOC6LJDLHa3r7u2bkHlKdAo93nFR42E
 x5O5+CpRb2VKKfYx/19RK3leOLp+9SQoASkJ082VOzLcYomxTH4CWPeTuSeLnvbf9BmY/xQWy+T
 DzNNRG8AXeUx6KoJ4Xa3rkoE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7eb2ccf78df12442;
	Thu, 10 Dec 2026 09:00:24 +0000
X-Mizu-Trace-ID: 7eb2ccf78df12442
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	osalvador@suse.de,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/7] mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
Date: Thu, 10 Dec 2026 17:00:15 +0800
Message-ID: <20261210090015.7699-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209113010.86993-2-songmuchun@bytedance.com>
References: <20261209113010.86993-2-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5akktsc64nuu6is6zhcyfq9iodtn9ugk
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 55ECF180010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796893227-486160
X-HE-Meta: U2FsdGVkX184fooaDMpLar9YkxP7oAh53PVWO0Ym1kFIfhumVUvTZt2/LYN9E1W2RdAMZMKRJqis+YJrAFx+lN01ltevV7ro+TYxgPWjrTCJKpHycbEc5Rx+wEgWMZ42/qV8pBjXJplFER53PNwlH32O5iEFD/hJwD+21suVuFdphyvDQLF052E0cQyHuK3NqzqxDfWXC/IdL4zxYfLm/TvdZ4C8dyEzr5tJ5ngBojy1DlzYuMTMHCNNJzbwWI0RK5MPT95KGjHDXo8wRlp7TLNnZbn9z6VVfpCWlUYudhF33eIm1OwR6bgsAQW7aDAnaRoM7JElNdhQnXhqKoAh5XANiiomVmzpyN6BX+NA3gnEMx/YbjA58FNB6Lc189yVomU9OgjhZYdeLWWi4YfdoXfMEzXkDXaCr3fmoRPzZWKvzDRsw/ZV9j60Xj9pC145ys13iGgtjtz8Bqh1e9J1cCCax8lTinRdjBDN2Xaxt0iPu0JIz3QlUG+QyJOkK+IECqndRInlLaUY5Lm3ki1IgN9TO1Jp8Gu5Uwg31uR7XfiEzpFzYyV0vHAPiCN20VBDDxoUsoRhRQEPwGIqn0SQw1YURjAvqE3vguAYkQp5EGuC7r1hhHoSnH0MqFTt9FROnQhq1d5NOUJ0424swmJtxa8YyPLx3nxtIPwolEBOQbFSUGFqjjfLH6ZNTubTASPBPo84OinlevRl62YTtz+MTZjUBm+LNCmGOQnWGhkfs53tVHH/Qfo0j7pnYtdcRwRXyYbpYPWUQa7L9mNKejrz8kGSMZWc18t3D9/WhAehy4V9UB+KCCTO2/W+TppZCni1k+RUcFCABV5LmX51tW0kCFlRcJslIvPvnBKCDvcbi1yiYOON53cFlLqAoUPiu3bUu5VD9CaxkKF3jQBM/HOc6/6Q5Er/jolQbMtZSzDpo7h5DF306K6BiK/uiFA2PcJaoSq/t7y5QbhAWMgWiOY
 fLuMKDuA
 SfB2yKy6sAES/OaQdWxjM/RCzMhwOLOxa2840KhGOIvYmEe1uFB8Ia9p4UOZoNa0N8duL8AjOPgGZaqJ9gnzI0j7YQwx5ICaivR88nffqh2mO5hsMpsELlXE3VYXbEXg/fU5TWCdh498KunkCZW7fuIDqylpYjwoZZNDn3LxJGVpxYBval3AEU2xofN0OR4+j8ZQDPWhj+UYH4XiAIOOzKuu87LsiF4nParPynP/Am/iuFChpaVYbgB8Xd/wdyODZuOoEgt1vJTVhnHNGX5bJqHG79MK1BxtVDIR86DKdOlhc+yS9IsFAbpUvwCqOgMtVydcJndWK/bHPCcfxEX5RGVdol8PziNZMafCuzAiHxHl833DTE8OzUQ+yxs/H77r3bgji/YVKw4ygh7Rntw3BcgtwmpsxcDk1GC1EkNO+fRV7dRE4Obr2NF7e5uFIR3mcYqCj1eylgqGOnnmLfCrCOy+SMyDeJ6gE5A4a8x4LGQIw+Y35+yHYyBGLIs/LVrflZinPf6wNHbIqG9I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 09, 2026 at 07:30:03PM +0800, Muchun Song wrote:
>The self-hosted vmemmap check is based on the natural alignment of a
>large folio and the placement of vmemmap pages at the start of a
>memmap-on-memory region. Neither property is specific to HugeTLB.
>
>Update the comment to describe the alignment requirement in terms of
>large folios.
>
>No functional change.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> mm/hugetlb_vmemmap.c | 10 +++++-----
> 1 file changed, 5 insertions(+), 5 deletions(-)
>
>diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>index b3d0a5c0127a..9eda9d8f91af 100644
>--- a/mm/hugetlb_vmemmap.c
>+++ b/mm/hugetlb_vmemmap.c
>@@ -109,11 +109,11 @@ static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
> 	spin_lock(&init_mm.page_table_lock);
> 	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
> 	/*
>-	 * Due to HugeTLB alignment requirements and the vmemmap
>-	 * pages being at the start of the hotplugged memory
>-	 * region in memory_hotplug.memmap_on_memory case. Checking
>-	 * the vmemmap page associated with the first vmemmap page
>-	 * if it is self-hosted is sufficient.
>+	 * Due to the natural alignment requirements of large folios and the
>+	 * vmemmap pages being at the start of the hotplugged memory region
>+	 * in memory_hotplug.memmap_on_memory case. Checking the vmemmap page
>+	 * associated with the first vmemmap page if it is self-hosted is
>+	 * sufficient.

Maybe this reads a bit better?

When using memmap_on_memory, vmemmap backing pages are at the start of
the hotplugged memory region. Due to the natural alignment of large
folios, it is sufficient to check whether the first vmemmap backing
page of the folio is self-hosted.

Anyway, just a nit :P

Reviewed-by: Lance Yang <lance.yang@linux.dev>

