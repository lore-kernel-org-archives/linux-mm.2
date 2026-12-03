Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D19B60A2607
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quDA6PaH
Received: by kanga.kvack.org (Postfix)
	id 0BDFD6B05B9; Thu,  3 Dec 2026 17:00:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 095E36B05BA; Thu,  3 Dec 2026 17:00:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E78EB6B05BB; Thu,  3 Dec 2026 17:00:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B1F5E6B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:28 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9B29FA726A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:27 +0000 (UTC)
X-FDA: 85504041294.13.1C771C7
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf02.hostedemail.com (Postfix) with ESMTP id CF56180013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:25 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=quDA6PaH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.173 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335225;
	b=whPx94gTisN8Y7nxrKbRP8usHzsOqUWf+Z7g9QnpBkZROXPc/NrSj++pr3LA7jLbZwSwUB
	aKgcASDP3v+BIHgsbrZ0jUCU/d9U3PmJxOx4jQrySrro6mrSKmydhyu8xJVqQgGMqWY2W8
	GyvyvIIstmtfaj905UjxxX8VLoLwu7I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tgEFLLKda8KoAA4WLRXHKZ3ICOkv1pZahiwwTAQfRO4=;
	b=7G1TsHSIMmM8mKB41AVnqvC2+ImCEe+w6gCSw9mjiqGL/NFsurQpmv3hPftcrhJABTUmEW
	9N+xcMLryRpRX1SK1luhye8/L5lH3pslnxHpgPZQuLUdDEP1V6vbAiOqeUl4Emcmd/gyoW
	JsTCi93pLZqD1h5RIu7dZECeq2ayFtM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=quDA6PaH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.173 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d26094beso2593167b3.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335225; x=1796940025; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgEFLLKda8KoAA4WLRXHKZ3ICOkv1pZahiwwTAQfRO4=;
        b=quDA6PaHFdCGRHSdiln3JPMg6Hh4go+mz9w6wS0Y+q+wgVJmda9/MnSgGY/+IB4MWz
         QPygSnpMzwkyI14aXe53lYYAsI1EN1xVjRWTcXoEGZG8g4ShOvQTcUC6XP1sss+79JV3
         iMy18mtbp/ob2xIE4ObQbZPtOvdASBevn1U2estGHvz2+2YfL03bHQaR2zQsiS/fRs6g
         cqX5h7O4xE0n3W/5q9bano8p+cj72NA1rrZHNv9WkFb/gg+PE+z9eQ8Ao1cpeCHxkXaT
         JEit8+nOQtKvI9P59ZB/QaQqrHQ0tx5Hbln6sSJl+zxvp83TJWbLIPeoXG7ke7MFnhUy
         9aKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335225; x=1796940025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgEFLLKda8KoAA4WLRXHKZ3ICOkv1pZahiwwTAQfRO4=;
        b=XXlHyWl7ab4Q24ntJYobm9dsOVzlwFGk1BL3awk2CDNhjt574ShRnIkR/rXnOzDo6d
         pJ9Eo5rPzDT4XOKv2oHbQUJWl6unpeA65jZZtLnqa7I2gdvu1VnUjVt5HDLSyc1S9pmM
         6eXJpVA6IbWu8PQRsvcInvag1UK18Dh1ERRTDR+3lztwJW+EVIwzE264OxQyBKucCXCO
         H/DhICxwoONy3vT2fjqC+Weqnna2SmpOmISvvVRoNshPwwMfSYtig7gXiD17Qf34EVWg
         4ZtMY75qqKPfXLJoN2qdbLrMimehKDVG7Q55aDKlfJlPfJb6J56p26nbaCG3kkGM7ofz
         2y/w==
X-Gm-Message-State: APuU4Z87K65tUKu6qgjWsjwU0JZCc0Xfq6wNlRmlgoTU7WSxBzgMuCG6
	DXwZRX0XFQzAFJVYPGg4lKD3kgQski9QBN4ng7mGnjw/KYpP4w76gpOXdczX3OIJ
