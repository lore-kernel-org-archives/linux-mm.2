Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2DB3606A336
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lx0zrbHu
Received: by kanga.kvack.org (Postfix)
	id E46276B05B1; Mon, 14 Dec 2026 15:08:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCF646B05B3; Mon, 14 Dec 2026 15:08:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC0C36B05B4; Mon, 14 Dec 2026 15:08:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5FDDC6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:08:54 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A27FAA02C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:08:53 +0000 (UTC)
X-FDA: 85543676946.07.C8FD9FA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0EA1E4000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:08:51 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lx0zrbHu;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797278932;
	b=t2ultIqCSROlT6KsqVU2DVtQPePTTgS39/VydpBjzLYLceRVMcvMjL8bABNZE6bfyI1sWa
	U3rsgjULlIim3E32TD/PiSA2ye6Pb51pPuH4/we3jxlmGlb2Q4UZBa/uHX0wiP8bXJDnqT
	Bi8SQSB0JoWylKfSf1RgDn+SVaxWkcw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278932;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=euTUGYMCjb135h4utXpo8HfjpvQVaCIqYp/+RHoCFf8=;
	b=7fBcylAij5cYVy3vLaY242QiAhpUZTn3SxJqAfKRWCPCw3cbHv0z3uPMjMAd6bhZBmQd4b
	4oCmmXQVg4H53Hhz2hFt33m9b6ALvhM68yTYQ5oV8qlCytNx4kSBiJG1+Y4tDH9Rir3OUL
	nD1K/+rL4Qgne8GKZGaw1KKt3WdVLoQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lx0zrbHu;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BDA941870;
	Mon, 14 Dec 2026 20:08:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBCB1F00936;
	Mon, 14 Dec 2026 20:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278931;
	bh=euTUGYMCjb135h4utXpo8HfjpvQVaCIqYp/+RHoCFf8=;
	h=From:To:Cc:Subject:Date;
	b=lx0zrbHuMvnmupi6OUw4KJUkW31+j2V3Otw3Bs2dvIVlb06Yi91y2ewiUwMv1TVMh
	 hGeYIbccnc0aYVzdEl8E21r3mz7DIfxmBZ4dVQOCscfCEInbzq1L9Arpm5bKLVh87A
	 GgY0lyStciSeUo91K1IvBn8QwcZ6ICoAtpXu8BM8dH9auKLZYhKRwSnTBSXzYYom1B
	 cgPn2VLwePxGQDSJjXO/SEHnJpiGL1QuQLy3b6G2BNz33WTglBbmQTUoSLOJJ7+Mys
	 Cy0YThj1eVIv9P1GeQBgjvb12JDhWy7Svi189TwEuWRpXXVFzDWuOlbeAyXfyKkeL2
	 YffxyLR69T+Hg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	david@kernel.org,
	kasong@tencent.com
