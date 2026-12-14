Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E15AE606A68A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qEnpsPnk
Received: by kanga.kvack.org (Postfix)
	id 045A86B00EF; Mon, 14 Dec 2026 05:41:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F386F6B05B1; Mon, 14 Dec 2026 05:41:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4DCB6B05B7; Mon, 14 Dec 2026 05:41:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 859E36B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:41:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AD396C02D6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:41:20 +0000 (UTC)
X-FDA: 85542246720.04.8CC3FBC
Received: from mta1.migadu.com (out-159.mta1.migadu.com [95.215.58.159])
	by imf21.hostedemail.com (Postfix) with ESMTP id 1E2971C0010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:41:16 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qEnpsPnk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.159 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244879;
	b=xw0Tf8vpcFsodJpSNbRATCYENXxZ8TZvX+8YklfzvEwjE1EP1cxGWxTd7cgpqZjhGAb5T0
	eXkyYaBiwi8UUaKB+N/Zis2Q2aM2qgu5oAqcNiknBV6qsFMpRkME7zoId3x6sWhCS4CJ/9
	cRswaJaIH+g06vT8T/LaCQk389IX5CA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HLWbFZls4Pbx1bnKWCI/Eq+a9BnqsosvcsLiO50vz/0=;
	b=U0GdHHpeALrX5el6W8zjyn70C6uPYrvLWjf1WT3BQquAfMgUFPOFR5QUhg1Kpzu55Ulhlz
	SIeXEId6W4Q+iDE7wNZt4D7Ht9WVbqUc8bU6vaWX4tXMfFRTLI8DOLWRDu976qoMpBRCBa
	x7LdDKHH84lxih3DdbIdTrmTvhShlPM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qEnpsPnk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.159 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=GATfGV2Vhx8MRDR3DmCBcTVHoFxyKAZ2AZU8jgkbUno=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244869; v=1; x=1797849669;
 b=qEnpsPnkUeRmnAZxT/lB/ILR47nXr+4OpvXgsmtT2L514tLUaeyBlpIlZ+ki0KOYFiixkxeO
 GJ/ldW/XXgoNtqbG/eH6abdxPkBmpfkCUefNcCpWe1J+XRjk6+bPS79xLRn+zNatgGAvdHTTSGh
 fk0HpRutkKvbl0vbdCnpxpOg=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id f498cef3e8f58936;
	Mon, 14 Dec 2026 10:41:07 +0000
X-Mizu-Trace-ID: f498cef3e8f58936
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 1/6] mm/ksm: factor out ksm_scan_vma_next_page() from scan_get_next_rmap_item()
Date: Mon, 14 Dec 2026 18:40:59 +0800
Message-Id: <20261214104059.403443-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rme5eknpki6r47xwm4gncirx734io67m
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1E2971C0010
X-HE-Tag: 1797244876-215853
X-HE-Meta: U2FsdGVkX1+HVk1rskEd1sD4tVxqVhZBDV3aaMlMuO9mQCeYDD3XNmYz+ZKrMB03XwxN2MAUeSwcGiOvqG9ur2/j9B5p5d5BWzAbhnhMJ9LjfZpMNUxN+RYnJK6xbBdbDlVgjVpXSHpvosY+xJpHpJ2r8sJSVT749LuqddV+Kw8ccQQYCzcO1ET32I0HIllduJnqpka4kPHB1obsw0fDl34xHMvQtJ6czME65JXdpYI1vK5hq8xZdDnKm6nT2xmH8XxqlZMyeK92laBRkmVxqazMwhE9cIdAYEojWNuMjCOSeGVtXWKcodo75E0M2sivjHh3M9YWxl5rXUnRekA+Jfw9a9H/BOqClPMpb/d7NjUzVlysf07V2qPwsC8Aj2f2EZadnjoR8wTGGNPKRYwkKNEJJeYDT9F3vGDB6EiDGYpOweRVbgVCTlpCCfmsmpoa3v2P9Hu0Ta5X2zN5x9Mr5SEisVzaQIxIPO2bTpEWlrDC8RN2C30gxUyjgsHkV8Qdfj0jhstV1y/HRSPcNq0hhk+zHpiMXfKjwyBBqzMPlldIAoxIigZ7pVjE5rsuDhrfEFn1nTzqPStz+AMSSDo69OH6hbLYZ+OfC92TnzwaYcW/J1uXrc/AKAvLn7ufSvxGuyJybesg7ElHfVM/Y7I36SzG85JpmefzTAiqm+NdqPgsd8L2+BETTnk0GFAsOLRq8ZNbOcVNjmeXizcy6pzjketjIgakorDiI6zxBv1w9FtYlEsoekoj8jB4acLf2WsF7ePMXVsuBLqFf3jvAC52iSrfMFDkqJODSAoydo6955qruboZl/OLGcMIsMGngPO5ZlAFukX2AFqUa3uukCsNuDRrIAD+MgyGkHjRXVZezZsyBich1VMNFjwCS59Fu4AXTt/qwAkX83FGPuoWFosxXeIymP0gfle3kFe3NXwqqAE76qjQqkBEgW/ML8qxL479GbC/9/esCe/46ZC8Qeb
 BLBEm4aX
 JIO6dXuLd3woBaTYwQXKkPgI5nzgs+YpXAukRcLLo0iGTQwEjJ1mRAZX1RfJ4oKMsLexaod2wuPa1dYk49QRxvM2vtEVk5WdU+HtkcgoLZQoslyLuD4cNDaT5Qsb36CenVFqe5WqMTZdjkLMmy5qQZ5P7nXwUgSr/lSLW1GEHx+X2/G9tVFnGcwUQw4wcmWR+K91zArshmmcp3RH+a3uNETl0ky7zvtGZbIL4za6VlYQ7eTUuH4ju871hBc1x2/rkZMiVlorjLH76PC2CqvXNWZYNEfd4mzSrwELWjSJQrO4xwt9/aVU8nVbFWGNAOJQbG2FRZe2oi7/X7vQE5f6ff1mTm/1EliEpAKN4q+DsbceL1DIcwxxDkhNapwaZc8nUxCwWvGbA1s0P1n9f+XtgA1QwR1PeqNW6v4T8EMv74gZ87dQLUSnb74PZHOEGSHZAq8l5kyN+AcXXs9EKiDUskEcc+ZzNxFdCCCOHXFvdOru6uMw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Extract the page table walk logic for finding the next candidate page
