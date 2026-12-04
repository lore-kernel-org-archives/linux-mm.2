Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 611BA606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=nDRqQ3U8;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=tYVyZHSi
Received: by kanga.kvack.org (Postfix)
	id 7EF3D6B05D4; Fri,  4 Dec 2026 01:47:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C7876B05D5; Fri,  4 Dec 2026 01:47:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DCB66B05D6; Fri,  4 Dec 2026 01:47:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0B2BB6B05D4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:47:16 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 615B5A02A3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:47:13 +0000 (UTC)
X-FDA: 85505368746.17.9CC8E6A
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	by imf10.hostedemail.com (Postfix) with ESMTP id A3B82C000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:47:10 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=nDRqQ3U8;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=tYVyZHSi;
	spf=pass (imf10.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.39 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366831;
	b=t5oG82zlgjgY2bEOoStjjMbwb53GAhPPrpTDm43CIQnWugLjkM7SJ5W9MdsHFCuSkNbUih
	ZYeIIFGKAweix0OBf0veRADrNh7lW4ZkmG+XMfKnQP5TwU8ofPbxeqEci4RHZmx0J0v93G
	OFeqmyVQqJYpdAXMQaqL8uttiiB91dQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=pHvmF+f/YVlbvyQ/sES9NHEJwRgk07HeML5YZpRH9TE=;
	b=dBt6QL8yIcL7WEZa8eJx+aKUXXYI/L3WPukSOb/cEia1WXeOMGjhlfrEsHaVSmgvr7xrF/
	CM3kBDrATas3MX7Jay0VK+x5A+e5Tqg/3SC1/wK3pycDdIyqWP9TppQM1iYY1/ClNzo+hg
	YFc86ggaaKYqdhZvUYxuXq83T3eRgpU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=nDRqQ3U8;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=tYVyZHSi;
	spf=pass (imf10.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.39 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366827;
	bh=Sf7NfO/jpC7izXjp6hdPrJCEiCszP77C3EEW5P5H9QU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=nDRqQ3U8MhyikyNCI+2OZ/W4D4N3e0crXczlPX3KMp4EksY/hyPFAQh9RMKYC1efW
	 +E8cbyEoZ2hX/3eJkhCnK4Xv09lzawqlBeb3UHDMIQbHjALghRNAfH5W774yRWggIr
	 7Mu6M6R9fCKRflOsMS6hH4GQmaNqL8JmXPmXgGBmKXp4LizXEjuRylCvUXTDC3LE8U
	 ii4DyjBze4yKwFLdobGa3qEIJc/EdQq2h+Bph+d7SGZ0oVBIIPXEPA1vcbx+TewEiV
	 nhEzqvrt4db5RqDGuRlNPFjKTU9n2powzOpA/W0duRqI22og3DtOX2KedkvgiUaE7T
	 V+vHoVznFft3A==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id uEkjVMqYQJOCBhcDYeMzvQ
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 06:47:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366826; bh=Sf7NfO/jpC7izXjp6hdPrJCEiCszP77C3EEW5P5H9QU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tYVyZHSi1Nh3gOsifnmkn7p8uyTCP1petds8KXOaNK0czGbF/6Kt0UU6FSdIDwZE/
	 O9gPOj2SHwIHbcIUAwsLJep0sYnv/10wa1KXEA3UqALQcPpf021+U46K8W4MREcQpI
	 ycRZ7E1Euk+WBue2p3ZRkiQ5vT0r2ucltiIv6hl1XsLDVc9rnjYJtrE+emM5HaZXbn
	 TxEFLoBTMNVTMq7pimhHX+vOIkesyW0OCVMe6pYbvjApZwQxiSjO+250Q6gHTMm97a
	 qZPTfKTh4HdLpTeNGRI/0SMDXnRadoZvHo/cW2SxpheXSdbhKJm93VyWOBSNaNoND7
	 BX3+EUTYKPTAg==
X-Session-ID: gmDGjhG3TMOjqZn7pTsoZQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqKqKqMlFqJZ+HmrKotd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id gmDGjhG3TMOjqZn7pTsoZQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:47:06 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH] mm/damon/paddr: calculate action walk endpoints once
Date: Fri,  4 Dec 2026 15:47:05 +0900
Message-ID: <179636379461.1106205.7227742056101745798@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zrgkc88ydcrea6mxdoo6x1wemt6gz3n8
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A3B82C000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796366830-250933
X-HE-Meta: U2FsdGVkX1/rLqyoN6F8Zpf7EVIfrVBHvAljlSDWqyN7UHPQySjcaR8bT7GkFtArpCBejFRJxpdBpyudxKX421ax3b6MArNBGTVMO8cbAsw9OKmu+eskeBzv6mA53wz6Hw7Ijnc9o3NpZ3Z30P6ngmBH9qVk1sTfEuCeGGMFw82QLmpQ/sjZbWrJ5PWWa1q7IQ08Xu/RSlsB2Wf1HMnxSa9Nm35kqDClJiEdz0nl+63uRdab+p9BShFYi8Ru8G4zaaiC+iLkf32+IfQqx87YYMTHd2vSdIDL5/NZBfum+pUxKAvWeySBvrqrD+dOH7t6qLBKentKAFYWXjDfcQiEcRvuY8kU3keqvZIoOoiyRmGRC2fRkZmXdySnEr2rfcr3rX8XegeL2+pKwI1o4hKdYKuKwpniaDK2VdIDj73jYIa0KJ9Rm2CyYB1xS4FfByaK2iIcgK1jYNahYNYxGL8kLpr1kqAsDrQK6N2w/63M6+vGkjhve5yF30VXbhIsEnHDnsVDfSelqpTWxEpVBVx5Bl6RAMS9z7QztZfcz9K8NgbDbOfs8FZGtGVV0G34BqbDlF6GnM3znrwumoh4Skj0KxAC8wJz6U72cFiHnZpew9ECuCWqG5/Bncf0gG1zk9hRwRElLENC8PemrzM+wG5XOu6e9lDO947eA/P0hnp+j+YYcbbYSoHoJ26wMl1suRAZHOjccqOVxvu0hDlJBvTffnA6BGSJ7FueGi7DvSCDUTeK/5EN1zlqSajYLIaJnRdFqLippgcJOEK61k+MQp/aYzxvxPiqFDnCxrPVbLP+z/6G7XsblTiRMuL9XKCwCfRKN/9t6jx+s6JLh9yU2pWkvGDWDIDYbD6FJwL2WrbLfObfhorgoawCZwhidR1XLQ5+9FJnPuqqK38EWUWe76A2kmJUMcxKuYB/cm5u6LnAmrOzarFpF16ZTTVETekQGMBouaJB9zK9WCsYFx8ekDc
 jpd/Dnym
 qNbTk8DtUHgS4pc0JDrU0CmRZgIhsQ5KxW+Ta0LkV8LocVDPaY7ZwsclrN2jbRam8tLJQZSbUFOmV6bZwUu4LG+FTcFQ7o4L7YqYFxcZdjyGY8hqW3lfJk/8PjbNJ/qfLdI4mBkTsO/qYwKantV78KiRYb6XCrqkqwBqB3f1OLqeFOqBvqwWCj9KuZplt1bdJTpL/sm35LLr2E15kuwruYJKeOYQpEke4cLdOvsetDTMCP79fbu35fq3AZnEVOXMYkn6xWLFSC5gw0hbjwCtspHaQHlqxrKtxEMUO9p/vN50y+bTM1AyhfKb3ldbEAOtd7L1y8EGN3IUQ6bjr3FxPh5DLLB8MgVplJSE/Z5GnDz58MBs1ll6z8RFUzAkvNHyVr3e1EmBQhN6aPQju5KKliIg3m+rk949DazcuOm6qip+5+2ELpwnEZAtDUHC73SBCQa6CPpTTq3cBAxiGCXb8YZBgfR2fGifi1fIkdC+qjFc0YQfwZSY6KlpgpZaUjXBdnT5ef8gUBWZBLGu+90Z4qAabi/exvBYTXUav8VbYAsKtlnkd63ZUbaCuFox7048qDx7eXhRtyEtuIevJ529ccX/a5Yt1Qvra9IMYHlVCHklaMJmhUQwzkYw93jGoPlfBDei0MIVGGzgsN2F05ElOnlFNUaFjR/7jz5+iWDiBVH+TaolWuPsA1w3okQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The physical-address DAMOS action loops convert the same region end on
every iteration. The value cannot change during an action walk.

Move each conversion before its loop and reuse the result for the loop
condition and cursor saturation.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This optimization was split from v1 as requested by SJ Park. It applies
on top of the four fixes in the v2 series:
https://lore.kernel.org/all/179636379461.1106205.17118044826561378975@skku.edu/

v1: https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/

 mm/damon/paddr.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 23a8315532b7..f18bbb808f3c 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -342,8 +342,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
 		if (folio && !folio_test_lru(folio))
 			goto put_folio;
@@ -390,8 +390,8 @@ static inline unsigned long damon_pa_de_activate(
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
@@ -443,8 +443,8 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
@@ -488,8 +488,8 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		return 0;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			size = PAGE_SIZE;
-- 
2.43.0


