Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFF3E606A336
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 04:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/ME6AS6
Received: by kanga.kvack.org (Postfix)
	id D23246B00EF; Tue, 15 Dec 2026 23:24:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD4E06B05B3; Tue, 15 Dec 2026 23:24:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9C006B05B4; Tue, 15 Dec 2026 23:24:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8841E6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:24:55 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9DBB0A81E0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:24:54 +0000 (UTC)
X-FDA: 85548555708.11.C51C5C5
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	by imf31.hostedemail.com (Postfix) with ESMTP id CBDB620005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:24:52 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="N/ME6AS6";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797395092;
	b=B7XSyRk/sdaIuKEUV4hGFrwV/LCfTQvxaOTvDBAJoyeqRr63paNSthxNhT3l8zCz8STPj6
	6gkAwQp+Tf2KVIFKWkde9A/nSrVMfXDHtTsJeKUueciOMcmwA9hLAyMKO+2WDZ7OEVGwMd
	0x3x+BudeD8U2ojJXYt4YwS2bLZ1tUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797395092;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
	b=w1bUZwj3c0nxuyRRoKoRMHnq8xzl8WyT0w4o2iUBPiVikj2Re9udOzlmzd86i/dP6r2wzk
	TUTy2lc8DFdTUwavPbX4fjXBXXZyDdMWl//D5Ji/COSTX5G6KxpOdCYirDbRENeXyFMcw2
	7s1KoQbcn2NhbD9v22iikJEQoy7XlnU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="N/ME6AS6";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so6117355ad.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395092; x=1797999892; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
        b=N/ME6AS6Oi/WswIh5x3dp1+jvw7guvytGO6xxsyG7x15BN3bEb/7XBvRDMXVoF4KAA
         CrKR5CkGN6iYZafU23QJPMWwGPbTBmP+v+182Yi6huIUpv1hTRVhfaqTfBheH/vp2j2D
         mOIm+Ce34q4FONfEHqgfXmR57umspH3ftU0U44JfBijMeup2UJmCrxeuCqDQsEeWJ5AV
         rcw6i3fiEpfk+ILfsSBT8lEEWj/UNOLLlm2q+9Jq4LswdGxfKK63mHcSLjk9cKT/mQCr
         QuixYFxImw2SNwblBdF4v7VRggrU8GBlmoyeIRc8/NFRJeumqb+jDE3dojmb9nVffV8i
         Ib3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395092; x=1797999892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
        b=QSpoJWaeful571UYSPvPlpuQEPOAmlddO5Lr6oAVaIf2DpSZgMZKb+vQYX0JYgXve0
         MZ2ctwCtYOwcB17fto7fpbxx0qSpxBH1+ZVKA8p0O+l1emSEzGR/rASwn6yzgpC7QtEU
         E5nyVHbcQjJqMGKSYNPceFdtB/UXKqpbqvrDq9ObA15v0ctRDLGlp/aRUN6dU2sarS0u
         HaTSm9nMfbectyNHgeaFHHlljd44ALVIB6HEM6dOp5Tt42naNs84d5BEsTHVcsulQyha
         viyLSdluDSmdJxJ6yBSb/vEMezB9+Qqmv3jl7/b1ylAungA6nwAdYlYjiMceu7nNPmjV
         vsFw==
X-Forwarded-Encrypted: i=1; AL+hErFGx1dVMjTUPymCrPXG1U/qonBByoQOqiKJu2dqKe+hSl3esfhFM9aFUOeW1wIMMTDJlSWx67kfrg==@kvack.org
X-Gm-Message-State: AB4q+uGY4d8CdcyKOTPOZbOEmsfQteePmBRueDZFVx5d0DQIouRdlQBK
	zWvEcmvTemq+JBNTmzUiE33og09fziEtdLmTM72kYD0GZmoPVy6i8vPV