X-Gm-Gg: AZFdTZcYPaCVbPJhq8RhkAv+VthBC3vKkRiL6Iq1Zmb8ZkcbWo7ltkuBGtT8VE5KSOv
	LNlNJ571wwKe/k+BPhWurEwu8RzdNBzUi87kyyrNI3swYl19PFp+vrSf1mzpe8ljvWO3f8ZwFU9
	PKlkY3231eETymz/i2P9kj8ABxUn5VreMJitMfowWA7LbaJurCvQBQJvnHK8XeZtWLVBrjdjI9a
	7GxZ+0mzWF7ZD1tDRatWrFPR9+kZIUBQgb7i8SEPGCoJ8ekj2UvoESdsIDvxAW699f+NtuPiuVY
	DFOOhHQMXhXgzrydK+ZTJXZCPAoBPy66b+6xCGEh19DS1q0p/jnDrNCFnikBQixNiNqHFTuqHN1
	ZjkYdElipxvK2s3oS4VG+U22pSTnG9x+iBIlar/iDoVRa/EwNRIgrsE93mRiep7kgannRw+78DW
	/KsM028Rc6TlmunXmSRkqLvpJ/B6nvvIlvrWpHsB6hFB9uLjgQI1YeMO5lhNRGLCL/C1CDav3w4
	MMyR442QjgvDeiX8XUspm/cSsIZrCePLO9saAyhh5glQH0yQdtCHmbH5atdDTK6979keDkAFWlU
	wjy+Kmgc+g5lTtWpFr0xT6W77soV8IzmFqF5CAw0XQX+CidB5leKb9D40a5zTiMiMfP9vitR1zA
	C0Ctsx7JZGO9rYwoCxdwYYFdJsTPf/Xl9tp03jQ==
X-Received: by 2002:a05:690c:4cb5:b0:8b4:ce27:9938 with SMTP id 00721157ae682-8b659db8f50mr1680567b3.1.1796335224678;
        Thu, 03 Dec 2026 14:00:24 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:48::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df8d33sm971797b3.39.2026.12.03.14.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:24 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 07/20] mm/swap: prepare physical swapoff for virtual backing
Date: Thu,  3 Dec 2026 13:59:57 -0800
Message-ID: <20261203220010.1302207-8-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: CF56180013
X-Stat-Signature: kg4my5cykiruu9o34qz957e74jyhq8z4
X-Rspam-User:
X-HE-Tag: 1796335225-655468
X-HE-Meta: U2FsdGVkX18VU2ryXUAkH7J0BtSHFg31fRCtrRVPNw3iK5y21SZ0K+435fYB/0HCI6UwO20oBJ8cNBWmGNpNDSQB3x9qdZlIVhD0WAFIW6gv6yPpmE97Fq1e3NdEQTMreguNLNoni7GBpUQoKXeNAyHcLquLp4Dlxch5HNpfFUraSXXluiwwhDlIEjW6+1lQT+xr+mSvGWddG7x1aMWkxYUvDb6z8/gFHw4uaYc0tie2hkwx+GALamy/MfP8JLcYiPa9OE3XiKSzKYTb0+SipN5dFQboOUi7qMNbWWvqLi0OZFWdDNupT4TbJzxfB6WAQH9HAlZFUmd/9Z9yvO6mGpxRv4DLtneXWV/qQAu7v9/G3HZ49T1d5xsvxGnuZxGqQrwSnzB7F8H9tDLjln3SS1R/ox5hVB6vgODPXLzbyKvejeFUI9vzy6fXlJEteNJ1DDvvLzsLfJGNAlVKc3F4FZpETx5gvTVli2+x9FbsAKHxTaZhYUomdzTJ0x5pv7xLSHzNQ2/RZKXXrjfzAMW8irCip5OYkDkp/i6kcibQ2xFaGloz2DslWpvIWjiXCPWq7vEAKwr1B3UnOmXU4I8pTzL9YcV+XyN/3uIqIZ1ELgSXOK5YBt6wr7eP1S+ooSASAnH91OwsJf7O6tHf9aDAHNyBIp/OfAPVTAyOd/2OHkYyOyvi2y1kWYVn+NRAbo4TaLYvBYjNCTfL++TwCGXij+JjjqLGC5/bdKrhWFLg9MF3dywCZ8ahkjgwYZK4beAwSLF9WkW32SBVVLVTxXrYRkC27xhPxmGutsGWqW60TCUM+TPBEH2i5IVoX6JAULXZBl87AwikiLv2yOoUpF/kH9LlH8hskylnDPdPLaMvoLCaJh/ww/mPPNl8ifs/rTHGJ0i+KrMLZBWfWoc6h2jYLOax7090K9/eVIVVCfxMfGVSjVwEvbV377JXyuR1PHHX22Giv2nKe8EexIUK41r
 bXP+8hwB
 rsgu738CdWADqVTAs/qTEub3AFTp2NroZmjycenx9XarXk4oRHUbR5Y2QTciGGl2VgRdQ4s0V4N3m18pYlbgZzm28qmZ/fzg7oMb02QNxJpdnUAZYVdKvuLq69uR+J4RvGu/BAPgeR0RIQmqd6ZHEIEaZwN2aW4emFLqiyZz3b8ANlkGEUIrd3sURBMsdFLMEgGHB6KviKsHJttS5a3uz9MhxWiZR3hGUBw7Qi7xWy5m7798CivA2jde/asQFrpuYeW/9Caqr8sqfEzP1RVDarwOS6Lat0H9g95aRVSzOHh31ajF1qhQmAjkTn6WMGosRFpMDgoO+HnGeU9sCzczXsOO0Z8paaYQLIJWu/zXfJpfJ7Ax1VHekY+iLNPnWbyuVUILHkGXYwtys0yI7bC/TFVYTIVx2VycUWZnJdNr2xgSfP6cR4Fdeb53RwcqPZ2Z18IYWRicLvs/dSfJhu76ZlzjjAeyCIdCBcv8MZOOnlVRw6pthkfjv24Tw+4A75/cVoPdfX6s+Yc0dD5hzxTzOs5dDd4b4tbwgKfnb2hoQHCozGAae3O/bsN3XRtRxcO8nO2z/x1efB2pP83HXKp6Do0Xgokbe/E5vBJgGwKa/5Vzy4AewN5YHwt8jOcaTduFE2R/KbJHpCOyZOMUU3aeUyaNSyKUPVWOze23eTYv1ih8+F8vkioGwK3Ue7Hp7v0USH9w4IYlqUDKh7SFchcDL/OxueNp6o2M08+K5z0wqoIJdKWs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Physical swapoff matches the swap type in PTEs and shmem entries. That
