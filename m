Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C3C1606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sGyNjuvm
Received: by kanga.kvack.org (Postfix)
	id 732EC6B0670; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E9F56B0671; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55C516B0671; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0C7756B066E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:20 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 682CE405FB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:19 +0000 (UTC)
X-FDA: 85526605038.17.58F5DA5
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9CD8740007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:17 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sGyNjuvm;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872457;
	b=b4L88O+LyIupFgqUPMd773kXlzOLSoA2pOZfQ1kjrjNUAD40wekCgoyADMJyXQ35yVgQc8
	9cvEom3Eg8UfLMDePZcXcj4o6B29Ywf0l5AiIMHPJFXgFjzmDkf0PeZ1U8GYYxEz36KaY8
	XKcKlASrf6Qo0NxQaPg913uSgCup7T0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872457;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JtB8ci967TOlgT33lkJjRb32xTyOYq/4p8XoDsa1o4U=;
	b=PzVLNoEOFRXE04pXCagj0d0+xJYM4PNgo7tbpzIr8ywwKRWWBCS3qpA2QCxVYZq7XszhoN
	efscmE68372oKrc+bnskgGk4GKxDBmoaGvGdhxvoG2/093sEIs7raaDIEVUzZm414lu0rT
	62lCBmDeC80qUN+By7+iNhI6DDbWdMk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sGyNjuvm;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d30c054dfso17297461cf.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872457; x=1797477257; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JtB8ci967TOlgT33lkJjRb32xTyOYq/4p8XoDsa1o4U=;
        b=sGyNjuvmtrfVa7Je+5+NtnBPqsFmdTvkUzMfS00xE1uh7fu+Qaj6k895lRozD6fQvG
         OVD/YAU5lpsDDOf2YW6a5Uwo6nDe1D5eHzS61+xu4CVGpeDo995hdbLsF2CL9U8yjDb4
         5+6DmnrtAAQb6DeuKhV6Ix+ep/iP52IqXLNHcg7ovLh6kYWrxqeDjBYnSdgZz4iRTt23
         tLMCZkRru0/fchdP3TYY/w2s/bj7ONhfLKIJjw+IfFdY53Sew6NoVy/3U3SfFLIkeyco
         s1Zi9h92hAJeJO4JzbQt9Tj98UwCrD3wxqhv7jrJACoeaIe3vsZfH7N8rTPS0x4v/Zx0
         t0dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872457; x=1797477257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JtB8ci967TOlgT33lkJjRb32xTyOYq/4p8XoDsa1o4U=;
        b=x2H3wndkr8HK0AcvQDvrDI6O3ttATp8PaJrVnHncEJw8fRMhGsIsD7WAbYk/lzSq8l
         9LoWtwCX/eDJ93C67kZWP0Wuogu8LwHngZSw848nToEH9GJub7E+jISVoPJ9G6qrZGIn
         svtIXpQur2lA+4hTzRAcVIVLrB5C5VFhKgXpNWaL2ruCi/GjoWWkvv6LmcVaAjIEn451
         Hy/A62woVqAuQ3B57d6SKNvnxJqQUI4eDn1zTC5g92qW1B3QUloG4NJT8fzzlUVdk9uG
         RdRlh5qdlKgee+0NdP1EbSNeY3ZzFHbIa9xYgCQRsiGCIHJiECPpoqCQXQJ0iJDnbj0O
         kKvA==
X-Gm-Message-State: APuU4Z8xXWgoesI7Uqp6ADng4KaxQV958514kelI8gQYseUiBTI9iqIm
	Cq43lYlZSHn6w0OlesHT9CeBIt2zjmlgE/4Yk9TQGmihWsaggexhljId/QZhku2V1q25tVWIvdB
	gNXKI
