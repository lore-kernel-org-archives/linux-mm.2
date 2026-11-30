Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E03E606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qumBxi+w
Received: by kanga.kvack.org (Postfix)
	id 746146B05B4; Mon, 30 Nov 2026 13:28:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71BDF6B05B5; Mon, 30 Nov 2026 13:28:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 632A06B05B6; Mon, 30 Nov 2026 13:28:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E12CF6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:28:21 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6B640120C0A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:28:21 +0000 (UTC)
X-FDA: 85492620402.23.C78FAFA
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	by imf27.hostedemail.com (Postfix) with ESMTP id 48B8340004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:28:19 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qumBxi+w;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.151 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796063299;
	b=eXeculvMPQ/DCqwy/lgoVLqzJ9I1P1kAEgGMy7ALXsgcc4B+0oQIIIn2b2alOFiXz8/WD4
	hLa+oJD3Rr/VhXCWZMKgOC8nmLTRap/E4RMHI5oe/JqDge678vaE9yE5W5zHMj4ZK8k2XI
	fWKZU5mw7S6eujve17g2p0D/mpGubw0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796063299;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N00YG8Rj4eWcJIRawwpNfBVCApuQJ1sUbXidxvT8rZE=;
	b=zb61x+dpoot8uIgXx4k17hoR/SIqaJdykoX/q3diLvmaibmJICvZlZzO0jl98okowG9H6c
	JvxYKCpx0BHNwrJ5Ud3gvPjaVAZ9Ud5N2gpws4pOwift0wEWkQvR4lP7SFc4eDsVjkSB3K
	7jTjj3qrJGAqHH2a0ECtlXY/vBK6FJc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qumBxi+w;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.151 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=uno0oXq10DGeLp5ZEiS45qpoa+LylO0cqVC6pYKYuWo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796063297; v=1; x=1796668097;
 b=qumBxi+weuxRZrI/KljA0fzRrwI4/kYytnzEhLF5VlF8FfSvMQRJlmoT25D0DvC/nq6hDRgA
 L6IeLz3pee27oUIvBx1WJAgFNI1kVKYh72cvIymKgOYZ2vvW6H8Bpa4MUgqtAOtiurBxZSmkMBJ
 ODl7H6BzA+IZswtcrx+ifwd0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9527fc6b882a848e;
	Mon, 30 Nov 2026 18:28:17 +0000
