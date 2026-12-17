Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB8D1606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=iC7YcvjD
Received: by kanga.kvack.org (Postfix)
	id 1FBE96B05C7; Thu, 17 Dec 2026 08:37:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 113B76B05CA; Thu, 17 Dec 2026 08:37:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 001DC6B05CB; Thu, 17 Dec 2026 08:37:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C580C6B05C7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:37:12 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5460A402D8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:37:12 +0000 (UTC)
X-FDA: 85553576304.08.C593315
Received: from mta21.hihonor.com (mta21.honor.com [81.70.160.142])
	by imf11.hostedemail.com (Postfix) with ESMTP id C690740014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:37:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=iC7YcvjD;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf11.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797514630;
	b=RDstsC0RzQC/gsAWHQ3Xn60mxsXqJ5K1NGevzKt4b050vR6JIt7RJFnb5hDb+7/jd0/QXE
	L20T7ydW0cTIfCNh9oSFtqTdGYuAYH7QRYiEk6CcEUP8DkygV2daucH+6QZijFpv1rymwR
	FfmlcnsMNuWZHYfiea8+XKUOk2mrm6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uVQCbIf/pNCEZmOsUHztxM0a/HOdYBrB8ambID0/WzQ=;
	b=ugvs5K1Zz5RyBcQpVtBPi0Om8+NU0bII+UCktDWVdnPsFM86cB2ZFZdhZItHgbtrtqWUaW
	QyoZVJ3znZZbE9mKTTVQSQg3gD8TJ7dn2L+kMugi5kc/CvBN0I6wVht4PqKH3P///CLUpT
	h5FTDg7UlMoeugBJW6FP6QxoEJjHCnI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=iC7YcvjD;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf11.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=uVQCbIf/pNCEZmOsUHztxM0a/HOdYBrB8ambID0/WzQ=;
	b=iC7YcvjDs29WU/0Ev1uZWUOf8c1pGqIFgflX6uxUFNA4buDtKOdercC3Y+e28+WUvP/MyM/p6
	s6MJk8ydTcevkw+61VhymML/zIGmbyYiMUkeBuY6rwRl4kprqwLJAWopncD23NjVU5BiziDLL1a
	dB7lEm/3rr9gnPCwzsu3v1s=
