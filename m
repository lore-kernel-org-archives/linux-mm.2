Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD8F8606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AqBkz3+t
Received: by kanga.kvack.org (Postfix)
	id 5D44F6B0675; Wed,  9 Dec 2026 22:14:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 582AD6B0676; Wed,  9 Dec 2026 22:14:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44C456B0677; Wed,  9 Dec 2026 22:14:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 035DB6B0675
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:25 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 13EEEA8198
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:17 +0000 (UTC)
X-FDA: 85526604954.16.07B7212
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4C9A6100007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=AqBkz3+t;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872455;
	b=kx4J5YSFuQc1OX9gDg4RhQp7cREKYh+F6zMwin4mnn7jMgDDequguRXtrPcqkmshVsJlW6
	RA+tpi8MyP83zbMbI6Y2Bq/hgZfoU/CIusV6FBy8FbouXiHnemQl6iGsMggMrOMxMtXEvZ
	yMjAn2aAZmY0GATItdTbvkS7CAUFbUI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XYXg6z0hTZ+n3tS0Oi/AZnfHsP2qps37qtY3D2F4jxY=;
	b=JTsL2iDGxqiwW5nFl6RDxM3Hn9qLymxh5MBKiEXEPvn1E+PJV7rN3PqRJ6lRR9GYpoygxU
	smiQq3lIlWDROzWxEVb7bPIzXr1nI39uDaynqgAxgIqdKljrLF1YwR8VPHI9xMljKFZrVc
	Gsm5k3xkvh5g0QfmGlfsB+rP9qPse1g=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=AqBkz3+t;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5365d26ccbdso16963681cf.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872454; x=1797477254; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYXg6z0hTZ+n3tS0Oi/AZnfHsP2qps37qtY3D2F4jxY=;
        b=AqBkz3+ttslYLvFfByc9gso1KKfAMijXJv+KYdYnbh/ryBU2ChhyXYYtSQsayd4khj
         uySMy7ecwKEHdxHM5HCvL/nObR2+4vj3bDKyFgGEgu3Q/hjC0uQ5Nt2spg/okYDMxHoF
         KNB7Y8ZqOE9aNDM5bSUDbHzCV39Kt4qKStRkE8ZwJF94mACZg/OMwfUH0eAxTINZFhHU
         z/u0GCaaSM/FP5BZdj25n9PjEUyI/8cZoeBfhZWoC6u6eMyO2cG5pDA0/sbkryybSoOa
         dcrJ9OiyJTOxIjqlck3pXCF/HkM63MlJbQyMhShvUsboY462nzqqJAsiNk2uEVFhefek
         7mTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872454; x=1797477254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYXg6z0hTZ+n3tS0Oi/AZnfHsP2qps37qtY3D2F4jxY=;
        b=HtuWmsMVMlxRlkvYyF0hskOyyfx0WzYO+TmVX0K7cgveOB83OgLcmxHNHdzkHyFUxH
         t6yoZw0Sx9fa8Nhqcr5qFiJ87O8aCnH0z9eSiWIPTzHsFxfszflmdYMPQ/Ww5NK28cKy
         k4y5zbJ6KZHLn4FKjbDxxQSEbvS8pttFgks96yVkLWHc91IVKWgJhYtOPXmlJZgjKXiH
         Qq9AC0RlhmmoldCrt+XrY4w3QCLP1bixQP2T+pd2PlygXYg+p9FdAouVYZj4C9wETMQ4
         Uwwsst+rHOEUElFzvk+tDs5hEFnYJ+7IxRkk62Ro+K2D4WbOOR4KazJcAHpepat136kU
         60pA==
X-Gm-Message-State: APuU4Z+NkFBSvoefqedtLMnqWjvWuVMopezuStdaF6FSnTRyRNUSR9J9
	tgIYYf/2/gqycBPBiYigtEhvQ25wyKahsCBOqiCk9wpyy9MpgPpRwdQ1Isv/Tf9IqnHzbhMVxNO
	bqCCG
