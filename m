Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B528606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EQk8f87g
Received: by kanga.kvack.org (Postfix)
	id 7CF136B0671; Wed,  9 Dec 2026 22:14:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 731876B0672; Wed,  9 Dec 2026 22:14:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AB526B0673; Wed,  9 Dec 2026 22:14:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5AA146B0671
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:14:22 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D6513C064C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:21 +0000 (UTC)
X-FDA: 85526605122.05.56751C7
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1C693100004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:14:19 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=EQk8f87g;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872460;
	b=hIGWVocbQpCxrYGuwkzzM2pqfdPPaF3dBeflIlF1qw8gc7yv1HD5hMW4kgddhMAFz3fJ4R
	lktDQe4PSwqVNtBMC5hClmpnE9SkOyy2oAMjx+GhLG75lUq03v82k/EnK19LdXFyJJlewj
	fz92wLmzfklnqhtOdyZk7WeCIQPXfLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872460;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dW8ATZFi1gzd4HrU7NX2ebcf/shtYTrGTjuMHXJ0cFw=;
	b=wToCuswyfihE3LuelV3BXW/5mVcTRS8cNM0PnwRz5ylCZ2SKPlKJn9E2Thz9cIHF9efUuH
	7GdyHnurMkGRUWjPZxAQnzyb2zNni6sGeSo9TsOwXAv/XO2ndkMZ4fISEdrbumAEhiQbJk
	6MYxuKHTnJ8ucaNiVI1XLd5/mF3h79Q=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=EQk8f87g;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.172 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c38cdd5b7so17161641cf.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872459; x=1797477259; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dW8ATZFi1gzd4HrU7NX2ebcf/shtYTrGTjuMHXJ0cFw=;
        b=EQk8f87g9PdYsT8ZrTTyYr9Jb96dhuapr4hFo2Vgq3qgQ/RMQPSvuHLvxTssZdgf4z
         rnOk5yFwYskcw3xl5+o/qmn0w/ujzpBMYSJ/bsewLEmlAjy7rajGXuulbIXJfLwAwmLa
         kMFl6hjeE2aLmjfXfc6COTd2wGO+VXFB5Yr/BBCKS0iCqMI8OKTiWSSicxT+gO9lgkxF
         4oKiek+4ba4mc0cXt0mmtWDtdfhc1+hZ1YIGdWl1dCidZ1BnMGqdqzjrlQciDAyHyErz
         XRgaU1QE7n6kaeX6M7l10NKVWFaaedorhh06vU6FbEsCOL0lEYUrml6YiTGWTV9fSbbj
         Qp8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872459; x=1797477259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dW8ATZFi1gzd4HrU7NX2ebcf/shtYTrGTjuMHXJ0cFw=;
        b=FUxyNpHOoUzdHVOQf7zfT/8Ihe+6Uiu2SPHRabk4bKb6UA9Spt5vJwr5EX12Tjw79D
         cVpU1MMncxNVtZ4y1KpQgFOFfkWknYQPwpgHNg9uHTiPhEDI8uAGbTNtSPVg3vU9V22n
         qw3mpD+9nhHA4SXza65YPextCdTp3zuNnIZwYHDV51fGUSFuAshY8AzGJoaa4IltiCxn
         u4hm5ehEbQIfRK3L1FSjBQ9Zx/AJQ5WTB7zzDzF6W0IazHkZ89kNDj3v8Mu5J8oBlDfe
         +tdl0292P+x/sZi3HPFLcRVqWcFkJpSDSlA3+4As4L6u9f8HDBwNfkxijkqnZvtiBW7Q
         ToSw==
X-Gm-Message-State: APuU4Z/O8MvN1rSc0z+Ep1qhjjiLtWwoOWlPQC0/8ouZT4O6Ono0wHr8
	NDFW2p6euwyGLkxLNJLPhXtGV3PwZIUS7VL0TFD6re0wTlh0hZ/W4hpnA5X3lWTXirckrj3+WHJ
	ge6Ll