within a VMA into a dedicated pure helper ksm_scan_vma_next_page(). By
passing the current address and returning the updated address via an
output parameter, all updates to ksm_scan.address remain centralized in
scan_get_next_rmap_item().

No functional change intended.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 mm/ksm.c | 43 +++++++++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index cfa700425418..9bc15dd98475 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2746,6 +2746,27 @@ static struct ksm_mm_slot *scan_get_first_mm(void)
 	return mm_slot;
 }
 
+static struct page *ksm_scan_vma_next_page(struct vm_area_struct *vma,
+					   unsigned long addr,
+					   unsigned long *next_addr,
+					   struct folio **out_folio)
+{
+	struct ksm_next_page_arg ksm_next_page_arg;
+	int found;
+
+	found = walk_page_range_vma(vma, addr, vma->vm_end,
+				    &ksm_next_page_ops, &ksm_next_page_arg);
+	if (found > 0) {
+		*out_folio = ksm_next_page_arg.folio;
+		*next_addr = ksm_next_page_arg.addr;
+		return ksm_next_page_arg.page;
+	}
+
+	VM_WARN_ON_ONCE(found < 0);
+	*next_addr = vma->vm_end - PAGE_SIZE;
+	return NULL;
+}
+
 static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 {
 	struct mm_struct *mm;
@@ -2805,29 +2826,15 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 			ksm_scan.address = vma->vm_end;
 
 		while (ksm_scan.address < vma->vm_end) {
-			struct ksm_next_page_arg ksm_next_page_arg;
-			struct page *tmp_page = NULL;
+			struct page *tmp_page;
 			struct folio *folio;
 
 			if (ksm_test_exit(mm))
 				goto no_vmas;
 
-			int found;
-
-			found = walk_page_range_vma(vma, ksm_scan.address,
-						    vma->vm_end,
-						    &ksm_next_page_ops,
-						    &ksm_next_page_arg);
-
-			if (found > 0) {
-				folio = ksm_next_page_arg.folio;
-				tmp_page = ksm_next_page_arg.page;
-				ksm_scan.address = ksm_next_page_arg.addr;
-			} else {
-				VM_WARN_ON_ONCE(found < 0);
-				ksm_scan.address = vma->vm_end - PAGE_SIZE;
-			}
-
+			tmp_page = ksm_scan_vma_next_page(vma, ksm_scan.address,
+							  &ksm_scan.address,
+							  &folio);
 			if (tmp_page) {
 				flush_anon_page(vma, tmp_page, ksm_scan.address);
 				flush_dcache_page(tmp_page);
-- 
2.34.1


