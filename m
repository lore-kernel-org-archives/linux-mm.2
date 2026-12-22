Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DF00606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 23:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxgnH2kq
Received: by kanga.kvack.org (Postfix)
	id A86596B05B4; Tue, 22 Dec 2026 18:17:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0E356B05B5; Tue, 22 Dec 2026 18:17:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D5F06B05B6; Tue, 22 Dec 2026 18:17:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4FBFB6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:17:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8B77F1C56EB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:30 +0000 (UTC)
X-FDA: 85573182660.24.D22E9DA
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf14.hostedemail.com (Postfix) with ESMTP id A53EE10001B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:17:28 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oxgnH2kq;
	spf=pass (imf14.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797981448;
	b=pP1PxECO1y4gjvr4F5IJ0zjkniSkVbm5N2y3pHGvqY8ViVPetLVB2DG3V6exL9PVXabWYm
	WY7lpwg7y1v6fA+DAwCeFMIu6Cu1hcgN2oiLSml4haf7r46ZGZIGHifNb+z0S1Nm/sDTx+
	VWXLAKYGXT9WKd3NHkuSsT/jj4DuA94=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797981448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZYBMB2iOuvwtNJYViBy9Z2IJIAGVxLWchuvsS2Y0vnw=;
	b=VU5+4BNxnJzvXy4/50CohoBermVllngtUqg6TmVNd8H7VaBP4AtXrpalZTjDb4jlgBxUK7
	IAsH8/WbxuF5cMb3Bmd4577y2EOENF971ik8cARYzomCzK0BT0JLVex0QBJtlctQ4duMSs
	SyLExcknFlP41iEohcicM3ErA8JtrTQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oxgnH2kq;
	spf=pass (imf14.hostedemail.com: domain of colinwsnm@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=colinwsnm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so12714045e9.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981447; x=1798586247; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYBMB2iOuvwtNJYViBy9Z2IJIAGVxLWchuvsS2Y0vnw=;
        b=oxgnH2kqnlrHU7pSn4fPSd6bq400NkR9mQlD949XUaPX2TImJaqvs61VQxds2/UY1N
         MPNuqqdB/nZxL2oheaeolNGh+njxkAsZleAvutlnnL+kZQ9lylpMWOEBbYWSnElPWXHh
         sk7buBmvDdxWZO24ej1jcSf+gAa9y7tig8fuzy1BeRChjlTJw688ODesTIV5iLUIOAyg
         w/Azzcb6/p67VtcdjSN8YzI5gjW3fIB2lKs4kv6GNvLnP0pAsyMMZ4iv9BhaIpiFPb/4
         +GIgFGV6PKcy/TrM1ZHQLgNpQH+dqpPSB5LBDsQcivj+/B5pGCIeEZhSTIzKJduFjzQv
         X5fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981447; x=1798586247;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYBMB2iOuvwtNJYViBy9Z2IJIAGVxLWchuvsS2Y0vnw=;
        b=B+MopohPrD7NfXb3fm+Gaq67G7Gb7fxIGMrF4Ya2WLkGD1e33XReyUmrpmvpJaI3T+
         J6SAAbV2AGdbM0doQiakrSuQhrYANSsoPbIav52mjh7JkGXsK+uvmaYDKIzqSak62G16
         2apbSLltPhL2Lh1Z+4YVd4iRP3DM5SiX0GsQ3HsLNVvF8IqenEti4d57ikvM/+JaTfSZ
         YfItoN2zFJVdGOVkKbV14LmcyEFKNrR2/bgX3CDwejZAIfYE1d6O/xOblxu5JhZdRn0g
         oBVpvO9uUzfr5La9G9K9Gk9JC66REIW+8pZBFN/0XHrSu6oJsXGt22BYSmw8tSUAAbtD
         mn3w==
X-Forwarded-Encrypted: i=1; AL+hErFMyiMB5bqif7Z1Mf5TpuL2NlGNWxiFFsJ5T7FPgwplB5OTV76WK1nraTry8/guYvqwi1YAIYL0AQ==@kvack.org
X-Gm-Message-State: AB4q+uEBAG1Wo07bCJqCNk8bP3HfcnPeIwwOnNto2p3cmL5KZC8cujFu
	i4Au/IOTTTI0bddHmaHMXQMPzmsJpkFKaeIY6+4AeIyHXuXExit5bM+p
X-Gm-Gg: AZFdTZcXE9wEsxtJNEHijqQTjQfTyrpbMmRGu7U5Rrk3tl57d0s3gDo+TuIdqxp0toq
	4JLBuJMiCKHT5j4EW8Wk0OHm4oI8hTMR5CpSeis2jnp9QAyskTApRmlxfvbhwvIqW1izgQ9naHN
	0MuHWdgHz63tJeej//MNPSx7+sgJCIDY/akRqAgyGVseZipMBz/QsGCZtY6BeULwqdcL60aDYgE
	Yuq/kwK9iTHm0geL1U3LrDV5ZEOHsL4Q/ybGPix5l+jAtQCcKeOwNtEdghVNjAZsXw8xRH2dVBW
	v/Be4EIuxOIGs3kHCvwp7swoMbFF2skoFo/znUiru9ScWBYEgkDXda/4x+4YoYEvONv8m2qcS6y
	0pGEJUqZaaY7GR7gcXpiRAJvalKC7jTFRg82VNQf0/a0HXDToZQVQ0Ja1AfZncP3pf7yvsaoz52
	4FhnT12wBWM0cDi1KIFtKN5nW8TtNMa++A2CccOpAXNpzIa2G1u1k1M7ArKXjAAIfD0lmVInwWS
	f0sgMX5iUx913blUyX/gGyVA1XxFwcbHxpPUN07Ups9smv5Tpa1G/MUGr6n5lXWlaJ9wct7HsLU
	RHeEY0HOhln37c5uXJ/Gic4juiaQhBNAV59oo0bvQ8a9lREEyliGjzDS6rsfG+oR2WWVyMRBvXJ
	aCf0UGmpUJlXGrejphSCV6mADRqonbINncw+Kh494aSVXtFWskFlECmvWNXDbzwJKyY6gzL/4/X
	Z/oKWAT1aYQquoxkq0pUksN1KjyeDMms6GYcZNDhQNROkIpNUTT5YL4O/Ho2SwGw==
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr63253735e9.32.1797981447031;
        Tue, 22 Dec 2026 15:17:27 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:25 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] fs/proc/task_mmu: avoid subpage loop for uniform PMD THPs
Date: Wed, 23 Dec 2026 00:17:10 +0100
Message-ID: <20261222231710.319374-4-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222231710.319374-1-colinwsnm@gmail.com>
References: <20261222231710.319374-1-colinwsnm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A53EE10001B
X-Stat-Signature: c9dhn1m3qh1hpqq11cs8h4x45ap8o4p8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797981448-618458
X-HE-Meta: U2FsdGVkX19SN/NAr02wcK0etwFMFhZhqPKKhqQDqXhJi9AlGooichLH0e6Ve3zDz75I+NgXQwGrcuBzyP1lgXTmfPvoiXoJc4ERu4VUrTXR3VBYRDsqPE5c7RL3rVArtMLq+rHC1rGG6DeApfu+oH8zZ8un3mxK4fRXOfZNU4e9oNvISsmATY2Whp474ppXplN27jRClTLn1jGWIZPJb/3yh3ktFtECoA2A4Eh1lPDKZNpXuApOwg2JxXK+twaLcItFG0WXOZaDcE90xL7XdVJzfUWr9dVGP6gMrP60J0fsfxNCLFRwMuaqBHzeTuTNI0GbWolTTeZYN9fbXYJ5LubQHaQSbQSYjW90Os4X6jjTYwgGpAW1mXiekAYsIxWw5+g5PM1diTy1aaReY3CBHfFeV8F37NA67IMk6Ecw3fRvHdYTT/SyWsPzkIQZjqqeqXhbJocHNTsnHOxvRPMwo6tL6QtLKd2Q9z7RHSw+wd+CoAtxHWGRgGoQbKUESl0nuFiIE4bUZzX5qoUbnZ8aeHJyNgsFN1AQ59W2TSr3pHBDsvrhJQraLosTXITS0+b348lRl4d9AlJDiRkRFG4tF5AQ8HWLxWYMadhmS69vTh/5a1Lbj2fIgjjJIcnh157o7cTil2DgNsCauEkp/55eN6lGITU7ho0VumgCvwLa6N5bBN7s6LFOrNtGtr0/FeQ0HQC2v2i+0vQqVcFigY0l+qy6Wv7cS2qdM3qCqqTAj42IMJn/sDW0JoAUQubYNQygGdXt8pTIGRfGOGUmZi54yYt4ZcnN+rYGDZwpTlH0LB22CApMwArKejKfR1upQa1+OJCqoJZZuME2LLwpYwU5jICsbfeqm/BH1dXGNyi4zQNDzYyXrrKCypLGZf0r4uz0oJUPM7bVUuXhxHXK+FO018+SPyh1N/kRxFTrDXDJI2jhLGM3UMNWiJiQ27cXKQOXiyy6fg63+gKfiQPfKpy
 we83PbDD
 YBCbZBU3uWAjUC/3bzsb4MpUoOL4G69ZixT1PD6YtgB3/0ivRFWc/POR3O6Nkzt7bhgEvVRgcoHBUJlXMApB/fs4mqbQBsEhwJHn2YnpXLwmrBv4HHEuG9xilYQQvUZ/0lyC6cVsu2bFoh0jon2+JpEExNe9XiDfweU8ENaKe5JCCnrnbyKFcXVAo1tM+d8omdvFgzm1aUR9O61i3rWuiFguD6ANt5nEOjwHiT+U/fX6Eqc0c9gDF3eF+8CnRip77A3nOrgdUt5jGp3958HJ90/UPMKZrTxStOdqR6jdhPDI1gOMYyIcX/nzD0pbzsCrtg//Z+LQeIchpr92MHfwo5CkHUudcIv8b5dzGw4N7iEDnKcfyi4ia2DPtVYiVVv4/THuaDy0Aiu3smluhc+KaU6orP6GgloIs74huzPdlyH3+fTS6Wtq4wbjTp4w8dzDgu62xTmA7ydPlAqm0AmnnVNa5IqC4b1Cpfl21kMlUNcslBdnMyscE6pmNR180M5RqkeA2hRsJN9KEZSiJUIOmTsvJ/FNljGLi9rf6zXVapIeOPnpH3NyMwjsTFv2CL8jHiz7jzltYGMssAGfTKwC8/+aSiuyZeZ8xITe8BFpSYaLpevKRTx3eOUXgr9ZpqYl9jVKu8pLaZYMFHCR4txiinMapHClxzhQqvB1ECCbbPa+90m8BUN1EIAk9nbQcMEQtajor6qHHkP4mRA1ExbsjYQ0yb8GaQHswpr1ZPOcvj9zMxn0mgBo/jCmjh/Oucbw7FQ/BiXI2vajLVww=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In smaps_account_pmd(), when a PMD THP has folio_ref_count(folio) > 1
(e.g. shared across processes after fork or via shmem), the accounting
path loops over all nr sub-pages (512 on 4K x86_64, up to 8192 on 64K
ARM64):

- Under CONFIG_NO_PAGE_MAPCOUNT, mapcount and exclusive are already
  computed once outside the loop, yet the loop still executes nr
  identical iterations calling smaps_page_accumulate() for each
  PAGE_SIZE chunk.
- Under CONFIG_PAGE_MAPCOUNT, when the large folio has no sub-page PTE
  mappings anywhere (folio_large_mapcount(folio) <=
  folio_entire_mapcount(folio)), every sub-page has the exact same
  mapcount equal to folio_entire_mapcount(folio), yet the loop still
  reads page->_mapcount across nr struct page entries.

Introduce smaps_account_uniform() to compute the per-base-page PSS once
(preserving exact integer-division rounding without 64-bit division) and
accumulate the full nr * PAGE_SIZE range in a single
smaps_page_accumulate() call. Use it for CONFIG_NO_PAGE_MAPCOUNT and for
uniformly mapped large folios under CONFIG_PAGE_MAPCOUNT, mirroring
folio_average_page_mapcount()'s unlocked <= comparison so transient
unlocked mapcount races remain safe. Partially PTE-mapped folios
(large > entire) still fall back to the exact per-subpage loop.

Also widen smaps_page_accumulate()'s pss parameter to u64 and cast
(u64)size << PSS_SHIFT on the refcount == 1 / !present fast path, fixing
a pre-existing 32-bit unsigned long overflow for >= 2 MiB THPs
(2 MiB << 12 == 2^33) while accommodating (u64)pss * nr safely
(fs/proc/task_mmu.o .text: 28195 -> 28371 bytes, +176 bytes).

Benchmarking /proc/<pid>/smaps_rollup on a 256 MiB anonymous PMD-THP
mapping shared across 2 processes (128 PMD THPs, CONFIG_XEN_PV=y,
GCC 16.2.1) in QEMU/KVM (-cpu host, 2 vCPUs, AMD Ryzen 5 7600, median of
40 runs, on top of the preceding patch):

  workload             before      after    delta   (mitigations=off)
  pmd_thp_sh2_256M    0.123 ms   0.017 ms  -86.2%   0.110 -> 0.008 ms

Google Antigravity (Gemini) assisted with profiling analysis, code
drafting, changelog writing, and the QEMU/KVM test harness.

Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
---
 fs/proc/task_mmu.c | 74 ++++++++++++++++++++++++++++++++--------------
 1 file changed, 51 insertions(+), 23 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 1c58b6864228..d25ddbc6f902 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -836,7 +836,7 @@ struct mem_size_stats {
 
 static inline void
 smaps_page_accumulate(struct mem_size_stats *mss, struct folio *folio,
-		      unsigned long size, unsigned long pss, bool dirty,
+		      unsigned long size, u64 pss, bool dirty,
 		      bool locked, bool private)
 {
 	mss->pss += pss;
@@ -1011,45 +1011,73 @@ static void smaps_pte_entry(pte_t *pte, unsigned long addr,
 }
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
+static inline void smaps_account_uniform(struct mem_size_stats *mss,
+					 struct folio *folio, unsigned long nr,
+					 int mapcount, bool dirty, bool locked,
+					 bool exclusive)
+{
+	unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+
+	if (mapcount >= 2)
+		pss /= mapcount;
+	smaps_page_accumulate(mss, folio, nr * PAGE_SIZE, (u64)pss * nr,
+			      dirty, locked, exclusive);
+}
+
 static void smaps_account_pmd(struct mem_size_stats *mss, struct page *page,
 			      bool young, bool dirty, bool locked, bool present)
 {
 	struct folio *folio = page_folio(page);
-	int i, nr = compound_nr(page);
+	unsigned long i, nr = compound_nr(page);
 	unsigned long size = nr * PAGE_SIZE;
-	bool exclusive;
-	int mapcount;
 
 	smaps_account_common(mss, folio, size, young, dirty);
 
 	if (folio_ref_count(folio) == 1 || !present) {
-		smaps_page_accumulate(mss, folio, size, size << PSS_SHIFT,
+		smaps_page_accumulate(mss, folio, size, (u64)size << PSS_SHIFT,
 				      dirty, locked, present);
 		return;
 	}
 
 	if (IS_ENABLED(CONFIG_NO_PAGE_MAPCOUNT)) {
-		mapcount = folio_average_page_mapcount(folio);
-		exclusive = !folio_maybe_mapped_shared(folio);
-	}
+		smaps_account_uniform(mss, folio, nr,
+				      folio_average_page_mapcount(folio),
+				      dirty, locked,
+				      !folio_maybe_mapped_shared(folio));
+	} else {
+		/*
+		 * If a large folio has no sub-page PTE mappings anywhere
+		 * (large <= entire), every sub-page has the same mapcount
+		 * equal to folio_entire_mapcount(). Account the whole folio in
+		 * O(1) without walking every tail struct page.
+		 *
+		 * Because mapcounts are read without holding the folio lock,
+		 * use <= (mirroring folio_average_page_mapcount()) to handle
+		 * transient unlocked races safely.
+		 */
+		if (nr > 1 && folio_test_large(folio)) {
+			int large = folio_large_mapcount(folio);
+			int entire = folio_entire_mapcount(folio);
+
+			if (large <= entire) {
+				smaps_account_uniform(mss, folio, nr, entire,
+						      dirty, locked,
+						      entire < 2);
+				return;
+			}
+		}
 
-	/*
-	 * We obtain a snapshot of the mapcount. Without holding the folio lock
-	 * this snapshot can be slightly wrong as we cannot always read the
-	 * mapcount atomically.
-	 */
-	for (i = 0; i < nr; i++, page++) {
-		unsigned long pss = PAGE_SIZE << PSS_SHIFT;
+		/*
+		 * We obtain a snapshot of the mapcount. Without holding the
+		 * folio lock this snapshot can be slightly wrong as we cannot
+		 * always read the mapcount atomically.
+		 */
+		for (i = 0; i < nr; i++, page++) {
+			int mapcount = folio_precise_page_mapcount(folio, page);
 
-		if (IS_ENABLED(CONFIG_PAGE_MAPCOUNT)) {
-			mapcount = folio_precise_page_mapcount(folio, page);
-			exclusive = mapcount < 2;
+			smaps_account_uniform(mss, folio, 1, mapcount,
+					      dirty, locked, mapcount < 2);
 		}
-
-		if (mapcount >= 2)
-			pss /= mapcount;
-		smaps_page_accumulate(mss, folio, PAGE_SIZE, pss,
-				      dirty, locked, exclusive);
 	}
 }
 
-- 
2.56.1


