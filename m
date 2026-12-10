Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6FF3606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QHGsR/ls
Received: by kanga.kvack.org (Postfix)
	id 8BB836B0673; Wed,  9 Dec 2026 22:14:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81BCD6B0675; Wed,  9 Dec 2026 22:14:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66F5B6B0676; Wed,  9 Dec 2026 22:14:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 29EFB6B0673
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:25 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8AF7B1405E9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:14 +0000 (UTC)
X-FDA: 85526604828.05.9217F25
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf07.hostedemail.com (Postfix) with ESMTP id BDB0940007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:12 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="QHGsR/ls";
	dmarc=none;
	spf=pass (imf07.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.169 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872452;
	b=i2wVTMf3tnIWP3Ud9YNbzXwhYqngiX4itGMQgg7lGhoEHw9bXnZwrOKHTyv8yk1Ha+Ffw3
	fCLsw84lDVrqHJEAXqJZGI5AKoEo5MzWspAU1CY3vpVtP1j5dwS8v6+M60DO0x2g/JL22u
	//SlPP+7qJJkbZGJ4/HHvWTs+hWNepo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872452;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wFWYRk63+GdHU+LxIdlA1ITf6GM2+ZPus8eDqR6UiSI=;
	b=vFg6Y9vo6Kym9NzwoZB0Rb+I49D/4MYghtiG2Ah+okUTrV0b7DwUM9bO941u2vwHiXUBPf
	1N8Er0H3EPdmuJipub2MgOGuMSYWVzgRnzrINKQQl1VS/FKApRLB6ZL+3YeCbSgd5NlGh3
	xV0ARpHXlsy+YqcqPmwC2Ns7KKsC2wg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="QHGsR/ls";
	dmarc=none;
	spf=pass (imf07.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.169 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d2b4a99d4so15728841cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872452; x=1797477252; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFWYRk63+GdHU+LxIdlA1ITf6GM2+ZPus8eDqR6UiSI=;
        b=QHGsR/lsV/MNctVgP8pIafg4NJKr71qKG/ET64pCZogVUkXlx+Qpv7UfbdtflzsDyn
         q+8lkzdkyDXe+uficyjUca8Cb316A064VcgvErWrVOF0ky3gt5IF/T2WpE+bGzPQBdRb
         VNlbNlu0tNTf4f6tRILIDZoxKOQ1fYVjHvQIseq+ij3U7HJf6Yzb34dHVxSNmOQ2WsBU
         U0jGRc98wJunAyzgeld+52tlWiuwZwGeDAFz5dO8dyWYEh+y1x36zQM6aRcy0/JyevCQ
         MFQrUd+eASml/1A2NClmXjJaM2bjcml/Lymgv9YfPEofRdbxJmx2+Ml1FVaZ5rXUcP1L
         fGBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872452; x=1797477252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wFWYRk63+GdHU+LxIdlA1ITf6GM2+ZPus8eDqR6UiSI=;
        b=2bMaU4VxWzD/TME43qoiahr5+j6SLFj5jTUbmXc24rBBmCGzBxLnwebXWDtjJKpBOM
         W/8/ioo0cghidfKnjZYF79AM1JzgVc9YPDnT39gzzutjbl+uBSxfKwsbnDOuEineeGSU
         hYoP/7e1kTC2tlUEgTCuUCoMULBEukGubmQ8IDGknlshCPVy+T2yicnzhEVhY23K/lfq
         LSemta3dsQTB0Gr94F5jrfKAZKm7TLDhP2Ut9NDBxAY5QJmrzSJkBc5ZAfW2Dm8ks1BY
         hJ153lAhn88ozjM0nWurnboPNohNzF8Cy9TBMy5Q8TRY/J2BVoS/znxGYwpDL82k/fjH
         KsTA==
X-Gm-Message-State: APuU4Z94y4VA2uzFUUkcyI/EKIV+79B6yyHG1vQNXyE0cwt/sW0iIE59
	Q9M+ir+eHna+Jaj107w7iLVTBlwA462J1kk5fpUO+5bXqT37OBSFg5OftIaHauF9NY0o/itUoE+
	HWZka
X-Gm-Gg: AZFdTZdD1Oxcy4KSPoiBCUUt4vMZc+Z1RHbzjZBT+FCt1r5U7kaFtinoJonSucphv/V
	NGdilTJ+eAUqG9uaRK1RGQng59dk5G8K42QRi7HMKPeqV2MpIlTz9SluoovP/2N2e68wrZfDJQI
	WbaPbn9HQy5XnmOhhYelT3Jhwf9RNUnt5QhkOku99ggo0ZIMdIeRbV+kxJk554zT0R/KF5JrShL
	g98kU+mEoQ4Hw68TK8kt+6PfPnAr4uXlBgK7NMDXj4e3emDZd8R7eg9eULL70KDVVK4dfH5OLsj
	V3oOb5YSB4IwwFSJAuYufJfpaFMOgS4BkmZPjQa2//UvqlD/yyQn/OkNY/i6FDh2dy4JDuV59i1
	F9i29cZt8xdFTcid6blTt3TWGpLApDlXUjvy0rhwtqzB2YoLFR62uH9JlK8RyOHMC7G56VQKLpl
	QfkjSkVPgXN5/JJW3u+SQYkiC7vHXATT6nre+qQ+B61taYSDB0D4b1rH59ONRGWvED/iry1r2Fx
	zki/2aaLMyl2Qqf+qtsQHhVOty/cNOfxiz5F3Zmtrf3QfHqdkOFnx7Twz5jM/08W6NjjfLb3RsJ
	wAzMDU0gqNz471fs3BmRFFOtNpEc5UhvTjAfvAsXTqCNtopINWHuby6INRFsGssl7bxR5YNbFFu
	BHlVJ8zufPW2Qjlvmrou6VAGFKOLjgQ==
X-Received: by 2002:a05:622a:5449:b0:55d:34d5:69de with SMTP id d75a77b69052e-55e7da0caa7mr75747731cf.57.1796872451727;
        Wed, 09 Dec 2026 19:14:11 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:11 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 02/10] mm/madvise: factor shared LRU folio handling
Date: Wed,  9 Dec 2026 22:13:55 -0500
Message-ID: <20261210031403.3567263-3-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BDB0940007
X-Stat-Signature: mgzt5gg1juwgt8f4ok3mtafek8a894zk
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796872452-18559
X-HE-Meta: U2FsdGVkX1+o5urwK+JT8TFZIaGkhni1lDagzlLSLrrWUuF58cocXJyqb3pOal7wfwxXimds96ciGBZfkVvyIIEl01ezu+1F9hgbXykf2l4DnwP+Or+CYxDujYtFL0k+Kk/UloR0zgAAacv/YxOS5wovUfHLA6TCPhPPc+Mh53UM5rKVzGJ9n5tr/qXL3RBFKwqZgnCfIOXUt5oCuCR5LvcwufjgpsapqxG9K+4xIJmJ/y+KxLC3ZrlKraO+oHoA1qq1HeKuam6T9vk5Qu0CjvyfL6HF2A9xIe0QLs06UHllWRUJ08QXcDLxvJLABMK8ZMEVcjl3es/Eb103dpQhcwIjCqrXoYrVPmYPl3JI0O5LjiUeys+ssPFyanYeHbZp8rMrnuS6uvAydJrOfqC8LKHPrGi/OD4geKkD1EsDYDIPWiVqGnPNE7aZ7033NZ1C7ekZrFkkfHSDd8jZrQ20Ka038SsTazXMq4WYieL1QDct+CLHr6GJ34GfLluw0/I011MEomo99WhI+SGufmk2EfHAunlOfr/mvHyWHnUFWqcJojzLx9q7oePJeYQv1JCtydEmJeODyFtCzNCnOfB90+FodMAYgeBzcOtryoCYeQaTnA2SareHqdcAIE/+qfzugM0itu8R3cNpZ5jaTzSHr+OnN3wFowG5L1qZpq397Dy6hpsRbSV4aKesBi+MISd99j3UkWaZQ1WWVe88hLQPpMjiwBUG0kXf2Za44mPMtVJ4pAelTlRq/Rae1F/LBN+oMPl4TVSZum/I8NKb6itaP+1tN63UhEpv3vEEQuwIazziTlKtpwQiakap/CrCmGKXe2n0b36Bpzbeq1Gqly7OX0W3nJpMs+rAE404WoJ7HBetHswonfUG0dBAhL2i/wRWSVV5131TbgwLRUI8zi3pFTm2Yk/MmNywg+tcMM+uMUATvXAakLmOWmeRFqBkLUXzOpAKLyWsnuOZSPIvBSZ
 JWvOhAM3
 Hx09ReACrPcyWrAWu0ZbvSjZXxvTC7JlnTAcMyqSs9Oyeo694gZ41FiBDW8J+gXJbSU4jU7kXuE60c99VSNA/OTTKTHmQ0qPJ6ZLqK1gkkjoeuyj4QBI+zK4hUDC6c1Vi/3LNgTU0jlpN/kapRKgKkbYp2HIZxxrwtnidMC9eP0EH5Ga1rGYdx3gv9Y3tEFQjpec0e1aAYxw3w0HycfzQNh0rtdufbxhNR+StEO3+BBEt9egazcR/xiVfbXQb7THVM+vdyCuzeXsXkOMivZB6T3g3GrFn7RenlWQwMC+6Y2WKEzvG58ZoHhuVSd2vPT7FQ6qgM9sctHfFc4qWyuIev/9WHj+yp0YrZ3YqfJlJiSVD1q84UKEo/jyc4yy5Iu41WNGk+P1QXJglqE38xRgF3a/0oFdUIrbvOfr0gNq3yeX57F2SF+1YF8JYr6W7FH9sBUNnRr9k7dZLK9nMNdrEfytOMEhLfiT8/ylrenDvzQvceNfV+aIUCI43xs1N+1zmJa3Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The huge-PMD and PTE paths duplicate folio filtering, reference clearing,
deactivation and pageout isolation. Keeping both copies synchronized
obscures the page-table-specific control flow.

Factor the common filtering and LRU operation into helpers. Keep the
lock-before-reference sequence visible at each split site because an early
reference can prevent split_folio() from succeeding.

Also rename pageout_anon_only_filter to pageout_anon_only to match the
helper's parameter, and drop redundant parentheses from the file pageout
check in madvise_pageout().

No functional change intended.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 73 +++++++++++++++++++++++++++-------------------------
 1 file changed, 38 insertions(+), 35 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index bbec43652cc1..c45a4945499e 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -400,6 +400,36 @@ static void madvise_pageout_prep_folio(struct folio *folio)
 		__folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
 }
 
