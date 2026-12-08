Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CE49606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrG8j86/
Received: by kanga.kvack.org (Postfix)
	id 49CB46B05B2; Tue,  8 Dec 2026 12:20:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4740C6B05B3; Tue,  8 Dec 2026 12:20:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 389D56B05B4; Tue,  8 Dec 2026 12:20:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B7CB16B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:20:38 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5751840182
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:20:38 +0000 (UTC)
X-FDA: 85521480156.10.6EF5541
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7C23B14000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:20:36 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BrG8j86/";
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796750436;
	b=Lii56oOxAkCH6AvGqr4aBq3zRi7sv1i/p4MXB3q5W8qzugBmBIlGsUGSpVQUKLj+cD5z+c
	FIt8f2tbINCwb/u0etgtYjf+UpglMqeUtEgl74Isy+fAdqJ/pgF9r9Yz6oNsasYnxMdpmk
	9ZzoWsq+Fk4CYWp+EoRolTT6hYWuWQw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796750436;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cOskwa0Mi1drQEs7KWgUAkUWtmy/3CD9OAN1yI82hzw=;
	b=AcfDiq68ho1QqTKmb7yi9H71P/9scgdwHcRfAWxMNfuUDuk0LKyFjfya0hCGp/crHojEN5
	gGoRpR/Yjybj5CFDn5VzwWS2kxpIW521zCeYfalFB+EToUPaYVGYL8OpeaM1ORXiAnfV5H
	vkBry3CMsPWNHT4sMwq/XnjGghZt4XU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BrG8j86/";
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6517C41AFD;
	Tue,  8 Dec 2026 17:20:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B085B1F0092B;
	Tue,  8 Dec 2026 17:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750435;
	bh=cOskwa0Mi1drQEs7KWgUAkUWtmy/3CD9OAN1yI82hzw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BrG8j86/80Zd0y68ucze7OnOu+733rDa3QKINUo8/29BaoyhgqgGJGWVMQ2wt/3cb
	 K6WDHoEk34NkMPg/krItMIYnSXHGosNZXmk1Q925oVHUdaJlpJRwZrH5gnIZ/4kHlg
	 IAEEHGGE89TNqjKUHLkqxN4Z6WFbnjH+GdOH/WM8Pd4mjKgfBhjxWFQWwu75Uc+45y
	 75s1Ofta/49yd9tZ7FDZuMuGrh/6R2y+wePZbHfqqojyvRCzrJ71BjGxRTK4JLnZqa
	 LIWz6X3bT3DiCBJGOhlq7Uz0w13QTRjt+v0iAOZOEaTbl0Eg+/+jqA1BhdcDm+dWP7
	 PVeQPwGK61hZg==
Message-ID: <f277085d-30b1-4e72-8ed4-6c6a59c74249@kernel.org>
Date: Tue, 8 Dec 2026 18:20:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
To: Zhiteng Qiu <qiuzhiteng@hygon.cn>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Alistair Popple <apopple@nvidia.com>,
 Xin Hao <xhao@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>,
 Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>,
 Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xdx8m14k5ydj5ytz4xp7woqzqp1hwkb5
X-Rspam-User:
X-Rspamd-Queue-Id: 7C23B14000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796750436-266939
X-HE-Meta: U2FsdGVkX1+Sh7M3Q9LRnqSXmNxDzPUJLgTJmRHygmD5RYI2Fl4YhcGTw/ViAz7UN5Ggu/3LVsXgFnqzsa8jOrRl13yRUnWdJIFtKu5jTtos1ci96Tdv8HXCyOGRAcalD91PRFWKpQST9m8A6rzh2F7mG5xhdKF8gNJk2PG6TEWccvovZ7eKaAa9m6h5oWCaocLcBkglOKuSzqf8hCbFSSICPE1N3ZbFDMC7VBK14Hi3V1v3bSXljmhyunUQEwbvdpAI9VNEmLhJt/hlV7A/byviOJDxrCy/RTbAo69GjR44lkSZp1zUWOYXI++tWVsDQRB/v92zwX3FmY8VI5HjKWL+xyR80L8IKI/qrVJlDIQOipbUQzthn2snHkUifK19D9pkwNudgoRXX50zrau9mfNW9qrF63o/nm42plEwWInX5BlPr/60bcg3SXROj4bu6ZeQicMgL8E7offy/gkw+1mRBMmfPF/8wpOXrIBovNFIw12yvV7sFT4Vf1AwKFMwqHZONZYd3AuHbOvgVofvl/s5+qvC1ZXhf+nNdI7XvKndcVfcVSuFW7mFU90Piozm6hrqm9x6abv9hJTLploDsbv4KiJi6at+1vtFZMLLQSnwbBUx34M6uxrcltozR2nInJ3b7FU1aFREqX2YXxzXhpNAurXq3O7ypheixL28kGPojVlz+joBRVUHFOLsIveXYv9wF2WK7PfQ5IdiM9YW3xU/O3PG+D6gTebR96qAurF12LhKTqAVWBIlEmmAGwflQJpuEfNgh6YL5Uv7cXFRvIhj6jMrTe6p6sqUyZw5rJGegH8rjTCxakFSfG+hvP6KrEeOGylOH4FOmi1mnVdUgL9wh/q4h7b7qOJHCqDS4sbKHkGF6lqfRl8uTyKJ/pNFn3jkCIBjF+OMwRLD6X8BWDVCgmzNZ8Qhz+8mU3xvqkmDUtyneUPOQg8oxQf5tN/J0odRAirDvV66wXntYWX
 5+RFhX6e
 FwjAVqSK7vN3Ot6l8hcL6KY+LEzP+S50yo3L1J3cW0s+79qYJeNh2kOTYYRmWlbbzmJBZx+I3typpnpHcN4lHW5iFJntKJ0pejxg1Mjnvr0LUEGa2tRUH3KHiLbXU0S1F+yV5DYpsFXHcK4HwLnQxbQD/0UosOiuZVzWPU/6mkskvd6+J6NyvW5y8x07XbjR1r6GaErvbxuYEkNaHVbf66ZnZMQbJwHNLAaFpZlbebroXK/8b0y+10A2MK406ZR5eRf8XZnpZecgAkcYz4jYi5rvOlz4N59ljmg5ZnqqIdTAJX4EJ6SuIF+IpoO9wLNgBeOaw02OWbzWpScYz6HVQ7CP4t+lGdE0cnUTWlrs/OnOYisu0yxPYJbGE4BMoscPjz7DHVZYt+h2T8rKPGPSkRQj9fYIVe3JR+4kv9U3V7et5WlDp9caK/s70J/KBTzkH22rLsLQXOx5g1nCOrrpChJAoPu6+f4r2vr1ULWnZGJQGk9fCQ3fd2dXxTptZKXw2v6qbEDtyui6DXjU73YeL0V+BHVErO/uobzVGSOx1SEkEf78Eo7KE2fgOtlBrQoiKj0wPLLPaaYie/fE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 04:48, Zhiteng Qiu wrote:
