Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AA8E606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SDKdjnIj;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=QlizgycZ
Received: by kanga.kvack.org (Postfix)
	id 246746B05B2; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FA096B05B4; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BF576B05B3; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E1F476B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:52:14 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6DA7DA06E5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:14 +0000 (UTC)
X-FDA: 85508254188.06.2DB72FD
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	by imf02.hostedemail.com (Postfix) with ESMTP id 489D48000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:10 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=SDKdjnIj;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=QlizgycZ;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf02.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.21 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796435532;
	b=8lX1Z394vJtpwEJ/rm8iT9TRAQISb9ncDhS8qZBfvSOWbACWoqzOLBPL2SdyBRsISUaOzL
	OoDOi9Lz3JyFAWn3HzxGTg5SoF5ylQL9PzXA1W9d03gdV6bopvqMLJP1ynFgVTnc26d1t1
	tarbhJ/ahANJTcZNzpgdAgTRwP32QqE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796435532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C7lEixnazriH8mU4s/4bQagJnfTGihmHoXhvNJJyOio=;
	b=mBsGsL5dqn/V5IuCRzJbY9ReWfGhAfW1tkT9urCrjjG74mxaKiDNTYIwMcquQCMgdzxinX
	nVC8INgWfLCi1C42d9O9KafOb/JFQ8P0pZCalrg70XxOKLJkv4+iPo+MCC2eI3UtsxXb4T
	y3++KUqc+mBP4sBJC7ox7plsoRAPisA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=SDKdjnIj;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=QlizgycZ;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf02.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.21 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435526;
	bh=N6p//4tJbsayUcWf4A8UDQCA8h04UOPAW2GfvsgsCqQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=SDKdjnIjjtE2r0jbrGlDVpqXzlRcKj2AqNc2jS1NTlNgSPirw5pdQpIgpBXe/leA0
	 ujIe0rHYSJTBbvaUZk5bg+HsViaIwKx2ZiJrY6bFJBP6nXWlpqf2DwweUE75EUXa83
	 /zO7lPO7HEgwN2vUpqWGEdhCGMWA1uO6VDxocYJH4RtViKVNv3CJ/D0CdgyfDLrHF1
	 Pov4u89WP1ktBLmVxIQds+68z9yr2V8uRT8ks9bOUcjCmra2raWNDph8mFodIHhJkP
	 XYC2R5CwFTzoYlVSQYvvHhCer7xpzvg0ZJw+WHJH2KSRqf6PCrKYHt1W3m8W5yzsU7
	 UJw9l7eKz2Rwg==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id 5qOv-s43Quqr2XbQbgRlQA
  for <linux-mm@kvack.org>;
  Sat, 05 Dec 2026 01:52:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435526; bh=N6p//4tJbsayUcWf4A8UDQCA8h04UOPAW2GfvsgsCqQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=QlizgycZ7w/yIw8THMvNFByYIMHu8hp/XiIEPUA0y22EodsKZNguowGLQqDQE9I6N
	 8Qd6fkdGbzntF1aLTSDshPb+WajwRJFLEbg/URHlnZK4ut0WwfmKr8i0EMe0O0ojq5
	 8QpiUkFtHJDLBK6/q6qJxQAA346ao7Ld3FJ0O4odKgipE9RlK1yaK7zK4UoSmKlzVb
	 4s1W5afAYZg8EaTjHdeu/tkIBNr0mm5XkQ8+4YWVZUJHgzxbzzQFenNoEjXWy3Nbr1
	 LvCdQAUDw8uhX9DM3AJv/+hF3MduxOxzfwxPq/LkSrI51V0KYfleUInOfkGu0JZSA0
	 qvHXHqJcwI/zQ==
