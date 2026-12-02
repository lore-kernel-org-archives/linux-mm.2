Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2342606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVNjh2WT
Received: by kanga.kvack.org (Postfix)
	id E1CB76B0636; Wed,  2 Dec 2026 04:13:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF41A6B0637; Wed,  2 Dec 2026 04:13:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D09A16B0638; Wed,  2 Dec 2026 04:13:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A49766B0636
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:13:07 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 315D6120234
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:04 +0000 (UTC)
X-FDA: 85498478688.08.1F01E4B
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	by imf20.hostedemail.com (Postfix) with ESMTP id 517AC1C000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RVNjh2WT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.215.170 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202782;
	b=QTLA8YXnx+H0BgF7pVQ446LilhCMFO8rMxY5nL6PzRDlJD6QeS0XNY73CfAZbfPMs/DxGH
	GgTVYueCx1z+whFIitbg/egrrrqyEyXPaPhCwBNU/NKQP2m1Vf+oHvaNI3TIJlTHQYvIE+
	bwS3xmkzAFfYMTySbfilEdCEA2Wbge4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
	b=LZJg6OiYPwqWX7HzJ6+7ALmRkX4Yp9H/EgjuJiOgIzSCq3B1n2rpHz2xdZnJKcBUEAhmR0
	D3zkAliCWTqL5bFIlT38jVBpP/EPT4wGBAIWRivZ4LFfTOV14ULF3Y5yWHGxbfbyhgYsU0
	Tz/WzQ96mxLEm4wbAk+f8WpWtWU5HQ4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RVNjh2WT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.215.170 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd69954c755so9249683a12.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202781; x=1796807581; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
        b=RVNjh2WTN+UgstLrNkjqlwodswy6/u0DONkJI30DbsMKjuB4X+bxrE2aMQAB37hvBE
         U3U5yf2OYLEq9uTcVesHD2igZdtjIOPRLE1iODlLU87oxqtTApwQFMkBNiJipIGSZX22
         Ceswg8xsVtwr+jXAH4HwYfkVj0e/70tgymR9ZW8TkKWTPibPQDeS2pd3eoic7p9oIW0p
         WZeSufXFH1dNBupl6W1tulQI+CEPhzaiHBMqWK0Yka1y3lAZHTQ4maITQPlnn6tWmVJi
         ZjmiEKtL0oMNseAU2Zh8tGtKL8MThozj6+G5Lm/rA5alYgf0Ahm7QzMswaqz01NMrjKk
         /0YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202781; x=1796807581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C16s4ej7Fh7kpzAsYWTPdagUyQ2ddZCLomyS2sGhoIY=;
        b=uQORka7ojdPEDNVY93ategbVOQJHPPG0UUyKQK73qHOs2n+AgbuIlHg7pHaO3eqmTm
         UjLKeWtbo2Hd+igVwW7k4BnDyiFE9ujN1Ygv/r6vif7snerLAvAnj28glbjiAH1OtFPt
         CWbLCLEClPnvXo/ZwnGP6X/R8ghdJSMhr6AyT3CoNceCyc/rwp5mBmeV94GD+dgw7Lb4
         8k5HMZYoXToLstAc1HvSUTav1KB17euUKP4KdjgwSYQ+Cos6CdcRLsxb4MSHAWALeqFb
         o+sZ28IbsPDwx+dYcNbwyJB9uQ5hhJ0xzgog0D0pj75chwKvdY5rTcm82yQ/DG/sUVPB
         fjcw==
X-Forwarded-Encrypted: i=1; AL+hErH6e4kypmMI+MYkwnnj+GqSWSBDLL4qcanynAXbWBFUjVisr+F2wvE3VGBT0N8qxpsHcWus73KjeQ==@kvack.org
X-Gm-Message-State: APuU4Z+kRKL01JyDeBOFo+TcKDcHJ1FS9D7i2MWp+JWQcVaYAX9jTyxA
	ntrSEjDdgsB0CqSFIBHo3AXZLotYlElwLC6DUWzW5893DfRWR7gNMa2J
X-Gm-Gg: AZFdTZeAVF1vXoOi2RK5ubdPdNe+j0y710Rm72qN87bTYr0y1yWXeesXDmTBI2qLLTY
	ovuFZY+FLHYgh9bLlLGXtL9eApjZPUtVJwxQNEYVquXCdDeDy1JiA6DTA3H9faG0Bd1sZNPyOIB
	EWHTslp0wN9GTcaQNzF2Akn/M2KMI78KOlbXLN9RQZYhQfJOcnJNwZkyMM1eMW+uPgpFvWNzmn6
	BWTkYnjm5ZXSFOkHdloB6d3eNCPxMLxwS2ZhkHI0Awt1CGS5wRYnwc1PgBy4kqYnj0cWRekLKc/
	j0kUaOQgh2JU45sr+KXYAashDDSVE4qBq1w8MHqDRoSAzcDhChXAoUltkE6o3SG4rloA6Ltozmr
	nkIDGw4nsmLgoY6UwdVYqwAQgDG83S4DjGGhE1IONVj86gSugvMIrLCrNDfktF/hmp2MKSmO6zU
	NTlkBeNIo0DQUPbYfVRZfm+jrKarVhJM57pL56Mxcpqka3m9wg+mn7xQunqHJjrr1HqX7FtHMA8
	l6feiy//NRmnt719FaDgrC+jirq11/PwXxT4jRFGzPPD+0tH3489p/LYDtikXG3+0v3o2dj2W/Z
	RURFYLNmX9qoECSGSH9KO1aj4OrfgzTnSIuqQFas7FfhK7HrttOliG0MAw==
