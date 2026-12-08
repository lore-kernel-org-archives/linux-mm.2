Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEA86606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PU99XKES
Received: by kanga.kvack.org (Postfix)
	id 8038B6B05B2; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B43A6B05B3; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C9A96B05B4; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 47EA56B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 01F3B12020E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:54 +0000 (UTC)
X-FDA: 85522060470.26.A393D76
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	by imf26.hostedemail.com (Postfix) with ESMTP id E699114000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:52 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PU99XKES;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796764253;
	b=GA7p9oOiAxq+EfAcnv4vJ/D5XSJwgNDTCII8s2o99rUd5O69DsaEwzrbwgtKiLUQOjzlnv
	LSn/Xh2o62vaZeN8ag2+Go6BdKW/W79jQiYBLkxIzSIfrrDH+0gubRuS3n292G/MZwMb1h
	VKoKsK0rPzQtTh943KQ4NFgL8vSGye4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796764253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=;
	b=Dmd2KM5u0w1bNH0vzifU9185sa711QndGrqw0hFUYP4msFP1eEFBUR00A2IS5D+i8DWzVm
	TaChfA8H3EpOMTKTHdDQLKZ8P35PKZ2d/nMyWDp+SFJ58rpy9z3Kht1h6Y/uGzpCTczbAo
	3yUAIe0Qon/4fBPRBnElGo63Z2NwIHo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PU99XKES;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677bc4704cbso74443d50.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 13:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764252; x=1797369052; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=;
        b=PU99XKESv9MDBZPAopR0BIAl8AQFFUrHq5pDXRUGghI+KJT1PZGVREcEdG6mrlxUMJ
         TKG9Kw58NLz0ZYn4nT6gJizzA7awibmGWTtSdRycr8gYVUgkjyZI5wniI0vQf+zVFzcu
         PhhPi7ZePSGwwdN2hAY/Lbind6jx1w7nu3DbU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764252; x=1797369052;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=;
        b=crjR1OxSFWyNdDgzJvy34yk08jgqZ0cVnhjaCO78mTng1AzM0tmS7awOJr6Tr/63qT
         ipLRgZHxpFSoHhqsYmmLnuXHgXJSIQ8GCFUZG6kB09rO44VSeXLVT7oNbnUqpfQlWJEl
         3NkeWYIM/H/32HgZQMMdeIsXrEhWzZ/wTxy5yOQWQMCaggG2kIQ1qmpf/bmPXtvQbz7c
         2cT1bANUxuTe8HeFVXUIXOKE5f4nWhPqhhU0S1TdOiNSEt90RCR9q5GfsPZmP6IUZHjI
         UuUPxikDSYDMu5F2SrusihKqZXwmOBFn8kF9Gzc/iuh44LDL7KUkb/4g1kS0UkR9nIZk
         FdyA==
X-Forwarded-Encrypted: i=1; AL+hErE1niCmlUkYhUk+iuv5Gr0BcCZcfuJaqf4jxSplmNatCaCKnpT75jofINaDGN2Y4fEZzSpBYYZOCQ==@kvack.org
X-Gm-Message-State: AB4q+uGWpNOE8aMVJogDdfc8CgBqBp929U3hdKpiyyDkFUk7x/dB/LYS
	TylcyiQYj/1/DNTYWV+PPSZxU33acL7SmBb+/inprQbAGtk5KbtRqRIhQl6kxU3udO8=
