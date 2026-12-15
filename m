Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B2E1606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=bU7bnc/I
Received: by kanga.kvack.org (Postfix)
	id 5DA276B00EF; Tue, 15 Dec 2026 04:43:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58B776B05B1; Tue, 15 Dec 2026 04:43:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A15C6B05B3; Tue, 15 Dec 2026 04:43:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 277C06B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:43:10 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9284480667
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:43:09 +0000 (UTC)
X-FDA: 85545728898.15.DC02D0B
Received: from mta20.hihonor.com (mta20.honor.com [81.70.206.69])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8AB95120006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:43:06 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b="bU7bnc/I";
	spf=pass (imf29.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797327788;
	b=n4h1Fs6nBgQRT1bOcGXYail4e0ghhRNG29Gw7Foiu7NonP8TcUns1kQ/bkONz+hocg4eSv
	0AxxDrCInrR3410gBadGjG6wa5AwPtFpdEfgzCug52d0scV2Z+kAtfjHszNUX7JeU35p5y
	fZsgHNmqMjZxIq8jas2ot5iCKO4s04U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797327788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=isvPuLYWf0hmWkYZu/p6Fz2jJJkHQKcggy9IgsdmBxY=;
	b=dFYPHIC3J0x+F1axONhaVbqiUderUDrWwvEs1Nb7qRshXeu5amt7DNdDFiNlgs6a0THjrJ
	2dPQElxgIJNWEUQQI4ZajkuZ17z2iNPnekqstMMfNEjS0D1Ja4jvf9v757xaozZLO+OYGk
	ygFqDdbn0U91NM2hEtkJFsg5iPrD4Ck=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b="bU7bnc/I";
	spf=pass (imf29.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=isvPuLYWf0hmWkYZu/p6Fz2jJJkHQKcggy9IgsdmBxY=;
	b=bU7bnc/I+ZL4JUYZag7V1VUDfIPkjJKhNHY6Y5Ycc5iJVE8NWs1hg0hjPUfa8NqL3NnqurEZE
	ihCzajazxtrxOlnxV3jvZmEuAZrZ9tC1WQQqwI+vpMDCTzzsJT5H2mejInAJN+ACbg0ggWTV3Qx
	bDqHDV+EgxyVilbe8HsGb78=
Received: from TW005.hihonor.com (unknown [10.72.0.123])
	by mta20.hihonor.com (SkyGuard) with ESMTPS id 4jpXCT0ZrmzYm7sc;
	Tue, 15 Dec 2026 17:42:45 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW005.hihonor.com
 (10.72.0.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 17:42:44 +0800
Received: from localhost.localdomain (10.144.5.36) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 17:42:27 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: Andrew Morton <akpm@linux-foundation.org>, Ji Zhang <zhangji1@honor.com>,
	Tao Wang <tao.wangtao@honor.com>
CC: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Hugh Dickins
	<hughd@google.com>, <linux-mm@kvack.org>
Subject: [PATCH] mm/mglru: guard the raw PG_referenced helpers
Date: Tue, 15 Dec 2026 17:42:33 +0800
Message-ID: <20261215094233.2328761-1-wangzicheng@honor.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TW003.hihonor.com (10.77.199.161) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8AB95120006
X-Rspam-User:
X-Stat-Signature: ohe87gnfmzgmj4rhsy5obb86kgip5jzb
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797327786-842385
X-HE-Meta: U2FsdGVkX1/+l6poNKkviUMXH10OLfgJutc06OtgZL9Dxj/Beebzf8RwsovAlk0YL/StTm0eWyMmWmGKXuuXwE6JW2iWIF3e5nUGdLXYdIuOjYxwQBgfz+bXgV8akGautVqpNR/seJAJfECLfBx3esdOUIGsYzShsY4LzV2T1cCM3Je9gxnhSjaCuvYqUGKSQN2bjmQT+YjogGUs8pCkKM0asIHQ0uPdPRNCTYzAo5sclq4m/OtmAlAPMhgyCbSBY04rjrSRkkFMK5kpdxCF/RHUKQDORL+aqs53oB98G4sn1vtOb3qM9rVd4sA/CQ2U6gni8AfHWqlNmMiTk9tJMI7iVxJ0/FxjSnKa3yaZdZ+HfRXn+dBNriRbtdh/YQCVGnKmW7ZQnWBZYuy+pGF1Ri4A80M0yGunJ8dgK2ZxHgpZ+0mjA5noOYfmPiGuiYTIkFNApoLD4odkiOKD1gxotBEdVCnYOSYvjiWiCsioQthj/Q6y9dnoZNYA56D/bIo2WOW0teLhJ5KCl1OAuovBHkQ6bowHCNj34FNU3wJ0/WUNEQN3lBwqsAJmhBtcxaTu46I0yOV4hRmoe2pt4A5NeOq9TVRUNuIaMu/7FE5qgEfLAA3E9ijEGrA+DXrL07X/4THXbiOXWDKqOd73ps33lqn6upzeyYr9zxNLhuFhWuF9y4FOi5AlfpdqEASLxfxVpo9MQQ1opyXmhpel6AwE3HGBxmMDOlcagGtsPszkUM58n6FrgCJZ7f8lt4X2py5I1y7kAFTWUcw4L4KsZSvWdm6+FUaXK6+BQz+45TVJkxiq5ha6uW0wipJLhl0ugUusCuD4Ke4MOtqsp6Rikb7usvZKV/c3X1qyYAdFQ23ABVhUjekkRNz9g1uz8ztUe8+ctDXQ35DNmBnKy9H3jnl5Bylt8j/JA52xbWzl2S7PQ8KQbQXz0lSk5mcYeIpl3OD4tapJvgSB0H2v4kt+A6g
 DF0bhcOe
 cFlb24To37/64s+YT+4oZXcRC2+s/H9AIvsRd5L8yRbAsLT9VqHswb2jyg3KSDzpqGwTeQf9epYSafW4Lw5LtoCupfF6yU1kr87knjD2YLxXwdzMgqloSlWFPHvCnA7enFjlSxkt3yiQ+MQKjVNTHGodpZAV193xQz7SXJq39r6YaLydzc/ocd1Q87+MH7kzCS9fTacm48qOMSodPyBORNq0/oaNQYK4MQe/jvDSDTS2aDx3cTKI43WRGJ0njri/iKTdtFQ6hDGqfGltqtD5/YnQjTAyTNJEpBlR/mMAyzEsj8DtQUWYw+wu4TdB0p+x3dXWJPsOwaP0oKePRIs6Y5s97b2qWjNVr068ImLdyoEKYoHm9sSBx67Snnf9uiKBRuqWVTn1glcjaNnzY5Y8KpZinrBuiStduqQ7teywcMzbvS9OgJbHBxmUhOOcxUondvXNO3L+SI0kYja+dTR8Pvdd0OJbWh9y9bSJ3aN+vzEtCMssLPFWwO7ZpDr0kwaPPj7jRbh0QGnP7sBY/oPR2xpPQp2Za90VN2kRx0v/DaYlDdXXSh8jLQIiVB7Y99jFJbwbiAQWCPPXWYpsLfI2VFg34y9zQ1o/4FYO8Y7GGCW0A53PH2w+TOrdTjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under MGLRU, PG_referenced and PG_workingset are the low two bits of
the per-folio LRU refs count, so both bits clear does not mean the
folio was not accessed: refs 4 is 0b100.  Treating them as independent
flags has already bitten twice [1][2].

folio_set_workingset() already warns when called on a folio still on a
gen list, where the raw bit is part of the count [3].  Do the same for
the PG_referenced helpers: move them from page-flags.h into mm_inline.h
and give the four mutators the same guard.  folio_test_referenced()
keeps reading bit 0 alone, warning free: it is the classical LRU test,
folio_test_lru_refs() is the refs-aware one.

shmem_get_folio_gfp() marks a freshly allocated SGP_WRITE folio
referenced, but folio_add_lru() may already have put the folio on a gen
list by then, so convert it to folio_inc_lru_refs_fast(), which raises
refs from 0 to LRU_REFS_REFERENCED without promoting and does not warn.

lru_get_gen_flags() is built with CONFIG_LRU_GEN off as well, where it
returns -1 unconditionally, so the guard is a no-op there.  The other
callers never see a folio on a gen list.

[1]
https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-13-5965a96d86d0@tencent.com
[2]
https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com
[3]
https://lore.kernel.org/linux-mm/20261209-mglru-fg-v9-17-9a20fce0c70d@tencent.com

The changelog was prepared with AI assistance. Verified with x86_64
builds across CONFIG_LRU_GEN/CONFIG_DEBUG_VM and QEMU testing.

Signed-off-by: Zicheng Wang <wangzicheng@honor.com>

---
 include/linux/mm_inline.h  | 44 ++++++++++++++++++++++++++++++++++++++
 include/linux/page-flags.h |  3 ---
 mm/shmem.c                 |  3 ++-
 3 files changed, 46 insertions(+), 4 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 01cc4da50da9..b09b2054458a 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -261,6 +261,50 @@ static inline unsigned int folio_lru_refs(const struct folio *folio)
 	return lru_get_refs_flags(READ_ONCE(*const_folio_flags(folio, 0)));
 }
 
+/*
+ * Raw PG_referenced accessors.  Under MGLRU this bit is only bit 0 of the
+ * folio LRU refs count, so the mutators below warn on a folio still on a
+ * gen list, like folio_set_workingset() does.  For the classical LRU the
+ * bit is the whole referenced state.
+ */
+static __always_inline bool folio_test_referenced(const struct folio *folio)
+{
+	/* Under MGLRU use folio_test_lru_refs(): this misses refs 2, 4 and 6. */
+	return test_bit(PG_referenced, const_folio_flags(folio, 0));
+}
+
+static __always_inline void folio_set_referenced(struct folio *folio)
+{
+	set_bit(PG_referenced, folio_flags(folio, 0));
+
+	VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
+}
+
+static __always_inline void __folio_set_referenced(struct folio *folio)
+{
+	__set_bit(PG_referenced, folio_flags(folio, 0));
+
+	VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
+}
+
+static __always_inline void folio_clear_referenced(struct folio *folio)
+{
+	clear_bit(PG_referenced, folio_flags(folio, 0));
+
+	VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
+}
+
+static __always_inline bool folio_test_clear_referenced(struct folio *folio)
+{
+	bool referenced;
+
+	referenced = test_and_clear_bit(PG_referenced, folio_flags(folio, 0));
+
+	VM_WARN_ON_ONCE(lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0))) != -1);
+
+	return referenced;
+}
+
 /*
  * Referenced at least twice. Unlike lru_refs_is_active() this is not
  * bounds-checked: folio_inc_lru_refs() evaluates refs unclamped.
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 0da1f1ec2e23..e9ffee7f5e2b 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -544,9 +544,6 @@ static inline int TestClearPage##uname(struct page *page) { return 0; }
 
 __PAGEFLAG(Locked, locked, PF_NO_TAIL)
 FOLIO_FLAG(waiters, FOLIO_HEAD_PAGE)
-FOLIO_FLAG(referenced, FOLIO_HEAD_PAGE)
-	FOLIO_TEST_CLEAR_FLAG(referenced, FOLIO_HEAD_PAGE)
-	__FOLIO_SET_FLAG(referenced, FOLIO_HEAD_PAGE)
 PAGEFLAG(Dirty, dirty, PF_HEAD) TESTSCFLAG(Dirty, dirty, PF_HEAD)
 	__CLEARPAGEFLAG(Dirty, dirty, PF_HEAD)
 PAGEFLAG(LRU, lru, PF_HEAD) __CLEARPAGEFLAG(LRU, lru, PF_HEAD)
diff --git a/mm/shmem.c b/mm/shmem.c
index eba2a22af9a0..ea824ae5c513 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2826,8 +2826,9 @@ static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
 alloced:
 	alloced = true;
 
+	/* folio_add_lru() may have already put the folio on a gen list */
 	if (sgp == SGP_WRITE)
-		folio_set_referenced(folio);
+		folio_inc_lru_refs_fast(folio);
 	/*
 	 * Let SGP_FALLOC use the SGP_WRITE optimization on a new folio.
 	 */
-- 
2.25.1