X-Gm-Gg: AZFdTZfpyGMnuXwZ4pYmIVg9TF/ywKwrqGsIdGOACKWq9mJZikC2AG5TYI4cM+2hn+t
	E5QRBvkr5W9R03JL4R4129DpjVAktunCvYYFK+1u/HA9+DkBz4hS+dqD4e7GybeQTIULct7r+4X
	dLW4/I5OvmjoyUJCk68nVkIUoz6QP2UOxglLCw5ILLJ+98qyt8nP9cvuTJAzgc0PWpfrDyZITGk
	bn1i0D30BeVpKJR8PnR1SmziS0JwezhVstwKq+QZZzJdhINNtxcTwb4D+ZqK3mPq2KU+bQaTHfA
	vkFFuWJ0eGORqCoh5+F4zgeA+XdWxJUma5tAa8Us/GR5NpXJ2AvsgWasXc8xldBigA+6ODFm1SB
	0RhWyH/lo8l9eI6wKMB/Xz2LU9x+MoIfSg8JaoPBGKAEsgkO3xnYunmGl66NEPgK/V+sSsieWop
	F0C/o3WqdnCIW4XWrK+uU+5NTAEie/taXLKan5uGnpyTwkuNOgSE4rwQLBy/CdBdgajpE2I0H7g
	xASJxDbUz8GCaBjtgcPLqaTOWUIsQl/AXLXyGP644SqxjXoU7/0u4OGp7vz4v+z4RAVN2IjUQTy
	ArVPppNYH5sszs5cbiKG6FbvjuEoSKGOLz0KhC5tI1ey6YRcw6C1lYIfZA7xGpVQ/qDbAZSx8cV
	CigmbkmGy7M2iYcn/pKqtPeUWkG+J