X-Gm-Gg: AZFdTZd+RC0PaZzRGDvgw7X777U4/ufzL8QN312GMum2mi8BYBrR+ZG199U0ZwBkz5g
	anNirKtSOp7iTTNf520nDfwFMFSF4fcinbLWWqpQeYrOse7cX/Xmdwdy9D24NoZYZ8ZjygDZjcL
	4fdX1HcH+ZRApGvt+nqWr9tbeLN2UdtouR20CYU5D1+7PRQrWgXNIlnnGrtziYasdg84DK9SybD
	oYNdOuYwpEc9ynm9aKNgY0yqy30gtLZMzRl1nsKUBIZ0Mwcsv/UD6E8iHwQaeToxiFq2RNs10n1
	xTpV3kY2ZgmiinGyyelzI7Yr6+n2RFSjr4v+V3FIiBeAX9PkeX4BLZZn3s19ldyKAeTbee0wdc4
	+YsVZiNBwTPAxCEML/GC+xGwruM+Np5FX9FExgBKqDJwzq7CAAEXt9E6h6/y3sU2ZwrgqGM4NMw
	DF06lHUzYls9tyqmkDmO3AkRbBcHchJ4c5G0MOMk4bf/SUYg6tf3RFzfyQc5Xmlhbydpn1DIm30
	/OJEQlcR2tgq6FvO4M/k5lHnd7SMM1Xb21KyJ9pWP6kG1azw5T9ehFIeKvcSV8lYsASZ4tJvfSP
	xLvhF4q/gjk3+awim99y7haQv9/Czt0q8GitsdAQ0uBt4GkGXxaZKiTQFPrAu/U=
X-Received: by 2002:a05:6a00:421b:b0:8e9:395e:9348 with SMTP id d2e1a72fcca58-8f08a4366a5mr857011b3a.1.1797395091490;
        Tue, 15 Dec 2026 20:24:51 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm3581472b3a.57.2026.12.15.20.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:24:50 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: david@kernel.org,
	vbabka@kernel.org,
	rostedt@goodmis.org,
	hannes@cmpxchg.org,
	akpm@linux-foundation.org,
	ljs@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	hughd@google.com,
	Alexander.Krabler@kuka.com
Cc: liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	surenb@google.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	apopple@nvidia.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	harry@kernel.org,
	lance.yang@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 2/3] mm/migrate: skip mlocked folios during compaction migration
