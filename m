Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8D30606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0sz1zN2
Received: by kanga.kvack.org (Postfix)
	id CEC1F6B05B1; Tue,  8 Dec 2026 03:28:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C75936B05B2; Tue,  8 Dec 2026 03:28:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3D7E6B05B3; Tue,  8 Dec 2026 03:28:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6E8B46B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:28:49 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DA17FA0B3D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:28:48 +0000 (UTC)
X-FDA: 85520139936.01.9546BDA
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2EF6320006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:28:47 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h0sz1zN2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796718527;
	b=SK9o1ZD3IlswBTaXWV9Wt/qFR5JwDZvN5ozQPonVjta/gnBcu/YM1wlUaa6N5NUl3bdJVc
	Mq+SK5UbumwNgsJLuvfzupjj2Idd0Jyk5dHwG0FZ8SpDbKpxa0VyZ+OdPW0fjEcxOe315T
	Q9rpK5AN1qVcdfJ1vJ9lcAgdWs7FNuY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796718527;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=c8yMqho8Ot4oynr0BGRJS+pvadZqwdy26KYzW81qVG4=;
	b=3gNfVs/+FufZ70O+a13mrz95Ez+C2a0u7dpV2pHY8Q3P3F+i7t2Zb4CfT3tJ2aqpTrdCsk
	3OdhdzgLdr5/1uRCTinVSTxuVe3pIFcG+AUfaY9p3HKz2F9zXyfAjKn9f+7gAaTpD6YKHb
	gSgNN9G2Kgh/rnVjfUIdi7k/w1clSr4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h0sz1zN2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so4482185e9.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 00:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796718526; x=1797323326; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c8yMqho8Ot4oynr0BGRJS+pvadZqwdy26KYzW81qVG4=;
        b=h0sz1zN2b+m0vF1lecpoGcR6oqUfpM3zAD4ltmFlSlBUieNeoqcpuC9m1Yyawdq43I
         /GZ/pX2nv23ahqXaLuqkmbfIOxuim8BBbnemjTD2GCOZHnR8YwsohYMSQQCKbV6ZqCv2
         rVmN8F/14vjruzUL48t5YLP03+yobPNCbk62iBrVUVxk9Am0D9E9/QdK02SaVgjsTVlq
         fBBnnyneOymEexiBmlOweOL16DCBtKCTPpD860BqLmVnjM1h1d4P/BkHESpkCkcKDpF9
         fGGbRf3HMagdlEltLuxwCcXvou4reG3hPOHYP7Pc2Zz4f8ejtU1YLmz3f/b8/Ue558bL
         dELg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718526; x=1797323326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c8yMqho8Ot4oynr0BGRJS+pvadZqwdy26KYzW81qVG4=;
        b=1qouDmXbSdIjY6SiGQuKEb98pQ9hXNRIeWzBpaUXICZ3HVu2/oOXshBSiA90SmdEHO
         BMWhHjsojrfWvIHXxJImyh3mje83AFH0kVHzVg6se4XyavJvB/PB8v10N6fYppzzWIYt
         bZncXflFQylTo0pbjkqx5TLrnUiPu/mqoY977UpBFHoQTa8kRFfiQ+na078s88pHw/Gp
         VmrG7Ce+9kOuG5gRADc1OAjhWTkpwNgBMsTEnQwSRHYyR26Bca3zSMDtt+SHwDcajE2Q
         7QIN5GNpWV2ziaX8qoNnd4Ia/1uet2qyiwr/6Y0hFb8+PW4w7czGQzTf6fcvy/jdqiaV
         l4pg==
X-Forwarded-Encrypted: i=1; AL+hErHHFPRedZTsjEx+zD6jVadYJ3J7NUPxP6g1zo90KrwYHCNqrY25k5Bn94BkXmCNsy1cICpbw9bUWg==@kvack.org
X-Gm-Message-State: APuU4Z+8SyoHru7MRVEjuS4v4H9snB7zTLkG0Fy3QYt3POrJ0IGu1iOS
	SUANHsrmk5orFQm/KH6GZdOaK6jdePQ5WkP/+vbaGrDa8ViBF5Nhwctf
X-Gm-Gg: AZFdTZc8aCZ+IjHy0SppZaaae3rVyjDD+XusL6hS19Hp2rVn2Kxi22e0dR5cLAnVyrs
	ZrzLbnZIhTlIm1838Z0XswqptNyhha5CZW0GIAE34m93akSjGWXESyf5KXcChNdKU/EkqwUjupC
	MI4T6mbWvedgRj6w0xZVBCzc3aFnTJWfFfGU3GSHTpAUgA2niBEkQDt/MsxYvd4yk/SZaaTHaDm
	9oIQRLfEbxiHK2b+zCR2/pPutD9ztx7KR4mYm0UdJtRD7KtWQRtZOm6oQyQ1okcbA395YCnNwJY
	b2RNJ3pKRxxbDJsFeV9DYhNLnk2XcO1ksLhwWsuy/1c+X27WxjvsHu1Dk+VCUmISyzw+KTrWRG2
	gGKKs3h/9efNo//u5fsedAzaUJJOa8ryDv8oqpnIGMYH5RpxhIKwz8GfnQ2bT/X4a/v8Qml2k58
	pvxSr9QOtV0LlPzowUK5BLqEYLsJR/RVd8a/lrKO2KOKaMpu/eeaU/2Bstk0U4ZvDuiOIN5I6az
	WkHrVKfY0/gSlIDQCbNZ6lFV41kQ+0cfrPQVCAtaar61q0ayx7iK7ri6+7VdmyxfAGwg+vwyJ2E
	W1qmIqKCD6LygDiYsFW/xOXMufTlunUP5P+aEn7+w+NFxg==