> NUMA balancing migrates one folio at a time. Since commit 7e12beb8ca2a
> ("migrate_pages: batch flushing TLB"), asynchronous migration has used
> TTU_BATCH_FLUSH even for these single-folio migrations. Deferring the
> flush can leave the mm with a pending batched unmap. The next
> change_pte_range() call in the NUMA scanner can then flush the whole mm
> through flush_tlb_batched_pending(). Concurrent migrations can set the
> pending state again as the scanner walks the page tables.
> 
> Repeated full-mm flushes can prolong the scan, leaving
> mm->tlb_flush_pending raised for longer. On x86, pte_accessible() then
> treats PROT_NONE PTEs as accessible, so migration must flush those PTEs
> too. On the test system, which lacks INVLPGB, arch_tlbbatch_flush() does
> a full TLB flush.
> 
> Choose the unmap flags in migrate_pages_batch(). For asynchronous
> migration, retain TTU_BATCH_FLUSH if the current task already has a
> batch to flush, even if it covers another mm. Query that state with
> try_to_unmap_flush_pending(). If no flush is pending and only one small
> folio remains, omit TTU_BATCH_FLUSH when folio_maybe_mapped_shared()
> is false. This lets try_to_migrate_one() flush a present PTE directly.
> Keep batching when more than one folio remains or the folio is large
> or possibly shared.
> 
> The bare-metal results below compare the baseline with v5 on a two-socket
> Hygon 7447V (384 logical CPUs, 12 NUMA nodes).  Both kernels used the
> same v7.4-rc4-based mm-unstable tree and the same two Hygon die and LLC
> topology fixes.  The benchmark combined pointer chasing and allocations
> across 384 threads on a 120 GiB anonymous working set backed by 4 KiB
> pages.  For each seed, both kernels ran for 180 seconds with NUMA
> balancing on and 180 seconds with it off.
> 
>              Throughput (million operations/s)       TLB IRQs/migrated page
>              balancing on       balancing off           balancing on
>   seed       base        v5      base        v5          base        v5
>   1013      17.41     27.88     26.85     26.98         207.5      29.8
>   1019      18.46     29.12     26.60     27.08         199.7      26.1
>   1021      25.57     28.33     27.08     26.85         181.0      29.1
> 
> With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
> across the three seeds.  With balancing off, the changes were +0.5%,
> +1.8% and -0.8%.  The last two columns divide the system-wide increase
> in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
> in numa_pages_migrated in /proc/vmstat over the same run.
> 
> Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
> Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
> ---
> Changes in v8:
> - Rebase onto mm/core for-next-fixes at 23762a6174f7. As David
>   suggested, use try_to_unmap_flush_pending() in place of reading
>   current->tlb_ubc.flush_required directly. The helper provides the
>   disabled-config stub, so drop the local #ifdef.
> 
> Built the x86-64 kernel and modules with batched unmap flushing enabled,
> and eight UML objects, including mm/migrate.o and mm/rmap.o, with it
> disabled. In a two-node KVM guest, the uninstrumented kernel migrated
> a single page to node 1 with its contents intact. Traces from the same
> guest configuration showed:
> 
> - Writeback: in the initial async batch, the first folio returned -EBUSY
>   without queuing a flush. The second page's PTE was flushed directly.
>   The page reached node 1 intact and no flush was pending at batch end.
>   The verdict uses the initial batch because move_pages() can retry
>   the first folio synchronously.
> - Eight-page batch: an earlier folio queued a flush. The eighth page's
>   PTE flush was deferred, and the pending state cleared at batch end.
>   All eight pages reached node 1 with their contents intact.
> 
> In a separate 192-vCPU KVM benchmark with a 60 GiB working set, v5
> throughput with NUMA balancing enabled changed by -6.6%, -0.1% and
> +5.5% across the same three seeds.
> 
> David's review: https://lore.kernel.org/r/67d6514f-13c0-4dab-82b2-58fb2c04d71e@kernel.org
> v7: https://lore.kernel.org/r/20261205103115.2552729-1-qiuzhiteng@hygon.cn
> v2-v6 changelog: https://lore.kernel.org/r/20261205062847.2517357-1-qiuzhiteng@hygon.cn
> 

I'll likely pick this after the next merge window.

-- 
Cheers,

David

