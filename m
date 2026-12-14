Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51A6F606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BExw+wbz
Received: by kanga.kvack.org (Postfix)
	id 5E8EE6B05B6; Mon, 14 Dec 2026 11:07:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 572676B05B7; Mon, 14 Dec 2026 11:07:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 439536B05BA; Mon, 14 Dec 2026 11:07:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C7E1B6B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:07:31 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 25FC0160419
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:07:31 +0000 (UTC)
X-FDA: 85543068702.28.A164694
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf28.hostedemail.com (Postfix) with ESMTP id 695FFC0016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:07:29 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BExw+wbz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=gserdar734@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797264449;
	b=hjaCNovm+i4+Dp92aVCtdSiqAzW2Py3lRyQONo1Xgp+o/CzcdJrZDpNFgRG8pHCdZrWeDE
	hE0H86fzT9ucJW5PnqYw8WQeGFtbfMHH4TCeWoSiM2ChlZG5+41WyMBAvdoKkfAS/V6DK3
	/Ffe9Akn5qtcSotsOQEu2ADdfO35Xgc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797264449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ih/cCP1+njbXQiSwAcaXc26HgiepLKTu1cLy5HWGqWM=;
	b=w7TnW1uq2YiPamn9Wk4gI3CCHFofOeGx/hiojYDB/TSSpHK7awoU/qz4O2hkITgfSMGbkG
	OFe8pQUKEDD2YTIwYR0rA0nt9xkFNnRWBKEWihjPIGxsvO1fmF7BZNMa/yPP+0kp8bDsaZ
	qGOZmEBvgputT37f5Ay1FlUeKbOUvSQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BExw+wbz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of gserdar734@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=gserdar734@gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2122038f8f.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264448; x=1797869248; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ih/cCP1+njbXQiSwAcaXc26HgiepLKTu1cLy5HWGqWM=;
        b=BExw+wbztqQSQqjZyKRdLNqFEpCWXjWFOF1V40oFPq3WpZl+T4P2qnhcs1wfU6xzaN
         BMvkGSes0EUONS4xlOU14LQF0Hajd75HbFa1ZALHvJikWWpdffz18XslU6QRxOUXW0Vi
         zf9HJulPRdK3hLjEvvkjUBUFAVn3Wd4lw8V1i/jBJZLetfRbTBX7p3VYZ0R2A9+2pdUD
         aHb8mHaARGbI4dLxsDL2fzwIpdsLKiLPIUm6GPdCgSb6OWyEK44xJUfYLo3NsWkCeFRH
         i2pDDq7nwa/k/pbG5KG9VMZn/lSqCseb+GNAvc5e9GzOdzZ/AmTd3ekConjD/KkEVBsi
         eUmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264448; x=1797869248;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ih/cCP1+njbXQiSwAcaXc26HgiepLKTu1cLy5HWGqWM=;
        b=H0EMVuMrMSlyjoBJOarkd5gevipScoctvAIhNpMRTpwsZnTpuL4NfCoAWyh13MCELT
         bwgrS/jOztVIOSo9YR51fPj29Dwh6z+rLBhf6vqGR4AxlmcooBx2s/0MJRqqawMOpa+X
         sYAiynaQKlYSButlBTqy+VGlDeDd8ZBgq+c0i/YidFCqZUA7LbQCwWT7tv2nf7cKYSJQ
         JoC9WDf1E6fw1gzxUhas5Bh4II/Fo5on4w3+plFl8mcZ0NQma+HbtwBXbn81yY5PH7X8
         QKjgvyCiWOLxbmSmW8Lo+TLXtZ/vUlVObCSvO+zIE2wi7el0chNRV/JIoL72FL1qs3to
         1Scg==
X-Gm-Message-State: AB4q+uEgqhO7FNeMzonznFktUgD34CivX0YDBoHCDoMhMItNvUbaFrCI
	cr+qbrLAAFh+b/rZpc0PnILBwSGwkPH2jX1RJaZVzr4nnvHUxmoslyuo
