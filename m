Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F453606A6A9
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNBkoBLu
Received: by kanga.kvack.org (Postfix)
	id 63B896B05D3; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 611DE6B05D5; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54EA16B05D6; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2CDAB6B05D3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BAF9F1A062D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:06 +0000 (UTC)
X-FDA: 85517524932.13.79E9417
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 172861A001D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CNBkoBLu;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656265;
	b=UhttM8mrfQg+xBhBbyU6ogWkoSj2ufII+ApQwioNoOHzbJGFGVJxeyJrKKU3I/zZCSDpTX
	lydCni4eJ2bhO1mJRTm1lRxTpCXzoxT5mI3DEGDYwgAOZeSxB0XolLC5NLWOxFqb7Ta5qL
	YUw28sOno6cImJqOqzFgk4mrsaVetj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kdjf3Trgi2qW4PBWS6N4ZV/mrfeWOHtybIiDuN7YzqQ=;
	b=4zmff6xp9q9Rj3TK+F+oIPLwRLSNo/XCy9FF3n36iChY6nsAYZKiDmYbV2ClZae9X57WQg
	u2A8bB2ejS5CW43nzFoLWbypb5w4h3PNqQ+pO7pWpGgD/FrOeDKfkpzFzc93900bQiUMsq
	NssQjRJ04R+BqEKpRz4LvByKnlr+5aM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CNBkoBLu;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4670262271;
	Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69741F00A15;
	Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656264;
	bh=kdjf3Trgi2qW4PBWS6N4ZV/mrfeWOHtybIiDuN7YzqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNBkoBLuOJfFUvl49K+OBx+oagPw80iXiIP5VcQijkFNPL/G6uo3WjY95W0ooEj+M
	 ykni6ZLKkxYpGiNGdh0+4XZKzo8yMyu3WhcTO5YmSjaXsCAj+dCOY5MrGN8P0l52KJ
	 wrVzO5smSVysJ2s6i/fAVNQ8Yorx1SUhYsqEMZKUhxu5v2Ch1Iq/m13EgUfaFhEYZG
	 61OH4YYNncRfyoakZNxKpC4hawXq0Sp4tWuoUgLeg40kAq3HJBbC32C2XMqiX39xbY
	 OAxgqZKFWWFvzmMnA8Zh4Fa9LZeRvWDjWemxsDZD0jl2wo0L8I8YBxjLwJJTarj8H7
	 l8IsCr1x9VGKA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Aveline Noir <jm5905938@gmail.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/4] mm/damon/paddr: prevent address wrap in LRU action walks
Date: Mon,  7 Dec 2026 07:10:46 -0800
Message-ID: <20261207151050.88453-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207151050.88453-1-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: y9ae99zekxebrs9psn8bg343hgk7tak8
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 172861A001D
X-Rspamd-Server: rspam01
X-HE-Tag: 1796656264-78718
X-HE-Meta: U2FsdGVkX19S05TBmomUA/VIwf9eqWrpf93fLVEw8LLLdO7RlfCgUEEjO0HYCay1gU6DTLrj/QxAkS8VSWQIjkZvkbJ6vK5SZelhypqXrF0+4eyR9umTUHJxceS02/Dg3xgGupwP/55+TN3G72Kpcq5joTNjBGY5TpyR8yupW4hGNThwKCs2dX3lNxbvO33pXMNNN4XbESWf6Ze5UolI78wIS0KFtUZLkfIdznOJiY13KsOcxBJW704Hv92U4Bo2r56BiUAjyMAUMRYsPWW406a5WYk112XpYxzlkizDlTXeTwu3cKHLTuBv6Iwex3TTroVtt9TjlSW4ta73SvSsv7/ZU/CMNbc/k+7EsojBLH/jHG1EnxNUD/I46mgwH9vt/zXGJLxNpAhBaULkBpaeoREyG3UEE7L66xlEXSYPPv2Y6WE4jgwfs3+WOn9+Y/fYVM8d3Mz0rm7mnN27FyV36AW+K7252zT2000BRsP6pm75/NzCaHmg1Hu+p7gc9mMAtDa0SmljXfCqjpVviXEmaNpDNjgTYquNWjJbKw9ZbRTpwSk/SvaYD5odjC8kaklrIV/lou8QLNXLSo3ZJO8vXG2CUiQM0fzCXM/JVpLUuuBqoQl1JIZ/nl/azL1nMGj6AoUyq6U9TrWdjIHtcZ2e9+oeYdwNQH9VKQaydXoiJTMhr/CdLnwJwbT69qv3GhvnpA6DkKHmk/1PGF8VujyYBA5UgVY6H8s9eXybQz4dNUK3O1Wg3p6BYuxW+j974A755JxtrDsHEX9Im2+z/IPZE3Qq2uQAjC/Z9hxmfaaW2kp/0es9ESVPWJ8wa9mml59cBkl60CRL+rl8RQ3rrpxdfyWjip/fmZEoNPBIqallzIJ0LoUnAQh+suZf6OAu+hqM67S3QAyCKA810Sgk5pIZDUDWeHy7H+vp0xpLg8rzTAPoIrQ4zwRogUXcPc6d6VKs/MpBLpRQvnIzATvZs0k
 EYh66xmT
 JE81pwmNIOzKYBMgasA/r0j9VYvLAejFIwUlMXJLj3b0PNPw3PJxn/NbA7zWMqcE9s9cGTuR7yjP/4x+2UjW68ZhJX1hlFE4hcb4qlmjgmh52GGSdsLMfScF8YTsQNLWFS+9dcyHwYrMVOvHpV90dZhQ2FGh5iTasM4BFrn53CKO6kBKf/ACTWuwsvcaTMdrbWGALLZVS0uCjP9w9iaKG/GjQEpWJjtIHK0tQFaUb4QSz8C/e1VvR5l3rGSkanordrBiTHdDgnhd18Oo+primKR3BvEsSOUC+Y0I/z/ltdPxJYXatHhWOWbKLny5aGdUuxhZ9oSF/qssAd1ph1zI5LdiuVBuG5NMGT+0F7kVbrxjMZYO9lmBOhU3F/e9a2TIVRAyXo9wOiKhVtuLJ4Otshx+YJbQHj+arH/obu00PUl4BXyLJHHlnoVss6OBQpmasW6dfyfuUgkHnBjBJPX8tWhoOPWXJ6NV5BnCOX5iSxW96mLZIyh7K0l9gPg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kyuwon Cho <kyuwon.cho@skku.edu>

damon_pa_de_activate() advances its cursor by PAGE_SIZE or the current
folio size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can activate or deactivate unexpectedly many folios
and consume system resources.  Users cannot stop it because the busy
kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 8cdcc532268d ("mm/damon/schemes: add 'LRU_PRIO' DAMOS action")
Cc: stable@vger.kernel.org
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index ecf065dfddb9..026dda569dcf 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -309,14 +309,17 @@ static inline unsigned long damon_pa_de_activate(
 		struct damos *s, bool activate,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied = 0;
+	phys_addr_t addr, end, applied = 0;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -331,7 +334,9 @@ static inline unsigned long damon_pa_de_activate(
 			folio_deactivate(folio);
 		applied += folio_nr_pages(folio);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.47.3