+static void madvise_lru_folio(struct folio *folio, bool pageout,
+		struct list_head *folio_list)
+{
+	madvise_cold_prep_folio(folio);
+
+	if (!pageout) {
+		folio_deactivate(folio);
+		return;
+	}
+
+	if (!folio_isolate_lru(folio))
+		return;
+	madvise_pageout_prep_folio(folio);
+	if (folio_test_unevictable(folio))
+		folio_putback_lru(folio);
+	else
+		list_add(&folio->lru, folio_list);
+}
+
+/*
+ * Do not interfere with other mappings of the folio, and skip file folios
+ * when only anonymous folios may be paged out.
+ */
+static bool madvise_lru_folio_is_filtered(struct folio *folio,
+		bool pageout_anon_only)
+{
+	return folio_maybe_mapped_shared(folio) ||
+	       (pageout_anon_only && !folio_test_anon(folio));
+}
+
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long end, struct mm_walk *walk)
 {
@@ -412,15 +442,14 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	spinlock_t *ptl;
 	struct folio *folio = NULL;
 	LIST_HEAD(folio_list);
-	bool pageout_anon_only_filter;
 	unsigned int batch_count = 0;
+	bool pageout_anon_only;
 	int nr;
 
 	if (fatal_signal_pending(current))
 		return -EINTR;
-
-	pageout_anon_only_filter = pageout && !vma_is_anonymous(vma) &&
-					!can_do_file_pageout(vma);
+	pageout_anon_only = pageout && !vma_is_anonymous(vma) &&
+			    !can_do_file_pageout(vma);
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 	if (pmd_trans_huge(*pmd)) {
@@ -446,11 +475,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		if (folio_is_zone_device(folio))
 			goto huge_unlock;
 
-		/* Do not interfere with other mappings of this folio */
-		if (folio_maybe_mapped_shared(folio))
-			goto huge_unlock;
-
-		if (pageout_anon_only_filter && !folio_test_anon(folio))
+		if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
 			goto huge_unlock;
 
 		if (next - addr != HPAGE_PMD_SIZE) {
@@ -473,17 +498,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
 		}
 
-		madvise_cold_prep_folio(folio);
-		if (pageout) {
-			if (folio_isolate_lru(folio)) {
-				madvise_pageout_prep_folio(folio);
-				if (folio_test_unevictable(folio))
-					folio_putback_lru(folio);
-				else
-					list_add(&folio->lru, &folio_list);
-			}
-		} else
-			folio_deactivate(folio);
+		madvise_lru_folio(folio, pageout, &folio_list);
 huge_unlock:
 		spin_unlock(ptl);
 		if (pageout)
@@ -537,9 +552,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			if (nr < folio_nr_pages(folio)) {
 				int err;
 
-				if (folio_maybe_mapped_shared(folio))
-					continue;
-				if (pageout_anon_only_filter && !folio_test_anon(folio))
+				if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
 					continue;
 				if (!folio_trylock(folio))
 					continue;
@@ -572,7 +585,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		    folio_mapcount(folio) != folio_nr_pages(folio))
 			continue;
 
-		if (pageout_anon_only_filter && !folio_test_anon(folio))
+		if (pageout_anon_only && !folio_test_anon(folio))
 			continue;
 
 		if (!pageout && pte_young(ptent)) {
@@ -581,17 +594,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			tlb_remove_tlb_entries(tlb, pte, nr, addr);
 		}
 
-		madvise_cold_prep_folio(folio);
-		if (pageout) {
-			if (folio_isolate_lru(folio)) {
-				madvise_pageout_prep_folio(folio);
-				if (folio_test_unevictable(folio))
-					folio_putback_lru(folio);
-				else
-					list_add(&folio->lru, &folio_list);
-			}
-		} else
-			folio_deactivate(folio);
+		madvise_lru_folio(folio, pageout, &folio_list);
 	}
 
 out:
-- 
2.56.1