X-Gm-Gg: AZFdTZeeVYp0WLpSp6SenAdAaEWjF5XhdmmGtZeQaStNyqil7seWXvhXS+4g98sG+Gu
	uaolzZPl3qrdAo9fUWn2z2XOO1ui2iwxNIUPYmzb0tsV69UfuFooBSb4VfMGG6BHG3R5Fb2ukV0
	VCbbZVfucZQVYiMR6Th8jKR4uiMYAYVPugH6gojv4xEiUPxA6W7v+YNzrwx1zxlBwbviT4odWK3
	1Y+4PIjE2t+OMEoP2+Oy/9nhN1OdJh5SaZo2q3t1g7hNRCA8ssNDTNthF5qbnntU0oL6Xt3wrR6
	gfPeNwvnbO0WZw41leeuJFD5JIC5qALVkTeOSLgXFvwIT+QKhofldpsWYAWbatAasXXzoZTb+vC
	V9A94pQdBuRq3ysiBJ5RHjmZefGDPswX8JFcispPNcv3vvby2S3BchdSf5uj9w8GuOnJ2/Q8rN9
	XfwswRo7dNYjMj3rJJpVMpkvpiiPMc7YVU0WWVexRMjizXv2U+lLLNOFqxsSv2QNqeL06TpipmN
	8QUk9B16BPx3NEj/sc8j7VcAkQHnLyEK9puig3gpcGCyXF5kPLS8Nh+pxz6ic+98WVhC3H8yGD7
	Qx6Dfn38JafVdM1hp1LOOmh61QRt2TSubQ==
X-Received: by 2002:a05:6000:2dc9:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4e5587fc6d6mr11304979f8f.37.1797264447674;
        Mon, 14 Dec 2026 08:07:27 -0800 (PST)