X-Gm-Gg: AZFdTZcaYMJWxQcbJ3+Td5eBMIcCQ+OZElM+SdESPjXsPjaAakByudt7K9pk5falJ5E
	vay0LFRr6cdBTcukYpUsAbbxczKa/JLZjmvnkDvvElTrPIuDB7K52Lnq5eILBULZTmUREVk8Bqh
	ygHf1HaLJBePONh+AJvR68qC7rUQVcWF/KLJpGqngOMk99rCpR/Hkd7NDKu7YBqli2mB/dqIF7V
	eYsj1g0EkXDL5uClBezrS1THEfzLr57esR/sQXuvVCY86S6Ih+Q9IFlXDeNtIqO3p7kfUK2UKZw
	l/YL8a3cDuFTAI+FNtumJ9yVEhFkWTM73lOAJsaMtVqa6Ri9mM95DfX2MfrAMnMIHcIkXBRcC0g
	I4qia00xP/Lb5caa8jO60e+8UHwGJrgeBRqgtuDTR80T4Pvdamzt9GJQtjBhR+zg15tpq7sG2f7
	Tgs8lAwEoAxpK3wbcs5Z3t196UjDp7rfpsIuDtFg5vvbp5wGL2oK7VRgZ5rIqMYwEfgcEm/NIfF
	aqjNLXSeFFsFI89kEQ1aP0K/0NK2drOxOKcW44wMu4pUcfEGrduUAyRO0gBa+TFhEEBlg57+8er
	hq3W1eZ2jQSpPsxSz/tJr0kPz4em9rhPurBUbEw5vUvEqBc8U6yrKdUNhTVUNiEdP46pUezYg5m
	1Ly+K3/oI4giEgfw4sCzVOnKXuN0Q
X-Received: by 2002:a05:622a:580a:b0:533:370c:7600 with SMTP id d75a77b69052e-55e7da42f1bmr68031451cf.27.1796872456770;
        Wed, 09 Dec 2026 19:14:16 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:16 -0800 (PST)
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
Subject: [PATCH v3 06/10] mm/madvise: separate huge PMDs from the PTE walk
Date: Wed,  9 Dec 2026 22:13:59 -0500
Message-ID: <20261210031403.3567263-7-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9CD8740007
X-Rspam-User:
X-Stat-Signature: u3axodt4sx3by6dgxpko8n9hetkzap1n
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796872457-396704
X-HE-Meta: U2FsdGVkX18Ur/yeVFvFN0LP/K8KmJZ0wMzBD4ElhY6mzhRzHHtmC5TGN9Y0SNR5gEb38h3rZ0txPyx/Aqj3pP+QFXp5GFOZ47squTh8jNzBTkUHt5TjBkNA0+8umTU75uiL7pGxoAa2qbXf2Ym6AINj0kHGPlSqCfw0j91CLktucjUG7F7zW5+ZZIZskwJ8RbVsVZLi6tu8C7oNgultRddn4KKG/wBc8orVP3cWEIlIbtVDMGeOTEgjpkMNBxU6BcDxgPKGYUZLbcTRpDeDvqK3kvmxYlw597MAXEMQeSB8MN1U7QbCzJ7wXnillZsBkR/cxYd0JXRoW0m3jIs5AKnAiwMzruqIdi8rFyFj0QlNCQvlOES5Nwj9xiJltVn60URF8zrzjGyqra2ATQzb33v11ws8UB7/Rd7+53/k0KaKhgVRjyTTNBbeAYcd6uw/dO8E9fz4tlGSZaZsyV1PDKpzRY6NEptzcrqWVpsTql9iJKoA3KVQ9PvJgmrRMJXZ+rBaiKuLvtQkzPZzjVnflsI8JM7Lf3J3NJbhae4d8smRz1xIylFVoTxbeQaGEEh7CUnyB2SAhZzr0+cxt6P42frmwkfxnaaN08U2YognjzOVCJFmN/P39fy1BbtnfLWSat5kyHnKXpdK/r2AfyAIcrlOk2RnCGT7sX1dxzIuD0SXJ4SI2hRe1hrvnhNwVn68Z8NGu+M/0mHNGeL/7lyQUjAltzyzCuYbK0kS1mSY1l0DYy9xeqvUja0egaJUR0ytmyOjASXuR7gIDcQz61t7U+9ietrUZyVGgKSrsNCzfEpMPxnFf2gAT7+y/4eOsAYhTmDVK5UaGSMgmv/P2udRf2ur8dSUlX38ySwP6TRpvoYRdEgpe2FZXCC7n6UNSxo6ipTWWatMHa/XbyDVGMwDhcI9WiEYMcjIFUNi635rSwjaClG5YH9Q6okwsF/ue0w2QsJ2SizGghVviobzIHs
 CWMhnGhi
 yb6SyOoP8u4MdFJBHmkJygIO0rjjHJ/SdOvh2oqExbOKHmGCVMAeFfV7oulRAOIeF71fXoE5Plyqxzls+CRA/1iTO5GF3Iox3wWI3RzqZxFHm+vTpyCAJNUEsA/ndyT/ckkPV761AtmEzcDb/6nIjE7ZUYXdFhJPFu8kp38liOm9iefilQRo3I8NqAX6edQbFC2kKR0zyp6IVHeS3WYhrnNOCFSLjB1rFOqpcMDeJmdKBX0Z59o3Gqnwv2LjZSdxtqQQ3mhWybZIC/zEm6fzV6l1f00X6v9/JdkrDCFEQI3g2h0QhGb+G+SciKJ+1lTa2r7IkByovEZI5bH6sy18UM+hXCIa/ppsz3Fe0g3N1urYlplu7n0AVhUHHQnvHDMwj2q008BMbNQSFsa518X1Rp2Fmhn+hnbVNxp5vlm1A6UYas1zVlUtCQpZY98qTCUkacYZVLvHifdq/om3aYimsYISuPreDbMc7ptoGnaMKpm9g4XI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