X-Received: by 2002:a05:600c:3547:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bbeb8bbfd7mr242684115e9.20.1796718525437;
        Tue, 08 Dec 2026 00:28:45 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2796sm21681705e9.0.2026.12.08.00.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:28:45 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [PATCH v4] mm/shmem: don't allocate the replacement folio with the folio locked
Date: Tue,  8 Dec 2026 09:28:25 +0100
Message-ID: <20261208082841.24611-1-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: odbzyn615sjus6g5ch8h4aeii6n6qn48
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2EF6320006
X-HE-Tag: 1796718527-201221
X-HE-Meta: U2FsdGVkX1/WhBqk3miak2fwvJQ8r4d5U0W8agoLPSs2X+jX1sZdCg8gmJbsQvfjiap7wHpsq7wX03BfqthUTCqx6qidoA/A9o+mxRCI0WcMXfyXHdLc/cZjfFMDlTRRDkhVzQS5I3eJBrS8TXrHYWKkM/R7resusGCeP4+0Do34LzneP9kbVbl1uTntGiybfjjhK7yYeMFLmsvhLazkpKI1JoY0j+1RhNdvoux/rkLzB7fYc/9BRvxFWczOh/JeChmcaMRFpeeHxNqFQeuHd3EPP8ASQTYl+WTP+w2CP9Fk70c5DaoqLM6B25pTZ5DhCMAylakuyHWkzUFbg8HJDaM6PrgxpNE9xDq8XS+/jK4sTktQZ0CBYZv7TlO2YEymdQkp3iOfMmTd1FPyikPzlSI4eHd3EysOio136vjHtMx29yWtammgr+KIvL5Wmo3D6j/oeBYhvrxA6CD2Hk6Xg7LMhBG7mJkovzBxPCn/zCfZwQSXhv/+ltnvqYjIP0mf6QcXtD1t1gHdUdQhknK/mTUfpnMoaPGlFpx6XLwMVRyAXVRt2pDinOI4D0GCJIVN4hdOQXq0wm6cRE5DgJNzj/p6lWzcxuaSiSvoCEwPbGR5b9KL4bAffmnFqGi68WonoE9wm4Xectr3LmXi34vXvpcAIJMb0+dzbaVGMpLKDdLv4CPQ/HSW7vZyAom8v8tet0r828GgtVfAGw+CZmw4VQerqvK8J24uZvAf1Fz8y0843X4VCqT20i+XXQCmwaDxBg7pbeCchwqRdW2S2GDiW+y1rXgFsNH08Gs3qApM+dAZ8Jit2Wk8BWvspaT8JtrIF9dgR/SgOxxY8723cDgKQu07mjSwmzM4xaOcvDvs/k2U77U49ncMWzJgP5T8dryUzrMdodp9dqURYN1k2a4WayXDiEOYvIo77z7cAZoFTFaSurO1PoRv+aAiN/cNtQVo2fy6RiRZ47+mmC3TTft
 9th8PeYs
 4Uk+ExZSlOd9loh91ZfnhfUm+pKH1XG8CXbPKt6COwS6OPCMPZXr18TgnyOfb9nsqNsSQY6iBeKXpaBUq6KZ69FkWM2TE4VtPnyhenZC+3E0LjJxV45UQLUm5YrBl550M00B7QWw+QFe4ukwscCY+p3LXWhUI7q2wmpO2KpfNLKBAYkxdzcACM0Qxcjl+LMj9n8Ujv5n4awtj212gkT0GS3kdNN0rrG3qVadUYsAp1dIEYbz07kDSPdUG5SuKMnCjk77q+2UffSH36nj1NrfmuMfxLZvNEoJODcyg03Ncj865rfNj+/a8AozA1nZYak/2NC92TS8cx57QKZw4YTx4hOAI1fVLOsAFHLaGxkgiZHBJiqWSdGks81TMulQ9AMxfK4SQ37KaiXYHf9kGkbYJ59iOn2CLcYQPefSUwGiHJhawR6lJH9yvEiGf9KPVFGQ9uE+RKP9NEWlj0SQEXA863YH5Frbs868uXbuApsfGA7JPcMX9xv6x3rXhUPU5wr0zJf/seZSvH99hxXJzoNJpQ2x5Drk8QKmS7CRB8NEHcbSAPMUjM5qHWbPBmgblLroLvoBqMCuLVaaOnlnMthhMSt54n2nMFbotcANFZCkFlfJ8Lft/xquRjoWwdHu7exEjSnVLpdyBW95V/M04kOZ4GiKMapg9SrMtjB6QDJv9owlSHjg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_swapin_folio() allocates the replacement for a swapcache folio in