Date: Wed, 16 Dec 2026 12:24:29 +0800
Message-ID: <20261216042430.3383748-1-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 49tqy8pcgesqwj3iqng8jbezbiuhssct
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CBDB620005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797395092-503348
X-HE-Meta: U2FsdGVkX1/iIrFEL3iXTTjbGtl6S9a0VH2gnKFIPY836QAzMfnvgGdIOJrmCw3vHcME0XhbgmV0zLqnXJ+E0+w3jMsYvPQhjybzQj3qDO3uj0j8S+pBjATCRUwxsEedn1fWYL8KhzqeOCG86iKNId+dMSQa9wES7ebD+rBW0p2CwySye/ehR96APecVHdiaCPPZLinKg2H18utTdb/bx+pfxIdg61VAjIyZxL84E0R2mA9XKNM7tMs2JE+dMjuJ+ta9nSWqpEIHT8s0Cl59pthnAXRaASIrZRfxX8Or0hGeClde0GfT2x9W03GUFgkwdp4UwFGa6GSqdYpZmsG76pHC6mzAIq2r7WrBk0N7wMQy4hS51QHUQAdp63IzdNzcz6Ox1tc02AqFCQVX+eC1n5ShcHQpl/Q6Xy5KY8h2adpiFotVJg1pOMUZIuibuqfvNVT1cbsK//K9um6CZlJEaJRYTuZgV05HCe0lKgkUmEsyErijDTBaCNWv8tNCWNSORwN/65Yv5HqyJUCUEm4SzuU4DMKqURA5t4dXvINouAAp/T+lHHj8WysBwhl5JjvQ56zxORCVLtDpdHfnno0fXVKn7bmnykSKOWVZQy+1xuSj895l9Hr/CLEpaTy3ACagQ2El+1fnR0aWd0xDuZNLuINpNbkIMVht5xQTEEW/lRY+dEODBgxPKNnXgoDWN6sM4K/hXqxQWXPFc8dNcMUlFK5oiFPTEvgaBHVG4V2HaguEOb8zjbyXQogHZW5keXfqeMD2Lephz0CcWzEqHFxIKQDewLzhu5lwpy7xdLgnYEDdKdiuDt5CO+9JozFebJYJWNF/xgejORIBriap5E6gZbHvMToy0hP55we19EfcAGe8+9zEkZkfLc8QVNLsQJQT/exWNXmPkl/FVyfs+urNHvUgjUSK+zIBEwfiuhUmBK2rjvpHdMSUarG1Qau/g9B28WVm+6Py3qS/SMQ590O
 GFmj3c3P
 hBeYQafrxCyermlg6b+8ocjv26HqZTPVyYj6BRyp98+EvMiYlZYT3l55Owj2K8t9BZPVEwbT5+iuh3LKH+02L38rTg4VC51WGqJlRFGkG/thMkCZVlzUfFqw4PsrD1+NwRz1EeTB5gPTpw/UqvVPPB5OUN/DelxvTc+dta6crJzrv22TDpA2Q+kwnoTYxrdk3MGulCYIRSPHoqcPJZZ0tn0fWucHRAcV+vr4Zo7f73yP9wdstHFHqUmM1NaDAQPVukCuH9jf0uOm7mdAsDWcWLHSkAlEe+2lsPqf1qhuT66JxNd/FHgo+/R3TNut0bf1ho3sZqQADNUYxBvhfgyet4qDOx+Yh0FlBuTmVx4P6zpjkt64GinkBJDA+wgob7YdT49YFk1+A7afrppTtn/5zQgHFdpyxEB6HlFNSKBNPpdaAKApkFeE7M/LGcZNse0E2pVr+P56tlwtVAnJ5p2fMi/a9pR+2m85hdwhJofkSWfJNNI8sczAsWt8r0umA2BW4eebmLa5Tld6E/TG07YC4zS5SGXieWqTiON5XRrnwKFXkYI2lBIxHX0kKSC0pBX4ZmAxPN5R/bhWUYc3e6YSohHMXI/tqGJ0DcBryrueoIOlGUdeSGdcs24YUTQ5SCKZsx1B9bHH50Yh3elRDCbhzfmnTRPJbOj+0Bf8kERagoe50umUqvbdSqDvb69of1g2hFpgVFJ8cqd44lqHbDlkyf1QonZnYQXdFhS8yI95d/sP/4oWrestE7bHV/zDfcj36dUBz7y8oEa/fMRLx8MU1nhciyqvLYFFEFpLJxN22DybWfKJ2uGBZFzS3edmrR/C8+lXGKcFFkrJohASYfUY6sFY4H4Ei019rr3d4S+yeVw0ujNCdauR5nnb3pXfSUtPRu6Dog9T/LnEruwy8hJQUOLfucQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

With compact_unevictable_allowed=0, compaction can still select folios
mapped into VMAs marked with VMA_LOCKED_BIT and install migration entry.
Installing migration entries into such VMAs stalls later accesses on RT
kernels [1].

Cases of compaction selecting PG_mlocked folios:
1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,
   which checks only PG_unevictable, can select a folio in that window.
   Even if isolation checks both flags, mlock can set PG_mlocked after
   the check [2].

2. Partial munlock() can leave PG_mlocked clear on a large folio while
   other PTEs still map it in locked VMAs.

Check PG_mlocked at isolation, migration setup and before splitting, and
check VMA_LOCKED_MASK under the page table lock before installing migration
entries during compaction.

