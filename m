Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ADC4606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Vev3yglT;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=xiJUYrYu
Received: by kanga.kvack.org (Postfix)
	id EB6BA6B05C5; Fri,  4 Dec 2026 01:37:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E676D6B05C8; Fri,  4 Dec 2026 01:37:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2F686B05C9; Fri,  4 Dec 2026 01:37:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 234696B05C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:37:11 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6B242C028A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:09 +0000 (UTC)
X-FDA: 85505343378.17.72288AF
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	by imf26.hostedemail.com (Postfix) with ESMTP id 47D88140004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:05 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=Vev3yglT;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=xiJUYrYu;
	spf=pass (imf26.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.78 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366227;
	b=HQVPrVhOEwFMHXoLdRtZkSkYrv9JlfoF2IkdC2rPX1TfgXevXGeW6FwfZ8Bi/gp0dqXgcV
	M+3fhzjuAoCGKRtu95U79hQFWUBXN347/ltnuzYrSl2blF99eVksI9SDCDNL8X+AYgvrnN
	gmJkTcgyEdupVeLshSa43NUsWM6b5oM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MSUYmBTM1/MyG9jel6XBz0X/UdOAsxVPsl314O1f1ac=;
	b=XLI+aueX77hAkOONqYY/BBEnhv3ECoXCwHVmcGhKAk5D68BTH8PEiHfZ4qhHP/uabELmEy
	FoC2Z2oUjOgGz7VJr2jgGgSwzxhlNixlSHAaX2si3UL9T74gGHPSyTwHZxr8KwIfoSN6aT
	1112KzbhPz+h49UYEze2HHN4GweBPdM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=Vev3yglT;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=xiJUYrYu;
	spf=pass (imf26.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.78 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366220;
	bh=Bda2OCIDNpIzRKMHUOGrVlA8Pb4nb1YKgs6tjYMoKx0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Vev3yglTHLuTaN+BW+MDOnTIdqHzi1I6SyPxl8ja6iusvsJIYj042Y8fII6ks/Edn
	 JvizG6WTViwk+tCv6GpPN1I95fjbKfOqRbw5svKkq14G4itJq/AB6SoBJBuFZJ3G7G
	 actCQkESH9C3QfUuETVWGwZLaZsKNojnXhwAZWmX3DXP49WUFadhgSMv9ZXajt7d6M
	 bxUuy6/S/tAZCNp0h2P66Lksz5yP8w1RTP19j+BSiLka26CfT8Xa15R31m9kHiuZO2
	 XYPPXJwBM2+ElfQSaHJ05XVyKog7CSNdffWqSgaENbjKIgZzXS2sQ8ytuWwwueK7du
	 jnk+OgW/AA+og==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id Ezq1IctoTkSKL+3RCUPsYA
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 06:37:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366220; bh=Bda2OCIDNpIzRKMHUOGrVlA8Pb4nb1YKgs6tjYMoKx0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=xiJUYrYurqQQpntTlSgU/nbMbD5ACpslX8X/wUyocE+e32PcntCAQXuscjnI6lwFy
	 T075LH1pAEvkP0MQhnmWgUaohOJyZWU8ZlR0iH1XHPMNNTAyDOXhKDi8uexJcKfY6P
	 fAS6Nan1tAaZqT/TtqwrFIWGjpnCkXgQZMDdBfdmaxLUz1PsGxxu6Wnu/YscoTiluT
	 SudwMQDD8m0tjcd2fHATyyPMwZuXNZddEUolkakax11Scos1zOjYXwnm1CUVPgbG+k
	 ILDlZIPoTjgd2O4Lec6gkg7ZU0Q7+oF4/qi0iKA0VJB5ZrFSDxDv+oBbePMMuo//ZJ
	 5QXz2Tr4QSGSw==
X-Session-ID: AWxq18BuQIKtK+SPe0-L0Q
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZbqKqMlFqJZ+HmmKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id AWxq18BuQIKtK+SPe0-L0Q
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
Subject: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Fri,  4 Dec 2026 15:36:56 +0900
Message-ID: <179636379461.1106205.2801729183986757789@skku.edu>
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: <179636379461.1106205.17118044826561378975@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 47D88140004
X-Rspam-User:
X-Stat-Signature: dig9a7f66fdh9omafk66nzzy696xo5rp
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796366225-697614
X-HE-Meta: U2FsdGVkX1+zNz4RrVFjPV21swtM90YKUO9hpHkbudNagolLJfvVRDRJlDrb6JnlhvHU+JiBJ84DxKsou6hFaXfn5NgaV5LAFpwEhldT/oEspe1ipQA7WvaToQjuBghFwq9aEqDvIJGSMYLTSvaWUJnXAVLEKbw2q5TloEellrI4/iqyCZ1lPD1+lXzYKW/aYiBsnkiejXsqIHAtr3J5WZkAzg5c2DorCSyfXYpXUMVxUaUVKZsbTievHd/TDCmzqm+JfMKguVMfOU5A18zZbjxsEdTvvGRYzmrOpgS1KPPUMEWDJ7HG3FZJwm+NIETg7ni4R7LM9zQj3M4Y8z0pqRNY3uso49sLHzWBGLEfHNDoubdAJhyqnEImfX3NqFguWwGqmUWeOZh+7CNm9aC4hngbkEYX8V2bph1TLPGePgWdccsrGL2iT1doysMWGLjuJbEDNTcWr/nHkSLtpfmF4slCsFhcHOtdBG+sYCXYwF65It9vHk1tscZuY3n9C54MMrFNc/ZItf3RO5Gn6mWa1DgZd205yiXeC86SkRAXI8qDH91goziyr6msnS6/nn7Eqtla2eDL4m8SX0+y65wNs3SyXCdBSPVG8VXoIqMnj7RPzDsRl1PQSjVlnbb6SK0dsb90eY6Xfw4MZOPYB47mr2ZURFMcAUK4VOi3H+MUlbF3jHNGrlBXFVrpBnQu0QN0QO0wdOabyV6X10Dtng4/0K8+uNs7BygsOLrbRSqUCnR8wtZcW1uQhCzk9ftN3xoz2+4hxw/J64dZs6fTCuHpnnRBnsudCBKSm1a/xEj9ZwyGlSzcK/1vq4crwPJBbq2wRQsfMHDGhHb7cumvY8fFQkhiS5ly9F1RImWLjLTzN5oaeCescq9IlWFFq23RXh0yWAC0GZj55YkaFQ/mob9eMSaGU/uNVLB9yCjGAOCjos+Rw3gr4O6C+9ZKn62p5iF0cGLXfRJkaupCy9FvWPN
 y7dNOZ+5
 515cE/PDccqJQRJkwqofeHlLk+pCcr6WZf5Y5S+uZRKOqTc82c18A/hTjsjaElt2uxGC6Tu4Eq/Zg52k5IeLB3fYKBXHxY9jlLyYIc6VUreTgdD59dBmgYF8nnaUykHk4S4SHCqsOriwRHY++VK+r94wZXSP47++ETWClRyxyr/UBClyNNPMGBs2j54bcRbvidDmFi49+dgzbFOf/p0HvIAwj3yHym61UJebjkgq4mAqdI5hrAH3Xh292/0NvZe8R4Eqj0XEYP/w+le8zbFOaAo3TiKw7XZALqUADw0TU0cMug1puB8JmeXrY0Ud7c7HsHJb50H6sYxGjTsmBdPqInqN0lLWTchmZgen2LiIyIyYMcJdA9SjgWdh9BFInVBrie7tozE0U6ahJPgjGV5FMIaWKtlWWfgRWjjcDwujTYg8gjHfxL3uoNnY4tlXOfQgfZRNOg6eSyUidjbknbCmA0Vai4kWFBANLOBAO2hJPr8Ikzp+xbwanczoc9eEOyBg3sSgl/Sg9MynZEGwVYoVQmXVLPuyDrmYREAuo8XwWmyUaxIojP8Av68iigxyfanNtA2aJOzvTa1+H/2X57KVTRYU52/xrkhYJyBoNCm2zFPBxrJCyjwthLR8s+BPpVoER/mQSZQ1LZ1XbJ3w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the action walk almost the
entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index d7e01f3fdcdb..a0a310e7bd80 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -319,7 +319,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -342,11 +343,13 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+		end = damon_pa_phys_addr(r->ar.end, addr_unit);
 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
 		if (folio && !folio_test_lru(folio))
 			goto put_folio;
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -364,7 +367,9 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	if (install_young_filter)
-- 
2.43.0