Received: from TW004-1.hihonor.com (unknown [10.77.232.85])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jqsJy2q1gzYky7M;
	Thu, 17 Dec 2026 21:37:06 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW004-1.hihonor.com
 (10.77.232.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 21:37:06 +0800
Received: from hihonor.com (10.148.22.188) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 21:36:54 +0800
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
Subject: [PATCH v2 2/2] mm: remove folio_set_referenced() and __folio_set_referenced()
Date: Thu, 17 Dec 2026 21:37:00 +0800
Message-ID: <20261217133700.659986-3-wangzicheng@honor.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217133700.659986-1-wangzicheng@honor.com>
References: <20261215094233.2328761-1-wangzicheng@honor.com>
 <20261217133700.659986-1-wangzicheng@honor.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TW001.hihonor.com (10.77.229.151) To TA012-1.hihonor.com
 (10.77.199.132)
X-Stat-Signature: qc85873r6iku5yqa9hfbfx8bpb7ah71d
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C690740014
X-HE-Tag: 1797514629-62418
X-HE-Meta: U2FsdGVkX18m5pr8KDdSjhA2NkJIgeHTYRoXLsyPqgGX5XD/8AaxgoY1QSUgFf+dPW1jGds8otQV1lvs4r9r6DPbBlikwbz6c68UeKGiyJnaQTOUvWvhuOR0rht940CcBaYmXKc1TUGaavDa3q4E3dFbKrQNQVr2OAe/5CPptXOWUIUL9xLanSBVY3XedPK6aSFtWwTpQGZ5rkKV3OOv//MpjBzdTOXziqOUSOBlDHM8ceOdduzRYxYGUEDjTyHGzQ/wspS5EhNocDNss6iE/WcDw2Mjf+Sj4PQIMhZ0FNVLsZZgL2pyStM+ewnWxRgtFIqA3blD377IKg6r/uuaGbYng3JdGXZgactNUGA5HMuZGIx/P9YdUAccKTLpT3ADskjHbwFSnsLxTKi/6L9S2K6ivusFasOuA8fVwfO+UYaOJZt7GEEiAPB4gzC8V6PiT70OkhLmyMkyxPI9oResb976lmkexbPRc0fXvYuc6tizf5aYtvFOYZNVJ6q+iwLTcwHvJ1zzlncu6fwGpPoE2383Q9iwZcn9G9hLxZtVf5JvXex5Hcb292+o6iq6cqp+ItXKywGBTkGxBUWPE9EUX2RcMTki6mPt5wbXUYOjLIhn3SizJMbKFphq8muxB9XvnxMczbDu+Zre50WaRlPp6rElEBXuSrpBDqFzAFTMf6a4p5r3ALgBE85fmwbZJB1eTOiX1Fs6OZ/V4N6NfsGmdaOs0vkNWs5BtwKgx4eFjn2nXuTKYObx14qTG3nZ8jkcpfHQfv1IDyeQHHD0sbEyYL14SDp1Fi9vfMgWwCytTYkhnVJQPv9MIvEwhE+5HoxX8+ICao65/ATQARgawz/lN9bkCH6oOBr84Y8uf+5wbVLF2exvlGk74Xb/ljQ1dkTHMinjBvhWAaT3eLbnZfUIUNFaOVCuzIA06n6D6lEvccTxO6DDSoPREiOL5P+chwv+LqArb0R+3rBhodKLVM+
 kO9UYqLn
 VwO05dfcRFbxg+SI8uSuT2aDWTKoqGLSTw4RQTDE4dKUjssvQSbD6Vrs3d5gZUM2LEsOI0+Rdvj9KbSzZZ8tpgI7gZvZVlyB8ctaG2gzOxkSg2AFsTC0l3WZhbtbGGd1BMsuOd3k5cxFX6QC3actVtL8dGAmEe/5ff9lXxfq51oSqgpsLovN6EP7QNvyRn4opA/gp+nd3vTjIwxZUKAnwu6ii1I6wYUgUCPYOWCyxc2JSuOwI0eorpJdQh5JGOZSE20PceoU89CnyknNpsBBTposJKzr8LL+ShZnCgFigiit3CMuG9Q1YtMKYftn+1GIxTyxPf9OMbhayke3FAPciITc5wu6a6hCxx66WakL/0dp5/Nz5hy1QSUusjG2w0XaJXGdERqWkGLVssS0REf/WkIKY5/aC2qGiluV+b+MKDC5d2ZpKpC//yAQe3+12aQ0eo07jDHpkIsInCKlRIW0pIWhtg9PdeE8Cdutm55Aq8DHwcyahAEn9GIXH+NTBD5hQWgjb7aoduUT+FTZiz7AQOTTzjo1D3DtV521Q+9yXFeoOasgR3YB9ZoHT2l4lsSWPGu4/R9PMPkVNPJ5hf+Nwt0MRX7MWqCHSDs75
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

Both callers left are on folios whose refs are 0, where
folio_inc_lru_refs_fast() does the same as the raw set.  The test and
clear helpers are left alone and carry a comment.

Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Zicheng Wang <wangzicheng@honor.com>
---
 include/linux/mm_inline.h  |  4 ++--
 include/linux/page-flags.h | 11 ++++++++---
 mm/filemap.c               |  4 ++--
 mm/folio.c                 |  2 +-
 mm/vmscan.c                |  2 +-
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
index 0da1f1ec2e23..1713c034cf2f 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -544,9 +544,14 @@ static inline int TestClearPage##uname(struct page *page) { return 0; }
 
 __PAGEFLAG(Locked, locked, PF_NO_TAIL)
 FOLIO_FLAG(waiters, FOLIO_HEAD_PAGE)
-FOLIO_FLAG(referenced, FOLIO_HEAD_PAGE)
-	FOLIO_TEST_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
-	__FOLIO_SET_FLAG(referenced, FOLIO_HEAD_PAGE)
+/*
+ * PG_referenced is bit 0 of the folio LRU refs count under MGLRU, not a
+ * standalone flag.  There is no setter: use folio_inc_lru_refs_fast() or
+ * folio_mark_accessed() instead.
+ */
+FOLIO_TEST_FLAG(referenced, FOLIO_HEAD_PAGE)
+	FOLIO_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
+	FOLIO_TEST_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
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
index 367627e85b31..0316ac99e076 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -387,7 +387,7 @@ static void __lru_cache_activate_folio(struct folio *folio)
  * * active,unreferenced	->	active,referenced
  *
  * When a newly allocated folio is not yet visible, so safe for non-atomic ops,
- * __folio_set_referenced() may be substituted for folio_mark_accessed().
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