X-Gm-Gg: AZFdTZeGYV3v9wc8m3KV5WgICHYsodbdVeFMsSH1v6rQfeTa7lUtD9rbJTmGPhj5GR4
	3XxXyUcgYrsxiBWSr9abVq2yrvJfwnDPQcIRstFY6xZrBnxrWiuw4ywOThB2OySPBqyp2NDm+/k
	ldSh0FvgTVtfvd9gN3qrUwDziAI5aJba2RcxzXWbA10adElbzn8+991qBCOvm56mkjf+ULK/Y3u
	fVV0WlP61/WGQsByC68b8tV5AFBSnUkHHSGZHdo09r4Wd+yV09SegII1JhsumaGZSPFS9X/l4la
	j3bl2iQz3+evYxi1LXBYb73o6nWngy7mDiXEVPr2r3htoVM3PzFHw7kQb19aA1Oyx/sYDbAB2b9
	908aCgFQ8Dw7sMRtIJQdgDrFmkCgEbUEIq+f2cobn1iY84Qo15nujD7++SKSGmf5NOzcFzafF/n
	2EtsgbEb/eEQ/aSpceclBLgtNwzd3JSzlWvrvKc8/guB6y+d2EOmdc0OmzfrS10Yn+Eja4oB3Yj
	3E4S9o2Un9r/DiPOrGQMhtLg+vz1iYA74U5WqrAZFt690/YSlI4Py1yLsgApwZMCkrs++tqG9c2
	YcqjpwoBcUDw4tjDaWlYS1Eo3diVN7fN1vPJnzxvnUyBhzQTBaJJA0FIZl4zG2oNwAPFPxBXanD
	oPb/j/dB5YK3UrhI/IGSwcw79qEEY9oDPE+JzoCcTbPKUo1TOu5nzk7tqwX/+paoEuvthDl+zLW
	/WJSTE+Xne6NbDou4JYcJC4EXTQi6mQpUUC5LDyOxCAMPa+tY9vQkfeLp4nk1GfOT7PlnTR1w5X
	I8rMXiIeYtJikD9wh4=
X-Received: by 2002:a05:690e:190d:b0:67c:11e0:564d with SMTP id 956f58d0204a3-6802d973edemr160303d50.14.1796764251866;
        Tue, 08 Dec 2026 13:10:51 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366aeadasm1227917b3.26.2026.12.08.13.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:51 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:48 -0500
Message-ID: <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wim51of7ti4at36193obsc31yf81tjhm
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: E699114000F
X-HE-Tag: 1796764252-60490
X-HE-Meta: U2FsdGVkX1/oZRR3VBOwu/cwDD2oeeFHZ+oTGrHqVyp04X1+tTnbX+06lZhYepSSviVnVpUXo/eoTOrz215ewBOLpzxjyEYtQSl08Ya4cw37DRsZtnY1fgurSzI2zwTbc5I19fesZEYdWrzlx7ehx2xf+d/O7s73wDeCrWhb1olN02RhHJByXmSe9tg54QR4TmzQVMzjuPh6cW0tQRywrkiqGnbYkXIlAxRZ4z29iFKXlFRiPy2SgfgEGhUWXiYE0lokw20l8lmSBSXzydCC4BCrkj7qUoXhTF9KtJl8DMyI/zh0T6NICR9zWLKIFxKtUyPpLmuRUKbk3h++c/IP5zBV0XY7HpHxuSuiLKojAhD3FFzryi/jbS+qKjJhExG0Q1scHji7hmMZTzk5XlwQFDplB636Z028HVB4qWoaVM9QQG2OPz2foy9/8Iec7vROzWfd0aiPDb4LNay4lJ1su/Qh4uH+MGm/THQrdBbeM90Lb15gyE9u213253hckNM8FXtqbqiAqupOtJ/SD8XaLs6dubTTxQFPkMM1i2Gr1DNJ+IDnc4BTPuYPPJd7iSyf2cSlv0axueENTCtDiZg2TOqBm9LdoPBMAPNidYVPh5t+wmkxvHzsDCFCVKV0vI+4FMbMudv+csC2w1suGhyU+7/BFa+JmSXaL415l5dwq5T2c76kSVp1HdEG4iZAA2A+Qql0R1XOLO6RaHrUbYfP23zBctoYkcnf/spW5c8ZHDmNYGI36w0eDmwW/cnTY19dVlccj4p7sG4W9RqxxzQxS0HZU2G2yb7sELmbBs23JZB93RxnFP8hEvg4qeByM1cyrkgsTGiNhQ4GYTASgkLaIgWun6ysCR3BuwyGUunlgh3+0OUFVO20iOOxkzxO/7GQdIa+8HGW0Vd/pA2UgE0sNJTmBPUpe0lPkruYr30qURUYccI30iptiLt1eCJnRLeeiktKcN1iEUCEyKsylem
 mEN1eSYP
 YXkCXv/enl4JGATfjlDGcwDkZpL7VM1Hb0s6z4ohB1cW1rIoD0diO2/nrZDc8qRCHY45/hDPu9A0cob55HH39PVzxDkZvaX33az8/hH6LllC4ks8Eyaa6MT8EBBUeWb/N21jkNRRiygYBXpitq/zPY1pIkr+FBqLYrIa4CTUKz1qyuzsE6nI5reD4U52uW4jF2QB3MlNyOTTGAh59Uypq8KE6GmhwPmqvHBW2SdksqkT5gHrgDi9gQpLFmlYFeOYzuxXm123wNcpugOIMgr2JN79R022b/LHztRzmwcJB6bdbxrgiZN+zF+jzb7CoVhXsetEaq2tVvLHVEaTsSpKpJzVyY9d4zm0ytz4MOkQnYgLAQ9wKRKxzc0407s7LeRT79B5aBev67SwVHpPHRDEcyRR3x6MRvWEvce8zfak4YYNF6ip/pnf3Ie7FYn2inG0Tj1Qc923owUP2uunr0UrFyvyvdjMhwzMZLPpzr/54UrNWG/n167QtovsQZOzmLzXfJQF167FAd4hUt1MHJeM9EVdXXXrN0L9LGaYaYhdfxp4t0P7kAQjCSjhpMK8AkpfOK6sQ8HqTVer01m2ZzG3ZLdza0DV7CZLUzGnkqoAEEK04xCBQdGiyXFfVMKgfn5+YDh51QCG3gG8rYe/UbeWHA8IsBFWCmZG24rJAm6LVWd+LmGAklmV5ffiuIUUcotDxsLRxP9/Dl8qKDug=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suseendran Bhaskaran <suseendranb@google.com>

