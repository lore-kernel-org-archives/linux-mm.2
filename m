Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52DD6606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iSH1Jcgu
Received: by kanga.kvack.org (Postfix)
	id 807D96B05B6; Mon, 14 Dec 2026 02:59:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B7846B05B7; Mon, 14 Dec 2026 02:59:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A7D46B05B8; Mon, 14 Dec 2026 02:59:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4E6116B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:59:20 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C61CE402CE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:59:19 +0000 (UTC)
X-FDA: 85541838438.13.1028F2C
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6FF48140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:59:16 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iSH1Jcgu;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.158 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235157;
	b=RPUyTTgvlyhgowlFhsg3mmXwvSqwGdltZ/wBGl5jXShgUWIlZQ9Fm6kigxAR0KjAebnTkD
	fyVGDX/5qz4YIKuwAjuJBRLKdupQQywK++ebJI77nAziA6JQTxR52Cv8WExJUid9lfxqdT
	HJV+T0ZI4YyysP6g40HGxFrUOVdYkq0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v9h7L+muDDOy96EmFpmZCzCDrgtcW1QlTZPg8IKS6Hs=;
	b=flKxhwopN7SOcSLkE2GnL9ANHShb4QbARcC4ltoULyZ4CW0pUDcANkluNVWsjmmkO1GFPp
	bwEzrY7+salXyHI6g+PgcF/6r2t4JtKbS4LIrSlnE1hsAPOI8yxDSZH2gQFZm9HD/A7LhZ
	oj7ZQY1Ge0cjZi+AgC/BTzEHla3H1GQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iSH1Jcgu;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.158 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=yFjEAAyKDeOQyS3bPrj8pZqIjSep1B//f/g3aJaIqN8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797235155; v=1; x=1797839955;
 b=iSH1Jcgu5iMH+Bre09xhcrwk14Cwh791u9QsLz+bY7VZGxgjdgV9rmIUw6EptEwwbKZmjqgu
 yFc4G448Nz0Clvl4QZDc+9A5DBz4B6OUGB3yzBAAviFXSqPapmgIpM3xqwx5ZdKiFN+NOvi3xT/
 F5hpY8eQYr9P43anytWhRx0w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 149bd4f64ad9eb67;
	Mon, 14 Dec 2026 07:59:14 +0000
