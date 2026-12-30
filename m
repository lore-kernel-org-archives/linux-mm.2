Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F751606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CPLFs6lX
Received: by kanga.kvack.org (Postfix)
	id DE0746B05B3; Wed, 30 Dec 2026 03:54:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB8246B05B6; Wed, 30 Dec 2026 03:54:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCEC56B05B8; Wed, 30 Dec 2026 03:54:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A9BD76B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:54:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 20141C07B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:54:47 +0000 (UTC)
X-FDA: 85600039014.08.924B8BB
Received: from out-107.mta0.migadu.com (out-107.mta0.migadu.com [91.218.175.107])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1C8DD140008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:54:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CPLFs6lX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.107 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798620884;
	b=qVtD9NFYHmXBAKe3HePv/9DpvcYTz66+9VYwCYzskqGX16nUG4vKTI3B3xpuad1UgNqrWJ
	GC+iIM+tiEn8ifjcNrql83YBr1wDtonGdKbcO7s90hGUke3vz19WHrX+ANOeGwffZLyaKE
	+iS4TQA7EtO2LSPq8NrUACDk3R+Agvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798620884;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=qVV+LrDv27UhH6UpMeGb7r+wMkRvdatjajIfzLrZ8Ws=;
	b=JlLtGQlUCelIz2nTs7aAZBaCJVdJWqzG0gxNBRJkdsWMksbXQOH5nYHI1jJFAL/IyLUVxy
	L34JWMZJ+XWxIOyFpOF4FkFjlq62+ldRYUIjVcQ/3MrpwSFr9bWe49k4oJhlZDupRDWHkk
	IDsu0YNZtE27nvRhT0bEwUhX2EzwJE0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CPLFs6lX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.107 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=gtCFxgfnifzcbKjPU+gIJur2e5G4eTob/uA0rt59xig=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620881; v=1; x=1799225681;
 b=CPLFs6lXAW7YRgkbP9xgCjtHMsy6pUyA3CTi1qX2TQjiXs/gxsm1Ddwc0Jt3tvI3CVelRNiW
 xumOSQMUDynVRMJ8rn3GlanRixIfXYNnpZYtTH9Jy9+iyvsx7S6fwUqHRpEcphJIfhlDhwJ1JKB
 uPXd3UI4RPG+67hft3QBw2VI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6c97d5131a56cdc4;
	Wed, 30 Dec 2026 08:54:40 +0000
X-Mizu-Trace-ID: 6c97d5131a56cdc4
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: David Hildenbrand <david@kernel.org>,
	Xu Xin <xu.xin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Stefan Roesch <shr@devkernel.io>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH] mm/ksm: use u64 for CPU time accounting in scan_time_advisor()