Cc: baohua@kernel.org,
	axelrasmussen@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	hannes@cmpxchg.org,
	kaleshsingh@google.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	mason@kernel.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	stable@vger.kernel.org,
	weixugc@google.com,
	yuanchu@google.com,
	yuzhao@google.com,
	Kairui Song <ryncsn@gmail.com>
Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in reset_bloom_filter()
Date: Tue, 15 Dec 2026 04:08:39 +0800
Message-Id: <20261214200839.47372-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0EA1E4000F
X-Rspamd-Server: rspam03
X-Stat-Signature: gxhzynpribtz8p8rs4foj5st988zzteh
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797278931-241835
X-HE-Meta: U2FsdGVkX1+N9J8OdXHBPj6f5p8HEcf+vhTKbF8fX+bjpo0QfaKdNcEVOcv99tV2HmcT5WQy8FBIEgSL3xmsNgM0Q9E+kauabEPnV3ylAg7jzFfCOpEr+rFujuOJG8kFYAF0SkYtF6ZY6dlN3rLNdWsRs5MZ7zzZiqHgSCU4kmdYUI3Zd8KE4QPvz3kHdc0UOGMlSVel5hqnvPPAsiepvf4wXosxvR5ky25pd5dikm2BQw3NUqC1VoDUaAW3l7PX3hln1wHPGX/rcrT7QrWWVmVnGdJ8N/xLrkezYr4L4UCaiYv1am08fEFtrvHQJf6mdUUGkcfCsYTe3O2jrIfyqf8aRTV37TzVBr20Vhq4T26rgEmrfd+3JE5Qm2cYCKUH1CcoKslVzBZ8Y0T7s9pAdYnCn2MXl4XUDGYNQ1BBIxacssTkBxsv/JA32Gakd+PodnbeQMibLtEx0ZqUffNsoUfAjTPRViYNJxWCU0CeKUCLNRQLRZHtpkeOItlKkmTdOc24OKjQA3tNos71TLVSPWdJ3ZM6WCuf6SI+T2FSn/jG9aXm9IhNWqQNWIXcPwHpXQoWJAiZ/7MpNdS1tudtA2Z+c6biabL6+Wizlj8ERPTuu5DI4umPBUu2TuZtyKzz1QBCJ1vDxn2HgWiPOk6iQDPUKs4RgMt/QXMZXuufB3Huja5ccGvqUpqfpw3mMVoQHJCtsw9A0LOjeMnlirfclF/oGjzhMB7zs7+xSa7Iren3aSb0KLanBZ1aySRLJ47kfA1u6p8ep6X59XnFseHxFLQ6jsvyOvyI2iZOY2k9H/+FRBmKb5Pc++B055n3Pl2KvJgKpbkhiJVMsl/5O2zCQCktXYcRGJ1gg86vjjCi/yFcoTj+s95NB3l8PwSXQzg20fPjxaiFtPIwjuBzd6NpD2sX+6Iu2/yItlJv1NH/L9Zs6Ky7QMlN/x5I7aw43TM9hd1x+6NsS2KCTSK/apN
 gPH2/DDu
 JyV2/oFpS2eB384zNfkFXcmDhiJLhS/6IK8uUr50YT/rzV5qYlWLXjR7m9SyV1vwZx+mt51cEzccP+N4/81bksahYgGw8ORo1UTS3FrUuZoT+woiftQg5R6lm0WWqPahzuWddsRrn6vMhu+duP+jfWvEwCjC+qdyyio2l3DSEc8+V+7nRPJD2XZB7LscJzZhAPh5LhrvJndNoC5RI5vNc12ZTdtUamSJk9QtM8L3ardeNsCF65aB48WKEuduZJzI2RRWpdiN4avXECFxINPi9Mxn8xCO7zC66SE6JYC2e8Dc5dE2GZBG2zujE/f1vW2mbMAlSmdYXvJh+2e4M9x8Qo8KGlaCL4r8he3RpX2Yu7tc2GjBfwEp6DYNu15gvyPJBz6QOt2FjQOVLzXTZR+znVC3EzNgdDjcbWeLnTqjBmaFWg5rN77H5vNCrh+2q3cJ7i87RapxP21y5Vj1THnPGScCyKr1XUwRaLOmxXBJZLfdQiyHS5hCTWyvcxBB82IsXHiijPj6T4lVFWKiHnlPJTD0p6w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

reset_bloom_filter() leaks a Bloom filter if two page table walkers race
to allocate it for the same lruvec.

iterate_mm_list() picks the first walker of an iteration under
mm_list->lock, but that walker calls reset_bloom_filter() after dropping
the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
in between, which makes the next walker the first one too:

    walker 1                          walker 2
    ========                          ========
    iterate_mm_list()
      spin_lock(&mm_list->lock)
      first = true
      spin_unlock(&mm_list->lock)
      reset_bloom_filter()
        filters[gen] == NULL
                                      iterate_mm_list()
                                        first = true
                                        reset_bloom_filter()
                                          filters[gen] == NULL
                                          filters[gen] = bitmap_zalloc()
        filters[gen] = bitmap_zalloc()

Nothing points to walker 2's filter after that, so it is never freed.

Fix the race by using cmpxchg() to install the newly allocated Bloom
filter and bitmap_free() to free it if another walker has already
installed one.

Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Suggested-by: Kairui Song <ryncsn@gmail.com>
[baohua@kernel.org: Changed the title and implemented Kairui's suggested
 fix using cmpxchg() and bitmap_free()]
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 The patch was originally proposed by Chris and passed on to
 Kairui and Barry by David.

 v1 -> v2:
 - Use cmpxchg() and bitmap_free() instead of moving
   reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
   This avoids a potential lock ordering inversion on PREEMPT_RT.
 v1 link:
 https://lore.kernel.org/all/20261212091933.58467-1-baohua@kernel.org/ 

 mm/vmscan.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..e4847142b566 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
 	unsigned long *filter;
 	int gen = filter_gen_from_seq(seq);
 
-	filter = mm_state->filters[gen];
+	filter = READ_ONCE(mm_state->filters[gen]);
 	if (filter) {
 		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
 		return;
@@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
 
 	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
 			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
-	WRITE_ONCE(mm_state->filters[gen], filter);
+	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
+		bitmap_free(filter);
 }
 
 /******************************************************************************
-- 
2.39.3 (Apple Git-146)