X-Received: by 2002:a05:622a:992:b0:537:cc9a:a8fb with SMTP id d75a77b69052e-55e7da50fbfmr64931081cf.33.1796872454501;
        Wed, 09 Dec 2026 19:14:14 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:14 -0800 (PST)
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
Subject: [PATCH v3 04/10] mm/madvise: factor the cold and pageout folio split
Date: Wed,  9 Dec 2026 22:13:57 -0500
Message-ID: <20261210031403.3567263-5-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j14y6zeccg4okn71ofg98oic4t5yqm11
X-Rspam-User:
X-Rspamd-Queue-Id: 4C9A6100007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796872455-734119
X-HE-Meta: U2FsdGVkX1+avfpKWjCRAMsOdVQs63ZHcry6Rb0E5HrUDJpaIUySfq53qZZSL6lAQZwbhRZkXPN5MOiL57+o+sROmmvBR0Hbw9R9xT1dnbf6VActAN7hGY8PFi+JhzFU8JRGFyOzoAcfG+UMspW7d9bmaCWyxkYp95wGxyYywTgXPjK6ND6ZklYgtYTL+rA9MJGUy6Y6nOEIXJkPS9sbrufFIEzsbjmHsaEByK+qlizthPQ3aaenu0/r/PVWXDqTGlTI4IJh6lad9VV5dp/3NLQx/X1Cv8/9QiXrYDGPXTy9UDKN+zJ8irfNnJlg3zCT1z7IBK+YomfTrdnkBSrhr/pOgZUjrv5MzGB08NQMGkqRc9EgoTF+9imT2AA/Aql68AevkrQLysDBcev0rEgSirYfgpDrr/GnBbquz2fHjLuJ3PODxoL1mTK5b0GVtB6TDCxXiql0QyuYQ2N0KLWURTuaoaycbJbUEuxzsa3tDnCxdM7XcHW/Fh/znHQvoGHXTGrkQLQ15w36bN1FN2fEfTg1Z3AcvtwYf6KxVF9B6AifPe0ztK5Cdt+dskexIAPNhELiXCN5PcUIS4tFmSDFopO3ktvWZb8ARC9r8vhOiKdTdBuaZTYuv9cFubnKxZhsXO1GU3hjFrxNrVg84ku+fv8uVdoEo/P5oDBQR6qzlH0KSEXsWkUBMOUf6UOrVQtYyNLoeYJavCDkkqok8UyGfcKg6SJRYa+ydCfSFaROKvaHIZXCM0WZJv5QR4tX4FmVIfKL20M6I8lGCtPYZ4lQm+Zy/iZUd0MFUIlrCyqYX4ue8tDIqi/jnhBk2lCv1UftiPvW5i/+uyJeSnX2K/vRUOmkZfgOSBGHG0pTcKHnh8uNyDoO3ecGMD0GQspZAaZO5uqbSazmTHPmwP+Ylg1D4aKlu+sjpzJ8bsE65t5DBpiumX+Lh+M3s7tJU7jmxwnvv+O65FLnUaNgOLds/N9
 YeX5EURn
 qsZ/5Mj7byknKe+zcd0qfTdD89hCc1SduUU4OJEDgF8DkZBO58K1FIkAPwn/KIpkfI8qhPIqtVglkGcy2y7hsjwyTyxtBzkBBZPTSXbrnJc/T7T62siVSTzaoVMZVnRhqfWdiKgBVT4bNOrYDRsz0Q88McpFhu2j/3oxIjbkVI2jVU2NrLw++wmF2RTzhxsTCYFHqyQJiVQed43/hf4x8Kasi4LR4JwHxWpAov0qe3/qt4SxX9nH9LEUpsuOpWrhhR3dl76qzNqynyNKRS/UNjzk6fcFP2rI0aLIg0UDXQ8U1mq9aMFkKSE8n1QL8Ikp7VPIiBoFZM9Jwie4PnvWYsONPKOdJi4OT0I7O2PpA8KcvFtZf9W0QiwQKeV4QBKaCs6+VrpRwQMHqfNTHFEH/zil6BUpKHIui2nST7FlGKd4Xfx2/zddyDdBYKkhGLrma1DA/1kb7OayrqMlOPLhe1R8W32umMtcx+oQvP7RlZNfR0c8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both the huge-PMD and PTE paths of madvise_lru_pmd_entry() split a folio
they hold locked and referenced, then drop the lock and the reference,
with the same three calls open-coded at each site.

Move that sequence into madvise_lru_split_folio(), which returns the
result of split_folio().

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index e15d241f646f..bc3ff71c9f5e 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -430,6 +430,16 @@ static bool madvise_lru_folio_is_filtered(struct folio *folio,
 	       (pageout_anon_only && !folio_test_anon(folio));
 }
 
+/* Split a locked and referenced folio, then drop the lock and reference. */
+static int madvise_lru_split_folio(struct folio *folio)
+{
+	int err = split_folio(folio);
+
+	folio_unlock(folio);
+	folio_put(folio);
+	return err;
+}
+
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long end, struct mm_walk *walk)
 {
@@ -478,16 +488,11 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			goto huge_unlock;
 
 		if (next - addr != HPAGE_PMD_SIZE) {
-			int err;
-
 			if (!folio_trylock(folio))
 				goto huge_unlock;
 			folio_get(folio);
 			spin_unlock(ptl);
-			err = split_folio(folio);
-			folio_unlock(folio);
-			folio_put(folio);
-			if (!err)
+			if (!madvise_lru_split_folio(folio))
 				goto regular_folio;
 			return 0;
 		}
@@ -559,9 +564,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 				lazy_mmu_mode_disable();
 				pte_unmap_unlock(start_pte, ptl);
 				start_pte = NULL;
-				err = split_folio(folio);
-				folio_unlock(folio);
-				folio_put(folio);
+				err = madvise_lru_split_folio(folio);
 				start_pte = pte =
 					pte_offset_map_lock(mm, pmd, addr, &ptl);
 				if (!start_pte)
-- 
2.56.1