X-Session-ID: AeLbBq8OQi+UqbtF-ZN6SQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swYmFAMlFqJZ+Hm9Kouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id AeLbBq8OQi+UqbtF-ZN6SQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:05 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 2/4] mm/damon/paddr: prevent address wrap in LRU action walks
Date: Sat,  5 Dec 2026 10:52:02 +0900
Message-ID: <e5dc269f05dd1190d519ce7045963dae83438b03.1796405525.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: <cover.1796405525.git.kyuwon.cho@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1hyo63c6om48awx7smaisei3pjtrb9bd
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 489D48000C
X-HE-Tag: 1796435530-487872
X-HE-Meta: U2FsdGVkX18W37P2Bg1bHdat9e30007PxgMFdVp/jFC6vTUIHk5gSBGoUs5FBhHPJYk3NzEa50LDu/4ObU9gM/Et2+OpPF1m0fOWNrbbNR0RvZujqbC2cBo/LoGc/yru/uirqN3su3ay5QC9eijMu1ZDWICBHPxT2z9wrJ6YGgAFUIMpt6kO/MKm25vjyRlGAK5nc4a5FsJR4eW/+etVOdQgXRjb5nAFTwP21ZF1GWcBNzA0MP55KKgaUEBf9v6GO+0NDxBUFHxxMncgxvhXTd+hJ6Klx2OUfVDlZZOzj6XrWCD7pryc3g6AnLki9odvu/7VrSnUSRfLeWeAGqhqhWeDTFF9UAjX2YTe/70xT3aE17najEhjE2PETF3ruFh7rITdYWWQ6VsYUH5zCo4gpYJ3XaAeUd8A2lZ4ll2yiSPHPUpjNByjL+aSoglLaFv1gyukaa103ghnTYUuuhI+lz7HqNQElKiAmF37DupeDFP8Bmef5qmBZekniE/c1LnWqmkExuOZyRYUb7ZUaqp3CI+EwXZC7+xtTcmgoo4jlDdhkWPHhcYnL17XzwtBVSSbMMQhHmULOQmo1c3ca4NxccTnB+Q8NblfV2IYgjtaj761qdkCxGIh3xnSygzf5l1u1/OsEDw+Zo67NGk1iQGtKnz7FQT7VVYdxqhw1hsI4BwuxSq2Drd+z0QZnzdGYgIpavTJTxJqZ250ALn8NIh8j53n1KJc/TudiOzWokmAIEJX5sypiWtQbsinP2UO0DuU81UX5biAPqdqpnJVGMVDRCoT4Ut+jbOQYV7gj3CJ4MI0t4Az9zCvTIXv8tIaHdpWJH9mCluuzWhVAyze7EgkEe+6GYkhUNxcTb4uUsraznk7GQ8qK3VMCnf04iacwBL+o2u2CrYNtU/qiz63VRnR4+qlQT50QA3MugOzmHQMF4VPLLxzpsoay9ffx3yTzogsHL7rZu6x2YcCtDSbH7W
 RRcsrUYi
 hzZVqTbSaB4erFge3dsz/NOQPbqYnp3+tDztlk5LzYvLIWB0WW6DiNlRf/XJlX10nGM0FW9nAiNWbxh5WQkxRf6ubQ9+DdpWkAIcPfmUOkltNqD+zOxB7osnM1Ex7MKGJMxcno+bcsbldNIWQLEi1TvmMxgl6pVGSVhlEFWLMCuhP2h3Doxsjxa7zzk/U6CfO7LupgzqL5eIPxeBZZvjHNqfh5TDdDOhKBRmQHVGNUFY8CExEEbBGM/wUR8YH7/V19/FKEEBbK0Srm2SZzXIJI9BbUyljl28pTmawcEJwUIiELF+7Df8WWTIsR2ftCQqaGgvi/u29Wtmo2NR9Jn62MwV9gJjhk9hynzNja2iak/YZzEc2Gwp9cWJhZnkfnaohJW4d7kPbR2tMNhuyrAm+LRGxy6VqktMbnggrpazGAKvSLBIx4TN3l/B00qj5Gtzjc/BqLBcJuEIHzWyGLjSj/lPvpUBKkOaEchUqHY/46q/u7iAQ2jKn2FHmVEi8XYyOslS9K6Ip4N1nL2eepFgVuFVeZsbvYWVy09mPAaNXmOY7vRWAZEhqqU9B4kqEPZWARNkMMoPmiCCLZboXsfESG/te0+MF7spbZtpc/vpW8uH7TLaOOEczr07Orcb71XLqID9OaYi/QcTU8yQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index dc7618faec43..a90ac8ad9043 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -385,14 +385,17 @@ static inline unsigned long damon_pa_de_activate(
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
 
@@ -407,7 +410,9 @@ static inline unsigned long damon_pa_de_activate(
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
2.43.0


