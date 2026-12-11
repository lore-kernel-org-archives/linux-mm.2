Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CF1D606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egOQwquF
Received: by kanga.kvack.org (Postfix)
	id E544B6B066B; Fri, 11 Dec 2026 02:21:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2CFC6B066D; Fri, 11 Dec 2026 02:21:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1AA86B066E; Fri, 11 Dec 2026 02:21:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B0B736B066B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:21:28 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4233B140928
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:28 +0000 (UTC)
X-FDA: 85530856656.09.42C689D
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	by imf12.hostedemail.com (Postfix) with ESMTP id 665CC4000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=egOQwquF;
	spf=pass (imf12.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973686;
	b=i0XYlj5eXpdk0NnqX9Wa9pnKcJ/GB86P61QqXFf9dU76JB3L90X4H7yShKH50s6ob6FDbs
	71r3Dlqcda7K75LRutWw0t2+0aNg7qRi7nBlTtSJyBxwSFtzXNKHi5wAPU6R+XBOinJwQ9
	S32JnV40dDh5vdynsnWVmd+IrGWI3Fw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973686;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=;
	b=Om+wJKCJAzqBI48C+uUpNNHzluB/lHWzL304c031KgOMoKacnym8n2OKuesT+HQz6Dbt2g
	N5/ZwRAiy3LqmDs02hOx4IVaKsjPO+f+ifrusAOv80mOBT85SwsY1q8cRGtm2hP3PpR8+S
	C8PR6vo4KX8wLdzJUdtp2we/WFyMPv4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=egOQwquF;
	spf=pass (imf12.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-89d6bd67045so186694b3a.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973685; x=1797578485; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=;
        b=egOQwquFm3zjMa8JP/S8F1L7Hv+DjV3dq1QNEjktY31Uwee4z0Ipj7AD4+VSJOc+39
         ST3pnqz8A3ECCyJvumOGIKfXcrIXWFnN6RJv6uVstV4wIY//jS3CFziSbOiuyAQqrU2D
         4lHFrlt9ibTSvKzTL+Aj2p0F+8KpGL7dhuR7/KuvzGbxSjc5o9uCPT5f/vIQAUP/b81q
         MMQEpqBgR2ueoW05qrQ9vVyzTiDPCPuJRPj3iKT9DaNpk+a4Kfxg4cP3KbmWaDGDUHCe
         rAJz3JgVyGj7D9zGOqiJ8TsQbUDuHiiMFRaCXvq0nVx3zognVXM+5BzKldL0ohlCOBIM
         1d9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973685; x=1797578485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O10WXQkW2IUFBo7+Ke5NJushcPefhY83e64XN7VnqhI=;
        b=TVAXPkCdtnjgBI7oQIQyx0qX+PXaYhVAINqFq7oyivyHkIc2x0oPpFZesP50CzN8EW
         tm/DC/ESWJ1TqgsiHi0Of5AW0GByWX+JWCKBwrr8p9/4g0yx2zzpsn2fHFnH29USpMfw
         SxNJtb7fE8Pu/o9LbQKmGH6xfD5vV02/RI0nTVOMus7/DHIP3bSpjnUQkIY5kSV1PZt3
         0+O6VOeW+aQGbXifFjA48MvjCT2yKbAjJ9ewh8JQXBpSyBQNFTsB1umejIYgs4IyuWTE
         o2PNA1V+0WdqYddAEVmVTl+8Gv8ag9FXZPMUbv8tUJPOyj7oibyYdRELm6Z3Su7L7KNx
         DHRA==
X-Forwarded-Encrypted: i=1; AL+hErFWlnp1/ijatRiGXjkn/8s4Jzz9RyDaZtZl33EOX220rGX6j7zDRj8knlYwH5++azXQrrw7ad7CsQ==@kvack.org
X-Gm-Message-State: AB4q+uGhn3tT9vJnsEcX+x+E6Rszk7wWHbiOhXpJoC448yuFGG3ULOHU
	c/RzU60/kaDxtQw1wRuAiW+EBmR0N+je8KlRtfA7biawDP3CLrYFZSuPLMFIY0LD
X-Gm-Gg: AZFdTZdKYL6Zynttd3Fy2pVAauMAPyS0po2CZUwFIpmvdf5fUx8C/LalOXUfT48U1bA
	jQUtiVRVheFtwLzp+P/ouRtmvX/4D2Bl2NajuCY+MJu9UW2xKnU9e+6f7WeHjE92gL752NDzI9p
	ZA+ycPGQkrgMBEs2D49UqvTbOsL96CJZcDpI2k/GCqN10ad7/PtICPFNdYsg7+Q0IZ40CtIJMgo
	NJxYP3jUGn7qjMAsckDleMfJhbr2+ynwi0ptftyEq/DWsSB4r8GA6BOOow5bs0+INJ4r9Z9kjF8
	oNEexyRM02lBRgTxgcDE8pq03pCZ38UN8yM4kB3Pxsp27vPcFYjKzSr27RqFCcUhnBjYVb0nM4f
	1nyxiVydzU3lDdT+mX/0/IUVJ+irgwD5xyWU8XVtwGyAbkDFbTPRT447JaxFlnoqwGctw/ynM40
	2F7ts30zCxncX1HdRmdBfjI5uB90LNhXGeDvbbEb4UYNZo4b0GQA1GSRRuXmQa0wYhU8j1dq7QO
	wjQRqsTt46g30dZaRYdPYTxIEIZ5h1ocUDGuiUIACUuI1nrn8PdYd7IahrzJsEkQcwFjUGsbzH9
	SXLAamQd1ayKKSdlpdql/oWAAEkIfSQLgnTQfUVnniFVUsYL/olW1a/fwZmTrztjt9Y8+IY=
X-Received: by 2002:a05:6a00:408c:b0:8b6:5d60:8059 with SMTP id d2e1a72fcca58-8e86ec7f9e5mr375701b3a.6.1796973685202;
        Thu, 10 Dec 2026 23:21:25 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:24 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
Date: Fri, 11 Dec 2026 15:20:46 +0800
Message-ID: <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 665CC4000F
X-Rspam-User:
X-Stat-Signature: j4eajyfyzgywz6dq5zz4i6osyes16pj7
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796973686-815924
X-HE-Meta: U2FsdGVkX1+5UgZ1BjvSEU+PpkEgcYf0DetGykVUDTlWUf21hc9jBM31aHePlRBL6LevsOczmISQg3V0fvOnZpZ9cLj+nYKyuZqtIQl9j8FD6q8cFdzFxyiDNAf8wGC39EttymXJCswPZp33LLW7TA3lz8c48znaGmxv3deND4DZG89JcT0vsGxhelWLgxHUe0UZzX2kchYI0BlPcrGSUF/s90vpw3TBQ04tSPqt2dZ5fc12L5EdVcNQUrVUfTRFrvu4t7n7NsXxSegu2mic0uiguSmXizy9Qt2gDj4cTxXClj6at6+fFdfPEV5r7J42UL8LKsjJ7YnEBiQq027xfyfzcmGx13OamVtCgj+9KWPeVkWM0l2YRBWdz4Ls37s7e1Uqnu8BvVIoMD+spKBElw0AuZ4NfqM20ECi2wOC5xSKOJs4yiNxV0/DTR8ZdP/wdwPaYo+gt80RctYeHxXb8zufK6uMEg0O+iGpQY/IPyy1kOBK7MXreFJBfW+43+9Bw+dMyRh6uOSu7G6a4o2I4bwlbL3jVSfCZ/nWTvPV8elFWtVFRhtPjfJ6rO5YDUASPydHIO6SjASM0A3DaNDykWo1pwydORYI+tqaNC+8jyiN+sRYYSydipAeIRjUmLCuAhBsR/nEpH0PeY5WK7Y/0SFO2gdGhoMyYvo8vHDpfUAo5Knflr8yFWVjUj7OU9bdpj8xEzCYlMafoAIti0iNskUDj6Z+00X/YJ9vUSliowloEUUT0QJKrR95uGAB+EgMbt7fKuTshqQyIDBBuTbdt9eVvVd2+iYumMZNWWG4fU5RDf0mc2QO6GuYRTHlUdnSBpFXq/rsrbX4TF0dng+hnAEYzWrUEHpAevazJzCqgvTTHya9kSRgYaSIlbxxL83F89D1hSC6iwuhybV+Ly3Ah5K+dN0VgYBNOrnqDAY5ij48ecAy5k0frPdfSpUViaLKD9wGNi4m6pLWdWiCkOC
 L3kGZzDz
 nrS+p8BZm7qMFR9z8VpRYxJa5ROo7uDB8NFOGCG3gLJfcGl3F55tQhxgIBh1pH/VYSnSLPLoTWQTDIIijMJEfae5FFmSSitJ+vrM37jRnq46WoHPjsADS+FQHX5hC8a+jOocMqnfNC+zG3KCQdWhsqI5S2DmvZUwpnbTUvTfRtKp6hNq1vK7bMfM0aUIYNAw/qRYeYWBr6f9MXUix6qhflqI69xfR0msuGy4aWMh5QTppUph9VYXRC0EIAz30uNHeofPx1vznjkTo4/JDCcz0r9HTibJwozizl6vpqoP5vFum4a1da4Zi+uHA9/1ZPyO1km1JT+eNJj0smAfwjlVIFlgenlBMq+PcTbYPwn4TDU+lW5HGMECetmGucsN6FvR6Osj/TazXRykSxKI3LLDbQK9e8I5MHDIgpB6B8qaZrdMYDefbCL+x39O2tL6HX1kPR9W7F4lvYKeaa9B9/NJtavL/sdACDx8txFeKS61n0n0/uS2HR8ix7fqZVsWM4sQMEOAMuvdOppxBNAx7Am8kOz7RcIAktzl0YgSLAcygclhkS6r8vFPeW/KsPj8k2RFRVrs81a1zJJPRy6eGtQRxCbj1XL0H8o8jqfuBuDqj7cKXkyosxsu5u4jVtp4588KGA8xJxjnZ1MppQXF1wRdljPlHySP5Nh0nwn7KNJiGRDbxkOwMGiu+by9vxg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

swap_range_free() calls arch_swap_invalidate_page() for each slot.  On
arm64 with MTE, each call takes xa_lock and walks mte_pages from the
root.

Replace it with arch_swap_invalidate_range(), called once per range.
arm64 erases the tags of the range in one walk under one xa_lock hold.
A single slot keeps using mte_invalidate_tags().

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 arch/arm64/include/asm/mte.h     |  1 +
 arch/arm64/include/asm/pgtable.h |  9 +++++++--
 arch/arm64/mm/mteswap.c          | 15 +++++++++++++++
 include/linux/pgtable.h          |  3 ++-
 mm/swapfile.c                    |  6 +-----
 5 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index ff3d78329be0..7bfd248ca100 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -26,6 +26,7 @@ unsigned long mte_copy_tags_to_user(void __user *to, void *from,
 void mte_save_page_tags(const void *page_addr, void *tag_storage);
 void mte_restore_page_tags(void *page_addr, const void *tag_storage);
 void mte_invalidate_tags(int type, pgoff_t offset);
+void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr);
 void mte_invalidate_tags_area(int type);
 void *mte_allocate_tag_storage(void);
 void mte_free_tag_storage(char *storage);
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index ce51c1b9be22..34a940e96287 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1498,10 +1498,15 @@ static inline pmd_t pmdp_establish(struct vm_area_struct *vma,
 extern int arch_prepare_to_swap(struct folio *folio);
 
 #define __HAVE_ARCH_SWAP_INVALIDATE
-static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
+static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
+					      unsigned int nr)
 {
-	if (system_supports_mte())
+	if (!system_supports_mte())
+		return;
+	if (nr == 1)
 		mte_invalidate_tags(type, offset);
+	else
+		mte_invalidate_tags_range(type, offset, nr);
 }
 
 static inline void arch_swap_invalidate_area(int type)
diff --git a/arch/arm64/mm/mteswap.c b/arch/arm64/mm/mteswap.c
index f64202b69309..3a7294d17cd2 100644
--- a/arch/arm64/mm/mteswap.c
+++ b/arch/arm64/mm/mteswap.c
@@ -63,6 +63,21 @@ void mte_invalidate_tags(int type, pgoff_t offset)
 	mte_free_tag_storage(tags);
 }
 
+void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr)
+{
+	swp_entry_t entry = swp_entry(type, offset);
+	void *tags;
+
+	XA_STATE(xa_state, &mte_pages, entry.val);
+
+	xa_lock(&mte_pages);
+	xas_for_each(&xa_state, tags, entry.val + nr - 1) {
+		xas_store(&xa_state, NULL);
+		mte_free_tag_storage(tags);
+	}
+	xa_unlock(&mte_pages);
+}
+
 void mte_invalidate_tags_area(int type)
 {
 	swp_entry_t entry = swp_entry(type, 0);
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..6f711b5cc262 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -1456,7 +1456,8 @@ static inline int arch_prepare_to_swap(struct folio *folio)
 #endif
 
 #ifndef __HAVE_ARCH_SWAP_INVALIDATE
-static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
+static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
+					      unsigned int nr)
 {
 }
 
diff --git a/mm/swapfile.c b/mm/swapfile.c
index fae4be6da633..e9e140f36c9e 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1385,7 +1385,6 @@ static void swap_range_alloc(struct swap_info_struct *si,
 static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 			    unsigned int nr_entries)
 {
-	unsigned long end = offset + nr_entries - 1;
 	void (*swap_slot_free_notify)(struct block_device *, unsigned long,
 				      unsigned int);
 
@@ -1398,10 +1397,7 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 		swap_slot_free_notify = NULL;
 	if (swap_slot_free_notify)
 		swap_slot_free_notify(si->bdev, offset, nr_entries);
-	while (offset <= end) {
-		arch_swap_invalidate_page(si->type, offset);
-		offset++;
-	}
+	arch_swap_invalidate_range(si->type, offset, nr_entries);
 
 	/*
 	 * Make sure that try_to_unuse() observes si->inuse_pages reaching 0
-- 
2.55.0