X-Gm-Gg: AZFdTZflVizf0yxYe5niNJ9pKA/Tqx5/9mDqdzR+Y5gmmOKUaDbRV/8p/0tXynGajXV
	oyDz5pl3V/pGKuB81djRagOHJ/V/fE4xMOtdT9jj4tQaFp/AYNPi6mk0JcLlOpnd/qQMKHGi1R/
	5WTY3NGifiyQ3TALTN76yKWRA8ziYe4ku/6ht4qM9ggVdQEtEgVuL1kKr0ZBP8Orphomljub6KY
	0ThtR6zPpELhkR4B9zRyp69qm+VqOcj9141/5UnwlV3B2f7yO8mhgR2oeuQEVwmOaOgnrIEhOP0
	PJVywJcEtg+LqPKRDgxoE64G3xhj5AAosWE68O/UyCZKmFqa6An+5oOTgGHDYHq9PABninuD/a2
	qi5eINMhMDNS7wdXkDiubhqsQ0xNJ9ulR0SMowEPEiU6/SabLYhu7JeCc2vbLMsqHDUhrCphhFw
	V6SJxSRN4is9hAJ51+t2vdkiSWpIkS+JE65NddTGacuesOCp8NahGtp94Z5nZbNocb5doUxfeXB
	4PpZOjLwOHlXdh+i2EKHKok0R74dYFkRo9YSkirK+APcOwj9lQrEebnksyv8VprhCcu2cUnFIuK
	OOygztcB4UPATNNhCVdOt3PkGr/7ODuciEHggIeeudRMl2LYrnEQUCi18Y2ut1m3dc0D/nn74Xr
	ltmZTOzUDncjd9p1q6Jnr+cGRt/Zl
X-Received: by 2002:a05:622a:2b4b:b0:55c:216f:38bb with SMTP id d75a77b69052e-55e7da3cef5mr64680011cf.36.1796872459203;
        Wed, 09 Dec 2026 19:14:19 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:18 -0800 (PST)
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
Subject: [PATCH v3 08/10] mm/madvise: separate the PTL-held PTE scan
Date: Wed,  9 Dec 2026 22:14:01 -0500
Message-ID: <20261210031403.3567263-9-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ejam8j1rgefe15jbmgggtsij1d6bta4u
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1C693100004
X-HE-Tag: 1796872459-529681
X-HE-Meta: U2FsdGVkX1+Hy9kDdVxNnyQOOQd3x32bLANGVmbsgyJUK/IDmu4c8LmkL8ySUl0+W0j2H5xUWERvNq/jQtfDHW2+Dk2vHulWAP0rRIz037ZURtch+r0ftV253WvWgIVoq0gps1mV2y59MPajLGT0x20pzy5Pw4Al2eV2s4KrStv++WOuPLAZt0JXr6oxKgdHBgaHbqyFOf625nTSDVnTsA/UXo1Ny92bHa79iCDELEWxR/Fpg0/O+wsXMZfsS6SlYPRQcC3yB0QGI/MgYVsY1UYqa2oEtVJitidvWNNMHV9Wp/qVaWvZYruAFnHo2WgqIDABiW2uG4C5Dw3QvFoh4w9n71tifV67ETq2m6S9q2z9PK2dwikUQufOdJjQBT0cZp6NAOwwTZjI9ssj305NULpnuiANPM51ZwnluC0NrWKiG/qBAEDBY3lH/6U9LcLdIeeVVQmqIEomKLaBvrBMdk8jdfR3P78Tn4AtF2azibf5V4p9hxZilOhAFyTBNu7QVJe8X1ZVSfFZ9Hwh6l+NpN2PfPNeuSeJc4UiitUH/lfkkaaoIRwGGK9RwEk/7vSnj/ZdQ+ejBgwgZfVwuXLFT97TpYVH+sPRfcdHcejhoVY4pX0bbJ2LAmcfSG+1mZ/wb/+hLXqtURyZj2aDlUogVVb/1xviDlpjs+UDfhj4g9FfQoA2xaF40qoMMPRa5H1zpV1h3v8H23ah3rlF9mCDY2VgMXVWyLO/5gBPjWRHd4bfLF8dxaPZ579RIcS4jqW9H/M81YANUl5x3si7vDRCudA3QhBn7W4VHo4KE4MX/EZmtxZwv6ATcE2QPRfuQCl5CHGbtgVv6EpHJ7HYxUEh5b/RkgKlto+dS6XCqHMv2sPBgxdGiWRfuBc3XxZN7yIkMBfZzNV651SFZ7ur1OQHxLOGdAO1fSzQpAPBzUDbso0OPRMUsx32nsZaKZqxpr8Cbmj2l0IEMZE6nLnpNNn
 2fPU3YoU
 qkJ2WzEbHksD/t0DmZaUDbQgmx6TwMkm76kdGel8TZvn53jSqx0F6lG2soWCzQ90PDldDNZOjEACInfh3emmzdhpElpXNfY0VnKVEnYZA9WRSrZEdDjYVJE0Y5skp7afQB0XInyU5PsK5/19Zepb+h32VA4JN3xQSGLa9J1YAGG2BZKVjaJETSGXTcXKpZJjDZzzP5SHKJ3y0oE6fhYQYfQEHfVNnkuZ1VKUvp7kjtxHik7HJSaJsrCW3JKxICURIvyqt+rccgu4EkjI6wJ9kxFpKnDPmAKoCDhhbbNRZOgG9YO8sXK2oYmOumQzPi7vA9bJnoPwBLyqD/C1vb4IUIOciW2iTKeNBghkmEJ4Wdv2pJuiH88f74+Te8262fM6Qps6n3Dlul1i+h/Ka30BKKtzqlBPI/frgSvKNRClLjU9+doeFdst31y1ff02zr51z2ds/O6OC44URWx6gspZHXXd1IBJwKKpsOFAGC8DXHOX4ExM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PTE loop's scan is broken up by the two places that drop the
