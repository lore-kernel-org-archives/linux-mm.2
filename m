Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA809606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=t5oKoXGy
Received: by kanga.kvack.org (Postfix)
	id A40086B05C4; Wed,  9 Dec 2026 22:14:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C9AE6B0671; Wed,  9 Dec 2026 22:14:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86ABB6B0672; Wed,  9 Dec 2026 22:14:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4E5846B05C4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BD8F21A05E3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:20 +0000 (UTC)
X-FDA: 85526605080.19.639673A
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	by imf09.hostedemail.com (Postfix) with ESMTP id EC11A140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:18 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=t5oKoXGy;
	spf=pass (imf09.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872459;
	b=JSVTsfWu0M5MyjWpY/+ceMV/hDy0DAc39CzvLoyfm3GZWxwXTKReUrXR8lU5ywa6wRVHGm
	lS86JLNzbYUjveviG8EhG6bXyCHPGKnQWa2J7uvSYxUU5eP2+i/GD3C1GXsdKTWPM2emu4
	oWrSVGcnmNZhrm1oq/z6OfTPzJgmidI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nlXf1iR4gPFc72oBUI7u94+1ySp3wte+ebhB67DSdOk=;
	b=olbTuW6QdWDMRWrxrcY+93W63f6mi17rrBMyMJuLpmnGXpLYWnqqwXj0lxuGaWp8PcZ7tM
	HHLSFX+HFZYwRG6h2+LNIsmsweruJljqATYCIqKAcFoMU+LRc5jAPQOkkSvWZsthQYZV3Y
	pwXTWKpJvWWptfoyz/apuAwKkHe1NUI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=t5oKoXGy;
	spf=pass (imf09.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55db674106fso4321201cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872458; x=1797477258; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlXf1iR4gPFc72oBUI7u94+1ySp3wte+ebhB67DSdOk=;
        b=t5oKoXGyxbwqQ9dqWue+c7GBtkCjVrv+PEMokTRJ9XqXfAgGBdUk0/vCMrHWNxNLtp
         iT6P/CT4pfcqX9+n0moLyGq5DINDrLumbj8CC346grc3Lt2FmWdFUHjapQsrHJZGTT5t
         Ugpcl+CnHvQ3qfwq0vvl4ATKFZN6LrQiIXpgC6UGcKY0vKie/pv41Fu49XkPf/HAcVS6
         UBvbQj4U7WTGtqH7IP9ig1t5EMWgP9GTqJE6Pwu9R/QVLs5SWHlK3cQf+ZRFtN7GvIiH
         n4HITiz4ytaA/UYwe8QxF5yhhH+CYOqKJqVPBMRWDges2b6PpcvhgfSXBgkhLSR6Mek1
         LF8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872458; x=1797477258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nlXf1iR4gPFc72oBUI7u94+1ySp3wte+ebhB67DSdOk=;
        b=DhIZQ/YjtkILnw3WbDHLLNaC2fextBwWj8ISLF8RS+NtFS5qxyDBnQWjYmo7BWSicA
         jLgW7uEZvMauSrXd+U8qBabWWPOquTCc3WEpDIXamoXGaKnwXfjI/BOLpQ6m53saHeBx
         PPFI9la7/7ci/XY1LEAKLUUgCgdplHHfFVo8dg3ntKQC5OfwxcEs6KbdwhBapalOTLhR
         qzNzi3oYWigr3SKgGCf0R62iXSdGGD+3HBoAgWadVsxsTSYgc7hMyr0Ap7/ufCaXF0eB
         C1W4loTQyemDO+tYmYRfME4rcAfgJmudo/lb8Ve6kSB7yH6fu5nuQRE4/j36jxGRxgcK
         U0kQ==
X-Gm-Message-State: APuU4Z9DoEMb2flVgGP1XZ8zPXFg2UXMG6U4knSUBXglmKlVdiJ12BbT
	clxst3GTbXqQOIMRp2BM/vQDLkzRM3dpxlxyl8GhoR/ru526GdieBvfqDAOWCX2pcg2mSPwl+YQ
	/iCz+
X-Gm-Gg: AZFdTZcOcsG0kp4Ly8n9YMkPG3s+TpknfwZ378x1AyamME9bg3uVEEOyWh91r9/JLc/
	sBkYgPzAgJ4+4JT3SOlxf4CZ5yp3GVRhJV437kkkMjQ+zDpIEtAiToSeNRF71t4awCruydBx3Vz
	XdblbWHTNx0k5U6aR1i2iH1THzc5dPvGiClPUVre9DF32VgT3xOoGdE3O+jfMWUo6l1vIWUWZmr
	6NCHwea1aX1P1tSFPFIEyXie2DguqYRRWIbw6I4uyIg7ZkamaoSGKM2+v7PgRuwNxrtXhNeBcC1
	CWrFsAyLlaswLw2IXqGfIhTGEUB6KbYDtKsNdUpqS1UNDHqbCJZDuN4tziteA0+l4IxnhvzdNbP
	gH8qPK3E9T4TZSi8yjQDGpIRN/kTu/bqmzEMnulEtYCEY4EcpSaYSkkukAWtLktRUI+zlv+AebX
	JZY4lUHT3gkC7Nh4l7EE4I8QVm6elgsC5jQ0u+bFJ25E4+9Z3XvlT55rREFwLdeoIdTHvKeGYFA
	XIrgqWNiWQ3n1Bbs8kZw2it92Z9hQGP7n1Zx6j1LrTsap5VF1UR4NxYbPhjMIaKxu0yXYsehuBH
	QQ8kVZzurlQdsM9cKjJJj6XxmiPJbvYhBzbjJwsg1jpG+tgHVe6OOczcgajeUOvC1Q1f3qPOikl
	PAnxZ8NBldPBTKODkWFZNyAV5ZBEP
X-Received: by 2002:a05:622a:5908:b0:55c:307e:c961 with SMTP id d75a77b69052e-55e8a87f326mr25284511cf.3.1796872457962;
        Wed, 09 Dec 2026 19:14:17 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:17 -0800 (PST)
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
Subject: [PATCH v3 07/10] mm/madvise: separate PTE-batch folio processing
Date: Wed,  9 Dec 2026 22:14:00 -0500
Message-ID: <20261210031403.3567263-8-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: EC11A140006
X-Rspamd-Server: rspam03
X-Stat-Signature: 4jxk4tiec68mkrno6q11y8mwefsba83e
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796872458-279509
X-HE-Meta: U2FsdGVkX19PM16ILPqHZSJZD38OIOlEtSjolz1tgpgTfMG9xP7DkAvLVWtmEj+mMAiAYmIqnQ1G/IqnhwkJycdtpquEtIvog7SI5RmA9k/Lf/rAPtkC01wtw3MF3Om5o//6mgf2hN0o/5Ep7asfQNLLraHGakpcYw7EtzOtfznahLEzhAYy0Abk4Kl+wCB6fJTSgD6iqvtUe0LV3xzO4d9wNpqzfgMRb9yoQArKL/5FmkqN8IRtk4cRDITndmqLP3TALNhIihNINeVwnUPzBIPefJw6CqGnydVYOrgzmVyPrBVsXcnyxp10LOMWkg6vglge7EKpsbkvSzaZpkiuxVCPxZ2gAsluH40aRpcPT2B4BaiEelM99Sld1En2kU5ZwGNxK1QYHE3CyjPuVelEvqeVxIr+y+0AB63/8xIdnRH1HE+EBbwFkeeUgaXDDVenlHVnY40OcIbj5ySrc2sir42rrU0zHBLgWJhQOBJgccZH0H3Hr7i9J66Lr1uu1dSzrxost5PMdV1QKgHcLDkPS6j7CfFZr6vZ0Ao7lfOcVHbk7aYLAnooELyU8YQ+bfXCTW3CJZ38EUfKIk02iFfyg4zhtbyM0N4VsR3kOvdcFiKj5G4dbIx+vpiTfuy6OvBExXV5UIvdCpYLg48QQ9i0k0ypXw9dUE/I4YG81ojiU3KT/fg95FnEDgXtCXwpkWfZpfYDxTFcBB5CLOeFvBthEZQ2NdjfRDZHwA2hyjCZY8SV1k0dXcpl1IhjO9G3pxxrJF3/VR59hm35ydzpvL3xoL8oz/gOdEsrRmizrrM5/ILuOgnm+TmMHENLPD7idHjh0ll7eI6H8crNpiJUYVqulz3iuafs50n/w+NPCuCWEC6g/uLwFqFbiciofxl86rBf7x99h6GRyXmPMsr79FEJ4bgNtKrIGY0reI8sFoU287cVUBImbiWj8uC9JNAACz7uXnqo3oXvzLbMsqkQKSN
 I7mpsatk
 qlaP0tu0ww4aHCx/ql8UPvkhI7A9jnIbRbkeKKZrdg3Z85+/jANidZ1SdgM9b+Ennh3nSX2606h4RJLiWeo78cqvKgytVt73B/oGiuc7VqO9WPt4EU950p3f/2I1XoVWNaw/LlS5zcR1f6N/71r6Yku4uKu2ULlogPBwF5yXYi5TLc0/YLeG+1bteSeFN7H/BtRq0jGQQ7g42R4qrChM4l8lZBf9QJPqLCHqvMpv8FdPyMeJKYaVx0b2G9RgphPNIREKblOQNWCNsHyzMoASJHPcjn6j/+lheoVjedAFET6pmLYZcnAUqLiM/I29q0bklHIEJuOMjE+VoFYTv6oHRPyKooPmRSwzO4zzIcdBnK2Y+DD9tjbjLneXsoOnGG+IRIpoqSALuTZcgBcATav77Oh3XRQmWCAWsgOpxpLtXcXOF6mH4nd447mhmgbdJW6mhlnxrZ4y/TmV5Kg+35cNN90rmUhLa8hZG57haopr+yP4w200=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Each pass of the PTE loop validates the entry, batches the PTEs that
map one large folio, decides whether a partly mapped large folio must
be split, and ages or isolates the folio.

The split path also drops and retakes the PTE lock in the middle of
that sequence.

Move the per-batch work into madvise_lru_pte_batch_locked(), which
runs under the PTE lock and returns a folio that needs splitting locked
and referenced.

The folio lookup goes into madvise_lru_pte_folio() and the MADV_COLD
young-bit clearing into madvise_cold_ptes(). The loop drops the lock,
splits the folio and maps the PTE table again at the same address.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 151 +++++++++++++++++++++++++++++----------------------
 1 file changed, 86 insertions(+), 65 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 66c69d2b020f..39279154856e 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -440,6 +440,77 @@ static int madvise_lru_split_folio(struct folio *folio)
 	return err;
 }
 
+static void madvise_cold_ptes(struct mmu_gather *tlb,
+		struct vm_area_struct *vma, pte_t *pte, unsigned long addr,
+		int nr, pte_t ptent)
+{
+	if (!pte_young(ptent))
+		return;
+
+	clear_young_dirty_ptes(vma, addr, pte, nr, CYDP_CLEAR_YOUNG);
+	tlb_remove_tlb_entries(tlb, pte, nr, addr);
+}
+
+/* Return the normal folio mapped by a present PTE, or NULL. */
+static struct folio *madvise_lru_pte_folio(struct vm_area_struct *vma,
+		unsigned long addr, pte_t ptent)
+{
+	struct folio *folio;
+
+	if (pte_none(ptent) || !pte_present(ptent))
+		return NULL;
+
+	folio = vm_normal_folio(vma, addr, ptent);
+	if (!folio || folio_is_zone_device(folio))
+		return NULL;
+	return folio;
+}
+
+/* Return a split candidate locked and referenced for use after the PTL drop. */
+static struct folio *madvise_lru_pte_batch_locked(pte_t *pte,
+		unsigned long addr, unsigned long end, struct mm_walk *walk,
+		struct list_head *folio_list, bool pageout_anon_only, int *nr)
+{
+	const struct madvise_walk_private *private = walk->private;
+	struct vm_area_struct *vma = walk->vma;
+	pte_t ptent = ptep_get(pte);
+	struct folio *folio;
+
+	*nr = 1;
+	folio = madvise_lru_pte_folio(vma, addr, ptent);
+	if (!folio)
+		return NULL;
+
+	/* Split a large folio that the range only partly maps. */
+	if (folio_test_large(folio)) {
+		*nr = madvise_folio_pte_batch(addr, end, folio, pte, &ptent);
+		if (*nr < folio_nr_pages(folio)) {
+			if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
+				return NULL;
+			if (!folio_trylock(folio))
+				return NULL;
+			folio_get(folio);
+			return folio;
+		}
+	}
+
+	/*
+	 * Skip non-LRU folios and folios mapped elsewhere. A large folio here
+	 * is fully mapped, so it is exclusive if its mapcount equals its page
+	 * count.
+	 */
+	if (!folio_test_lru(folio) ||
+	    folio_mapcount(folio) != folio_nr_pages(folio))
+		return NULL;
+	if (pageout_anon_only && !folio_test_anon(folio))
+		return NULL;
+
+	if (!private->pageout)
+		madvise_cold_ptes(private->tlb, vma, pte, addr, *nr, ptent);
+	madvise_lru_folio(folio, private->pageout, folio_list);
+	return NULL;
+}
+
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 static void madvise_cold_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		pmd_t *pmd, unsigned long addr, pmd_t orig_pmd)
@@ -535,7 +606,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	bool pageout = private->pageout;
 	struct mm_struct *mm = tlb->mm;
 	struct vm_area_struct *vma = walk->vma;
