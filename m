Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF4D8606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=g/UdBxMp
Received: by kanga.kvack.org (Postfix)
	id 444936B05B6; Wed,  9 Dec 2026 02:11:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41DCC6B05B7; Wed,  9 Dec 2026 02:11:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BD776B05B8; Wed,  9 Dec 2026 02:11:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6DEC36B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:11:20 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 44821A7BA5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:18 +0000 (UTC)
X-FDA: 85523573436.03.ABA379C
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf08.hostedemail.com (Postfix) with ESMTP id 2D013160006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:14 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="g/UdBxMp";
	spf=pass (imf08.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796800276;
	b=FgnHrnCa1yVrCv7ym3bK6JFRcY0BAgIbztWQOy38Z/5T7yVTY2PVdRcLjZD+oOktLIFVf2
	HH/C6+zlIgCAyjtt6fyOniFaSK2P3K5dYmSPxBqJHue3fzWB28qgVaQEzt3BEoK+zRsBts
	IG1x03NGWrnCOltarUcmkIhUGNA8jYI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796800276;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zvvy/cOXz2rht/oFg5mXyIZhmJcYmyRq3bX/pcQYyds=;
	b=CvZ0bDkiCkQpyO6eDHij6/Isx3MfiAseEgtOd+pc74saIxGjmXFxL/FAtjBCx5CqPK+B94
	0LyidNu2bcdMGCyktguizhJxU8NtfXcOtw7HVZXMI0wiGyua950fhuvbc1p0E8J9uj4Z0q
	kqoXVfR9fxGn/A1LuV74uJ0nWK9Wqgg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="g/UdBxMp";
	spf=pass (imf08.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800270; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Zvvy/cOXz2rht/oFg5mXyIZhmJcYmyRq3bX/pcQYyds=;
	b=g/UdBxMp660r96ORyhzIWQtvBPRVJlBaFelup6mVRzU6e+zrJNbLvYWObiFqFBDX0z3oXW1/mMtI0GMrnFE50cLObivVNwveOrNUvgwbAgkSwBMsCqbnj4wvkWmm+06uBxdMaBLEMDn9E7gy/poNzTwOXUXym65teZbAD7d6fSs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R221e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgM6_1796800267;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgM6_1796800267 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:08 +0800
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
Subject: [PATCH v2 2/4] mm: shmem: poison the full folio range on swapin error
Date: Wed,  9 Dec 2026 15:10:48 +0800
Message-ID: <79f1f08b14883e5645f76c07cacacdc1eb0355db.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2D013160006
X-Rspam-User:
X-Stat-Signature: ub3a6h7pfjqcn6c1yco4iszq6eugpyti
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796800274-838966
X-HE-Meta: U2FsdGVkX1/ZMU2tr1gtXKhx2uX7qJskKWqNy+FXyvjyoyYN5FKQ8nQmai6xAMLqjxZdZrEF0FxUrjlScL0uScG1gX8zAPOngqDJkwdr62nQE1Ctw/tPSAbWmQYORWvP9vikj908JsRztWs0ID3/t5y7ILoPLf5dwh5xfueCE21NiRYbpFgT85xL/0PQYCNcqnd/F58XdBuvatuq/sMD7064MsndiaM5/bZCBYdsOr18HdeBXQeKNpt1Pdu6+w9/gV0iB/O+jg/ziMitTldn+F+/pI0YuLn0fTdsbDY9n3UAxQVrAczy+Hm8jqbCxDEzq6ukLlxfFlbeTWTE61hOxkymHG8LdQAuVdKMdIfIDjcBDYyzEI29wJvfM5DFWeSW1wF1K/JEJ+TVfQNFNogPgJJ+dmR0gH36oFoUKpfUzlTAXYuNcXVyLgYVwfGD8UvkzIaXfuMsfvYbrImYH+mbh7mUWNtDm1nQYzMqdZKp+dN/lXJ3KsrSM1CEn+3nYE1cG0eq3GmBBUIUe5sup0BFdPkovnPqv2EJITzZT9pFf9GAJNYF7wsQwx5wFZVwqaM7d8Aq4VP1yuUVdUaNmmKRodMW5+xJ23dJUtyWNAcDPm8cKJDo0EZ+7DmhBBvlB8qRlAeZCpLgkLYAoaD/qCdCh9ogT7Cls/SP9zLKpWf4eF56oJxpUCNjtgAjx7LrYi7/OJEVPGWkidLu0rLBB+9JuJwRz30PjNRgY168MTCXLEf+sWOv49Gpiodi84uJxv/u+qk+6+Xyjf9IxR4Ra7xLBw2DfAvFI6kPOkLHQmJh650z1BNsR7t1S/al2PrVwQ9zP6wP0+lYwd6nVcy4/jDHaoEPgcOZXhmX+q4wXvKSscodfuMjSbEyWa3oJWolXJoSQ6zZ1vm8y7mbE0KEAGYD1H+0ZrBrYOxVVlBddhtS+p9076fw8s+IlfFxS3Ogs1zE/eQtB7lEs2H4ayiUc6e
 5H5jH+DP
 7Qg99gczFF+oucK2bOZTcuX2xGR1mCZXoF7ilGVBZ6AyVD/VDgplmMrb9Fqc+yO+RgR15CqDps9sBgU3dzDL2hDRmJcj0lZ3LqXDfFVPwlm8d0FUDfejhd7GBxnTnerqWphnYvtroOCdU+El5ZyU4+T+iJCb2W1jjyzUqThcJ5jGz31aIa9z6M9qgoZ7fK7r0jiENax6kgzF6H3jnOanwt37kVQqXi1clTucix3b6IoWYrXDQ76IZwzy84l9Lx/+LVZcGNlp20yDsXTls1GdZIPSo+NASTwDETCGcSojd17bQck18E67YfZ44Qpk6w+kIEd9uDMc4EhDbagQ3EMSpAFXqH07Fp+fc+SdwXgLcP4A9t6x30LPRPpTP8bIpxvZtIHAGZ/yf9ICOMwTrU/mMcCAP3cwV7JNE39cgHh9K4CXaY56x676BLCIh1vJjaAlkcko3+4EBWckcldbodh+PIIbkkpdRfwU0MuFoX0hqR8lBGFM=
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
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 64 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 49 insertions(+), 15 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index b2907c5cbe7b..69e77cbea3cd 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2470,22 +2470,43 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
 	return error;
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
@@ -2494,6 +2515,8 @@ static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
 	 * for the freed swap pages.
 	 */
 	shmem_recalc_inode(inode, 0, -nr_pages);
+
+	return 0;
 }
 
 static int shmem_split_large_entry(struct inode *inode, pgoff_t index,
@@ -2731,8 +2754,19 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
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