match misses virtual entries, whose type stays unchanged when their
physical backing changes.

Match the physical device through the vtable and resolve physical
reverse maps to their virtual entry during the cache walk. Recheck
backing under the folio lock before installing data or freeing slots.
Use order-0 allocations for fresh virtual reads during unuse.

Read shmem entries and their order together under the XArray lock so
collapse cannot give the scan mismatched values. Prepare these consumers
before the physical backend publishes reverse maps, ensuring swapoff
can find the entries backed by the device being removed.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/shmem.c      | 67 ++++++++++++++++++++++++++++++++++++--------
 mm/swap.h       |  6 ++++
 mm/swap_table.h | 39 +++++++++++++++++++++++---
 mm/swapfile.c   | 74 +++++++++++++++++++++++++++++++++++++++++++------
 4 files changed, 162 insertions(+), 24 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 344f7edf5e15..5d6807518474 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -87,6 +87,7 @@ static struct vfsmount *shm_mnt __ro_after_init;
 #include <linux/uaccess.h>
 
 #include "internal.h"
+#include "vswap.h"
 
 #define VM_ACCT(size)    (PAGE_ALIGN(size) >> PAGE_SHIFT)
 
@@ -161,7 +162,8 @@ static unsigned long shmem_default_max_inodes(void)
 
 static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 			struct folio **foliop, enum sgp_type sgp, gfp_t gfp,
-			struct vm_fault *vmf, vm_fault_t *fault_type);
+			struct vm_fault *vmf, vm_fault_t *fault_type,
+			int swapoff_type);
 
 static inline struct shmem_sb_info *SHMEM_SB(struct super_block *sb)
 {
@@ -1347,7 +1349,8 @@ static struct folio *shmem_get_partial_folio(struct inode *inode, pgoff_t index)
 	 * Truncation can look up a large swap entry at or beyond i_size.
 	 * Swap it in directly to bypass the size check in shmem_get_folio().
 	 */
-	if (shmem_swapin_folio(inode, index, &folio, SGP_READ, gfp, NULL, NULL) == -EEXIST)
+	if (shmem_swapin_folio(inode, index, &folio, SGP_READ, gfp,
+			       NULL, NULL, -1) == -EEXIST)
 		goto retry;
 	return folio;
 }
