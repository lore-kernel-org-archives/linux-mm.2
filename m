Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 765C4606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EmRqFvi9
Received: by kanga.kvack.org (Postfix)
	id 63FE46B00EF; Tue, 15 Dec 2026 08:05:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F0036B05B1; Tue, 15 Dec 2026 08:05:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 506446B05B2; Tue, 15 Dec 2026 08:05:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3135C6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:05:04 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C63D91C4946
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:05:03 +0000 (UTC)
X-FDA: 85546237686.21.E5FA48E
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	by imf06.hostedemail.com (Postfix) with ESMTP id 0B010180019
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:04:59 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=EmRqFvi9;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf06.hostedemail.com: domain of hezhongkun.hzk@bytedance.com designates 209.127.231.115 as permitted sender) smtp.mailfrom=hezhongkun.hzk@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797339902;
	b=IM/1mvfkebu0ehFdtfLDeoDMirQQn8NhEH5/qgBbFUj75fDWUZX3k3lk6SmsX7KbxuwdIM
	WvS+yA3OhdGcRzCAkvurarMZbatayJ+dMi0l+ONP4mUU/6ljG+ig6Oy7xkAv6j8BtTRTV2
	r/hRJo9GAdeqNKf3zi2kw2M1RV9/efc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797339902;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=8qW796IYFqjoC3rPWZd0c4P4oVmSEf0qreeqctu4eh0=;
	b=uKuksS4gvk2rnMCYDcZdsNJf5Vif3fmNubj4KA7fqFx1vPzavNM5n2HRWPcQUE6Ro0A1kh
	N6SsOSxu6tcD16xn1Qwp6VmIrVzh2csiLuph+Gyhaezas2cvHVDvoIx4NN4WwAWjM5dOMh
	TXX89qKuG9L/YxvQVV/YhHXtd/XU8iA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=EmRqFvi9;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf06.hostedemail.com: domain of hezhongkun.hzk@bytedance.com designates 209.127.231.115 as permitted sender) smtp.mailfrom=hezhongkun.hzk@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797339895; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=8qW796IYFqjoC3rPWZd0c4P4oVmSEf0qreeqctu4eh0=;
 b=EmRqFvi9kNnsMuiDS6hg4+h6rRQL2rMUlWHvibo/aavA6rUL/J7PtKxXLz4YfilMhxBZob
 Q7nVMHo3gZ8lLb4j2SvleK3TkDHAVKSThY13OnIexOvKgLiIUcVYxahtA5fUibRrr5jH5Q
 Pr4aFbF8puPx1HiR8po0x9JSKmXAe5gl093u5bo8jyn/uLwIpn4tz4OgGsCx0J2othx7+p
 TVWfJobCriwJnIFAsFkLKGPB9Rj/QSOmPw6QDwY6ieP5iktpCCvm7Ff/MNAnn2Yjyw6E48
 0kPZsEXmvVWnlESKBNbbl9voQArABz4QtaCcozaOZRmhwvJ4t3ktkQwwEFRlZg==
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Muchun Song" <muchun.song@linux.dev>
Subject: [PATCH] mm/mglru: skip tier lookup for already promoted folios
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: "Zhongkun He" <hezhongkun.hzk@bytedance.com>
Date: Tue, 15 Dec 2026 21:04:33 +0800
X-Mailer: git-send-email 2.50.1
Message-Id: <20261215130433.41482-1-hezhongkun.hzk@bytedance.com>
X-Lms-Return-Path: <lba+26b213af5+69d7ec+kvack.org+hezhongkun.hzk@bytedance.com>
X-Original-From: Zhongkun He <hezhongkun.hzk@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Barry Song" <baohua@kernel.org>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Zhongkun He" <hezhongkun.hzk@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0B010180019
X-Stat-Signature: h6iqw4r1m91die53umxtr7x7aw6e81un
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797339899-640792
X-HE-Meta: U2FsdGVkX1/SnHIqqQbynQfZYSGQt9XlENuvDLQDFSXzjFMpUbQ/v6CtGhHupNEVWWWMEp/QYinRYs5J2p55aR5Tpp9G3vRhvMwTwH013Sy0W7iAV1VHHePkQRJkG7Gw3yONB6Ju2HHYgpuqcWYEEk8cBqJ2Q4HXTvnzg0pHc3yyylp61IxsubDOfwb6z+uV05lsh8zgx0TKxzHQe8P59eC7IoRx5hB+oIijDkmRPu9YsbNcliCDQprD9KKCXGbQmuuzVE0AUF+JpmD+pcXiJcxmk38ZivH0cmoItAsz6JoN4CzzQd8TFDQ/FdQrBApg4Y6cFJfHJyGVFQD58AX0EtjOWLh+iu19o88ebgB7sTckH+8yuqAj/eFYtqpKGVBuW5gJNckE+qiIFn0UFNTKELRUJcBMLZV/HlOLtG5qgPZ28K7rM07GkSb/2abC80+oZOxR08bSdqZkC/Ro3mx2jVss23QWS+EXf2IY9kN2XPridGgEYty8GkgH3s7Jdocv3gB7tgAR6ahly07hWf9v1GVVXhPDdnRGwpmsZjxu++Rsi+DL/PRU0rodp6cBgUe2YYdr6wuPkuGVGFFKLkB6GyrIQ299fNaPBMd4SaQp+OVWc0djn4vIBViHtRa+l5CTLEc/it2z2MlqxjCN/Ydlda0DIu/Kf6i8zSxUq6IAvIkzxTmJ3TbD7G3a2aSxmzpA8Hnli8PsafnSlO3TKUWQ+TPcv1xruHU9fkqbf8rz6xhe9iLr4vgQffVGOWdLDUp6tKdawh8r92QKpZ6X63BPnUb+84v4GyqucBLWP5IsjYnv4Hk3sh/PKNM7MozL1P1NtvOIKjMCmc2/PNo18OueR7DT08Nmtkkbv0Y+61/F+iGlR0qA7THrL3P31MsGwswvKvYa4alAT2MYyyPx+nXIjSoqJRd9zopcpKerHz7V4HcwckX3DscX9SwRdjrCGMIJdo/ZxtVKQtPODKcMm66
 1HgQ/zGT
 /7szUlRbpJGrkljj1eeGs3PPX9mdSBgbacIFeqghWFXu4GK09t8tC1XEwNsiE6YI6/lGscv7APFZhU31umf13ZI1gWLDFqp5x4uNqypCdY1AY3zH0V8OgSG1RRFCWSJEj65pmcChnBrBKpQMrPUF8o8pJK2KPWwHooxHbO6Ebb+v1c6ThBcFmXvi4L9JiLiG9EFrDbIIA5B9tEgYKvMg/BtlJ/Uuxgh6wMl/eHEHY+J8cnJrjuCjwJBD9HKe3DiM5GZJjvWhyI6s8TsogCTloY83Td+rrrGiVV0PVoDunjpPAgiaVO6/paLZ0278JA8n16pi7DoVEbdbXsU3iQbjqGh6oMDBEuBuVn/5yzBZS3s7fyoAZpnLmms3JAkABU19UD7D0PHlinXcV+Mgkv6eZglpxaJxRF7TxUg8y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Page table walks can promote mapped folios without moving them off