X-Received: by 2002:a17:90a:d444:b0:3b4:15e3:3a53 with SMTP id 98e67ed59e1d1-3b41cb53acbmr40857818a91.66.1796202781144;
        Wed, 02 Dec 2026 01:13:01 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:00 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 1/4] mm/vmalloc: extract vmalloc_area_map_range()
Date: Wed,  2 Dec 2026 17:12:09 +0800
Message-Id: <20261202091212.363755-2-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ydd663m4i9k1yx9mbejgibfhz3hwmtpj
X-Rspamd-Queue-Id: 517AC1C000B
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796202782-291296
X-HE-Meta: U2FsdGVkX1/RrMafH4lnAnBUQwW42ey9uxa36se5C7oswYucNJq+UcxbliFVkwLU6IIbvWAOgG0dFDPSYsVHyX9oI33gnIm2MUS1QMzgJLW6YDTujlZmIvacZQYhuabXRhCJv75WkHjvWUop6WcO+/LlIwTwf8oLPsDrV9S0oezhWsifj+BzFlewnmr6uHBO6D8Q6ytxD4lIxFITntZ2Wj55WGx+JA6UMWPGEqAd3FcM65Hdx+AFeCcqB4ycOQGNaAtX4HXKpeKy0WCX/PHaZYcJHaDuysbcy+fQAfaPZln2Qlr7lRCL0Rzs5WAv4fsNLLRSna2g7VIQ/vJRvubx1Isqh7tRWel33WCgff6THx7+knhn1qMcqkc2kSScQR2XYAsEqNMDzY1H97gugH48oCe7TwzK+812SRQfD2n+dSitEdbbtALRbcC+Ov/LiQ5ZIBL1MXBfT1DfHPJHadB57BKWvmUkC0/mYhpqX30EtmtuwudiAIDTcI4VuR2IIWGr5Dm/cYnQHt05G16AtX2gFwJci/Y4vJoaLZCOWrc5eQKLrscLcAYDxfVgbNEo479Hl1pFSZJaOEFSzCestndT8qqEUY0rFMoxAmni7/pb56IN2Ni2whFelrgAEEU6DCSM7P3zH847+GE3A547oA5bMSZuDU0HzuqUuiCrMc6+Q3rEqgiwcntMlSMl9N0AQDcgWnfOne3Iookb5gZckNJU3nJob2vwE8zRJ46EgjGAaRwOrRmzv6Bg60Yp9g+v0zjejLdbP30IQdUye2+Dc0KRCB5JZyt56G2Q74LY5RDfsx7YPZc/7TZj+P0vzrwUoI3ZBlypj4j1hTzSWVTzgyGl86V8RTtaXEMxS9ihkGphM63374PtBtHuschZzOQGLktUzk4StfnWJ1h7+SvMxMWUp85p4FSzqQYXqAMGHkz7nfjFmhlXjNu6+OldgR8soYJ34ZgU32hx3szDdkQdT1x
 nZiIZooy
 AIb7gro8KFX3nQHK+WUYnI1nmAHlEX2CSoGQ6dOO5C+8flDwbdpekisXq6PfVtTb4JfVQ213L1h5FFLzQKmnPKiX4biP1dYHw7er+w67D90j3yQPdxAAZvfS5MAL47mDNVgVfjFVy/PHmcaHc8SmIpBqJge6DlAJ1bkr1nZMBPfVnmGK3teZPKFz/mhGvHNDMVUu3c71HvPSDl1nzMHWZ7vQRcLgpjA568++/OlnNIrEl5xF0CRIr6BR/SFzlazTrIOaEjDW/3lMIgb177mTeyhZcE/XEmITtOfttTFsbacL0cY6wbFSWyUtgV0PjS5Le3pvtawv2KKnn0wT+RkFh8qolfvjx40TXEQ7qUIb+rcjBtjyRhfsypiGJs6YFn/MNIU43j8gFkF+sG5QUJSS5X05jZNYiepGWuD5fG9NZTFjcuq2zP/9J/OeH/iChZQzpMXz5US8HswntHBUQunGT79pXIaWcMnFWkwRwYEnwrKepI5P9f95StjV14Tfw/YOCcQsUUWc+m4uuFIOz2F7pWs7MPUSKdJWbRdKJvnX0WIUoQcOmlLF4t+3Jt+9UbKrYJ0yFUsi1I3viyQHdYul7GjvFzaODEo/eCy9nipRlUZRimqWJlX7F16HOoy1h+jzbfFdiKiu9xIIpO28WFaXn7nc7tb2FfweQjF3OoH4LTtbNXeMZzo71tUdyuatJpyMWVhoM8ZiQaSTJ22z18Cje15dANUPGkCdVqMSB9r6vin9PRaE7xDNt7GbnDDSuA8t1QgeghwKg+CHRiER6DTe1ABeJ2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