Link: https://lore.kernel.org/lkml/c372e68f-2bfc-45b6-a431-01bf55717247@gmail.com/ [2]
Reported-by: Alexander Krabler <Alexander.Krabler@kuka.com>
Closes: https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/ [1]
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 mm/compaction.c | 11 +++++++++--
 mm/internal.h   | 17 +++++++++++++++++
 mm/migrate.c    | 14 ++++++++++++--
 mm/rmap.c       |  7 +++++++
 4 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 883d1102057a..1c307adf735a 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1116,7 +1116,8 @@ isolate_migratepages_block(struct compact_control *cc, unsigned long low_pfn,
 		is_unevictable = folio_test_unevictable(folio);
 
 		/* Compaction might skip unevictable pages but CMA takes them */
-		if (!(mode & ISOLATE_UNEVICTABLE) && is_unevictable)
+		if (!(mode & ISOLATE_UNEVICTABLE) &&
+		    (is_unevictable || folio_test_mlocked(folio)))
 			goto isolate_fail_put;
 
 		/*
@@ -1928,6 +1929,12 @@ typedef enum {
  * compactable pages.
  */
 static int sysctl_compact_unevictable_allowed __read_mostly = CONFIG_COMPACT_UNEVICTABLE_DEFAULT;
+
+bool compaction_allow_unevictable(void)
+{
+	return READ_ONCE(sysctl_compact_unevictable_allowed);
+}
+
 /*
  * Tunable for proactive compaction. It determines how
  * aggressively the kernel should compact memory in the
@@ -2095,7 +2102,7 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 	unsigned long low_pfn;
 	struct page *page;
 	const isolate_mode_t isolate_mode =
-		(sysctl_compact_unevictable_allowed ? ISOLATE_UNEVICTABLE : 0) |
+		(compaction_allow_unevictable() ? ISOLATE_UNEVICTABLE : 0) |
 		(cc->mode != MIGRATE_SYNC ? ISOLATE_ASYNC_MIGRATE : 0);
 	bool fast_find_block;
 
diff --git a/mm/internal.h b/mm/internal.h
index 3cb66ab63bbc..1fcdf119d2bf 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -948,6 +948,23 @@ static inline void compaction_context_exit(struct compaction_context *ctx)
 	else if (ctx->capture)
 		WRITE_ONCE(cur_ctx->capture, NULL);
 }
+
+bool compaction_allow_unevictable(void);
+
+static inline bool should_skip_mlocked(void)
+{
+	return current->compaction_context && !compaction_allow_unevictable();
+}
+#else
+static inline bool compaction_allow_unevictable(void)
+{
+	return true;
+}
+
+static inline bool should_skip_mlocked(void)
+{
+	return false;
+}
 #endif
 
 struct cma;
diff --git a/mm/migrate.c b/mm/migrate.c
index 05372c7ced35..83084d75e529 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1307,8 +1307,14 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 	if (!migrate_try_lock_folio(src, mode))
 		goto out;
 	locked = true;
-	if (folio_test_mlocked(src))
+	if (folio_test_mlocked(src)) {
+		if (should_skip_mlocked()) {
+			rc = -EBUSY;
+			goto out;
+		}
+
 		old_folio_state |= FOLIO_WAS_MLOCKED;
+	}
 
 	if (folio_test_writeback(src)) {
 		/*
@@ -1643,7 +1649,11 @@ static inline int try_split_folio(struct folio *folio, struct list_head *split_f
 
 	if (!migrate_try_lock_folio(folio, mode))
 		return -EAGAIN;
-	rc = split_folio_to_list(folio, split_folios);
+
+	if (folio_test_mlocked(folio) && should_skip_mlocked())
+		rc = -EBUSY;
+	else
+		rc = split_folio_to_list(folio, split_folios);
 	folio_unlock(folio);
 	if (!rc)
 		list_move_tail(&folio->lru, split_folios);
diff --git a/mm/rmap.c b/mm/rmap.c
index df260924a075..a1161acfea34 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2489,6 +2489,7 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 {
 	struct mm_struct *mm = vma->vm_mm;
 	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, address, 0);
+	const bool skip_mlocked = should_skip_mlocked();
 	bool anon_exclusive, writable, ret = true;
 	pte_t pteval;
 	struct page *subpage;
@@ -2531,6 +2532,12 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 	mmu_notifier_invalidate_range_start(&range);
 
 	while (page_vma_mapped_walk(&pvmw)) {
+		if (skip_mlocked && vma_test_any_mask(vma, VMA_LOCKED_MASK)) {
+			ret = false;
+			page_vma_mapped_walk_done(&pvmw);
+			break;
+		}
+
 		/* PMD-mapped THP migration entry */
 		if (!pvmw.pte) {
 			__maybe_unused unsigned long pfn;
-- 
2.43.0