the oldest generation's list. When reclaim scans a large, hot mmap
region, sort_folio() can end up computing a tier for nearly every
folio under the LRU lock only to move it based on its generation.

Defer reading the access count and workingset bit and computing the
tier until the folio is known to be evictable and still in the
oldest generation.

In a test, aging promoted a 224 MiB mapped region of a
256 MiB file. Reclaiming 8 MiB then scanned 59,392 pages, of which
57,344 had already been promoted. Time spent scanning under the LRU
lock fell by 12.9% compared with the unmodified kernel (mean of two
per-boot medians per kernel, 12 samples per boot).

Signed-off-by: Zhongkun He <hezhongkun.hzk@bytedance.com>
---
 mm/vmscan.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30569..341708f508f8 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4831,9 +4831,8 @@ static bool sort_folio(struct lruvec *lruvec, struct folio *folio, struct scan_c
 	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
-	int refs = folio_lru_refs(folio);
-	bool workingset = folio_test_workingset(folio);
-	int tier = lru_tier_from_refs(refs, workingset);
+	int refs, tier;
+	bool workingset;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
 	VM_WARN_ON_ONCE_FOLIO(gen >= MAX_NR_GENS, folio);
@@ -4848,6 +4847,11 @@ static bool sort_folio(struct lruvec *lruvec, struct folio *folio, struct scan_c
 		return true;
 	}
 
+	/* Already-promoted folios do not need the tier decision. */
+	refs = folio_lru_refs(folio);
+	workingset = folio_test_workingset(folio);
+	tier = lru_tier_from_refs(refs, workingset);
+
 	/* protected */
 	if (tier > tier_idx || refs + workingset == BIT(LRU_REFS_WIDTH) + 1) {
 		gen = folio_inc_gen(lruvec, folio);

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.39.5