-	pte_t *start_pte, *pte, ptent;
+	pte_t *start_pte, *pte;
 	spinlock_t *ptl;
 	struct folio *folio = NULL;
 	LIST_HEAD(folio_list);
@@ -559,9 +630,6 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	flush_tlb_batched_pending(mm);
 	lazy_mmu_mode_enable();
 	for (; addr < end; pte += nr, addr += nr * PAGE_SIZE) {
-		nr = 1;
-		ptent = ptep_get(pte);
-
 		if (++batch_count == SWAP_CLUSTER_MAX) {
 			batch_count = 0;
 			if (need_resched()) {
@@ -572,69 +640,22 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			}
 		}
 
-		if (pte_none(ptent))
-			continue;
-
-		if (!pte_present(ptent))
+		folio = madvise_lru_pte_batch_locked(pte, addr, end, walk,
+				&folio_list, pageout_anon_only, &nr);
+		if (!folio)
 			continue;
 
-		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || folio_is_zone_device(folio))
-			continue;
-
-		/*
-		 * If we encounter a large folio, only split it if it is not
-		 * fully mapped within the range we are operating on. Otherwise
-		 * leave it as is so that it can be swapped out whole. If we
-		 * fail to split a folio, leave it in place and advance to the
-		 * next pte in the range.
-		 */
-		if (folio_test_large(folio)) {
-			nr = madvise_folio_pte_batch(addr, end, folio, pte, &ptent);
-			if (nr < folio_nr_pages(folio)) {
-				int err;
-
-				if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
-					continue;
-				if (!folio_trylock(folio))
-					continue;
-				folio_get(folio);
-				lazy_mmu_mode_disable();
-				pte_unmap_unlock(start_pte, ptl);
-				start_pte = NULL;
-				err = madvise_lru_split_folio(folio);
-				start_pte = pte =
-					pte_offset_map_lock(mm, pmd, addr, &ptl);
-				if (!start_pte)
-					break;
-				flush_tlb_batched_pending(mm);
-				lazy_mmu_mode_enable();
-				if (!err)
-					nr = 0;
-				continue;
-			}
-		}
-
-		/*
-		 * Do not interfere with other mappings of this folio and
-		 * non-LRU folio. If we have a large folio at this point, we
-		 * know it is fully mapped so if its mapcount is the same as its
-		 * number of pages, it must be exclusive.
-		 */
-		if (!folio_test_lru(folio) ||
-		    folio_mapcount(folio) != folio_nr_pages(folio))
-			continue;
-
-		if (pageout_anon_only && !folio_test_anon(folio))
-			continue;
-
-		if (!pageout && pte_young(ptent)) {
-			clear_young_dirty_ptes(vma, addr, pte, nr,
-					       CYDP_CLEAR_YOUNG);
-			tlb_remove_tlb_entries(tlb, pte, nr, addr);
-		}
-
-		madvise_lru_folio(folio, pageout, &folio_list);
+		lazy_mmu_mode_disable();
+		pte_unmap_unlock(start_pte, ptl);
+		start_pte = NULL;
+		if (!madvise_lru_split_folio(folio))
+			nr = 0;
+		start_pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
+		if (!start_pte)
+			break;
+		pte = start_pte;
+		flush_tlb_batched_pending(mm);
+		lazy_mmu_mode_enable();
 	}
 
 out:
-- 
2.56.1


