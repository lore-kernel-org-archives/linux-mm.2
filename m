Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDCAE606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHbd2TjW
Received: by kanga.kvack.org (Postfix)
	id 838566B05B5; Tue,  1 Dec 2026 06:53:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E8336B05B6; Tue,  1 Dec 2026 06:53:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FEEA6B05B7; Tue,  1 Dec 2026 06:53:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 412E16B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:53:50 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 99C69A8D7B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:49 +0000 (UTC)
X-FDA: 85495254978.13.B8853DD
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf02.hostedemail.com (Postfix) with ESMTP id C9A6580004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:47 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FHbd2TjW;
	spf=pass (imf02.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126027;
	b=QhI7GoSZrlD4mQ+tG9Chon5ReR1QgxU/mSyN2iGM8AgN0deSWFz4G49lZdrYGQXMESDBvZ
	GyJW3Htz/JZXtbEp8xzEzHKbXePzQ0nQ/+8A1JyaLWxGoDOTjwp9jq0hnSOFZ8rLthDKDn
	Oq+ewjmtcDg5QOtMM6hS6ApOqwbcrfY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126027;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
	b=xpGs6jMcT8UXefDNLnuicNyTo5GxZR3lp5GZdbFlEa08BcX9Agj6CxiuTGNF5iDyMSBLkI
	TIubzNXMdqhksXoTEs5uEsuueRIZX69FNX3rm6DdEPHlMDlX3Qe1ms7BGbHgTSxzFY7REg
	3/x1owJozUcJYB/Xc20CzT9ymOnHmyU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FHbd2TjW;
	spf=pass (imf02.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so7415776f8f.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126026; x=1796730826; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
        b=FHbd2TjWBuX1iqbhfn2Yfg4ZB20b60II4Ll3CBJYMASp55zh6EtreX51cph+EiL2RJ
         xxepWoRMBXtrrlG0m21Fphy4QT9x3GkCdtG+tk+ggDci+4Z8PDB/UTXsg5Hmh/MQsUyB
         7Ee9L3KZwTLuP31ImwJdUiumPAxyqCa5BBjUfX715SLbrny84qdp8SBH29dwgQgs7yvH
         H8i+tRP/VHRvpBzO9TVZQNae+NBEE/eI7KSDJk2vewwIeC7xBFBhJQWbYzSGHnk5362u
         c5U7iv6uLNhskQkzV2aNVvdPp3/yuc3xwELxodcXF3nB8lcjJilvNDYHD8p58qMbU0jp
         ukzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126026; x=1796730826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnehWVq6hR6Jp/JweY5xLj78JtLI1FYbR99TEX3bGyE=;
        b=nhly7GKev4YiukR+NMvDG8fEPxEqTAF2/ROJCoLz9SCIaa58MrqKR5sqcn1IycWVNY
         3PMqy5TY/kIP0Oqzuu4p/4VRgTfjL8zi7eVvcT1YglCqagY23gV0MYDxAFatSC4Nho0f
         R8cibhV6iPy8gKq7sjrkwKY6OR6rPAT958racrQOxekOUj8B9ZlN14XrMag6PUxgOzi6
         Z5NSJFHFxg/B6V4hclGXa8+hEFisOSdSHygM2305sz8zXcgn6pBxa9Dw3HcpVcwUFfBx
         lI7WJNdpNmJmeNOVFdIdCG3FJvdhTY9hRPX2rB0UiQBI/jI2YqcpQQgmzkuT3ZCBvmQ2
         KzZA==
X-Forwarded-Encrypted: i=1; AL+hErHTxV388ovJBrOzfIWOZvb5tUby3oUiEQgvq/SHalieZxa4CueJroxWhEvoSmhOVSaTnfMyzD6g+Q==@kvack.org
X-Gm-Message-State: APuU4Z/8cquqQIGFQesG83ooq5tONZJSBND2AognGcPQf+9OxJQWS8fF
	pPGEQW/8hPy9/Z+v5vg+eDYbVBIV1OhCRkGvZwpbhKbkIXabtKvnIz1c
X-Gm-Gg: AZFdTZdFno2en8LSR6QBY/ixE0ZR3gfMqNr6NCYMmvXbD5to0dwebxRUP8cazdAo5pl
	d9xKg/oVOS92mG3H7gesvgCJxd9vUe3cmCaz2FkCFlqsGH77mSD3/ipJiApU6hkFwgXrFYdhCHz
	u82c5JscPHQyerWlc+6dI6nQzTiEt2EgtHrYHmuC8NfxDOE2UJlCCoE/TyuH/ohlAcMOgzDKX8j
	zBZsR7Tq6sPEpJloiWDmhpUlKaj9g7xX9pqE0upyBg4iYRdfyyhz4qjQqARepdyjPB/0m/zF9QW
	3h1df5GwXs+1fff4JWrmtwy0LMbRxjdthwCPTe/LHkWayQciHeJ6LHiSRgRqJAa7IjlcpD+/oZh
	adtcVBzLeR/EfPhRQNjjq3/7TJvBypI5BlJhMxAwIujZULTeZdR9JFJ+fGCvDE5TopeZ/EJDrRv
	VWOCwAm92w1ulvzcTBw/VK7x1gC82LudJ94/e4lkf4gBea1P+MDIvxhpHaLrEAy3iLT2vPhgKRt
	memYHqqLOCNqEixYB0qMnFGW5gunCXqR4eHCexzHXEj+zgELIDqsSk2MlU4cZ6PgJUsPgq2w7rP
	r536Gy9xGSDZoz/onWJGQXsNVqQovtlNtX3f/aSpbIByYA==
X-Received: by 2002:a05:6000:470c:b0:491:ed89:a38f with SMTP id ffacd0b85a97d-4abb04b0a94mr67958322f8f.23.1796126026283;
        Tue, 01 Dec 2026 03:53:46 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:45 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Rik van Riel <riel@surriel.com>,
	Song Liu <songliubraving@fb.com>,
	linux-fsdevel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] mm/memory: don't allocate in finish_fault() with the folio locked
Date: Tue,  1 Dec 2026 12:53:21 +0100
Message-ID: <20261201115332.88194-4-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: C9A6580004
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6dybiiqhrfdb1fm3fuxhmqukmjowkss6
X-HE-Tag: 1796126027-171610
X-HE-Meta: U2FsdGVkX1/vDXCNo3HWrq1XZKOskOuKB7yBnM4qe8+TIGNKwNqs4H72J3X5pY8dCZO3wMmd85QUaqyam/PTEyCpyXelhCEj9BWoeYLGr5+HVljUkBzDkTLxAJvI0v91abJW2tlaFEqhvbsRAgH8kXRkFDL4fUkDclCNuGPqrLMzribkDwKqeAadPyXIrG7eJOPm853qxONwy5ti55MrG/ZCD84szol099SQ4HOYs9x+o50l7Ac95bp/L02kXeW1F2GGJvzhywPkmAOiufmixqbjjm/16RHDl0q3qZ29/6i9RhM1D59octAJLfPw69kDXPHl098WSasx5jT6OTttkEHskszVQoj0R3TGXJqPmaMdFwltvgXPe1afrdcTx+giAH+nJMOXCHb/Ok4Cd79IWZmDEEnwFEKlYEcWb24av5VUVlc2NYDCiS0AESa7EDOKqdcImt2Xcu9YvkRGRZtLwx8sjUiqB6ZAc2aBRFO4oHF4mc4o/UpHe0MeAg+Hc5YN4PeDWDFO3RGV1MNaUrTx4C68lYzzJdYbIHpARu3mSq8rzpSgxjsKkd0c/G9TKFpppOVeUmEIUs2wHGEizkdptyxlkf/F75gd6lkbk2znpzeLb/jYUuJttWzUmHWlsB0KND3o384PDLN536ZTB1Gdoek1oSfdShkssRugSUH62p0untcnQU9NoiZd1GIFapG4k3tVfQXLCgCALYYYWrEYQqsW/0QTewOqXI8UUNSM3E0JJJ45XEOEflnUYeKhH35vhrD5hfCJJ0zz2Rwmzi9J4tAFzCIwhq/+Jd0fAAdrKcXA356l/z4Pw4i48pz5S2MN6L2AyiUpfyzo7rl58mFOE+veU8SdseYbkrMT81HYgy7WDEmwCebo2CEOixDBaWCx0Sb4PSnK3mLHxMqiwwMQ+w5oXgy0x5qsnmr4I33yupH6H/pQ/IzTyQBzjYz5y/3Th4qA8tE67uqiPtyWoxk
 7g+9AoII
 7ujv8aOK/yMJbL8rqGcmX7NEo7G6CAiKz61Y2lBFova3azy7FA+f9OE4uumw+ShBO/gyFI1s1sIvlgpKtZHsx8LgraQlrPYfhAG+iag+rSz7r/Mj7S2Un3Y7+MhD4ecHYgQL/LOc7+L8v6c34vrNtkD9ombxYTj1U5Q+rli39jTLDpmCWiV3P3mtVjK+goZowmY1ooxYoMLgdORoo10VmX/fHoXRK/xRjROp6ws/gqwQ5+i75BiYXK97KVdtCVinb2iAvAY0Gpu6fjIy14CfNTFksM5Fj1Pi64IOm2EgEQ0sttU0iFCvHmqnGD06oBM38XvqtnEP7dgZEphKAtgFzZ2BX63SUp/cSl9uyPvTn91SprVHMVqO74cnqFb2cDzIW4s3v797+ih+1Dk8jSlsGabV49P8n+kzejs0QWbfbxBYTceGELkqMVd5aYWsOQQkBggvUw6mhXahYEFPliC/zaKijo4FfhAWcv0SiExDkVfFzRjGdZMHU5ugZudcHz9pZ9QRR7HGjeWSdTpTWKjhK3ZJRNZEY4SqfUshxjLPIWNzIBLetnmTVBiTXqKnqE+Umg3oLTbPzcnYmkoAmPWFGCZdGbPrL0ga3l/8+dNpH7oWGuoCDIAWxPoGK0j8QhkN2LYXpizpqP7Ci+zIiZl9P9Iqxq+ZMG6JUc0VGcP/gGvgr4aiLiGURmQezqf12GT8o+oPw1ecOeldLSxyXQaXCC76XWRppQuGRYIHp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__do_fault() tries to avoid page table allocation in finish_fault() by
pre-allocating one if the PMD is empty.

However, it is no longer safe to assume that a page table found here
(thus avoiding pre-allocation) remains in place, since
retract_page_tables() no longer takes the mmap and VMA locks. If the
table is retracted, finish_fault() allocates one with the folio locked,
which can deadlock in reclaim.

If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
as we already do when pte_offset_map_lock() fails. The retry
preallocates the page table, so it only loops if the table is retracted
again every time.

Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- take Lorenzo's finish_fault() comment
- note at the __do_fault() preallocation that it is best-effort
  (Lorenzo)
- reword the changelog opener, mention the NOPAGE retry, drop the
  memcg v1 example (Lorenzo)

Changes in v2:
- return VM_FAULT_NOPAGE after trying do_set_pmd() (David)
- drop the ppc64 sentence, do_set_pmd() is handled on its own now

v2: https://lore.kernel.org/20261127091344.113688-4-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-3-azpijr@gmail.com

 mm/memory.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index aab038740a8c..4f4a11bca741 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5701,6 +5701,8 @@ static vm_fault_t __do_fault(struct vm_fault *vmf)
 	 *				folio_set_writeback(B)
 	 *				folio_unlock(B)
 	 *				# flush A, B to clear the writeback
+	 *
+	 * Best-effort: the page table can be retracted after this check.
 	 */
 	if (pmd_none(*vmf->pmd) && !vmf->prealloc_pte) {
 		vmf->prealloc_pte = pte_alloc_one(vma->vm_mm);
@@ -5997,10 +5999,14 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 				return ret;
 		}
 
-		if (vmf->prealloc_pte)
-			pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
-		else if (unlikely(pte_alloc(vma->vm_mm, vmf->pmd)))
-			return VM_FAULT_OOM;
+		/*
+		 * Page table retraction can happen after we decided there was
+		 * no need to prealloc and the folio is locked, so to avoid
+		 * deadlock against concurrent reclaim, just retry the fault.
+		 */
+		if (!vmf->prealloc_pte)
+			return VM_FAULT_NOPAGE;
+		pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
 	}
 
 	nr_pages = folio_nr_pages(folio);
-- 
2.56.1


