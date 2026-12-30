Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F389A606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjBlejPM
Received: by kanga.kvack.org (Postfix)
	id 142D76B05CE; Wed, 30 Dec 2026 14:46:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F3B36B05CF; Wed, 30 Dec 2026 14:46:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F24A56B05D0; Wed, 30 Dec 2026 14:46:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D202B6B05CE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:46:00 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 65B3740186
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:00 +0000 (UTC)
X-FDA: 85601680080.14.D1B7719
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id CE7A220010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:58 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZjBlejPM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659958;
	b=OxAqEn2ReyTXanNJ24KwpBJp3m572a4VBYinTCqA4kb7ckKdKOuELicEMBI80iVkhXU/b7
	OgtIcnRWvLihfOWxqLWtM55uwWGbRDu8CQcVkfh/cBN4oSTkKdv5krpJPZoKgKwABuO1eX
	X3hzEVQZsZGnTNXrvmelJqyDi+UHeyI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MT/eCxrBnELhuqrbarWGAGAZfGDnWN6U4JOl2wM6xVE=;
	b=7+GeTU57nBuqVk7BbcIt75zX5b+6R/UbKwnEWIIajv+6XsgTwlZD+c89MlXfPWNWJKgBBH
	oW3v56LbQSIlN2BA1BVqYzyDXSQ0xCohqQH4LcVatMYiw7TfuXb0/TgcoUp5DSRn7EZsOQ
	HKj5lmYlvTxqQNuYqrhiYqOyiSrHALw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZjBlejPM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C0EF612DA;
	Wed, 30 Dec 2026 19:45:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627861F000DA;
	Wed, 30 Dec 2026 19:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659958;
	bh=MT/eCxrBnELhuqrbarWGAGAZfGDnWN6U4JOl2wM6xVE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZjBlejPMmJ3tCGo9UwkVGX8CwJVTXiKukYq6RpFgSXI9vREvalOyjeUJITNgI6VrE
	 Imwzz29rQG2oKa3vnNkqRoEiWHtJClt7EzXB/APxuMvkpEbqgKivf15sMzKMc9VrRh
	 URA8m8C+R7ZI8iEoCZSH5DQ3Av4FtG+J8Mo686Zex/G/X3bHUFTEVxIrzZl5dB/APi
	 H5uznangacTiHOSAvVottMOISNiOiRTdLd9O8cBVVXkGJWjh2M/n16RgmaizenVebJ
	 oVBA6KZmakGXepED7ZumgLDjs75oQxQblvFoSa4kH3YwQ/1Xf6pLuhdaoYgzRs5NYr
	 15K6vEuvAvjzw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:32 +0200
Subject: [PATCH 18/39] mm/debug: move dump_vmg() to the VMA headers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-18-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: bpxbrq5t8g919a77qt7ipkdk58kypcfc
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CE7A220010
X-Rspamd-Server: rspam07
X-HE-Tag: 1798659958-20394
X-HE-Meta: U2FsdGVkX18Qu14cYBgxzIqJhY2cx+BGwS7jnofxhlQF5kHC/2QB4hxsRfJS3OL4vsjxT+gtmObuRmyTwSkh/IZFZ2+OccDjuGoNr9blQOs25OnOXMmnHZz+rXZLWM+xSQrCriIOXPLj1TYIkJGwT9QjnjRzPcSSibFrHf71t32Wn6BNv4ceoVwNSQgJl74uARg05aEf+elJkH8qwsitPcjG8wD276io9w/Vu1fFPSbLm2JhIpEIA/YVjicE5QsCtLgKLqql1Q+78c3xftXPNcCbCW6FcRYN0gZLknN6a0F9HTzgm5/sLMRyZNTTFMs+NDwXU/Nce1/9Hy7jZSeQE+ls06V7tQah2tRguZsLc6HA0IbKv5evU4HlvxX0JOv4f2xpBDPoN5yXdWO7p4S04eA4gfk7dSlSGYLOCWP6H68RR3e7tYhOv2AeCSbACCZBPr7fbhq1HlN/tMa+aWQt5u5FMPPXZ+Msv6aRPozmCmbIFhaWA67vlBocYpYyISDuocj0NG1BlbqpI8qTnvYeeqiIx2D8WgZHvLxe6aw0ihylJbo30FoxopsfD42PihMjQalVy72RcBbyPJ0Ud+GmQ9QVryMGyElrXvD4LmFVHHzezqfMcYk/1iB4t5DzWrnCraro99HMA6qgd10Eb/tBx9tm4NFqDlNnnE2HRGbKpePykrpi2zDJZaFpa+FdhOEeYODSSS6IrtzMvJYyQPZICzPMk3b7GY5vTLg9q28JnfpfL9Hsbiu7DniG8DbAKvWfnrYciHR9dT/eJqdc9XwbeQI4R77k+dEFJeTA7921J8+JEUsYwk/kmEXxf05bPHkD4Ol5mBn639xTY1MC8SzfsqvdTPOgjH9c97Uj5Nd5J7jkq1cxwY9E3b4KAuSmErd5LY8VZvPYCMAvRRQNAlY1S8XJ7TkvetR5JWiA+q+4StYFB+k24dBvEI3Vm8qMvWnRv6N3oVQIMAqHAuLZZWh
 PZ3IwsnR
 QGRSUnHcJiIJ3t7JmLT3HaxHuf/YwOYXE9pKCpPJX9UXg1fTrF9Gz9u7pVTOTBsAsfBiLtdJjSDRdGlRkDWw4tL17Lf530rGlnsjN6EXUEMrch2Jejaxr8EnLtVr9d8qPcrw69z9vQd1wBWYM5JoR5J+0R8eOIZgxKFCWpbije0ECnLWapZuw2mewysXTm8hdLJ0xSIr9ee9dsZCsXRkqAPnFkNPCgjVmAk8TIFqaJpc03KY2rpq/22g90y+QstOvr9u23yPFMw2Vtu7EPt8V9mn7Bi6T7RgSimd+BLol6NlzAQqko2CmdFqscMjCE082EvluFdzXR6qNFNg59BVUbToomk0Nj4wXSee2jRmBzhjFwnTDkvBoMNHTvw/0pwZvuLusfcspsXFxrLF1cIPXoICyX0BLZbJsbpf+NX1PeFnQa3QISZTTXG5kmplEjHciFRYxSDZd0g2RvHY72GEFT4BOXXdOwbTwksoizOIKASKvClQ2IUwcZx0YCeZIhECbonQ5VsB3k7mCiR3gI6RHPzCvxysZQczSN0kPeGqqYowuEf+ebdkm5auYvkGuZ3Kcd5x97v4q85sjK+jL8ct9Ki7HlQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only the VMA merge code calls dump_vmg(), via VM_WARN_ON_VMG().

