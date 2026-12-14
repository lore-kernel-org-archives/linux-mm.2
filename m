Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3584606A685
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fpBk3E90
Received: by kanga.kvack.org (Postfix)
	id F38496B05BF; Mon, 14 Dec 2026 11:42:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EEACA6B05C0; Mon, 14 Dec 2026 11:42:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFFF76B05C1; Mon, 14 Dec 2026 11:42:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B32DC6B05BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:36 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2E7CF160425
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:35 +0000 (UTC)
X-FDA: 85543157070.22.D835121
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8A64614000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:33 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=fpBk3E90;
	spf=pass (imf26.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266553;
	b=4tVsu8qlMPcS+XwGfjUtdQmv3455uI2ZxIsHu7wqF6dK8kWNIrM0nZLfxDC/y1btteZklp
	lggugSIguZ25xL92e3TGGxIAa1IL059/OsxdeINsuo0xX7hXWUi0gIC1Bk1Jfagplpt0ch
	aPpHKZhUvvEnv4CdfwYdWesFi5+O17g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266553;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wv03ffUKZAyuRP7Ygl/4AJcw3PhtY0aKi5xaDD7RRvY=;
	b=55JH5n5REDhWb1JK6miYiGJhe6wUh5XaG3vY0FOHEyY9VQOCgV/iVKjHqZwFdNkdTFNq+A
	LqSPAgW9a67D0vEAn4kViijMtMGXdi5cnmuJW176bo4nyzUZK/Bz21GyJzWysxYtscfQR4
	+4nFfVSYl3ZiY/Uog2KET3N6hjA22z0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=fpBk3E90;
	spf=pass (imf26.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 01B801758;
	Mon, 14 Dec 2026 08:42:29 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 26A2B3F628;
	Mon, 14 Dec 2026 08:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266551; bh=TpjTeHIlhChGlzoo/Qx8evbN6f/eLmu4HKP3q244Y7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fpBk3E902UUGc733G9tK2pcSSoX3dqEvKDLPD6zVvfGZP7wp4yJbUxIyb+avYrvWj
	 M27CJPE//PPzj0NDqlrvNv8HwKTwhphxFiiwBIIHA/J+0375Q5X9xTqKQMT9sNGUKn
	 8qpB13G0k+pXH753XzVwKolY3vtb5o1IHDTO5DVA=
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
Subject: [PATCH v1 07/14] mm/migrate_device: synchronize pending TLB flushes before filling an empty entry
Date: Mon, 14 Dec 2026 16:41:47 +0000
Message-ID: <20261214164156.176202-8-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8A64614000F
X-Stat-Signature: ktjbimh59s1b9oo4yifiw453qe4wx8an
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797266553-148116
X-HE-Meta: U2FsdGVkX18RH4hMKEjRTIkyDt8XACIshLrnR9zBDF49R1dULVo7ePXwl1v80kiiuk09qCw6QcEpMI5RqJUpryj8cxDsqUSZVJ2ZSzq4eC6X336606GIrPQh+vyXWsN345Dl+yOSb+rlYJmhNi6zp3n8dgUx0jQ7uW3xMP7LCPUIeBl7zlPHTwx9WZkul+E+1iSt0wEG857jfNw59SAowIBbRFXkPvzghj/QAEItnFTJurjouUyrofjnjry5S8ds6b/7v/qK/oAJTTeYgvdDX8xf/HF9q8CfhxkDrqBck7EsvrJlP0vf31uB0M++LlI3/95dBuOVPLIJmwkWCewLwqpNO7v2hwg1P5s7Zz2LO3z7aKkVlQ4UnWSUjek3dAJuNvFNdwOhz1iS1UFsRFab/ttvNHXHf0odM/0PKXjmqCMwKnDIcZm6uQ6FLsiwrGlxdah5VGeJLSMZ7B2v9t/c/WkCipONfnKyG66+wOj4Fjac+LC1UiNKF+jKz0Y3caQc80wQfdwLCrGbFK+UFi3916/biE0ekN1NFVt86/os88B/lKo1w/E5b9ADzneqQksOIr+bgPmUoGhbeEk2bNjZNYS9cil4aXx22dvrRrQcnA5sA8vyWJ4CFxGmefWYWXoqeQ/vwD6kJyRX9xoQX1kkWEylCorMgQ2F+bk58WIE+t0CKANuaCmnVmG2XH8HRSMxMq66EqWTzaGvHokuHmvhbSGPl9+9Ms2eyVcSvuDE+RClT+JS062WAH6SUaPUZqpDaw99ItvbtHadyAHbY+NoH8VBsqIh6S+DB2IoZcGNi60hy7nz72Cm2OaElc6PVksod3stwdGxB8I5nRzK6NVYfgvlWXKH9hA6Y8+C5otBxDsdOZ6S3W5+J49QpJxjINHoqB/pMhwi2mNz6huyEBq2ubS40XNV/BB+5PfrPlXkWws391qIhKcAP6j+RGhUNETrRebQRylv7EAiDFxHayi
 UG1ZwHzm
 +vEuslKdiKhuUQVE/4k8mriGNGPkkpMwd8rnFuMc9I1yPMvtwPirdub1g32QUzoVB3ZEHBNEioLBleYQj3JDKNsUJxClJWCROMNEA4Htn5NzR2ltd+f1SgYAje8+pjvT+sSVlUmJA9LB3jXeeH1eSxFzBiKa3lVbZ6zVFe57vJoDXV4Unl9vjUXubTzIAQIOuTPJt+n2VNpctABQGaEAObZMCyHoQBdb78FxAfKFLZr9orUMkqOBBP9ZZaZCYvj15phQ8shc297OIxTxQxp/VaTG5v9DpG4NUeWn2OISA2WL/kR0f7wzLGMf1XIBbu2fX/RqwSzJaQbDnW1z989x3TMDieigi4QWnmwvuo+l8AsGpvxWcPYsyCGll8ZxbdRt9EISwH0+JHFL0MyZJ+Ad74BoCyn/4dWGdcoTkVAzroOhh0cUEWzz9wQRvlBOIMQ3PQ+bZaqK8t7OyV5mxdqWdVHi/MKxwbaK2uSWxGUdYYLKU2lJD5c/BuH/zLxcQSAbjWsrTZrj9tjKXe0wYTjcELyOQirWiHAdMLLbO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Device migration can install a page at an anonymous address even if it
finds the PTE or PMD empty. For example, MADV_DONTNEED may have cleared
the entry and released the PTL while its TLB flush is still pending. A
CPU may therefore still use the old mapping.

The replacement can be a device-private entry. A CPU that walks the page
table will fault on that entry, but a CPU with the old translation
cached can still access the previous page. If the device page later
migrates back to RAM, the kernel can install a present entry for a
different page without flushing the old translation.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Call sync_tlb_flush_for_bbm_range() in these paths. If the arch opts in,
flush the extent if the VMA has any pending tlb flushes.

Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/migrate_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index dd03f6a6f667..45964cf680e1 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -935,6 +935,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 	} else {
 		pgtable_trans_huge_deposit(vma->vm_mm, pmdp, pgtable);
 		mm_inc_nr_ptes(vma->vm_mm);
+		sync_tlb_flush_for_bbm_range(vma, addr, HPAGE_PMD_SIZE);
 	}
 	set_pmd_at(vma->vm_mm, addr, pmdp, entry);
 	update_mmu_cache_pmd(vma, addr, pmdp);
@@ -1138,6 +1139,8 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
 	if (flush) {
 		flush_cache_page(vma, addr, pte_pfn(orig_pte));
 		ptep_clear_flush(vma, addr, ptep);
+	} else {
+		sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
 	}
 	set_pte_at(mm, addr, ptep, entry);
 	update_mmu_cache(vma, addr, ptep);
-- 
2.43.0