madvise_lru_pmd_entry() still handles a huge PMD inline, and jumps
into its PTE walk with a goto when the huge-PMD folio was split.

The PMD lock, the split and the reclaim of the advised folio all
share a function with the PTE-table loop.

Move the huge-PMD path into madvise_lru_huge_pmd(), which takes the
PMD lock, advises or splits the folio and reclaims, and returns false
only when the caller must walk the new PTEs.

It uses the end address passed by walk_pmd_range(), which is already
clamped to the PMD boundary, instead of recomputing it.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 97 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 58 insertions(+), 39 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 37612ce7fba6..66c69d2b020f 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -469,6 +469,62 @@ static struct folio *madvise_lru_huge_pmd_folio(struct vm_area_struct *vma,
 		return NULL;
 	return folio;
 }
+
+/*
+ * Return false only when the folio was split and the caller must walk the
+ * new PTEs.
+ */
+static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
+		unsigned long next, struct mm_walk *walk,
+		bool pageout_anon_only)
+{
+	const struct madvise_walk_private *private = walk->private;
+	const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
+	struct mmu_gather *tlb = private->tlb;
+	struct vm_area_struct *vma = walk->vma;
+	bool pageout = private->pageout;
+	LIST_HEAD(folio_list);
+	struct folio *folio;
+	spinlock_t *ptl;
+	pmd_t orig_pmd;
+
+	tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
+	ptl = pmd_trans_huge_lock(pmd, vma);
+	if (!ptl)
+		return true;
+
+	orig_pmd = *pmd;
+	folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
+			pageout_anon_only);
+	if (!folio)
+		goto unlock;
+
+	if (!spans_pmd) {
+		if (!folio_trylock(folio))
+			goto unlock;
+		folio_get(folio);
+		spin_unlock(ptl);
+		return madvise_lru_split_folio(folio) != 0;
+	}
+
+	if (!pageout)
+		madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
+	madvise_lru_folio(folio, pageout, &folio_list);
+unlock:
+	spin_unlock(ptl);
+	if (pageout)
+		reclaim_pages(&folio_list);
+	cond_resched();
+	return true;
+}
+#else
+/* pmd_trans_huge() is always false without THP, so this is never called. */
+static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
+		unsigned long next, struct mm_walk *walk,
+		bool pageout_anon_only)
+{
+	return false;
+}
 #endif
 
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
@@ -492,46 +548,9 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	pageout_anon_only = pageout && !vma_is_anonymous(vma) &&
 			    !can_do_file_pageout(vma);
 
-#ifdef CONFIG_TRANSPARENT_HUGEPAGE
-	if (pmd_trans_huge(*pmd)) {
-		pmd_t orig_pmd;
-		unsigned long next = pmd_addr_end(addr, end);
-		const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
-
-		tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
-		ptl = pmd_trans_huge_lock(pmd, vma);
-		if (!ptl)
-			return 0;
-
-		orig_pmd = *pmd;
-		folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
-				pageout_anon_only);
-		if (!folio)
-			goto huge_unlock;
-
-		if (!spans_pmd) {
-			if (!folio_trylock(folio))
-				goto huge_unlock;
-			folio_get(folio);
-			spin_unlock(ptl);
-			if (!madvise_lru_split_folio(folio))
-				goto regular_folio;
-			return 0;
-		}
-
-		if (!pageout)
-			madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
-		madvise_lru_folio(folio, pageout, &folio_list);
-huge_unlock:
-		spin_unlock(ptl);
-		if (pageout)
-			reclaim_pages(&folio_list);
-		cond_resched();
+	if (pmd_trans_huge(*pmd) &&
+	    madvise_lru_huge_pmd(pmd, addr, end, walk, pageout_anon_only))
 		return 0;
-	}
-
-regular_folio:
-#endif
 	tlb_change_page_size(tlb, PAGE_SIZE);
 restart:
 	start_pte = pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
-- 
2.56.1


