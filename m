Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3E57606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LlzEfUdj
Received: by kanga.kvack.org (Postfix)
	id E245A6B05FB; Wed,  9 Dec 2026 20:37:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD3E96B05FE; Wed,  9 Dec 2026 20:37:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF2586B05FB; Wed,  9 Dec 2026 20:37:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 99DFE6B05FB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:37:00 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 01755805F7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:36:59 +0000 (UTC)
X-FDA: 85526359800.05.3C2B610
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf16.hostedemail.com (Postfix) with ESMTP id 12ED7180010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:36:56 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=LlzEfUdj;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf16.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866618;
	b=BZhkYalJDHXsYkl5MKHo02YS4Fu//dbnjQEHSnNY+c//tokjuqqS+Vxu4wBgkBPk+38jxt
	mhsWAUgiz+XQC6ipClCvlrEm4u8unVjtZYJJ4als0zXAEN7G1fKGznApn190DOn8swrBhO
	SSTa7kqqGtDfLKgZksJd/rBCJf8bupE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OQLsK2Zbwr6JvaIk0XlgjO9AiVDXh6PEucwGAI15k8E=;
	b=o5rcf19rrxGvOK34hNAO+SFWwKe2qK03TAzXJcG9MWNwYhgyYQ80Kpj7oPG2oWtmXl34w4
	RjfBPZWXSKSvp3q4ma7iQuds/TGi/19KqNR1f8mzuHduvohj8Odl3xpBgUQPeDkT2u367u
	PEgHrvK4zyG5oStIMGCYTtc/TF6TP7o=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=LlzEfUdj;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf16.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866614; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OQLsK2Zbwr6JvaIk0XlgjO9AiVDXh6PEucwGAI15k8E=;
	b=LlzEfUdjkfC6Xn2RcKvXH0JxfjIna61pcARENcbdgCRr9k+6d2E6C2flAJAEuPqbt2iFYasGR7+/rNGaa3xLj7eQf3bgGklyFJirok+JQb8S6/b9L+BX8CsHLnDf/mgmlKkDNQjoDf5olBsvfjsGHNSivOpzubpbaX5rK+ZzKw8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxupC_1796866611;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxupC_1796866611 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:53 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/4] mm: shmem: poison the full folio range on swapin error
Date: Thu, 10 Dec 2026 09:36:35 +0800
Message-ID: <cb7e57dbeb20f8bf734bb96954665c8436a9304d.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8ynbouftyg1g7n64mq55e5z7wuzky47n
X-Rspamd-Queue-Id: 12ED7180010
X-HE-Tag: 1796866616-197414
X-HE-Meta: U2FsdGVkX1+mftM02L6cMYoXQ+z1xe/GIz98lP70dd9CAUcXUK51tI4jvkM6b8EEGTacesTQny5KiCAD3nCo0SASMAniBBacUK7/hiKQvDCwP9K5EVOsorEzSubBZz9eKW0ZjRfIdfGCoqmyKKA5TkzHMtFY96871O807RPxlhE7+2F3WDuunprNpxGhVwhh9xLxxSAebHRHd6weNT8U1aoW/jOakihlLzz7CP8QMLIuxjDNaQQDyH3HLao7gFDR1bByEJCHcCnuYIRgmJ3RyJGF8s3jTRZ5ETqM9oVNIIW8hA295+nvtwCEBmMw6eVNCABzxqWK92B9X4cCqjGWRbCfvD7DaZ5zse7lqppCfP86PEVZjmhB0uaY3VezDMPcpShZO/LGqd9u+CVJZ8X5MLpILzxyyl1kbTuq4/9w0gx6HxdTXPVu+7aHgLEsoyb1JfXrNjeB2qCud1+KtX71hUAafRycvbbcOZED95QJ/f/8w7c27xvzWp/7aDLiJX/hva1GxQK5JbZ2qcFR9Obf8ZbCW+xN/Wy8hF8fy6N7HSCnMX1i1fpEz3FiYJblb25S3dzL/Z5NvbiSI+kcapUXGLjyEt1yGItlp9F4xq1Ehy9r0QomgMDscgHDD2NawQVrs3C5WYQrhLYqbB4iUZQz79IXp+IAGVxGVnijsTi97AOWsYoBoXmZNdF3KJIWRDOp+GGOwuXdIkIi9Prx0R7LwUOs6W1eGfq8rDPCojKZJUNKRzL1sK1wfsM/ezbAt53tt+29aF5449pRlRFN4bEUUFKHnSYm7Q7oADhT0Cts/r3kn6w7Wn5WGmVcLi9aUWsBn2swDkXXTpcJQtrGXPhZBD0wB/DVwTtdy3aUjNgp0gHA54GiHlU5hVEZu6+1JroliOe80/EsDxAzqrTix1YnE5W/Hfrgvf/m/75Yn0lP1GzRKr0rXgPPQ/QMSkZzOGO8f/eHvtqjgaBBRC30/gb
 x+p6CZRb
 3rudlL1awJZ+Cv1OQpdXPghd260Iom0myVhwiLigeIs+9U5dfZWSZQVeTFyWeqBc0dPg0Xubwys7X/IG1LQyCpir6RebyVR2wEz90K/4ap22EkEosLTeOOlYNwsfyFywq0smKLaXP+yINwEnl1KLVPwa9wttKxkmNjypbCxZnONzQBBGloUqsNRjdMbOHkT7ojPk5+/LHX33Y+k8mU10ZH8DfM4QtuKICDFn+JQX9FE8F7uDhdeAltAN2+Uv3xAbIL+Bg3dLXoQ2+6H3jBS1ihxA51nIcMn9WL7wETLcqQTBt05uj45WxvzfvW/rjOsV7z7/v5HUD/uUwT+ACiUOQFCUk9cHnSu5comQ1vRyOhE2/xbZvoxN4H1GIKhwc8ExEopuC94EaHaB6p1XEtQ1hH4XVVXXKOFlGqtQ6i9kxHd4F7qjQe4N+vNqTebUAPe7nYDCTW6RVWEC6JP1Rl2qW/6Sw9bzDIjskdodMuLb37+TtzwV/FYgLMhpnbHa5cqAuuMgn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_set_folio_swapin_error() can poison a large swap entry, but drops