Declare dump_vmg() with the VMA merge state in mm/vma.h.

Move the warning macro to mm/vma_internal.h, keeping both
CONFIG_DEBUG_VM variants.

The userspace VMA tests already supply their own macro.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/mmdebug.h | 12 ------------
 mm/vma.h                |  2 ++
 mm/vma_internal.h       | 14 ++++++++++++++
 3 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/include/linux/mmdebug.h b/include/linux/mmdebug.h
index ab60ffba08f5f..9b47622b8bc11 100644
--- a/include/linux/mmdebug.h
+++ b/include/linux/mmdebug.h
@@ -9,12 +9,10 @@ struct page;
 struct vm_area_struct;
 struct mm_struct;
 struct vma_iterator;
-struct vma_merge_struct;
 
 void dump_page(const struct page *page, const char *reason);
 void dump_vma(const struct vm_area_struct *vma);
 void dump_mm(const struct mm_struct *mm);
-void dump_vmg(const struct vma_merge_struct *vmg, const char *reason);
 void vma_iter_dump_tree(const struct vma_iterator *vmi);
 
 #ifdef CONFIG_DEBUG_VM
@@ -109,15 +107,6 @@ void vma_iter_dump_tree(const struct vma_iterator *vmi);
 	}								\
 	unlikely(__ret_warn_once);					\
 })
-#define VM_WARN_ON_VMG(cond, vmg)		({			\
-	int __ret_warn = !!(cond);					\
-									\
-	if (unlikely(__ret_warn)) {					\
-		dump_vmg(vmg, "VM_WARN_ON_VMG(" __stringify(cond)")");	\
-		WARN_ON(1);						\
-	}								\
-	unlikely(__ret_warn);						\
-})
 
 #define VM_WARN_ON(cond) (void)WARN_ON(cond)
 #define VM_WARN_ON_ONCE(cond) (void)WARN_ON_ONCE(cond)
@@ -137,7 +126,6 @@ void vma_iter_dump_tree(const struct vma_iterator *vmi);
 #define VM_WARN_ON_ONCE_FOLIO(cond, folio)  BUILD_BUG_ON_INVALID(cond)
 #define VM_WARN_ON_ONCE_MM(cond, mm)  BUILD_BUG_ON_INVALID(cond)
 #define VM_WARN_ON_ONCE_VMA(cond, vma)  BUILD_BUG_ON_INVALID(cond)
-#define VM_WARN_ON_VMG(cond, vmg)  BUILD_BUG_ON_INVALID(cond)
 #define VM_WARN_ONCE(cond, format...) BUILD_BUG_ON_INVALID(cond)
 #define VM_WARN(cond, format...) BUILD_BUG_ON_INVALID(cond)
 #endif /* CONFIG_DEBUG_VM */
diff --git a/mm/vma.h b/mm/vma.h
index 0dacecb7ba27e..f6168ad29490d 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -169,6 +169,8 @@ struct vma_merge_struct {
 
 };
 
+void dump_vmg(const struct vma_merge_struct *vmg, const char *reason);
+
 struct unmap_desc {
 	struct  ma_state *mas;        /* the maple state point to the first vma */
 	struct vm_area_struct *first; /* The first vma */
diff --git a/mm/vma_internal.h b/mm/vma_internal.h
index 4f73f0a4db796..e654babae135f 100644
--- a/mm/vma_internal.h
+++ b/mm/vma_internal.h
@@ -52,4 +52,18 @@
 
 #include "internal.h"
 
+#ifdef CONFIG_DEBUG_VM
+#define VM_WARN_ON_VMG(cond, vmg)		({			\
+	int __ret_warn = !!(cond);					\
+									\
+	if (unlikely(__ret_warn)) {					\
+		dump_vmg(vmg, "VM_WARN_ON_VMG(" __stringify(cond)")");	\
+		WARN_ON(1);						\
+	}								\
+	unlikely(__ret_warn);						\
+})
+#else
+#define VM_WARN_ON_VMG(cond, vmg)  BUILD_BUG_ON_INVALID(cond)
+#endif
+
 #endif	/* __MM_VMA_INTERNAL_H */

-- 
2.53.0


