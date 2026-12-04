Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB08A606A337
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dzHDxrwo;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=pwAtRgfC
Received: by kanga.kvack.org (Postfix)
	id 95F9F6B05C6; Fri,  4 Dec 2026 01:37:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E9A26B05C7; Fri,  4 Dec 2026 01:37:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B2576B05C8; Fri,  4 Dec 2026 01:37:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 59E626B05C6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:37:11 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E54EE8011A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:10 +0000 (UTC)
X-FDA: 85505343420.30.6491F30
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	by imf22.hostedemail.com (Postfix) with ESMTP id CDD3AC0007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:07 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=dzHDxrwo;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=pwAtRgfC;
	spf=pass (imf22.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.39 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366228;
	b=c/jlrToIjbsGiiAKYPuzlEp0Yjj8R4L/+jTiZkOuK4p+5lq8zjOszVQlIJ20aAlWHx1PkA
	sEyiNjCKA9P8wpEy45MrbONUTtS+HLu3ycX2HiBvJZfIqdmLvgzzke+MAJBaUCeQe44rvL
	1Tvne9JWdhyjvAdpLqfKqGz+kN/y/9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366228;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4AxOzfL0mbcBG8wvLAuyah5PVJouqvvLyJIV4jeFqaM=;
	b=ccqfdGTi6/Re25MDPNwtlklEt0SjbVS6kOYijE+r/SojjC/+s9+5XGYyl6PXhpHfgQ80Qq
	IIl0Bup2NN1sDRj+vOP1wqayqaMp9T9TPXZuH6M66ML4a/2FGbEsQQi/OggXxOarvSdYFj
	33BRCIYvvIk1SRFzzr/xxKoHQT23LMI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=dzHDxrwo;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=pwAtRgfC;
	spf=pass (imf22.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.39 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366222;
	bh=ZJUID7jOeQinFbFdArnGcH299MpoaN/Rc7tapQqnLJ8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dzHDxrwoL43nVNG0oND3hQraQMHRZoPWVc+J7Q/Wy27ZiZ/2KgL/N7Z7ywNY4r/c0
	 ua9OtYQrmeZ/LmHGLkpg3O5KcyedgPiZBAgG+EHQfRhABXzFx1iF8QoHPvnW5VO7CP
	 Mjscaud0lesfeazNBzepUxP0SuMcUGDMGxg/RpV4mfyrBYuHCi3+XPDqtX/PtQah82
	 BYqsdY/6Pa5KqJNXGMreejuB45Y4MluK3ee0X7NxIanpwHPzlZAgYeew9TRyoqdF9M
	 gqHV5qu+MM99kYRQJud/X39G0zM74h82EGu6uvTgwmDRBZmbp2ffCnT71RCge3a104
	 v5Lhp3UgEHQtw==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id sM4cIKAvRD6WanTa8wHwCQ
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 06:37:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366222; bh=ZJUID7jOeQinFbFdArnGcH299MpoaN/Rc7tapQqnLJ8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=pwAtRgfCpT0toZGJlFhFqHR/LbmVHMlbpQeMlbedEqgrEhO+gyeT4mMohCpCSV9JQ
	 1rVaB7T5FJzbC1EMardYVuuumjqos/ocJpeqXf/DY8PA2/w0NTFu2EbsYqbMJHdxcS
	 8BdVvyl2io+6M+QZMeXCKhtD4G3/BvrCbFQU62Cun3K/vmJFF4KygVx+2KihedNRrb
	 f3cORssbxon88T8qyp1SoEaTV62kK0/gx7lCvhA3WFNLwxnONW9Nrb4FwPXbhThxkK
	 4YJIGecCORiRo0ZNmackJeSIAu0ZAL6kwClEbIbVISg4OPdK7sg0sCdAVnkkOhtG+J
	 HqNUqxHckdN9w==
X-Session-ID: Khe2i94RQf+3ddz3h+e3TQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZnqKqMlFqJZ+HmwKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id Khe2i94RQf+3ddz3h+e3TQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:37:01 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 4/4] mm/damon/paddr: prevent address wrap in stat walks
Date: Fri,  4 Dec 2026 15:36:59 +0900
Message-ID: <179636379461.1106205.5105347826756235614@skku.edu>
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: <179636379461.1106205.17118044826561378975@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CDD3AC0007
X-Rspam-User:
X-Stat-Signature: tyuydxic5n83o6j3ed8xunyod8acfr88
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796366227-4946
X-HE-Meta: U2FsdGVkX18XtYqJOIiQB1Vr87KMQPQ8vcEc7bwWuyq3zeNNLPeADzdPzoJAwohMBtugRl4wWGx0xgTBK84w8esk6qCh74sOTokWmYafT9454smGvkMNzY+hLGaoV8KeEYGpRV++udDL08c3FI2HDa6VSA0TNRxDnrplKE6o0WaXCxh+8eg09wrD5wqhNE4pNiqhGSqRV7ae2FVpMEqRQPkUnYHzzdhnBqvLEwOZ83yAMZjG/0d/2xfD4h+t0SY00rqkati9zDBVcgOmrXFDKJB+56qDLj72IULr2ip6t0oKLKJpgtqiWD/xx7KsVHVVULUuOJKVt0Od1o/fd3nvV5PtYnvw8YTWcNcNWc7u7U2F1G5+eBJa8ONDzERE/CrJ5UQTfqKP12XCncSwMngqGxKj5xWP3isj8m+tpfKbR/xaINwN7Cpjhr4wuAoLRGb/gkubDSqD+VvaHvn2YMG8rcpFzknKO3RRyB8avb3fh+/oGG2+1UEiargHDVkYl+ldo6dFgbrv3kJ3KfE5+aLKT2oKGe7RBWOz0KJpMn/WcQfihAcyjdmJ+Fi2B4koks94DYL38uPbjXFLioBM+pR0y4rkKnFwQJa5NR9yRHo/ICcZOVhmpqrE35zJB4yIUytn8quHvO0WLA4Nqx46IYbRKPWc/Bb3PwQ2en05fJWBUgyumWsTkJsHtpB6QonUH9qHuJ07uZyV/zCuOStuXJtLxXh0zfHwASKiYdJoY68hVcVNT2Dt6zXGFZA4RuU/YTODUwwkEwKVos4Y1OPX+d11xFxyeeFi27KdNSV9WeJFlxw8QgSwHwGFpsEFY4whZdbCgGev/URFHr2Eo3PgOHOPaGmgj2wHDFCtR65+dSApS/wr9e9lAYA3G965NDzFNr5TYwcXNMdcCz5GftEUDyTRIeJ4YghaNUFPuoRfGPOSU88Nz86pmHc7gXmtrf5x1OTF3+T9eQ2C7kC+3ZVO4eK
 4d/oGcUc
 MH/bEk0a8f7KkuuPkYjMZJrjLJdqeby/Bi2lVB+q7mflsFp9J9fYt/zpZ9+oJzgyvX1mDHktIAeF2REElP4JyvzgEavBE82XeDo73wIcgbisgiIdfBH8PGZZjIRM+FuJwLDwSmkP09FwCjwu1+CjPrEreRUPkiWYgqRJpagsfOTjEq/TI44U7PrCPGzO8ko/G5ElanoZ+rr5TAQ9Drj6FTGPgN7ERrnGUeItSTNCstt/9XHCrNcUEb7NuyFSShdZpc5d44XoIQy55pPOW6W+PySiw8Q5htNOSrN8pIyG2MklpjaYqNb6UvZ+zrVcjsl9yrQ6Ecxd0lscVnlXY1nICkNEHkRxnXqg3DoCdnJ9BsXPR9mcYEjE0hP3XtoJuG4LV7xz1KLsWWRIYSMgW1FBllc0pXy6QkXwAOaL+eMktsWUKvJXYdp1739+R+aYiwvfY/uRTNN/90hHcNIljQ7xp8gOPwQZwzIqhLV85wG5QFOoOJX3x8SunFf3WSN6REU3go7Wz8SLhyjLAHh8in+q+QRXj7gDLuUO6jYCzRuxeraDDhm3RieNgPuJSJMH5qoHwT7f1jDPRkOiBNC4jqpTqffuyyZQwEU78nvaY9iB3Oxx5mShXh22WtgDLdkjNvWsk7lmWAZ+chlugmRp8Qtz3yhKHdq5b9K146tlpRXib+p7qsbEG9TmBPCEXCg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_pa_stat() advances its cursor by PAGE_SIZE or the current folio
size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the stat action walk almost
the entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: 01e7ee33a0ca ("mm/damon/paddr: support addr_unit for DAMOS_STAT")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 9b57f5e9cf63..23a8315532b7 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -480,7 +480,8 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
@@ -488,15 +489,19 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 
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
 
 		if (!damos_pa_filter_out(s, folio))
 			*sz_filter_passed += folio_size(folio) / addr_unit;
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.43.0