swap references and accounting for the entire cached folio. If the large
swap entry has been split, the remaining entries refer to freed swap slots.

A possible race is, initially, S is an order-2 large swap entry and the
swap cache is empty. On synchronous swap devices, three swapins of the
same index can race:

  CPU0 (stale order)      CPU1 (allocation)      CPU2 (split)
  read order=2; pause
                         locked order-0 folio
                                                find order-0 folio
                                                split S -> S..S+3
                                                wait on order-0 folio lock
                         memcg charge fails
                         delete/unlock order-0 folio
  resume with order=2
  allocate order-2 folio
  swap read fails
  head S still matches
  poison only S
  drop refs for S..S+3

The large swap entry retains [poison, S+1, S+2, S+3]. Later accesses can
use stale swap references, and freeing them can decrement info->swapped
again.

To fix this issue, validate and poison the full folio range under the
xarray lock before releasing its swap references and updating accounting,
as shmem_add_to_page_cache() does.

Additionally, propagate the -EEXIST caused by a concurrent large swap
entry split and hole punch from shmem_set_folio_swapin_error() to evict
the mismatched folio and retry, so that a !uptodate large folio does not
remain stuck in the swap cache, causing later accesses to the remaining
pages to keep failing with -EIO and swapoff to spin forever in shmem_unuse_inode().

This issue is hard to hit in practice, so it's not urgent.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 64 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 49 insertions(+), 15 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 40fa7e3e507f..50ebd49a0cc7 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2469,22 +2469,43 @@ static void shmem_replace_folio(struct folio **foliop, struct folio *new)
 	folio_put_refs(old, nr_pages + 1);
 }
 
-static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
-					 struct folio *folio, swp_entry_t swap)
+static int shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
+		struct folio *folio, swp_entry_t swap, gfp_t gfp)
 {
 	struct address_space *mapping = inode->i_mapping;
-	swp_entry_t swapin_error;
-	void *old;
-	int nr_pages;
-
-	swapin_error = make_poisoned_swp_entry();
-	old = xa_cmpxchg_irq(&mapping->i_pages, index,
-			     swp_to_radix_entry(swap),
-			     swp_to_radix_entry(swapin_error), 0);
-	if (old != swp_to_radix_entry(swap))
-		return;
+	XA_STATE_ORDER(xas, &mapping->i_pages, index, folio_order(folio));
+	swp_entry_t swapin_error = make_poisoned_swp_entry();
+	const unsigned long nr_pages = folio_nr_pages(folio);
+	swp_entry_t iter;
+	void *entry;
+
+	gfp &= GFP_RECLAIM_MASK;
+	do {
+		iter = swap;
+		xas_lock_irq(&xas);
+		xas_for_each_conflict(&xas, entry) {
+			if (entry != swp_to_radix_entry(iter)) {
+				xas_set_err(&xas, -EEXIST);
+				goto unlock;
+			}
+
+			iter.val += 1UL << xas_get_order(&xas);
+		}
+
+		/* Require complete coverage by the expected swap entries. */
+		if (iter.val - nr_pages != swap.val) {
+			xas_set_err(&xas, -EEXIST);
+			goto unlock;
+		}
+
+		xas_store(&xas, swp_to_radix_entry(swapin_error));
+unlock:
+		xas_unlock_irq(&xas);
+	} while (xas_nomem(&xas, gfp));
+
+	if (xas_error(&xas))
+		return xas_error(&xas);
 
-	nr_pages = folio_nr_pages(folio);
 	folio_wait_writeback(folio);
 	folio_put_swap(folio, NULL);
 	swap_cache_del_folio(folio);
@@ -2493,6 +2514,8 @@ static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
 	 * for the freed swap pages.
 	 */
 	shmem_recalc_inode(inode, 0, -nr_pages);
+
+	return 0;
 }
 
 static int shmem_split_large_entry(struct inode *inode, pgoff_t index,
@@ -2739,8 +2762,19 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 failed:
 	if (shmem_confirm_swap(mapping, index, swap) < 0)
 		error = -EEXIST;
-	if (error == -EIO)
-		shmem_set_folio_swapin_error(inode, index, folio, swap);
+	if (error == -EIO) {
+		int ret;
+
+		/*
+		 * Propagate -EEXIST to evict the mismatched folio and retry, in case
+		 * a !uptodate large folio remains stuck in the swap cache, causing
+		 * later accesses to the surviving pages to keep failing with -EIO
+		 * and an endless swapoff retry loop.
+		 */
+		ret = shmem_set_folio_swapin_error(inode, index, folio, swap, gfp);
+		if (ret)
+			error = ret;
+	}
 	/*
 	 * A large folio that does not fit the mapping, e.g. because its swap
 	 * entries were freed and reused, would be found again on every retry.
-- 
2.47.3