X-Mizu-Trace-ID: 149bd4f64ad9eb67
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Down <chris@chrisdown.name>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Steven Barrett <steven@liquorix.net>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH v2 2/2] mm: vmscan: honor the page budget in scan_folios()
Date: Mon, 14 Dec 2026 15:58:17 +0800
Message-ID: <c047b200200f7ace9cb14d7cd45d4ed5b684edc4.1797230276.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797230276.git.zhuhui@kylinos.cn>
References: <cover.1797230276.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9x4hwwj6xwdwxtntr6fyfxadgk74d5a6
X-Rspamd-Queue-Id: 6FF48140006
X-HE-Tag: 1797235156-763954
X-HE-Meta: U2FsdGVkX18WcyldGxiqweyTHrJQH+iO+qyAdW5+fDHWfGUe2OeWeK+JYQ6ZRrL/Q226w+AP8JeyAvRD1IVUtLM7zhf3cVOuYdqVjG/kRLTs6hDMtsi5a5/nY7SIxXEEGatZt0B1UtU+aOiTFSJFPQbj/Y9JV8eQsLTKUxVenRCH4wyrAPqy4WPA1t8C7APQQllJlPGLZ2YZxNBMVmv7Wj3Y4vnoJhI0+a4JpCp3uZ39IhCFQlwHIjPI8K9XqH13VXd3GXL0h9A3v1kFig9DvfWfVu3tQITbBPOvk6C/qZFr+LQtKzXaDa/xDFpGadMRMZBnKo+jpzLf4/DNgktu1UtdrjidQy5fF6u66wRUbqQC8AzwOXZ1cgPnWliG2GuB4pB/oqvFYF6KY0QzMvDrVJkx8MK1hngfYe4XXKDJK0xYGPJgvdbks1D5J4QHvNTZm0KqxeEzXP+ga0LHm0p7JcZADd9oYyqkL/eqWoRux5fo3jF8bt9FszzeDiSlW31uvqdVVoVfcpzW5KjW/0Uy1F/EaHE1uDG2XLQM4MZorKgS6nUptrlaP5bS2Dx+wMsf0xrr6GlSZUjMWcbQFAxbBvSPuVHTmEpRPUi0fkHPPpYK+gUUSn4JOWqB2XPndZCLszehkAWiV5X9m429hQ2GCsLdKRbGxtaMGAWT/HOfcWgBMqLDO3DO2fPaOdVkuz19Pbk4RIWZXYScoNhO+5vjdnZYIGz89afbj9UAM0v65XrcrBcEm0s9zCKwAdqqjW4QZb3EKxmOTMKtaHG++iDu00Z5UElrXDcsLdrKOHS7za28/VaOHEWV3+Jv9/kUaIceMxHhcby7HhJ7v0o/sP+KqTNfRImRxmXaWrgNCP5cbXV0Odaq3NuSoIwrVdu4Hqq6ipVf6/p5u+rL3lw1gs6s4Wu3trmtNVKIt5zu6r9iSKb2OgQBNaaA24Oockrl6BSF5L4qOt4k8Kt1wqBMgXO
 16rIFy/i
 vRPPws1T5lpTVxiAZ6URH0i7XTVCPPobE+LmTpWTdbab60bWEIvwNRBu5RH///0pWty1B+9SnI2M99A28yNlu3yxLP1wl5e0ylYktqDAiIwIEeTZKXuYTLaUqtjR1maNxzz+hnVRWL5stOdiBWbIcsksY3Zji27/h/URaLvnmV/C+HMS7gvCTEYPtHaD0Qw0PE4FL6SYbdL9Y2at5k9ljEpx0B/tcL07ItBEz1CNqkgiZaduahRLUxN1/XyBW0OZl2EqnnmL1YGET1IhLLy51OXHTZhos8l5BNK8PmRmW9y9ABspL0JTB3nE1cwgDvdd6fSK5u6qThXl9SalEwicXSf4mKoTZVlnnSEeHrMPaKtnL8avFm4T3V1/SwkP1uU+ljMwpGfNshGaY3G77C9zaqIRz8+bx4rDLmVhrJ7ac4kdxYZXt3xcNBYsHT0ggxjlr5D+N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

scan_folios() decrements remaining once per folio while isolated and
scanned count pages, so a batch can reclaim more pages than nr_to_scan
allows: with one page of budget left, isolating a 4-page folio still
reclaims all four, overshooting the debugfs lru_gen nr_to_reclaim limit.

Count remaining in pages, deducting it only for sorted and isolated
folios rather than for skipped ones.  Remove the "delta <= remaining"
guard so that folios larger than the remaining budget can still be
isolated instead of being permanently skipped.  Always return scanned
so that callers correctly detect forward progress even when
sort_folio() consumes the entire budget.

Fixes: af827e090489 ("mm: vmscan: apply proportional reclaim pressure for memcg when MGLRU is enabled")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/vmscan.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 11c430ccc428..3a7c0b7dabf1 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4858,7 +4858,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 	int scanned = 0;
 	int isolated = 0;
 	int skipped = 0;
-	unsigned long remaining = nr_to_scan;
+	long remaining = nr_to_scan;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
 	VM_WARN_ON_ONCE(nr_to_scan > MAX_LRU_BATCH);
@@ -4886,17 +4886,19 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 
 			scanned += delta;
 
-			if (sort_folio(lruvec, folio, sc, tier))
+			if (sort_folio(lruvec, folio, sc, tier)) {
 				sorted += delta;
-			else if (isolate_folio(lruvec, folio, sc)) {
+				remaining -= delta;
+			} else if (isolate_folio(lruvec, folio, sc)) {
 				list_add(&folio->lru, list);
 				isolated += delta;
+				remaining -= delta;
 			} else {
 				list_move(&folio->lru, &moved);
 				skipped_zone += delta;
 			}
 
-			if (!--remaining || max(isolated, skipped_zone) >= MIN_LRU_BATCH)
+			if (remaining <= 0 || max(isolated, skipped_zone) >= MIN_LRU_BATCH)
 				break;
 		}
 
@@ -4906,7 +4908,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 			skipped += skipped_zone;
 		}
 
-		if (!remaining || isolated >= MIN_LRU_BATCH)
+		if (remaining <= 0 || isolated >= MIN_LRU_BATCH)
 			break;
 	}
 
-- 
2.53.0


