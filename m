Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8191B606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tWKbKwEN;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W3QTpc5A
Received: by kanga.kvack.org (Postfix)
	id 4F3376B05C4; Fri,  4 Dec 2026 01:37:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42F8F6B05C7; Fri,  4 Dec 2026 01:37:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 20B426B05C5; Fri,  4 Dec 2026 01:37:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DC4206B05C4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:37:09 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6402D14026B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:09 +0000 (UTC)
X-FDA: 85505343378.15.3A2D5B4
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9C8D840010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:06 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=tWKbKwEN;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=W3QTpc5A;
	spf=pass (imf07.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.46 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366227;
	b=y6m0pjlWTvXCvz1C1Zva5sLacVd6lieSxZH0SehJIw/MDoIVkFvCsfy//tQQynbXeP5qsD
	Jx2tWvSGdHi2vIXYihIuAXRPLkXHFh1TNvvRzAHbrgwUpF/7aVZQN/Y1kihXNGUH+/jVDI
	1heI7UVl51symBkbkgPuZm0i8Ogy5hA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IF0cHlYEmTDVVwCBy+toLRUaMtF4Ad6uZj5Ug1+LDQI=;
	b=3cvHlEZu2jN2r6OrfpPflSasqlOtIRNKiXtn291kt/IOPuZfWFGBZcd1PXfwlsdU3qMa17
	h76AjP3DhG1T7sn3fFaRgLuka/282aAJWZuWumW0lt0gP2islmEd771zRmVLD6HTjbGZDi
	4fWToQ6qSJOYUAPb8GNTtxuhgW//RMc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=tWKbKwEN;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=W3QTpc5A;
	spf=pass (imf07.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.46 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366221;
	bh=eCZAFsiP+ZIJdPECuzcTIkRRe3qvM6icz3Roi2qRZ8Y=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tWKbKwENluNyJ4HQpt+NwJFi2FY/pyA3uqtW4ot6sqtZaUsXggLhcGg+vydoo6Dv5
	 R4hxUXqf6FZUyFEKjqJ6483JoaoNYT5Dei0Ef+m8cBGL/PlkTaut9tbgxRMMu8l1mG
	 NPg/LTJz+WFCnbexn4qnJYE7Axbq07DQRV6iWUTnbLz+S6AMyVjs0jHqnGUc3r9cXA
	 OGAO5Pn1iu2YVTn4OtakAVrQSCPR+qOgqy/WTJnHWkupLjz+IT2S8F1KZqrVXicj90
	 SAb3lh07VakIQvtqMxPJYSpgD0ckYQcauIg0KgKO6aEF58BHWpBH1U1GKIvQGgV+hy
	 ++M5uBv2jEsZw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id JJNOMiuqRcKdLaUscPFDOA
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 06:37:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366221; bh=eCZAFsiP+ZIJdPECuzcTIkRRe3qvM6icz3Roi2qRZ8Y=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=W3QTpc5AU+vYxhrEeqksxrx7PMpA8KKi1C4SikG0KhW9MIUazXbe5wjl+RDoVM8SK
	 w33++zNIIaDZdDLkToATsohywAK3bb7B/5qf3z7Xvhn4/GzcCW6zNn7kOknbZ3v7w1
	 QI4fEtf7XF0bEsdAbIn8Ue7jsiLxNcqfp95mtZMLEli22U8z+n2stTGn2oIhyU75kM
	 nRZ0JMmRPdr/Lny1yryay1fjg8L7WUditX4/VBaq2YHiXaEwwlBhuW7C3I46O3N9Bx
	 p3AWYtdgbrqrYVwmkdVwz57rQogTFPRMGI9fSNgy4/XduETWOqxtXcSLkgp8xeUIto
	 QVBkrKGHM7D2g==
X-Session-ID: c7zCryZGSRClVqGIfDKS4g
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZbqKqMlFqJZ+HmmKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id c7zCryZGSRClVqGIfDKS4g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:37:00 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 2/4] mm/damon/paddr: prevent address wrap in LRU action walks
Date: Fri,  4 Dec 2026 15:36:57 +0900
Message-ID: <179636379461.1106205.8322493339496450177@skku.edu>
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: <179636379461.1106205.17118044826561378975@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9C8D840010
X-Rspam-User:
X-Stat-Signature: 6kcnjn4e87jzh8cz5wap6zpto3ns165g
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796366226-125772
X-HE-Meta: U2FsdGVkX19LLI0EHRaDsXfYCqa57NG89KBLbWOHzVJBlAuMQ27UgXhcYD1tKU72BbyzHEuWPchTKfR3AR/1j8cIMnsWyt9WdPJSUBVIdazsnhcu6VXv5lNIfmMPfyeIO/BfyDgJEXaPCVbADIUnKOTaL3AX8OIZJZYjmwYJUjJcDteGxo8igG3ukaPbj7KF4tgIGVWGYyUk2aYS8tw0zfPTz8aJDk7h1RZLLDQlx0kVtpOXtDWj2qUwKcpigyd2gdu3M0tpzDRWZVFPPl41BrTh7Bg8Z1YZK4l4I6nzkPSJvn9t1NG9Shd2Fsqd9jbHGwR0X2UJUgGmAvKgD44S46b0uP5WYP/2IKPNqOhuxL334RG2CTngLYsDrVoJEymqW5DVe8152iQ9uRWXB6xY7Kyz9jWyIFXX78bZgLWx07Gjupiw2lrjPImGw2xZfDa6oGU9UBWjbaroDfhQTFoG7vhjCXWIbk5Ljgr+HLBQAnMXSLt6f5AaQrCQR95mNvzfqXSNFGttCJwQE4cHdvmgJKE5txy5kScQhC87q1uuVCYWNsB7Juss4vY+wK+Lwi7DGBddPkJ7pOJRcBWmms/Ts6G7i63WSLPlk2Nzo1pnEGbkveKeMvURCfMaVZdS4SF4voizMbKhmCXzknM9kJlU1zzvHXHKpJAti/HUFRie8SxABF8MMASrXqdGGzbZIFiKqEHz14xjsq6R25m9ivCteQFKDZVi6/dSQ/FHxAfGWkBIfu8y7zK02rERkJ19D0DRps+qcRY1glyLhJXrFp5FN1zXb5PTFuL01SyK0aA9RgKEjiDtYcbLqXT8jKhp6ltL17IyFyzKnrLAdUlUIMyUvvf1ZrJdYgkHjpxI7j2qNJ9QKTdcsj+S6d78acsxERW3KTgbh22PTnpBlxXQZxPyhqSYgJGxQbhihC9qdzcQB/2hUm2AjAIPK4F1ccCXbIey8mhzep4UjoHYeGNG6Ji
 uGi2d9bz
 gmCwOFxVAiggoJ1TcN9wzMI8tzrXsDOhMfiM9xbjkaQxxS4bL+it056pKngHYUsHSuXClNp8w7v0xVdZu1MPkTnC2u+Ip4X8l9f79WfLsEnmc+0vva1wuLpUrP4uIYzshJJSF9BkKYRS8Hb8UGiSNLpaDUxkL3xTPkGdkwa+z8xJrTnSGNS5jFRj2iaHkKLyWIbuzWumuG6g2JnpxC4xS9+2Nf/CalQ3JBADFG64eRhQyJhT9jJGefxNQ/ihJcvc3ivdeVGnO0ahs+M7Eih3/hy+0Ewf3ORCyHCHpwVV3pVB5nhzQUZr2KreCWRW9B5MeJaY8GbLOeM43F/rm3AjQjBc0WyVJFtBflUzgTFQ7u3Tg0w8xPyVXcV+YBDiM+EVh7ht7eYFygzb8PqeBmbCddpevrZGW4GUPPcWQXs75PKxUV5/eOwjd7RcDy8LOe83I2BezQZSZrCACqRLrz6tVvJrRxj5WgagMwqBwKjwlvomw1Vrx/XC2uFC9JnhCq0ZFgsld2VSst0hLcHY25KSfBg/sTnGnXKTn3UZAzyvQiLT73z24+O7Qhng+Hd5+S+9nVm3T5Mmj0LEwg7sO3I23GbLG1tkrBXBQdNezp9BOeUZVEGpDx5AhBhqNJC8UzAv1Oan8X1DNZ05OaXHmshuMKXmGeUI06vK7u8nJXspx7bvlQoK2wM5FoO8Stg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_pa_de_activate() advances its cursor by PAGE_SIZE or the current
folio size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the LRU action walk almost
the entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: 51a1ebd3a295 ("mm/damon/paddr: support addr_unit for DAMOS_LRU_[DE]PRIO")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index a0a310e7bd80..ad6a6651ee77 100644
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
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+		end = damon_pa_phys_addr(r->ar.end, addr_unit);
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


