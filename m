Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B44F606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FN7QlOIx
Received: by kanga.kvack.org (Postfix)
	id 11D5B6B05B0; Tue,  8 Dec 2026 00:30:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F4286B05B1; Tue,  8 Dec 2026 00:30:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFD866B05B3; Tue,  8 Dec 2026 00:30:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BEF946B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:30:08 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5477D1A0AA6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:08 +0000 (UTC)
X-FDA: 85519689696.02.FBAB484
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf03.hostedemail.com (Postfix) with ESMTP id EA0EB2000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:04 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=FN7QlOIx;
	spf=pass (imf03.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796707806;
	b=bRyPRVbpN082fK+BMDODvURZgV9UnBz2A319mtefH1LjCIZCw5OWxnsXB4NF7OBDyo5acg
	Tkh9PjLIooBiz20uLt+aQUhWaf65sROcTz9RaV9dwxHF+mQZ6Aa2USGIRJCFDhTqVs60h3
	MluJnJAIQpHhDgcnwAFWagPRy3+WJ8Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796707806;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0HrEiBUvkAltBhFwwMuwEpP2u6fNhUfptyS8P5yvVbg=;
	b=0dRZ5CLTpdpeRnirSkncgNzeT2v+S4q63h9l/A9za2FvCATd7+SaX8EKsUbeOFxGjV36AO
	KEEssUhn5O1y7x/+4DO1ux9/7nyTKT27p7Z2ew/uQFJ60HNkz31sGjaal6Uuai84KfugBP
	T333uht3Rb+G2NxINAGgnooGfvx+FnY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=FN7QlOIx;
	spf=pass (imf03.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707802; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0HrEiBUvkAltBhFwwMuwEpP2u6fNhUfptyS8P5yvVbg=;
	b=FN7QlOIxzmGIgfEzB+YWyCw5R8s310DAUUUmUV6MIRxUdHqtNtT4zHCqgS+wqwKNyDYY7HImMDo7+glQR8rMcGrLGzxF3e5cuwoaXmCIxCoPu8s9gT4OWd5voZ5ecUB66x5bYv9AxMsXHBmhnrovaW1E/7xOMVW9kRLAtjHcG2s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixO7_1796707800;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixO7_1796707800 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:30:01 +0800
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
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] mm: shmem: poison the full folio range on swapin error
Date: Tue,  8 Dec 2026 13:29:42 +0800
Message-ID: <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: EA0EB2000E
X-Stat-Signature: 8iydtt3b3bb86tn7gie66p6a7mqfzhqw
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796707804-408788
X-HE-Meta: U2FsdGVkX19LZN3BVB8k4vx1735t3yzr19y+tmiVkX9kT/ozIcZo486H3ulqbpcmfl2sZV7UsTd4i/hLEEz/pEcMatTAmT94pqDm/ZyzZkc0Gu4Zf4UdAvGAoJAs6fQHcwbciBSCjsV1O58/oMy5w2qjouBnGaqWA6HLzmQ69XyYZLaSuyNkTw65s9Eic3DlOgU0uIRwUyAMW7NHbrHymSKI62zNDFaUwoyO+4fwehHyWIgP6rSUXXfmqhKgUBbkON5IoolEjf9rebmT3q5oAziAY0sV26qgMaotfHyjudTxwM71pcW1YFUyx9UY2uqWXK+gqvvZkl9BKjpxDOHIpYONs6sLZPvFAs+gYrNo90sMaDHjkDIXJuPB0AY56h4x/rvAycN1ZWpgwvgRqhUd6jZmiOyYrRy0/8noFz2aFJeCAM878BPxKRrVlZe7dohSlWq46AemmB7VuQ1Fe0iLRxDsLbcdTYA6uBgRxV5kFmyqVgj0Ih1t/L7aGY/Pd0EHcREElReDejqA3jHALXrd9DbFwQaJpmIbj6S65sthPY+tql7HuKqSZNDdf3ksPYO/OrywjJMUzzR6By3J23xgxyCQR07asHY/Bxe0sUfNUcMFGzHmbFX+aSmXgdumGGl4ueFzS7v4H6JjAs9q9MB82a2wi6JvIdP9OK1L6vzxmu4Zfls2BOCA+HR6pcXQsx1lbiw7rbhzmN9oTLW2z4Tpr3MrEvqN2gfI6hZj+SewLV3DDby3g11qFQCooNztpR+ZPvdgU5DX+zFznm8Z7fIvw5S31X/CDG/JYNyievnDU6En9qg6s9RPRQlVUMb7On/PxEzPVLWBU3uDUKg0QITQIg3lGNc6/2ivjOZbELB1MbCTISRcbn0JRcA584EMZLlgyew5YxybvKeKWfD6wmoUCuy3N2QvKyADXZcroX4D1XdY0ZQ72GzPXMxLPnai9wnVcShJrPTkBNgENUZXzf8
 wV6rQF9I
 mZL5GREbwPgOMFgq5wQT1prWHlkzjF++S4a1pe+LmbfR/a4LMdoo3RNnEt0tv/8U6rUKWGOSnZFb8K2OiNKeR+oTBCFDL5bbpyFcVQ3+EsuTXTDutyyRerbGZU56MFQBZmJkYKQrURDfiE9HKfh5/Itr2oWrw+OMsHjT9WZCjoikwVJLaTt1vlwAaGAVpu/ICfQQWZKri/i7WtuWbF4o/l+L9iFSAVFUzawtRnFjGZJ402/llLJu8jnEJ09RZSTMEVHlTj1afsVjNhU1DMrHFbWVhzjiMHmcz64W1Eg/zDeVKzV+Cf8AVS5GWopi06dJhGGSYNwrwLgdxWaIwG1w/0uMEJLqXGKVuxs6mBYk9FNkiYsJaTMPT44W2L8we1r3+Tgh5hFzJyUogiaNyBaDXF3EsCzw/gLfPlklmv/leCj53EBSuvOUyVFHuDiU8VETud9ay/fLtHYFTNTbAj1DAgEqj+/xJJ0lL4NyT1TfDptl+DhY=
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

Validate and poison the full folio range under the xarray lock before
releasing its swap references and updating accounting.

This issue is hard to hit in practice, so it's not urgent.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 36 ++++++++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 43950f087701..315070c33e6d 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2474,18 +2474,34 @@ static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
 					 struct folio *folio, swp_entry_t swap)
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
+	XA_STATE_ORDER(xas, &mapping->i_pages, index, folio_order(folio));
+	swp_entry_t swapin_error = make_poisoned_swp_entry();
+	const unsigned long nr_pages = folio_nr_pages(folio);
+	swp_entry_t iter = swap;
+	void *entry;
+
+	xas_lock_irq(&xas);
+	xas_for_each_conflict(&xas, entry) {
+		if (entry != swp_to_radix_entry(iter)) {
+			xas_set_err(&xas, -EEXIST);
+			goto unlock;
+		}
+
+		iter.val += 1UL << xas_get_order(&xas);
+	}
+
+	/* Require complete coverage by the expected swap entries. */
+	if (iter.val - nr_pages != swap.val) {
+		xas_set_err(&xas, -EEXIST);
+		goto unlock;
+	}
+
+	xas_store(&xas, swp_to_radix_entry(swapin_error));
+unlock:
+	xas_unlock_irq(&xas);
+	if (xas_error(&xas))
 		return;
 
-	nr_pages = folio_nr_pages(folio);
 	folio_wait_writeback(folio);
 	folio_put_swap(folio, NULL);
 	swap_cache_del_folio(folio);
-- 
2.47.3