PTE lock: the periodic reschedule and the large-folio split.

Move the scan into madvise_lru_pte_range_locked(), which runs
entirely under the lock and stops either at a folio to split or
at the reschedule point.

Both lock drops now happen in madvise_lru_pmd_entry(), which restarts
the scan where the helper stopped, or past the folio's PTE batch if
splitting it failed.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 67 ++++++++++++++++++++++++++++++++--------------------
 1 file changed, 42 insertions(+), 25 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 39279154856e..f79c2015a49a 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -598,6 +598,33 @@ static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
 }
 #endif
 
+/*
+ * Scan PTEs under the PTE lock until a folio needs splitting, and return it
+ * locked and referenced. Return NULL at the end of the range, or earlier
+ * when the caller should reschedule. *addr is left at the PTE where the
+ * scan stopped.
+ */
+static struct folio *madvise_lru_pte_range_locked(pte_t *pte,
+		unsigned long *addr, unsigned long end, struct mm_walk *walk,
+		struct list_head *folio_list, bool pageout_anon_only, int *nr,
+		unsigned int *batch_count)
+{
+	struct folio *folio;
+
+	for (; *addr < end; pte += *nr, *addr += *nr * PAGE_SIZE) {
+		if (++(*batch_count) == SWAP_CLUSTER_MAX) {
+			*batch_count = 0;
+			if (need_resched())
+				return NULL;
+		}
+		folio = madvise_lru_pte_batch_locked(pte, *addr, end, walk,
+				folio_list, pageout_anon_only, nr);
+		if (folio)
+			return folio;
+	}
+	return NULL;
+}
+
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long end, struct mm_walk *walk)
 {
@@ -629,34 +656,24 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		goto out;
 	flush_tlb_batched_pending(mm);
 	lazy_mmu_mode_enable();
-	for (; addr < end; pte += nr, addr += nr * PAGE_SIZE) {
-		if (++batch_count == SWAP_CLUSTER_MAX) {
-			batch_count = 0;
-			if (need_resched()) {
-				lazy_mmu_mode_disable();
-				pte_unmap_unlock(start_pte, ptl);
-				cond_resched();
-				goto restart;
-			}
-		}
-
-		folio = madvise_lru_pte_batch_locked(pte, addr, end, walk,
-				&folio_list, pageout_anon_only, &nr);
-		if (!folio)
-			continue;
-
+	folio = madvise_lru_pte_range_locked(pte, &addr, end, walk,
+			&folio_list, pageout_anon_only, &nr, &batch_count);
+	if (!folio && addr < end) {
 		lazy_mmu_mode_disable();
 		pte_unmap_unlock(start_pte, ptl);
-		start_pte = NULL;
-		if (!madvise_lru_split_folio(folio))
-			nr = 0;
-		start_pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
-		if (!start_pte)
-			break;
-		pte = start_pte;
-		flush_tlb_batched_pending(mm);
-		lazy_mmu_mode_enable();
+		cond_resched();
+		goto restart;
 	}
+	if (!folio)
+		goto out;
+
+	lazy_mmu_mode_disable();
+	pte_unmap_unlock(start_pte, ptl);
+	start_pte = NULL;
+	if (!madvise_lru_split_folio(folio))
+		nr = 0;
+	addr += nr * PAGE_SIZE;
+	goto restart;
 
 out:
 	if (start_pte) {
-- 
2.56.1