Received: from cachyos-x8664 ([2a02:e0:e207:4b00:f195:ca02:644d:a7a1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm11126567f8f.16.2026.12.14.08.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:07:27 -0800 (PST)
From: =?UTF-8?q?Yusuf=20G=C3=B6deo=C4=9Flu?= <gserdar734@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>
Cc: linux-mm@kvack.org,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	=?UTF-8?q?Yusuf=20G=C3=B6deo=C4=9Flu?= <gserdar734@gmail.com>
Subject: [PATCH] mm: vma: split only the boundary huge leaf in __split_vma()
Date: Mon, 14 Dec 2026 19:07:09 +0300
Message-ID: <20261214160709.347134-1-gserdar734@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: b47ah6pz47urewineobc5nngrpbpkz7s
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 695FFC0016
X-HE-Tag: 1797264449-933263
X-HE-Meta: U2FsdGVkX1/CDZpITpUVuKAGeM+vPH1kG4thMVcGg8MdtZ7nPaju6z0t/MyHyDYn9TrLLuILdMeel3JftgKzVooZCdwVI+UQVVnHCXBFSrO6yZnNq0lVPKCUUby1FPodK4Fwny8F9ou8SjBwvUqKSOlNzY+An0NS8887PPHEGRN6pYbMm8aiPkWCB6EUr9jC2BBa4Fsz8dhKPuP26VASb7Wk4XxMJD5utHjR6dZkxBGXnEGFFUemVTL7FlsyZfDwg+RAfoiPDwjcinqR5TohFlsQqkbb9T1nh2lvcV5zBkBuZvCKR0KqNTZixzuFO0P5YGUwKBy9UtbARlw+mpnteTwnebT/9mi33QXFAZNXVEOboRrCW2BunipqWCjiaVfGboWG8jDt1w2IUb9+6SG6+sEzk1MHH230hYNfcKkQo9IvA6Q6UJBKQ74t/v8vjPlX9q539UmnpCxc555IBP5c3HB8UAfj+eONbn9fOeDa56KisuqWGhmdrHSHSU9GIy5hx3UgZh3QD8rOv5N6nk3mHKHIwi1xqTqudL65Jpz0VLHZppOk9VONZ+NxtgBQEJxJnxlNtOXF32zN8N3i0X9n5jmP9Ds95CMhCWKd90cBbPTSK894hvu+vqXvjAX9YKzeHbyN7bbPhI7HDSPyg2uR/O0W0MDMSkKNeveDAl98wkeKg2y4d5gLHziA/YS/l9U5sgcDpFdbNbMqfdLB1aoJ3qmSCx8pHwUyJItHFAITxwZj9pwGvUY5kGRSf58p6fYoMHRGIwAzkP0EPAXShvrpskDLFCzRj/jWzsro28U5AddHMYJ17dk+0xcea1uD3pln5h9JOiI574aopERt3h2W41K981XACb2ihfENb5VdEEZBxzKEmmdKt5VsHVIL1MZpAwLHhPlk6/2JPGbMpeD8GmigODKt9B7vygsX/PADyRTdxkoL09GFSFB5/z4FlmaF8OSEH6DFqWjFz/bwqUP
 20myVwe5
 R4ZtPqAptE4VN27E/xysog7OXYyhLIrq9UmjYLIEP9xqyRExyNkzyVSrj2lkkWOxM+Q5yMmW9evFJ4ZoH3l6JiUDmnFWifyobPIUjP10VlZiFBHAsyYVCeKkhg18aKUu0qK0VpQ9yiR4HS44J7sc4CGkOidavaZRM3C1MPmsBXwtv6cwWErAjOMof8EpzZ7EiRkz3i49v+Smy+yrO8oUgcbK7542Zfwi+EzWd8232BXpSefSXtARf8j3AD3m346j0RiaT6Z4VHIuBaRGAIckOUUc9XY8NomcAfYxgrvscN1tJH5113L3rObAUxeWCA1/5w03bnTtY451gBd/iZgDsyGZ7abPR1wOUGgtpluKNsDhKH2scuELb6OaeDS5OEMvA15emhHl9vpWQKrzdCVPR8GawSlcE0PdX5pg8inb9zAf6RV2Pb0P/b+8Lzy8XVKlc3pX/dlZr6cYhFDGKQCM/Z5Po6MB5hunUCJoAYSIpEbThoKcNXEm6zrKdpFApIR5qmf8kyQYIUvSrzulHu/qETZu2thCttAz7ZVkdTi47GArB3HASm9/OG76mIBqzf+QzoUViFKQuCHh2gaO+WRlXcMnrxUJYRnv7FkjsX64SUefGZxqNN16aJRl6X4/DfIE9JFIJMltTMa0D5U2Tvvs9cErRn+YIzesISk1E1vl2CHlQhnQYsuQu2mGNab5MknwTjB2ZFEnB8VWVz2C89MvZgjAuBeYauZ9x+HAScDvyeSMWVhlI4/U5MGbRBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__split_vma() only splits at addr, so calling vma_adjust_trans_huge()
unnecessarily checks vma->vm_start as well. Rename split_huge_leaf() to
vma_split_huge_leaf() and call it directly for addr.

Signed-off-by: Yusuf Gödeoğlu <gserdar734@gmail.com>
---
 mm/huge_memory.c | 9 ++++-----
 mm/vma.c         | 2 +-
 mm/vma.h         | 9 +++++++++
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a9..01dc8ca88 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3567,8 +3567,7 @@ static bool pmd_split_required(const struct vm_area_struct *vma,
 			    ALIGN(address, HPAGE_PMD_SIZE));
 }
 
-static void split_huge_leaf(struct vm_area_struct *vma,
-		unsigned long address)
+void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long address)
 {
 	const bool split_pud = pud_split_required(vma, address);
 	const bool split_pmd = pmd_split_required(vma, address);
@@ -3608,14 +3607,14 @@ void vma_adjust_trans_huge(struct vm_area_struct *vma,
 			   struct vm_area_struct *next)
 {
 	/* Check if we need to split start first. */
-	split_huge_leaf(vma, start);
+	vma_split_huge_leaf(vma, start);
 
 	/* Check if we need to split end next. */
-	split_huge_leaf(vma, end);
+	vma_split_huge_leaf(vma, end);
 
 	/* If we're incrementing next->vm_start, we might need to split it. */
 	if (next)
-		split_huge_leaf(next, end);
+		vma_split_huge_leaf(next, end);
 }
 
 /*
diff --git a/mm/vma.c b/mm/vma.c
index c82e9306b..eca95238a 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -588,7 +588,7 @@ __split_vma(struct vma_iterator *vmi, struct vm_area_struct *vma,
 	 * Get rid of huge pages and shared page tables straddling the split
 	 * boundary.
 	 */
-	vma_adjust_trans_huge(vma, vma->vm_start, addr, NULL);
+	vma_split_huge_leaf(vma, addr);
 	if (vma_is_hugetlb(vma))
 		hugetlb_split(vma, addr);
 
diff --git a/mm/vma.h b/mm/vma.h
index 3fc3b47a9..1cfce0760 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -589,6 +589,15 @@ int split_vma(struct vma_iterator *vmi, struct vm_area_struct *vma,
 	      unsigned long addr, int new_below);
 #endif
 
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE
+void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long address);
+#else
+static inline void vma_split_huge_leaf(struct vm_area_struct *vma,
+				      unsigned long address)
+{
+}
+#endif
+
 static inline bool vma_wants_manual_pte_write_upgrade(struct vm_area_struct *vma)
 {
 	/*
-- 
2.56.1


