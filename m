Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0E2F606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DBvQdXrI
Received: by kanga.kvack.org (Postfix)
	id E04586B05BF; Wed,  9 Dec 2026 14:35:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8D8C6B05C0; Wed,  9 Dec 2026 14:35:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7C4D6B05C1; Wed,  9 Dec 2026 14:35:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5CAFF6B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:35:32 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7B87B1404DC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:35:28 +0000 (UTC)
X-FDA: 85525448736.30.CBCDA6B
Received: from mta0.migadu.com (out-222.mta0.migadu.com [91.218.175.222])
	by imf31.hostedemail.com (Postfix) with ESMTP id 80D7A20007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:35:26 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DBvQdXrI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.222 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844926;
	b=BR+TBymRZArRGqo6GyQtbWOztQS4scKdP233d94SvyZsFqo3Dow9Tx1OhKJpMW3PsEMwbG
	SQvKoHAu4H3DjdEDdEXI3xuM5l8aCjweY82PuF0E89CXNLce08jyxufkd7utdMB77fnzSn
	Hg0H9qijCL/83ZrEKxyDRAziB2xFif4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844926;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5ckLeWbPcJlLRX7MbiZoGx+QjGhyLIBANTTvhaxBteA=;
	b=2szpDbp8vrO5cKLmAF5C4LAeZXTThZI582nrl3lD/m+oOwr9XrJgRxtRM4j4r44TYOza+W
	lt+oKeiPHXB0G1CMTrLJYcVO6XdN1zobNwbD9iS9ZqVQFDwijEFCheltthdIbPqS3NpROR
	lTb/oSC47w0/qRY6PUymuqC8/PJvTgE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DBvQdXrI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.222 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=B3sy9lZrDsoZuZd0fQMTPqfohZns+L2tIFUQs8UgjNs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796844925; v=1; x=1797449725;
 b=DBvQdXrInfRjblDsWj6WTNdLjOwDKaqCXAUpHCcwbabsmn9uSdAhLnPylbMP5atJMJCzu1fg
 PE+67WsmeEpAnozb2qspilmAwAdDW6pU+kX6gmTYEU7/AgPz4fRx4H5N9nOH0SkwoqeOodb5eZq
 nwVXi41JmV2mby8Ao4wXULhc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 207b89e21c38db7a;
	Wed, 09 Dec 2026 19:35:20 +0000
X-Mizu-Trace-ID: 207b89e21c38db7a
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
Subject: [PATCH v2 3/4] mm/memory: free the swap cache folio that a KSM copy leaves behind
Date: Wed,  9 Dec 2026 11:35:03 -0800
Message-ID: <20261209193504.737094-4-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209193504.737094-1-shakeel.butt@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: atq6isshd5k9pzpcoqqt3yymw1e9fgbq
X-Rspamd-Queue-Id: 80D7A20007
X-HE-Tag: 1796844926-705143
X-HE-Meta: U2FsdGVkX18TRRuHXbtJhHdZEqAuRZ5Li/G+fvsScU96b+S/5lBFJvDDqeao4gPxJm26E1zliR7/qGP2pwcnBxK7zO4Sx6N2m+p+m/txPAjHTiNBM738DesO0dIYPTQo6hNNAzR5za/FhK0gzV8ZdkgQMe0wVRuKIrpRM2VKH/HS7AcVJFRcgnLyLumY7J+IOGkR54EzAexydlLEDdZzNkUUSQ6wb1N10cUFWRlTy504loYH7ana83AOaYbUP2SGEV1hPpWa+buAIaYEzaXNT23hljt3bsQk1K9Bv6MOqxYV5fqWPUXtAKiWUlxDaNkVtgGYb4ZHmhDX1RSPdKVqRSjJffcTP5KhENLN/vioXQrUFIEnDPFih3RCPFL2SYxiKMD0SPQIiA//gVk49pn8gjxTmm+Tlrno8/gwtHHO5vrqC/QuORlK+UsvIh4Gl5nprtGggSnx6H7fjtzljb77Sq/ofHw0XJ58jibQWAutarW8kyCCB3LDzK2XLU6qEPdSsOpZ4hx1iJJJlmx/SD7AIicWIr6Iv1Rk28DRFZV4vghS5nZCfKI5grcpgyGf0rUr1c/CzxAPkcAVzICi8vNwadIXfb/YDqsnL+BMNhPcmd8pPPsPXz0Q/0jk/pHq74vWwqj+LIv5yEg9+3z42zGpXoXHXdCgCh0bjCTPkUGC0e8gePMaKmCqy6wOfrrEIom5hFqN3qVRgfNZNVsRZlBBct3j/Ysm6wNBB61OIKuV2GG0N627xsgDtFU2PG89gUM59KEYCXrMXj9/++SjHI0uJaBY7AyypOYMW4Z1NAW/EEilwNcBhmyiGSboHdFeF5s6rK9B+PgV69KwxeGKl+jyAlFwrP3YnydlV4tV0rMQiZJWyrvckVN0qnyuPOVMSjRzHx/YlAhry8Dt+x5LzTXXBXKBtZYpCmAIC3FGglC4F006apfaT7oRIJ2bHRdxnlkPK5YjLodorE7NnahRwZt
 eagfIr8L
 CzWETFIRPHUTKZwR9HBe319O4zSWS5HMwFbMNWMtWFPb5r+mRdwaLkPvIrzLObzkIVQP+EG6pvH1Flv4e1e6G0AxRRIXeZAhsKy7kWBnSCoFRURO0f5D1GILFKZO7ZfgPo2cesTx8BkhcAKe2Lpkj4AawTY3hIMWK69v7M4iMAzZE1KJy5gATSOsFZ7ipVVZ9YpIA7fXHcfyLU9LSOxpOiAtxDdAaVkEOIpsSppWoYv6mV3I73h5GjwLVs4le6H1cNC1kx4koCZJDOzgzJyEtlibku9TmymdAU1MvJJh90u79ikkL7Nf8cVuUaUU+0fNVueK1Wkf15cH0/xwk1GAFUcszZZ9V912fihJIyhSy8I703FQIWcBs6BuDlbYXGkL+Z6e7v0ixgpb9ZzAHi8mvO12JqmOBXltd8ukdKlrSGaiAgu3uv4L2vxjhBz4N4SqedmuV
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
index 124b816b066c..5bde063857f7 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5369,6 +5369,12 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 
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