When single-range CMA allocation fails with -ENOMEM (for example, across
a memory hole) and falls back to cma_find_free_range(), the search
passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
mm_core_init_early() while kho_noprsrv_only is active and before
kho_memory_init() reserves preserved pages in memblock.reserved, so
ignoring choose_memblock_flags() can place multi-range CMA areas
directly over KHO preserved memory.

To fix this, honour the active memblock allocation flags so KHO
preserved memory is skipped, excluding mirror-only filtering since
free-range iteration does not fall back to non-mirrored RAM.

Found by code inspection.

Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
[cdown: update changelog for pared down patch and reduce to flags]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c      | 12 +++++++++++-
 mm/memblock.c |  2 +-
 mm/mm_init.h  |  2 ++
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index de35cfc02340..3e5f69f315db 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -508,11 +508,21 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 		phys_addr_t size_align, int nid, phys_addr_t *basep)
 {
+	enum memblock_flags flags = choose_memblock_flags();
 	phys_addr_t start, end, size;
 	phys_addr_t max = 0;
 	u64 i;
 
-	for_each_free_mem_range(i, nid, MEMBLOCK_NONE, &start, &end, NULL) {
+	/*
+	 * Only use memory that memblock itself can allocate from. After a KHO
+	 * kexec, the rest may hold memory that the previous kernel preserved,
+	 * and that memory is not reserved in memblock yet. Mirrored memory is
+	 * only a preference for memblock allocations, so don't limit the search
+	 * to it.
+	 */
+	flags &= ~MEMBLOCK_MIRROR;
+
+	for_each_free_mem_range(i, nid, flags, &start, &end, NULL) {
 		if (start < SZ_4G)
 			start = SZ_4G;
 
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..d81f2074e16e 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -172,7 +172,7 @@ bool __init_memblock memblock_has_mirror(void)
 	return system_has_some_mirror;
 }
 
-static enum memblock_flags __init_memblock choose_memblock_flags(void)
+enum memblock_flags __init_memblock choose_memblock_flags(void)
 {
 	/* only use KHO_NOPRSRV memory for kho early boot allocations */
 	if (kho_noprsrv_only)
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 9ee9bcb8e672..245baa769add 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -10,6 +10,7 @@
 
 #include <linux/types.h>
 #include <linux/init.h>
+#include <linux/memblock.h>
 #include <linux/mmzone.h>
 #include <linux/jump_label.h>
 #include <linux/printk.h>
@@ -99,6 +100,7 @@ static inline void mminit_verify_zonelist(void)
 
 extern bool mirrored_kernelcore;
 bool memblock_has_mirror(void);
+enum memblock_flags choose_memblock_flags(void);
 void memblock_free_all(void);
 
 void memmap_init_page(struct page *page, enum zone_type zone, int nid);
-- 
2.56.1