the wrong zone while holding the folio lock, usually with __GFP_FS.

The zone check doesn't need the lock, so allocate the replacement before
locking the folio. The folio can't be split in the meantime, since we
hold a reference to it.

If the allocation fails, shmem_swapin_folio() still returns -ENOMEM
after the swap entry checks.

Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v4:
- make nr_pages and replace const (David)

Changes in v3:
- call shmem_should_replace_folio() only once (David)
- return -ENOMEM from the caller, shmem_replace_folio() is now void
  (David, Baolin)

Changes in v2:
- return -ENOMEM from shmem_replace_folio(), after the swap entry checks
  (Baolin)

v3: https://lore.kernel.org/20261205165318.114891-1-azpijr@gmail.com
v2: https://lore.kernel.org/20261202221938.32846-1-azpijr@gmail.com
v1: https://lore.kernel.org/20261201221305.93395-1-azpijr@gmail.com

Tested on x86_64 in QEMU.

 mm/shmem.c | 46 ++++++++++++++++++++++++++++------------------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index c1f6e330bb45..3e0abc1f9f22 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2409,32 +2409,32 @@ static bool shmem_should_replace_folio(struct folio *folio, gfp_t gfp)
 	return folio_zonenum(folio) > gfp_zone(gfp);
 }
 
-static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
-				struct shmem_inode_info *info, pgoff_t index,
-				struct vm_area_struct *vma)
+static struct folio *shmem_alloc_replacement(struct folio *old, gfp_t gfp,
+		struct shmem_inode_info *info, pgoff_t index,
+		struct vm_area_struct *vma)
 {
-	struct swap_cluster_info *ci;
-	struct folio *new, *old = *foliop;
-	swp_entry_t entry = old->swap;
-	int nr_pages = folio_nr_pages(old);
-	int error = 0;
-
 	/*
 	 * We have arrived here because our zones are constrained, so don't
 	 * limit chance of success by further cpuset and node constraints.
 	 */
 	gfp &= ~GFP_CONSTRAINT_MASK;
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
-	if (nr_pages > 1) {
+	if (folio_test_large(old)) {
 		gfp_t huge_gfp = vma_thp_gfp_mask(vma);
 
 		gfp = thp_shmem_limit_gfp_mask(huge_gfp, gfp);
 	}
 #endif
 
-	new = shmem_alloc_folio(gfp, folio_order(old), info, index);
-	if (!new)
-		return -ENOMEM;
+	return shmem_alloc_folio(gfp, folio_order(old), info, index);
+}
+
+static void shmem_replace_folio(struct folio **foliop, struct folio *new)
+{
+	struct swap_cluster_info *ci;
+	struct folio *old = *foliop;
+	swp_entry_t entry = old->swap;
+	const int nr_pages = folio_nr_pages(old);
 
 	folio_ref_add(new, nr_pages);
 	folio_copy(new, old);
@@ -2466,7 +2466,6 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
 	 * cache.
 	 */
 	folio_put_refs(old, nr_pages + 1);
-	return error;
 }
 
 static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
@@ -2585,7 +2584,7 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	swp_entry_t swap;
 	softleaf_t index_entry;
 	struct swap_info_struct *si;
-	struct folio *folio = NULL;
+	struct folio *folio = NULL, *new = NULL;
 	int error, nr_pages, order;
 	pgoff_t offset;
 
@@ -2676,6 +2675,11 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 		index = round_down(index, nr_pages);
 	}
 
+	const bool replace = shmem_should_replace_folio(folio, gfp);
+
+	if (replace)
+		new = shmem_alloc_replacement(folio, gfp, info, index, vma);
+
 	/*
 	 * We have to do this with the folio locked to prevent races.
 	 * The shmem_confirm_swap below only checks if the first swap
@@ -2704,10 +2708,14 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	 */
 	arch_swap_restore(folio_swap(swap, folio), folio);
 
-	if (shmem_should_replace_folio(folio, gfp)) {
-		error = shmem_replace_folio(&folio, gfp, info, index, vma);
-		if (error)
+	if (replace) {
+		if (!new) {
+			error = -ENOMEM;
 			goto failed;
+		}
+
+		shmem_replace_folio(&folio, new);
+		new = NULL;
 	}
 
 	error = shmem_add_to_page_cache(folio, mapping, index,
@@ -2747,6 +2755,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	if (folio)
 		folio_unlock(folio);
 failed_nolock:
+	if (new)
+		folio_put(new);
 	if (folio)
 		folio_put(folio);
 	put_swap_device(si);
-- 
2.56.1