X-Mizu-Trace-ID: 9527fc6b882a848e
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	Meta kernel team <kernel-team@meta.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] mm/memory: free the swap cache folio that a KSM copy leaves behind
Date: Mon, 30 Nov 2026 10:27:54 -0800
Message-ID: <20261130182755.666042-4-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130182755.666042-1-shakeel.butt@linux.dev>
References: <20261130182755.666042-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ysq35p9ijmhsjbtfqahfa4cywtuhgzgt
X-Rspamd-Queue-Id: 48B8340004
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796063299-604658
X-HE-Meta: U2FsdGVkX1+YwUd2AfANdCLBbw9xG16awG9whFnP/DzPlw+FCa1B2MnHgkQvs3gHBLUJJXPYCYJKdhc4TlDCgWBYS/PdC2SKswBVOqWYbObyKiNsk20JrGzdbLvEPXADPW7k7NVNCUpX/fEjYQMNH7oY+39yu4Q3EwEwVnMTC7IO/jQfPrJht8LidFMgGztY3hSNHFApJSZJhHeZXFsHMwJdfnjNb3gXAo4z8JwkfwZM3Y5T4VTSzgcs5XBXhNkv5eEzIpfPeI/rieUdDkCWVVhNpqWF4chWxor+8+cryaw45fTkDNvRBqGChtgcsa2RewypkJXTboALe77/KVuHpgw3fQvAzVTbOux7nUZNw/Ozsbmrf+aHyBOX4VGzti4o0xlYO+wmZmr/8m2cmsvxf2XaftSu7/L+Wf//MbGF+P47cesmHmS6o2SnerIzsn1e3w0tfRDdKxSceX4ojmojB1NwZhQ4Vue3x0Y8mWVdZzk3rLHvOE5r1nzsvmFRGLOfAWm4zQh5Uyt31NavmsPycgsz2u0VzBSkahHdghC3dm4pQZn3rWtEmAc+gB11PIzK4FNdOWZG5wu2H2NOpCWHQpu+lCWEKsdl45fDX5ikszYAsm+/Jiz3zcWG/LoqaVotJnVPvIm+TGbHoXDK1f9SgzfzOg1X9LVd0V3pnAFlSOVXSZBdyPxGxmN+ZOg7q4+F+8V5UFNwjVMCy96/7dWuEwX4BkBf9mqGplMqNFlCQrJlWWyOOszC1itcgk+E1+aBPeNVLxSIU/gueggXpkfSwdeJ0KUwM0vMvVMw2V2Cswj4dI2kBbEW+s8ewqpHidHSMao4MziAwlJD0vmkwP9XcsBFkq3bgRl+BXd6Mgg3XwrHp4yVHLGejrCJVTIkt9nYP8eLNNNcfI7852nSgta8UR3v6ZfoZvlQtKqFWKxH1hVZo7Xv9igCHMQOroFSy7D1+burx9CsC3mFA0OpVKx
 6CTURMZI
 03EfNDhTzqYpekhTdMD1WSdQJXjW/NVkgsOlZvWQaEg0JJMn2o3ZnRtsMcEuh4nWlGgA9YrQ0osET4XMQ2uaMQnamyL7g1qRQYgCoUGWZNmKKqKuYNkeubNy4oHEhu34TG0PbTlCGEcdXQTBy4X2OjMr+kQJjpMhCDOO6z5tqObBN2N+qpGI5VcciKH96znbIIDikRt9Azezy+ve1Qr4ESvhjHA5ElenMfE2A+5HmYwlpEqgsTxznPIjtDInIO9fHqUU1UXLIdpElCFqzIYGKFPW40WoDxYWt+Kp6fgL8MzfeKXtnP0ZuuDzMAprAj9eAMxE2bbecRvLrQQaXOfx+0rZSZ8yUnB1ncAIhnnF8GWY/nkTFvizPUCnnBfHWpHW64+IHTosIHg2ZbdS18Swi333J6GuTFX2TAh90P92K1ta8Im6Xhp1uq5/m++cHwNG/AT+b
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When do_swap_page() finds a swap cache folio that it may not map,
ksm_might_need_to_copy() gives it a copy to map instead. This happens
for a KSM folio that lost its stable node or while KSM is unmerging, and
for a folio that another process mapped into an unrelated anon_vma.
do_swap_page() maps the copy and drops the swap count of the original,
which stays in the swap cache. If that was the last reference to its
slots and nothing maps it, the original is an orphan. Only LRU reclaim
would free it, and with it its slots and their memcg ID.

This happens to KSM pages that unrelated processes share. After the
page is swapped out, the first process to fault maps the swap cache
folio into its own anon_vma. If that process exits, every later fault on
the slot by an unrelated process gets a copy, and the last one leaves
the original behind.

Free the original with folio_free_orphan_swap() while it is still
locked; if it is under writeback, that queues it. The check covers all
slots of the folio, because one of the sharing processes can swap the
slot in as part of a large folio, and the copy takes only one page.

Two unrelated processes share 4,096 KSM pages, which are swapped out.
One faults them in and exits, then the other faults them in. That left
4,096 orphans before this patch and none after. The test used only
small folios.

Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 82e1ec8e44e7..67b7564a0623 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5368,6 +5368,12 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 
 	folio_unlock(folio);
 	if (unlikely(folio != swapcache)) {
+		/*
+		 * The copy is mapped and the slot's count was dropped. If
+		 * nothing maps swapcache and its slots have no references
+		 * left, only reclaim would remove it from the swap cache.
+		 */
+		folio_free_orphan_swap(swapcache);
 		/*
 		 * Hold the lock to avoid the swap entry to be reused
 		 * until we take the PT lock for the pte_same() check
-- 
2.53.1-Meta


