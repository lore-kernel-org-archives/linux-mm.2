Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1018F606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kHc1Yxbi
Received: by kanga.kvack.org (Postfix)
	id A6CBE6B05F0; Tue,  1 Dec 2026 22:22:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CFC86B05F2; Tue,  1 Dec 2026 22:22:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BD396B0637; Tue,  1 Dec 2026 22:22:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 534576B05F0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:22:24 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B65C21A0192
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:22:23 +0000 (UTC)
X-FDA: 85497594966.12.4519F7E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id DEC8F180010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:22:21 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=kHc1Yxbi;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796181742;
	b=StxSlJJoofU+62ckEt7z8kVate8JY4pvPjMQKdIC2jkeM9+856xInpBE7nVB39j9P1s2Q1
	BlCcZzZLHv8irFoIlSTRUkYy6TaMQdMZVKs9oqKH4Qu3cEI3SJwudRxiMjiATQP4WNueTy
	orpgCAfZ9gBbGacEHpYiRFK2beMbbBE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796181742;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DdfEBdEC3EBSBk3qK8bXKlJHSjFxgDiwedS9KM8BtFE=;
	b=HUpKNqRrtUMBkVrguWqBhU2dpI6EM+HH1d12yT8j24cKZvRWIFBILPIJjTWD0tqFZe6Cwe
	h4kXMswdqj0bYQm7LixxL+c/hq5iFw9CoY3NA4rENkzGeORqrGCbqmWAedY18aQNXRBBoP
	QQ7PovoMZE90pZXVImWsiTcCuiCa+kA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=kHc1Yxbi;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F3FC6251F;
	Wed,  2 Dec 2026 03:22:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797051F00893;
	Wed,  2 Dec 2026 03:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796181741;
	bh=DdfEBdEC3EBSBk3qK8bXKlJHSjFxgDiwedS9KM8BtFE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kHc1YxbiZl9NSzdpegLWruIqYE/hAEZ1qSZ/DtnmEiNcJfwojWw9dREq7cIinWQ5J
	 dnYKs1R6/KpiDc2AWOgSO4Qbtvjfh+Gn+fCZ/DVsqeNEXBPY/c0HzSc2c6rBll7WfH
	 PoBjS413bMiTjkVevWw5qaqSDvWlSNh7anH9fMHo=
Date: Tue, 1 Dec 2026 19:22:18 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Kairui Song <kasong@tencent.com>
Cc: linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>, Muchun Song
 <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, Ying Huang
 <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He
 <baoquan.he@linux.dev>, Nico Pache <nico.pache@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, David
 Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie
 <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka
 <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Nhat Pham
 <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, Zi Yan
 <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, Dev
 Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins
 <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes
 <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, Vernon Yang
 <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, Tal Zussman
 <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, Xiang Liu
 <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, Zhao
 Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>,
 Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>,
 Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi
 Chen <hi@tychen.cc>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 damon@lists.linux.dev, linux-doc@vger.kernel.org, Ridong Chen
 <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 00/19] mm/mglru: frequency guided promotion
 (MGLRU-FG) and flag cleanup
Message-Id: <20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: uof9esjyt9h4iqsgz1zunfyift4spgs3
X-Rspam-User:
X-Rspamd-Queue-Id: DEC8F180010
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796181741-555838
X-HE-Meta: U2FsdGVkX18LhiOL5oGkLmjZbxh0ObSqrgATGiC3zktz0WMnDDIMG9UdG02qcCrcSBzdm0PKCiNEZ30ZE3Q+a8AheIchF560H6wvDpf3wM47ZJ+fnDXDPf3n4qL59ijZupgAP4KvXHuC0l7h1OoJxyBf07G1jjbfATtGbW7mQSscxKRnZ+OO3mrOjpLPbt5AOFDa8LorqPwIN72v0MD057QxcJ0Qmzsy6rzsxV5J0XroIPsiwLVOSElbqLQ31D2adtYe7sr3nv5ccVxL2Sj2RpZSY6sAAzTMmm06Q9wLpy3Q7Ek4NTHFqe+sYq2tHBnVCbRrAuPdMb8hDXBMR4RTznxG21zqpemGyUnErP29dofFsSHOS1NS/jEQ7A9pGr6z9GNYjLTJ7d8T5YSo2VGrLkNAgVe/LzK6K+n74eVALSEls2OItFSICukrjEoxn7XpJGgYDrIfQgNaPlZ/GSDFGwaUjEbkIyrnrNHJP13xBQJJKfDGX5M+Q6/e+4kdPZ4ghBXTcuW2vyasTaYNxtwT4hJeqlNMQtyrOUrOEw5qHlRrTmMA5bJCVKwvgvSexNM+micJ29j4nHi1W95gktLFrgk8sjTALABYusGCOy32R+eKrHccNKODlkpU5sBtTAjYYR14A4ONlAdpyOQ6fDbtafyyhYYtto/tmevB6HC/aYrxBVcy4q8sw0W1ocXmxl+whSHxLqg+Cp3ohlsNnFKUMe0TCfAQGgPtKnGO1lvlcyLHkogH84fL2dcJVwIVAF7QBYJcjz/wCSMUA6s2RWwiEndS8WWM9/SvYkqb/knSLJohXjSWXymyvlvP6k0uCdLAPHDKlWDeaV/DyCrueIm1W3Pu7eZNGTjV12EA6K34VGFUkfpDg3mc5Tkbus9cTN6ZxeVclz7HkkhYe7Z/Ia3hviUxPnq0A0HvRR+ls1+48OH0cXjfCXh8V9565VVIcZf+Wl73Bc1IWKMuPNpS078
 khDyaiA2
 CFYDk+tuCQiwT2A+ZUp0XXc77vHJLpztx4tAxj+YKafEHUxlCLKxXEyN2JjN4j40wmx76HNAE0yvznGM+5HunH3QmxTXuyGrC3sDTr81HB4cP3XWNDwVld+24BkCKTkNyQJz/GAdpoPKQP6jkpBdXMi1wVC3DFrgYYhf2xQnlNIeD+83Q8fbhZeXgKnOWv7bC3J5R1lA2xoMkcWJIFPxqZBnlHJA0fa9t66/gvcAHwzbICASbg8R+ZmbdOkUMKhyo42M9YFGAEcpki/f4GVF7c/ciy6aLAhXGjpPT5WD1jaClz9lBvLGits18LhTC7Pc8A/J0Aue7oYg/l+9k6QCSog4IAwgYWDVZzKZYxiFmJn/ERcGWMZo7h22eR1kKdKSoOMXEczjGl9q/tF9PrO/4bw/DHuYsQGcPTPPLawVKXapXUxfX7W0FFoCb6FObx8Z0On1rDziziCbJZ0516VOJy4OcN/JUALBMt6zwJrMocFq2LeCYe8xuIaNKSy20nABB++WKqqh9XP4QaiUqOWo1OboE6VSGL00eWpU8b3zk6ML47xVrBrTqSaVKlnUQCSYJjB2gt24ZBbB+i2eLugXaadC9HXuF2jcq97nXykKa7o2Z9EfH0MPo7gdCeCLtYbEVc17jFZmYdK/r7faNABejEGA3M0Hmjs4IX7RBQjjzCacEzhwlQO51+19aOO2rs96zgEhYYGzQoXyWC9W3QMhA+78XQ5we9pu74EMD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 04:18:40 +0800 Kairui Song <kasong@tencent.com> wrote:

> This series implements MGLRU-FG following the idea proposed at LSF/MM/BPF
> this year [1], based on current mm-new. Depending on the workload, it
> improves the performance or reduces IO by roughly 10% to over 50%,
> fixes multiple long-standing issues with MGLRU metrics, and drops one
> page flag.
> 

I gave this a 2-hour workout on 64 vCPU QEMU.  Everything checks out. 
It might have found one thing:

: The test gives a 128 MiB cgroup a 4 MiB file that it reads repeatedly
: and a 512 MiB file whose reads force reclaim.  The 4 MiB file is the
: hotset: 1,024 pages we expect to survive the cold-file scans.
: 
: With three hot-file reads per scan, the kernel before the series (A)
: kept all 1,024 pages after warmup.  The 19-patch kernel (B) sometimes
: evicted every one: in 6 of 10 cycles in one run and 3 of 10 in another.
: Reading the hot file then took about 2.4-3.2 ms on B versus about 1.3
: ms on A.  B also scanned more pages.
: 
: The result depends on access rate: with one hot-file read per scan, B
: kept the pages and A mostly lost them.  So the series helped one
: workload but regressed this more frequently read one.  The trace points
: to hot pages being selected for eviction, but the run did not establish
: a safe correction or isolate which of the 19 patches causes it.


And it proposed a little GUP speedup:

From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/mglru: skip refs decoding for already referenced GUP folios
Date: Tue, 01 Dec 2026 17:59:24 -0800

GUP-fast calls folio_inc_lru_refs_fast() for every folio it pins. After
its first reference, a folio with PG_referenced set still incurs the
generation decode, refs decode and static-key test on every pin. The
v7 GUP helper is measurably slower than the preceding queue endpoint
in this repeated-pin workload.

Test PG_referenced first. If set, both the MGLRU refs count and the
classical LRU referenced state are already nonzero, so the helper has
nothing to change. Otherwise, check the remaining MGLRU refs bits and
atomically set PG_referenced only when needed. Reevaluate all tests
after a failed cmpxchg. This retains the original behavior for MGLRU
on, off and during switching, including a folio still on a generation
list after the static key turns off.

In fresh 7.4.0-rc4 guests with the 19 v7 patches, GUP_FAST_BENCHMARK
pinned 16 MiB of 4 KiB pages in 64-page batches for 8192 calls per
thread. Across two interleaved baseline/fix pairs, the single-thread
median kernel get time fell from 52.9/53.8 to 49.3/50.1 us per call.
The 64-CPU medians fell from 88.3/85.7 to 79.8/85.8 us, with wider
run-to-run variation. GUP selftests passed 60/60 with MGLRU enabled
and 60/60 with it disabled; MADV selftests passed 24/24 with MGLRU
disabled. No kernel warnings were observed.

Link: https://patch.msgid.link/20261202-mglru-fg-v7-10-5965a96d86d0@tencent.com
Cc: Kairui Song <kasong@tencent.com>
Cc: linux-mm@kvack.org

 include/linux/mm_inline.h | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -538,21 +538,16 @@
 static __always_inline void folio_inc_lru_refs_fast(struct folio *folio)
 {
 	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
-	unsigned int refs;
-	bool has_gen;
 
 	BUILD_BUG_ON(LRU_REFS_REFERENCED >= LRU_REFS_ACTIVATED);
 	do {
-		has_gen = lru_get_gen_flags(old_flags) >= 0;
-		refs = lru_get_refs_flags(old_flags);
-		if (has_gen || lru_gen_enabled()) {
-			if (refs)
-				break;
-		} else if (refs & LRU_REFS_REFERENCED) {
+		if (old_flags & BIT(PG_referenced))
 			break;
+		if (lru_get_gen_flags(old_flags) >= 0 || lru_gen_enabled()) {
+			if (old_flags & LRU_REFS_FLAGS)
+				break;
 		}
-		new_flags = old_flags;
-		lru_set_refs_flags(&new_flags, refs | LRU_REFS_REFERENCED);
+		new_flags = old_flags | BIT(PG_referenced);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 