Move the mapping of a vmalloc area's pages, including the gfp scope,
the __GFP_NOFAIL retry loop and the failure warning, out of
__vmalloc_area_node() into vmalloc_area_map_range(). It maps the pages
[start, end) of the area, where start and end are indices into the page
array, with the given shift.

The warning for a failed mapping reports the size of the mapped range
instead of area->nr_pages. Both are the same at the only call site,
which maps the whole area.

__vmalloc_area_node() still maps the whole area in one go. A follow-up
change will map an area in several runs with different shifts.

No functional change.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 64 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 26 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a53850..eb28dbd29c2e1 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4005,6 +4005,42 @@ vm_area_alloc_pages(gfp_t gfp, int nid,
 	return nr_allocated;
 }
 
+static int vmalloc_area_map_range(struct vm_struct *area,
+		unsigned long start, unsigned long end, unsigned int shift,
+		pgprot_t prot, gfp_t gfp)
+{
+	const gfp_t nested_gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ZERO;
+	unsigned long addr = (unsigned long)area->addr;
+	bool nofail = gfp & __GFP_NOFAIL;
+	unsigned int flags;
+	int ret;
+
+	/* __GFP_NOFAIL and "noblock" flags are mutually exclusive. */
+	if (!gfpflags_allow_blocking(gfp))
+		nofail = false;
+
+	/*
+	 * page tables allocations ignore external gfp mask, enforce it
+	 * by the scope API
+	 */
+	flags = memalloc_apply_gfp_scope(gfp);
+	do {
+		ret = __vmap_pages_range(addr + (start << PAGE_SHIFT),
+				addr + (end << PAGE_SHIFT), prot,
+				area->pages + start, shift, nested_gfp);
+		if (nofail && (ret < 0))
+			schedule_timeout_uninterruptible(1);
+	} while (nofail && (ret < 0));
+	memalloc_restore_scope(flags);
+
+	if (ret < 0)
+		warn_alloc(gfp, NULL,
+			"vmalloc error: size %lu, failed to map pages",
+			(end - start) << PAGE_SHIFT);
+
+	return ret;
+}
+
 static LLIST_HEAD(pending_vm_area_cleanup);
 static void cleanup_vm_area_work(struct work_struct *work)
 {
@@ -4078,21 +4114,13 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 				 int node)
 {
 	const gfp_t nested_gfp = (gfp_mask & GFP_RECLAIM_MASK) | __GFP_ZERO;
-	bool nofail = gfp_mask & __GFP_NOFAIL;
-	unsigned long addr = (unsigned long)area->addr;
 	unsigned long size = get_vm_area_size(area);
 	unsigned long array_size;
 	unsigned long nr_small_pages = size >> PAGE_SHIFT;
 	unsigned int page_order = page_shift - PAGE_SHIFT;
-	unsigned int flags;
-	int ret;
 
 	array_size = nr_small_pages * sizeof(struct page *);
 
-	/* __GFP_NOFAIL and "noblock" flags are mutually exclusive. */
-	if (!gfpflags_allow_blocking(gfp_mask))
-		nofail = false;
-
 	if (!(gfp_mask & (GFP_DMA | GFP_DMA32)))
 		gfp_mask |= __GFP_HIGHMEM;
 
@@ -4145,25 +4173,9 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 		goto fail;
 	}
 
-	/*
-	 * page tables allocations ignore external gfp mask, enforce it
-	 * by the scope API
-	 */
-	flags = memalloc_apply_gfp_scope(gfp_mask);
-	do {
-		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
-				page_shift, nested_gfp);
-		if (nofail && (ret < 0))
-			schedule_timeout_uninterruptible(1);
-	} while (nofail && (ret < 0));
-	memalloc_restore_scope(flags);
-
-	if (ret < 0) {
-		warn_alloc(gfp_mask, NULL,
-			"vmalloc error: size %lu, failed to map pages",
-			area->nr_pages * PAGE_SIZE);
+	if (vmalloc_area_map_range(area, 0, nr_small_pages, page_shift, prot,
+				   gfp_mask))
 		goto fail;
-	}
 
 	set_vm_area_page_order(area, page_order);
 	return area->addr;
-- 
2.34.1