@@ -1710,6 +1713,24 @@ static void shmem_evict_inode(struct inode *inode)
 #endif
 }
 
+static bool shmem_find_swapoff_entry(swp_entry_t entry, pgoff_t *index,
+				    unsigned int order, unsigned int type)
+{
+	unsigned long nr = 1UL << order;
+	unsigned long off = *index & (nr - 1);
+
+	if (!softleaf_is_swap(entry))
+		return false;
+	entry.val += off;
+	for (; off < nr; off++, entry.val++) {
+		if (swap_entry_is_backed_by(entry, type)) {
+			*index = round_down(*index, nr) + off;
+			return true;
+		}
+	}
+	return false;
+}
+
 static unsigned int shmem_find_swap_entries(struct address_space *mapping,
 				pgoff_t start, struct folio_batch *fbatch,
 				pgoff_t *indices, unsigned int type)
@@ -1717,6 +1738,8 @@ static unsigned int shmem_find_swap_entries(struct address_space *mapping,
 	XA_STATE(xas, &mapping->i_pages, start);
 	struct folio *folio;
 	swp_entry_t entry;
+	pgoff_t index;
+	unsigned int order;
 
 	rcu_read_lock();
 	xas_for_each(&xas, folio, ULONG_MAX) {
@@ -1726,15 +1749,27 @@ static unsigned int shmem_find_swap_entries(struct address_space *mapping,
 		if (!xa_is_value(folio))
 			continue;
 
+		/* A concurrent collapse can change both the value and its order. */
+		xas_lock_irq(&xas);
+		xas_set(&xas, xas.xa_index);
+		folio = xas_load(&xas);
+		if (!xa_is_value(folio)) {
+			xas_unlock_irq(&xas);
+			continue;
+		}
 		entry = radix_to_swp_entry(folio);
+		index = xas.xa_index;
+		order = xas_get_order(&xas);
+		xas_unlock_irq(&xas);
 		/*
 		 * swapin error entries can be found in the mapping. But they're
 		 * deliberately ignored here as we've done everything we can do.
 		 */
-		if (swp_type(entry) != type)
+		if (!shmem_find_swapoff_entry(entry, &index,
+					      order, type))
 			continue;
 
-		indices[folio_batch_count(fbatch)] = xas.xa_index;
+		indices[folio_batch_count(fbatch)] = index;
 		if (!folio_batch_add(fbatch, folio))
 			break;
 
@@ -1753,7 +1788,7 @@ static unsigned int shmem_find_swap_entries(struct address_space *mapping,
  * of pages swapped in, or the error in case of failure.
  */
 static int shmem_unuse_swap_entries(struct inode *inode,
-		struct folio_batch *fbatch, pgoff_t *indices)
+		struct folio_batch *fbatch, pgoff_t *indices, unsigned int type)
 {
 	int i = 0;
 	int ret = 0;
@@ -1764,7 +1799,7 @@ static int shmem_unuse_swap_entries(struct inode *inode,
 		struct folio *folio = fbatch->folios[i];
 
 		error = shmem_swapin_folio(inode, indices[i], &folio, SGP_CACHE,
-					mapping_gfp_mask(mapping), NULL, NULL);
+					mapping_gfp_mask(mapping), NULL, NULL, type);
 		if (error == 0) {
 			folio_unlock(folio);
 			folio_put(folio);
@@ -1796,7 +1831,7 @@ static int shmem_unuse_inode(struct inode *inode, unsigned int type)
 			break;
 		}
 
-		ret = shmem_unuse_swap_entries(inode, &fbatch, indices);
+		ret = shmem_unuse_swap_entries(inode, &fbatch, indices, type);
 		if (ret < 0)
 			break;
 
@@ -2527,18 +2562,19 @@ static int shmem_split_large_entry(struct inode *inode, pgoff_t index,
 static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 			     struct folio **foliop, enum sgp_type sgp,
 			     gfp_t gfp, struct vm_fault *vmf,
-			     vm_fault_t *fault_type)
+			     vm_fault_t *fault_type, int swapoff_type)
 {
 	struct address_space *mapping = inode->i_mapping;
 	struct vm_area_struct *vma = vmf ? vmf->vma : NULL;
 	struct mm_struct *fault_mm = vmf ? vmf->vma->vm_mm : NULL;
 	struct shmem_inode_info *info = SHMEM_I(inode);
-	swp_entry_t swap;
+	swp_entry_t swap, target_swap;
 	softleaf_t index_entry;
 	struct swap_info_struct *si;
 	struct folio *folio = NULL;
 	int error, nr_pages, order;
 	pgoff_t offset;
+	bool vswap_unuse;
 
 	VM_BUG_ON(!*foliop || !xa_is_value(*foliop));
 	index_entry = radix_to_swp_entry(*foliop);
@@ -2566,14 +2602,16 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 		offset = index - round_down(index, 1 << order);
 		swap = swp_entry(swp_type(swap), swp_offset(swap) + offset);
 	}
+	target_swap = swap;
+	vswap_unuse = swapoff_type >= 0 && swap_is_vswap(si);
 
 	/* Look it up and read it in.. */
 	folio = swap_cache_get_folio(swap);
 	if (!folio) {
-		if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
+		if (vswap_unuse || data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
 			/* Direct swapin skipping swap cache & readahead */
 			folio = shmem_swap_alloc_folio(inode, vmf, index,
-						       swap, order, gfp);
+						       swap, vswap_unuse ? 0 : order, gfp);
 		} else {
 			/* Cached swapin only supports order 0 folio */
 			folio = shmem_swapin_cluster(swap, gfp, info, index);
@@ -2648,6 +2686,11 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 		goto failed;
 	}
 	folio_wait_writeback(folio);
+	if (swapoff_type >= 0 &&
+	    !swap_entry_is_backed_by(target_swap, swapoff_type)) {
+		error = -EEXIST;
+		goto unlock;
+	}
 
 	/*
 	 * Some architectures may have to restore extra metadata to the
@@ -2748,7 +2791,7 @@ static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
 
 	if (xa_is_value(folio)) {
 		error = shmem_swapin_folio(inode, index, &folio,
-					   sgp, gfp, vmf, fault_type);
+					   sgp, gfp, vmf, fault_type, -1);
 		if (error == -EEXIST)
 			goto repeat;
 
diff --git a/mm/swap.h b/mm/swap.h
index 7b9a65232d19..018250b814bb 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -309,6 +309,7 @@ extern int swap_retry_table_alloc(swp_entry_t entry, gfp_t gfp);
 int folio_alloc_swap(struct folio *folio);
 int folio_dup_swap(struct folio *folio, struct page *page);
 void folio_put_swap(struct folio *folio, struct page *page);
+bool swap_entry_is_backed_by(swp_entry_t entry, unsigned int type);
 
 /* For internal use */
 extern void __swap_cluster_free_entries(struct swap_info_struct *si,
@@ -460,6 +461,11 @@ static inline int folio_alloc_swap(struct folio *folio)
 	return -EINVAL;
 }
 
+static inline bool swap_entry_is_backed_by(swp_entry_t entry, unsigned int type)
+{
+	return false;
+}
+
 static inline int folio_dup_swap(struct folio *folio, struct page *page)
 {
 	return -EINVAL;
diff --git a/mm/swap_table.h b/mm/swap_table.h
index 9c9e3cd3b37e..36b17f03bd9b 100644
--- a/mm/swap_table.h
+++ b/mm/swap_table.h
@@ -4,6 +4,7 @@
 
 #include <linux/rcupdate.h>
 #include <linux/atomic.h>
+#include <linux/swapops.h>
 #include "swap.h"
 
 extern struct swap_info_struct *vswap_si;
@@ -30,7 +31,7 @@ struct swap_memcg_table {
  * NULL:     |---------------- 0 ---------------| - Free slot
  * Shadow:   |SWAP_COUNT|Z|---- SHADOW_VAL ---|1| - Swapped out slot
  * PFN:      |SWAP_COUNT|Z|------ PFN -------|10| - Cached slot
- * Pointer:  |----------- Pointer ----------|100| - (Unused)
+ * Vswap:    |-------- vswap offset --------|100| - vswap rmap
  * Bad:      |------------- 1 -------------|1000| - Bad slot
  * HIB:      |    0     |------- 1 -------|10000| - Hibernation slot
  *
@@ -52,9 +53,8 @@ struct swap_memcg_table {
  * - PFN: Swap slot is in use, and cached. Memcg info is recorded on the page
  *   struct.
  *
- * - Pointer: Unused yet. `0b100` is reserved for potential pointer usage
- *   because only the lower three bits can be used as a marker for 8 bytes
- *   aligned pointers.
+ * - Vswap: Reverse map from a physical slot to the vswap entry that owns
+ *   it. See the layout below.
  *
  * - Bad: Swap slot is reserved, protects swap header or holes on swap devices.
  *
@@ -407,4 +407,35 @@ static inline unsigned short __swap_cgroup_clear(struct swap_cluster_info *ci,
 }
 #endif
 
+/*
+ * Vswap-tagged swap table entry: rmap for vswap-backing physical slots.
+ *
+ * On physical clusters, a Vswap-tagged entry stores the offset of the
+ * vswap entry that owns this physical slot (the reverse map). Only the
+ * offset is stored; the swap type is implicit (always vswap_si->type,
+ * since there is exactly one vswap device).
+ *
+ *   Vswap:    |---- vswap offset ----|100|
+ */
+#define SWP_TB_VSWAP_MARK_BITS	3
+#define SWP_TB_VSWAP_MARK	0b100UL
+#define SWP_TB_VSWAP_MARK_MASK	((1UL << SWP_TB_VSWAP_MARK_BITS) - 1)
+#define SWP_RMAP_ENTRY_MASK	(~SWP_TB_VSWAP_MARK_MASK)
+
+static inline bool swp_tb_is_vswap(unsigned long swp_tb)
+{
+	return (swp_tb & SWP_TB_VSWAP_MARK_MASK) == SWP_TB_VSWAP_MARK;
+}
+
+#ifdef CONFIG_SWAP
+static inline swp_entry_t swp_tb_vswap_to_swp_entry(unsigned long swp_tb)
+{
+	unsigned long offset;
+
+	VM_WARN_ON(!swp_tb_is_vswap(swp_tb));
+	offset = (swp_tb & SWP_RMAP_ENTRY_MASK) >> SWP_TB_VSWAP_MARK_BITS;
+	return swp_entry(vswap_si->type, offset);
+}
+#endif
+
 #endif
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d9e8c9365c44..6933e069bd2e 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2807,13 +2807,36 @@ static inline int pte_same_as_swp(pte_t pte, pte_t swp_pte)
 	return pte_same(pte_swp_clear_flags(pte), swp_pte);
 }
 
+bool swap_entry_is_backed_by(swp_entry_t entry, unsigned int type)
+{
+	struct swap_info_struct *si;
+	swp_entry_t phys;
+	bool match = false;
+
+	if (!softleaf_is_swap(entry))
+		return false;
+	/* Direct entries retain their physical slots while zswapped. */
+	if (swp_type(entry) == type)
+		return true;
+	si = get_swap_device(entry);
+	if (IS_ERR_OR_NULL(si))
+		return false;
+	if (swap_is_vswap(si)) {
+		phys = vswap_to_phys(entry);
+		match = phys.val && swp_type(phys) == type;
+	}
+	put_swap_device(si);
+	return match;
+}
+
 /*
  * No need to decide whether this PTE shares the swap entry with others,
  * just let do_wp_page work it out if a write is requested later - to
  * force COW, vm_page_prot omits write permission from any private vma.
  */
 static int unuse_pte(struct vm_area_struct *vma, pmd_t *pmd,
-		unsigned long addr, swp_entry_t entry, struct folio *folio)
+		unsigned long addr, swp_entry_t entry, struct folio *folio,
+		unsigned int type)
 {
 	struct page *page;
 	struct folio *swapcache;
@@ -2826,14 +2849,16 @@ static int unuse_pte(struct vm_area_struct *vma, pmd_t *pmd,
 	 * If the folio is removed from swap cache by others, continue to
 	 * unuse other PTEs. try_to_unuse may try again if we missed this one.
 	 */
-	if (!folio_matches_swap_entry(folio, entry))
+	if (!folio_matches_swap_entry(folio, entry) ||
+	    !swap_entry_is_backed_by(entry, type))
 		return 0;
 
 	/*
 	 * A large folio that a fault didn't map can't be mapped one PTE at a
 	 * time here, so drop it and swap in small folios instead.
 	 */
-	if (unlikely(!swap_cache_folio_mappable(folio, 1))) {
+	if (unlikely(!is_vswap_entry(entry) &&
+		     !swap_cache_folio_mappable(folio, 1))) {
 		swap_cache_del_folio(folio);
 		return 0;
 	}
@@ -2875,6 +2900,18 @@ static int unuse_pte(struct vm_area_struct *vma, pmd_t *pmd,
 		goto setpte;
 	}
 
+	if (is_vswap_entry(entry) && !folio_test_anon(folio) &&
+	    folio_test_large(folio)) {
+		if (folio_test_dirty(folio)) {
+			ret = -EBUSY;
+			goto out;
+		}
+		/* A fresh large folio has no partial anonymous rmap yet. */
+		swap_cache_del_folio(folio);
+		ret = 0;
+		goto out;
+	}
+
 	/*
 	 * Some architectures may have to restore extra metadata to the page
 	 * when reading from swap. This metadata may be indexed by swap entry
@@ -2959,7 +2996,7 @@ static int unuse_pte_range(struct vm_area_struct *vma, pmd_t *pmd,
 
 		if (!softleaf_is_swap(entry))
 			continue;
-		if (swp_type(entry) != type)
+		if (!swap_entry_is_backed_by(entry, type))
 			continue;
 
 		pte_unmap(pte);
@@ -2974,8 +3011,15 @@ static int unuse_pte_range(struct vm_area_struct *vma, pmd_t *pmd,
 				.pmd = pmd,
 			};
 
-			folio = swapin_readahead(entry, GFP_HIGHUSER_MOVABLE,
-						&vmf);
+			if (is_vswap_entry(entry)) {
+				folio = swapin_sync(entry, GFP_HIGHUSER_MOVABLE,
+						    BIT(0), &vmf, NULL, 0);
+				if (IS_ERR(folio))
+					folio = NULL;
+			} else {
+				folio = swapin_readahead(entry, GFP_HIGHUSER_MOVABLE,
+							&vmf);
+			}
 		}
 		if (!folio) {
 			swp_tb = swap_table_lookup(entry);
@@ -2986,7 +3030,7 @@ static int unuse_pte_range(struct vm_area_struct *vma, pmd_t *pmd,
 
 		folio_lock(folio);
 		folio_wait_writeback(folio);
-		ret = unuse_pte(vma, pmd, addr, entry, folio);
+		ret = unuse_pte(vma, pmd, addr, entry, folio, type);
 		if (ret < 0) {
 			folio_unlock(folio);
 			folio_put(folio);
@@ -3167,7 +3211,8 @@ static int try_to_unuse(unsigned int type)
 	int retval = 0;
 	struct swap_info_struct *si = swap_info[type];
 	struct folio *folio;
-	swp_entry_t entry;
+	swp_entry_t entry, phys;
+	unsigned long swp_tb;
 	unsigned int i;
 
 	if (!swap_usage_in_pages(si))
@@ -3216,6 +3261,10 @@ static int try_to_unuse(unsigned int type)
 	       (i = find_next_to_unuse(si, i)) != 0) {
 
 		entry = swp_entry(type, i);
+
+		swp_tb = swap_table_lookup(entry);
+		if (swp_tb_is_vswap(swp_tb))
+			entry = swp_tb_vswap_to_swp_entry(swp_tb);
 		folio = swap_cache_get_folio(entry);
 		if (!folio)
 			continue;
@@ -3228,7 +3277,16 @@ static int try_to_unuse(unsigned int type)
 		 */
 		folio_lock(folio);
 		folio_wait_writeback(folio);
+		if (is_vswap_entry(entry)) {
+			if (!folio_matches_swap_entry(folio, entry))
+				goto unlock_cache;
+			phys = vswap_to_phys(entry);
+			if (!phys.val || swp_type(phys) != type ||
+			    swp_offset(phys) != i)
+				goto unlock_cache;
+		}
 		folio_free_swap(folio);
+unlock_cache:
 		folio_unlock(folio);
 		folio_put(folio);
 	}
-- 
2.53.1-Meta


