Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B7C6606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xpSWPlOX
Received: by kanga.kvack.org (Postfix)
	id F1B456B05B4; Tue, 15 Dec 2026 05:30:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF8E86B05B5; Tue, 15 Dec 2026 05:30:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE2D56B05B6; Tue, 15 Dec 2026 05:30:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BB6186B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:30:20 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 48CD8160DED
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:20 +0000 (UTC)
X-FDA: 85545847800.15.729819B
Received: from mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5C3E3140005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:18 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xpSWPlOX;
	spf=pass (imf09.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.199 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797330618;
	b=oqh7fJt0LbS7BPlnHD84aTaybkqViVctgJK9CmF5er3ppvBN/9RHASw3l2zD+lyloMI4Bq
	K8C0S1/HIYLrpewomePF49N3hSqdmwLJ/zi8Ak88tDrDyjbUe/mh/9BHEZWPrC6OsZ0/FS
	oYb1IxooE6xkdGirIqlX5cV1UJdvLRM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797330618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DvxXicWY4mc214Pel2Jcxfw0I4GtYzQtjZ/PtxPMZ+I=;
	b=TMZT0o+/2jX1tHchAVryyBEJXpiK025CyTJFPtld559j94ZARDLperBguwdqOt5m80jVnj
	xGZ+kf0FCKimv7xn8xE1ZHTuiY1SMFXvd92MxU6d+N8rrcBjv/glIIgxI+drrf9z771ZcZ
	kszR8ncD7Berl1o34tGKdw1CYbvqYLY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xpSWPlOX;
	spf=pass (imf09.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.199 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=n0N7MzcTg8jXpAAjAs/aYxEha06gEkd2nfQ/d31+Lhc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330617; v=1; x=1797935417;
 b=xpSWPlOXMIzIb7BNhFOF+gQn+kyq0gNAgRVD5xiPY3mXPU3MRp7s5fSSrKqW6dGxzZOkKCIL
 0nfx/27W9KOPZs33VejU9obZbgrzHDdbPJ3IuCnyV2MhZwoJdX3W4H6REXpru4+VjeRtEVcJ8SX
 RifzRWmkMXvHPjLp01dfvUfk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9a06048a83678b38;
	Tue, 15 Dec 2026 10:30:13 +0000
X-Mizu-Trace-ID: 9a06048a83678b38
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: ziy@nvidia.com,
	david@kernel.org
Cc: hughd@google.com,
	kas@kernel.org,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	oleg@redhat.com,
	songliubraving@fb.com,
	hannes@cmpxchg.org
Subject: [RFC PATCH 1/2] mm/khugepaged: fix loss of mlock in collapse_file()
Date: Tue, 15 Dec 2026 18:29:54 +0800
Message-ID: <20261215102955.60951-2-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261215102955.60951-1-lance.yang@linux.dev>
References: <20261215102955.60951-1-lance.yang@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5C3E3140005
X-Rspam-User:
X-Stat-Signature: 5cfqd9zgtnkbdxf7mstcnkfc7unq6ina
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797330618-499916
X-HE-Meta: U2FsdGVkX1+Hd/qJfxJR5yRPlD0tGM5bjeslJ25FO38gwYJa36DXFJtdy/lqicUOYK5eyUxXf8u2zqXdGbYPWy0o7N3lTYcgKzTXHhvcOIqRmvPX3hovaLpe2xhuJtZ2iPu5ATEX01Fw0nZJw9eT8rL4hzhGkUZeF5lHnrNkEyUJwfNSa/JIi92dqf2hWLa/9SlhfI8GH71wAl1PYUAPMEPE7IkkANr2U261SJEaS2Tb6Z0Xtm7dAGIjWhexp/2Yi6D+0p6Ehhe/3CCMbvKz9F4LFFEEZi0qmZ3jlLZNuOmxsy+Wl94PfskwkFOqLi9npi1ZZssMZm6JWKK3Q1Xx4JlcMpbYIFMZCN5EjUj7uy4qkG5H7U6bBCC/HBzRSI9O/O2o+rQZlrrOH2OffoSyt5715J0eek19cnZ/RAvjUCWPXru4gx4fSAKfn72rDI1Y3/ZmLzopfMpi7Sp8lGDIwb3fTdzAPe2OV5pVtC8UHLsydVM82nLHZxE8MGlguhm1etsNqdlmrNRZiI+MiUPOE8aE6vHcQvSoWyd9TSPjGtvPiAXPa+ZRSO+WuYtRCngeo28kjmZL8+NTh/rF3+e1H4MP6MApEjLsoZIPvudMANwyVuUcNc8CY9TsX8jU3+0bd5Bk2oXnLG2kvXU2X6arRN0s/oF2yhs8mx+bIzBjVY5nzEpKgZYtjBaNDVvk7ZCkB8CeXYUueJpuYgMO3XFCg9RGJ8zdcA23yt1zhaIrVZ+GfuGZ0CqEVOs9Hg3sH/GG8Y4X3Kbol0wcZVjjs59w5tZ4iv3q8iXck3VbD8q6oWRa/u8ZyOQYN/WHvCiSIEf1/gKnfRwbxJZCIIb1z52EAUv6Gyrr6br6YD99sWoOWgD3dNeUOrBuBKvIl4UjP8nX9wT30+wgx3EYGCta6U5QcqYN5aeAbo8S8hfw9oqwm+ZqPtCs6TfNe0WVQ0Hj20TfN//oVuDsoytbJXujl/H
 x3cXER5j
 LPrl3iYCD9CajNz3OSsA1e1tspGlolEdcd+63i7Ebi/EOZToNa8q/zC436vV5DpXhcgZcMphNd3VIpaCynz2tOeZM87aOzN0nPJ1zVlSae/yreg/jJW9Aq/zGxajE6KA89fAEvSgyL8uxa5YvI7fM3D9BlwJJWIB1jSIEYXA9M/1S5ejTbb3L/tldMpLDJqFhtqa1j6OspNF2JvyzNrbFuOzIM2Rl1ZBLiX5qo97TIysilK1UjNbQJIoOkBrNd0Vi3OeihEccQGGFpwb/cDHvGN43vQlnn3fheosf4Z5Gf54S8JBHdDeZfMzy1cnHdC+UcMbgJr0HNexnNbWX8g2QHUstCGAMS0vpttTS+M/yFu7p+pEEQ8AQ8Lcck8kfuwVxggy5PElhvABSHefGzbBwxuNMrg1zJRTQ+f+vXkpn7VZQVhhBjE2oJvv33ozBHgHbt9Lbp8lU0FhaaP1PEOLAHiDZ7FcLn0/W5klsF58nTrRDexQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

collapse_file() unmaps source folios with TTU_IGNORE_MLOCK, so it also
unmaps PTEs in mlocked VMAs.

khugepaged does not install a PMD afterwards, and MADV_COLLAPSE only
installs a PMD in the caller's VMA, leaving other processes' mlocked VMAs
unmapped. The collapsed folio is then no longer mlocked, and memory reclaim
can evict or swap it out before those VMAs fault it back in.

Let's drop TTU_IGNORE_MLOCK so try_to_unmap() skips VMAs with
VMA_LOCKED_MASK set. Those remaining PTE mappings keep the source folio's
refcount elevated, so the existing folio_ref_count() check aborts the
collapse with SCAN_PAGE_COUNT and rolls back.

Fixes: f3f0e1d2150b ("khugepaged: add support of collapse for tmpfs/shmem pages")
Signed-off-by: Lance Yang <lance.yang@linux.dev>
---
 mm/khugepaged.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 9826d5c8de84..278ae2ce2b5a 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2420,8 +2420,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 		}
 
 		if (folio_mapped(folio))
-			try_to_unmap(folio,
-					TTU_IGNORE_MLOCK | TTU_BATCH_FLUSH);
+			try_to_unmap(folio, TTU_BATCH_FLUSH);
 
 		xas_lock_irq(&xas);
 
-- 
2.49.0