Date: Wed, 30 Dec 2026 16:54:30 +0800
Message-ID: <20261230085430.101682-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6mig5kru4b75xk4o7xmzzryocc6i1wky
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1C8DD140008
X-Rspamd-Server: rspam07
X-HE-Tag: 1798620883-355333
X-HE-Meta: U2FsdGVkX1+eNRf49OUASY7i11RHggKfZIGipEJwh3c4FBTm7KvJkhbhFytpcHQUokiMij8jYPIOvkQUQNv0ybhQJN50NA9hNI5A/7l3dumRgDsMnSZJ8s3syAurEYYuSYaDsrydFhfDCctEhKqrGToIexDwzPoEq533B0pIi9C6WJdrlrixH5lSrCpuTmAZ3F4hv2ZswemnXfxmLgUg8bnY855PtbYseUA1nFzTPzc0U4vSLauQzy9Ie7O8bH9o0mInPD/egw5Fuw/TZWSBdxT5+wxB/ruxfQetxfFJxw1d/h2YM3l4yR8E0FniklPzNnFFTa6amljZqmskw4lmGIyUjdNp/q2TpIMn4ail4KMnTyZqBWV8IUZPEv3eDXGbE7ZOVnwvgHUsESTCH/nbHVC2N9C0JbznDoYYdmcZ/t0of//o0HSPb9WYUEpyz4m7FnWx+0AjDt2kTEvK/hm71cSUyY1qaAjRhhYVrMNLPRUfOMS+kCIn6v+lXBIYpQDEEtcNEtJYT5COgslSI2o1dFTg/j8pO7ZzqcfnzhAO/y6YRu1aWczeGsgAS/ddabSWVYto6ZIXQpuZtA3opWnTiudpyWFbyE+Ao9ZhS5BufXl3JVemdEEDOeBwrS5EgBEzq9ASVAsxcyeUU3O+Emyk/tPIZa0YLNxB055jPJUqRctzgPjkpyUSKF5ar33miQLeD7MFbvahJoipKdivia7pRx2v4gwTcAvitj43lro8zLyygrizcAjUvokeqwgezcmm4Tze3EghCq2SVlx0zs6qI+xtQBl5uCs8mak4nISKZbUjAdFE/u5hG+RAWQJpWon1TxXS7pUMUsxu3wbOaGDF82JR7pPtwx/vU92uPSpHd0VT2oSVVhMIWfmEieoUFE5Q4Al/kC6BILRqVvv0nwAmLpt5lbNiFaWh4WvBNQSjQT4L9IUDFfG5KKgSmU2MZGXV8Xy0doIodqazYsrpqxS
 +YOgAu9G
 htSBy1k775L14bA1K69FcjJ6ATxTcargciVYDBEdt2z0Zslhn9TKbz4tiaxnTJMTAZ8VsFoHIw/DQ6SpxJqlYTaYApprNpdAKLOzYOdJ0WvVa2LEbGTHuTnJ7xjRzmtzlVuPl4HJTAdnv4lPR6EgzhOyfklVcQw9PNM4dEipz+r/J8GOJGRpvt3BJEg6dnkv/14SCCzFkewJLglJ8eNbr3U+JOqtlZ0CDLXN7ecrtZIDqrEUKNT9woBR7EizcXF7hrAZae7FsYoUu9ANfUsaYQib4st0rqKM8g+9yR5DiTzkkZ10tWzwl1PuI4iE8VPVP3QXx2vjmC6SwJTV5mjG0UALqnt+yihvQr4KsT9ofuKqZI35fuZfxX5a6Iyo/V+1lokPDF5R4hdDVrJ8caqqpGV0mhRE4iYW1pwNz+2xiYOUfrJE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

task_sched_runtime() returns u64 and advisor_ctx.cpu_time is stored as
u64, but the cpu_time, cpu_time_diff and cpu_time_diff_ms locals are
unsigned long. On 32-bit platforms this truncates the runtime to 32
bits, so it wraps every ~4.3s of accumulated ksmd CPU. The diff is
usually correct (both ends are consistently truncated), but it corrupts
whenever a wrap boundary falls inside a scan cycle: cpu_time_diff
balloons, collapsing per_page_cost to 1 and ksm_thread_pages_to_scan to
KSM_ADVISOR_MIN_CPU (10).

Worst case, on a 32-bit system with the scan-time advisor enabled, the
scan rate intermittently collapses to its minimum each time accumulated
ksmd CPU crosses a ~4.3s boundary, starving KSM deduplication (higher
resident memory) for that cycle and oscillating for several cycles
before recovering.

Declare these locals as u64 to match. On 64-bit platforms, where
unsigned long and u64 are the same width, this is a no-op: the .text
disassembly is byte-for-byte identical before and after the change.

Fixes: 4e5fa4f5eff66 ("mm/ksm: add ksm advisor")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/ksm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 9e2950b835b9a..ee87b61aa3c45 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -412,9 +412,9 @@ static unsigned long ewma(unsigned long prev, unsigned long curr)
 static void scan_time_advisor(void)
 {
 	unsigned int cpu_percent;
-	unsigned long cpu_time;
-	unsigned long cpu_time_diff;
-	unsigned long cpu_time_diff_ms;
+	u64 cpu_time;
+	u64 cpu_time_diff;
+	u64 cpu_time_diff_ms;
 	unsigned long pages;
 	unsigned long per_page_cost;
 	unsigned long factor;
-- 
2.53.0


