Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8764606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=LwQl2HN9
Received: by kanga.kvack.org (Postfix)
	id 151926B05B3; Sun, 20 Dec 2026 21:16:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 101446B05B4; Sun, 20 Dec 2026 21:16:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE4356B05B9; Sun, 20 Dec 2026 21:16:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BCBF06B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:16:58 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0DFAC1212E4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:16:58 +0000 (UTC)
X-FDA: 85566377316.23.5749E3F
Received: from mta20.hihonor.com (mta20.honor.com [81.70.206.69])
	by imf18.hostedemail.com (Postfix) with ESMTP id 8893D1C0009
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:16:55 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=LwQl2HN9;
	spf=pass (imf18.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797819416;
	b=CfVzOyOVgPw9nQOEtYVpiPPRl5As9P0QuQxe5WNSLwTnV07kr/KET/v5YUvs62EordKNBq
	rTCM1GJobKOG+xteNKLR789M4zXw1Toj9Z3vIEkW9KqkH5frZiVH0MsRn6qBUTdHxAo58B
	jomkDmf8hibwA4Wbr6XpaEZCKpNvIxg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797819416;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8hbHTKU0VL9Wi6dMIkOKAOj54EVBM/pVdzKaMTpRVYw=;
	b=5UX5RR1KvJfFFJwy/bgE9ydD38eRQJE14MND9CQN/3rBpElMQMwTnnOJ98dMLj0QbT/Tey
	yZK6jmQOIYTfrkD9ffY9CvD1dlVJqbXGhTzYYjYy6RQs2TJ+PrUznTCcc23q5FkuD0iGBS
	h0V45vruhqiMDvtEIiqqMZK/VXaEgOo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=LwQl2HN9;
	spf=pass (imf18.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=8hbHTKU0VL9Wi6dMIkOKAOj54EVBM/pVdzKaMTpRVYw=;
	b=LwQl2HN9CM67rXEZp04gUTQlcuim9Y0zNQDeRQV3ex6W4tiKLSnHVnBgYg8nko1EYr08pyQxS
	n9cPt2XCy50cbCGnXHkQdyyP88yFhTczXkNcFjOmKhzXRp9wDULuc/DXy84iYWrEnD149rYzjbw
	kdjpcYKN+6ylY2h95q+4nVc=
Received: from TW006-1.hihonor.com (unknown [10.77.215.153])
	by mta20.hihonor.com (SkyGuard) with ESMTPS id 4jt22B6KnBzYl50B;
	Mon, 21 Dec 2026 10:16:50 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW006-1.hihonor.com
 (10.77.215.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:16:50 +0800
Received: from hihonor.com (10.148.22.188) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:16:38 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>
CC: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, "Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, Matthew Wilcox <willy@infradead.org>, Jan Kara
	<jack@suse.cz>, Hugh Dickins <hughd@google.com>, Johannes Weiner
	<hannes@cmpxchg.org>, Ji Zhang <zhangji1@honor.com>, Tao Wang
	<tao.wangtao@honor.com>, Kunli Lin <linkunli@honor.com>, <linux-mm@kvack.org>
Subject: [PATCH v3 2/2] mm: remove folio_set_referenced() and __folio_set_referenced()
Date: Mon, 21 Dec 2026 10:16:44 +0800
Message-ID: <20261221021644.2890982-3-wangzicheng@honor.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221021644.2890982-1-wangzicheng@honor.com>
References: <20261221021644.2890982-1-wangzicheng@honor.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TW005.hihonor.com (10.72.0.123) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8893D1C0009
X-Rspam-User:
X-Stat-Signature: ob1ybs5zcwufzudcnbmh69iyzz6esgdo
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797819415-545277
X-HE-Meta: U2FsdGVkX1+z+LREnb5xTw7iY6KEWeyE67E16NE8D8xmqc59vllZ5aot2iJhk+ATef05+A3wjU0aytVXG8foBUchMi8GytMPrPKUL5h/O7BtCh/siO0+ZTc0qXQ9PsGZJr9lodTxr1XMX2B4OQpLPONrtr2g/9RYYsFNBLLGbCJmUxtq6xeL0qbwGQWjfF6e2LlH+Z8/9wEhP/bXVLc1UZ7/W6fLX3UacLaTfRUVVXlU6mcT1oToOpUW7ANaQ++ZYEHomeSIzg1owQvChvqF1L+B6QaNKU3OZtpC4KCboViwOrwJG9VPm3K2KU7dgOcuwdjAzvAWHntcZrkTFfMfmLkAmCBPY0MxGYDUJR+M2snBi6ix3+83CJXMiOMacFOGGns+tAYPuXapdJr2pKwxMJxwsAIBG9apbRNbsP6G3taRMXKsdFdSmUupLGH/6AH/t4KEIF5Z9WOdazhu6HdgI36I75DohrRyBcz/tfl/pRPvXipibCycQT9ZCkO1LSiv+ANmPt1jOvQQG5yP/Gb3zH/xf4P+AoppwinexCk3p7tAss84XacDNBOhn7xbL6Y+ruD3wAS2vqRRakNo66ZlJhDgU4elITm8b9fJwMuYx+p7xWjeCgAJe+lhd/EAhxrtmWw3Ocv40jCC3MiZlGNUhHgaF9W5hJG2HlVmfPAHy/wNRc0CkzmNT8200kEARjcSJn14giUBvMrhQq6B7XeWlT9DXhhp0kBE0NZ0QTbA+wP8SRi+TTazaKOxm3htDUg7pS83BtHG9IinbEz2LrIgLccEU+nv+NtbdNgDkl8l+blexwB/OgQ/R1UoiUJBgBIKeRgwlidcgyBOHEMGCbDBXnwussLv65p7TIXCdKcGbh5tzFl5DHgyvXHvSVKRCMbHOYWCcssM9695tX64H4kQmD+05r9UYNRZu7zwVlpiFKgnBS0YiBiVhvTA5NnoKr6lWjLCBJnmXIL/7ZBSthW
 MyyI6bYj
 b4he8XUNxvw2NfWHjpcYCRfCN8XDM3reEtEHiMnfFaQlpPvoEG0WfiiU/3J6bQipZ5iaP0RgbO5SWX2cK8mMp6GlWXsuMm8Vdjy/hFgDPmwe0QuBbiM0ra/o8KmXF+jQ+WvtYythyw1enquEmQw+ksWbhGD271l8SkqRhVV/EXFvuWah+yxLsgzNH7ShHY7Jl+vYs91fHFF6PBefnvURojr5ev9NM5DrRAxZsrWxj3nJojsRF8qtG68tv5sdYTJ9cQM+26GR+2UyrxmSjWN/wkStCJ9IXll84mw8+LJ8n30XbR+e6goYVMHVmf504rDvmPkDJlsuYx4uyueh0SJPLn3jF8FDCrReqTxaN1KddsYLF3nWeJ3lul9ZKEkjm3mkuwgi7s9YYAYxsbxEw/9K1QEIF+lcgFpx4fHeBfMRo/t6XezSGmx2B0gRzfDM4Y4Zb0YkJdH5tzmJPaQnxWSJr+Wj4agk5vXqJafFyXel8116kC2sJ6GFvo+JWoG4CaFtLH4BtnjwJtTcyCQBzslAe/v+hAMLUUmp8ElYissxpLWXw/QmlT6zBgfIpcI2pI2g7UI6eVXkl2llUygh2/uby71Sxv+MShLc+Vfpx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under MGLRU, PG_referenced is bit 0 of the folio LRU refs count, not an
independent flag, so writing it raw corrupts the count.  Remove the last
two raw setters so that this cannot be done by mistake.

Both callers left are on isolated or newly allocated folios.  Where the
refs are 0, folio_inc_lru_refs_fast() does the same as the raw set.  The
only difference is minor and limited to the brief lru_gen_switching()
window, where a folio carrying PG_workingset or high refs bits keeps them
instead of getting PG_referenced set again.  The folio is off both LRU
lists there so no counter can drift, and the next access re-records it.
The test and clear helpers are left alone and carry a comment.

The bit-level analysis is at
https://lore.kernel.org/r/20261220090530.2496838-1-wangzicheng@honor.com

Suggested-by: Barry Song <baohua@kernel.org>
Suggested-by: sashiko-bot <sashiko-bot@kernel.org>
Signed-off-by: Zicheng Wang <wangzicheng@honor.com>
---
 include/linux/mm_inline.h  | 4 ++--
 include/linux/page-flags.h | 9 +++++++--
 mm/filemap.c               | 4 ++--
 mm/folio.c                 | 4 ++--
 mm/vmscan.c                | 2 +-
 5 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 01cc4da50da9..6083370b580d 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -529,8 +529,8 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
  *
  * Raise refs from 0 to LRU_REFS_REFERENCED and leave hotter folios
  * untouched. For a folio off the gen lists with MGLRU off, a plain
- * PG_referenced set. This replaces folio_set_referenced(), which corrupts
- * the MGLRU refs count, for paths that must stay cheap like GUP-fast: no
+ * PG_referenced set. A raw PG_referenced set corrupts the MGLRU refs
+ * count, so use this on paths that must stay cheap like GUP-fast: no
  * lruvec lookup, accounting or promotion. Use folio_mark_accessed()
  * everywhere else.
  */
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 0da1f1ec2e23..64da142ee914 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -544,9 +544,14 @@ static inline int TestClearPage##uname(struct page *page) { return 0; }
 
 __PAGEFLAG(Locked, locked, PF_NO_TAIL)
 FOLIO_FLAG(waiters, FOLIO_HEAD_PAGE)
-FOLIO_FLAG(referenced, FOLIO_HEAD_PAGE)
+/*
+ * PG_referenced is bit 0 of the folio LRU refs count under MGLRU, not a
+ * standalone flag.  There is no setter: use folio_inc_lru_refs_fast() or
+ * folio_mark_accessed() instead.
+ */
+FOLIO_TEST_FLAG(referenced, FOLIO_HEAD_PAGE)
+	FOLIO_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
 	FOLIO_TEST_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
-	__FOLIO_SET_FLAG(referenced, FOLIO_HEAD_PAGE)
 PAGEFLAG(Dirty, dirty, PF_HEAD) TESTSCFLAG(Dirty, dirty, PF_HEAD)
 	__CLEARPAGEFLAG(Dirty, dirty, PF_HEAD)
 PAGEFLAG(LRU, lru, PF_HEAD) __CLEARPAGEFLAG(LRU, lru, PF_HEAD)
diff --git a/mm/filemap.c b/mm/filemap.c
index b529d7511cbd..3974708a4600 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2067,9 +2067,9 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 			if (!folio)
 				continue;
 
-			/* Init accessed so avoid atomic mark_page_accessed later */
+			/* Init accessed so folio_mark_accessed() is not needed later */
 			if (fgp_flags & FGP_ACCESSED)
-				__folio_set_referenced(folio);
+				folio_inc_lru_refs_fast(folio);
 			if (fgp_flags & FGP_DONTCACHE)
 				__folio_set_dropbehind(folio);
 
diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..5e49e1582434 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -386,8 +386,8 @@ static void __lru_cache_activate_folio(struct folio *folio)
  * * inactive,referenced	->	active,unreferenced
  * * active,unreferenced	->	active,referenced
  *
- * When a newly allocated folio is not yet visible, so safe for non-atomic ops,
- * __folio_set_referenced() may be substituted for folio_mark_accessed().
+ * When a newly allocated folio is not yet visible, its refs are 0 and
+ * folio_inc_lru_refs_fast() may be substituted for folio_mark_accessed().
  */
 void folio_mark_accessed(struct folio *folio)
 {
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..c32c2cf88c1c 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1162,7 +1162,7 @@ static enum folio_references folio_check_references(struct folio *folio,
 		 * so that recently deactivated but used folios are
 		 * quickly recovered.
 		 */
-		folio_set_referenced(folio);
+		folio_inc_lru_refs_fast(folio);
 
 		if (referenced_folio || referenced_ptes > 1)
 			return FOLIOREF_ACTIVATE;
-- 
2.43.0


