Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 847AD606A684
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KJMN1YGr
Received: by kanga.kvack.org (Postfix)
	id C782B6B05BC; Mon, 14 Dec 2026 11:42:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C02ED6B05BD; Mon, 14 Dec 2026 11:42:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF1AA6B05BE; Mon, 14 Dec 2026 11:42:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8745A6B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:29 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EF46740261
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:28 +0000 (UTC)
X-FDA: 85543156776.07.C43878F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id 46A4F140011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:27 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=KJMN1YGr;
	spf=pass (imf26.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266547;
	b=0a6yrPoFEED9lD9vmtRl3WCz7B/JIcOJ0pyk0YL0p/N6Ar24DLhKf5pcwALXb1zo7yzMX0
	82Z9UQMTZ4JS8cqoGUwcpyxDSzYCfv2PUz1iK1BzbbIwpcR9YgreXIeh246KfyVWu5ng/N
	k/qFhHRtGCqXMtUHbxb0l/saYtwFtj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266547;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZVU/UgS/C4Gb8Vfy0hrS3kJOMIUq4X5iRETXRDmqelg=;
	b=AuGejju+bPIFFVbUV0frorTVzILr/KpaNtxJ0o8xVm3DzWwWm8kXSZLFLXG1qrUpGoJk25
	OjivcXWx7ldIlqIaixN43CzV4VZ7kZJmwzFK0qLO8N6XDZgpouvZfVu8tLf6pgSWbXWXjZ
	TjaARd4doRFofUeLLd2Wfcmh5ZJkDqs=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=KJMN1YGr;
	spf=pass (imf26.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5237B1764;
	Mon, 14 Dec 2026 08:42:23 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 76CD23F8C6;
	Mon, 14 Dec 2026 08:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266546; bh=ErxayDhTiLMaYaNt/GWi6/gzgEV7/AdbDU/o/sphYnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KJMN1YGr43eheQqMnoLBRCcIsk/isuSOfaVX6e82Iv/+wkk8Kcsdc67+34MiVIplB
	 H2wExlW+7zTArNrUj6OjiGKtGJSS6VlaTDQNWOEPvOtFieU+xXPNQeI/az9+D1NeRC
	 N5rdXLc+inWDJFimBuIPfF194vWs4jurwLSA+Spw=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 05/14] mm/hugetlb: synchronize pending TLB flushes before filling huge PTEs
Date: Mon, 14 Dec 2026 16:41:45 +0000
Message-ID: <20261214164156.176202-6-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 46A4F140011
X-Rspamd-Server: rspam03
X-Stat-Signature: 58ngmk8tp3npxiabwcogomeo86tmjtmc
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797266547-154965
X-HE-Meta: U2FsdGVkX1/tjgwVSgKR5rqpC70spLZQWFLAS7sVIwVj0j9+U2DtwIFOjgEzawLmsgA56dUcu/zBiTUIJOkr4BuQ/hnQ/cfRjvgW6V1OPm9L5SUS3vB9YLNE43uniM5Wvz7OJEvYXwbbqB/PL0TYTwKFJorA13K9F2dXLuCf9rYVhHu8J299/bgkg503rWGysXtoIU66n5JYAhY+YN1oB0kiusWd7v3xGZDG3nUJldOSV3S+VFqNV8yye6BF2RG2Tzz7HrRNdvilnD40TOXZB9JVZaZvDASBt6nFe9tN9vP3aYUK9qklDgxa5aCJNzH+D62wRSe0iIjhcD5sGhyWzu1b8KYhU9z8hv805MHP6uLqQo4Qy4IJIwMgqXiGlE9dnc4tLec6YkWUOoLoma9654D4mK/y6DhQHpb3QH8JQOljnrhUJdjDwRwm3qEM7n0HApCceYvCZF5NHd06nQ3s2pciwbuUsov9Sm2CJ0Aq7iazCsB0HTzwHezXvazClouVrvxwE5uNdmgN8591Erd7x/jwugIlZy/LOWBsOGNZfwXGzj9RipF0gJOaiuQZAePdm3FrmaPrAWzYteA60qYc/NAzummTsRtCGCD7hvY/d9FkQhp6BRvUTQ9hB5cEvcQV9Cp4eYdsT1x5lHhdhMNJmB1JonwVVMRqoLtn8N7xMV7v2wCfRgqFkXFwfiZScH2WFlaOTKb5L8IZZdcIzr4G3oxnYiMg3NVOj7lpogTBgqP4tZ9eO3sqy9H5ttChPcjo3UcbibJYaQJUTDkqBcHzCIPW554dffGhHCvaBN9Wq8xPf8/BFFCTpqMqQjOcGZ8Oe7YhnhZEl3Aado6v6YhMIglQrft1LjtZVhenxSaAoQvS58bEt5GuButXw0ahi2TyFmx8DbJz4pWRUOX9HOroncR1DOGKYEBzNKFId84oGXBbcUGE12pIMd+yADCToD1I85ROd5DXZhMSLANKaLB
 yRL/DOgv
 wYnDZXq3s0XF1o2ptuCzinnHGnZ4hwLKM0IeutiRTT7vVyWwVqxW/njd6p3aEzt5rchsbwS0xjG0/b3gqiOmSlOTSrBKDIKrCOUFpX3cu8Ol5OecQlS5tZPb4iI0z82fmy64Tz0BRUqZWvq3BHQBD9aolYOsBIaUUQisuhQWSlZIl+iGorgq9XQVZyuPe4ImCWvcG28QLWW0HiXtT3p1n1dnq9CwZ8g+XyfEerHpc7oO0Cfmgo7TzsrTBK160t+NLT26zzbhybNI3mKjTjBNSK2emWXhjK3TrM+sDWI7aumt6d3L89lgH8vHYRPUDJQsx5vTEbnY2Zb7vAzYxNpQTB37FRZOM2cjctfbEg3RMNBaEgJZudD7niFi4YkuWxviZisiRYLWmugyPkXiNgbGBK35rbcufjMSO+ZUIsgo767KL2bc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MADV_DONTNEED can clear a huge PTE and release its page-table lock
before mmu_gather flushes the old translation. For a private hugetlb
VMA, the lock that would serialize a fault against the unmap lives in
the reservation map. A private MAP_NORESERVE mapping can have no
reservation map, so a fault can acquire the page-table lock, find the
PTE empty and install a new mapping while the old translation is still
cached. A userfaultfd fill can do the same.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Call sync_tlb_flush_for_bbm_range() in these paths. If the arch opts in,
flush the extent if the VMA has any pending tlb flushes.

Fixes: 3a47c54f09c4 ("hugetlbfs: revert use i_mmap_rwsem for more pmd sharing synchronization")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/hugetlb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90f..8ace76d4b77c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6239,6 +6239,8 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	 */
 	if (unlikely(userfaultfd_wp(vma) && pte_is_uffd_wp_marker(vmf->orig_pte)))
 		new_pte = huge_pte_mkuffd(new_pte);
+
+	sync_tlb_flush_for_bbm_range(vma, vmf->address, huge_page_size(h));
 	set_huge_pte_at(mm, vmf->address, vmf->pte, new_pte, huge_page_size(h));
 
 	hugetlb_count_add(pages_per_huge_page(h), mm);
@@ -6790,11 +6792,11 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	if (wp_enabled)
 		_dst_pte = huge_pte_mkuffd(_dst_pte);
 
+	sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, size);
 	set_huge_pte_at(dst_mm, dst_addr, dst_pte, _dst_pte, size);
 
 	hugetlb_count_add(pages_per_huge_page(h), dst_mm);
 
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
 	if (!folio_in_pagecache)
-- 
2.43.0


