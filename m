Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48563606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 04:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5SBtMZy
Received: by kanga.kvack.org (Postfix)
	id 4C2186B05B3; Tue, 15 Dec 2026 23:25:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 497576B05B4; Tue, 15 Dec 2026 23:25:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 388C66B05B5; Tue, 15 Dec 2026 23:25:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0AB076B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:25:22 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0B5C2A03D6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:25:21 +0000 (UTC)
X-FDA: 85548556842.02.B2A78AD
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	by imf21.hostedemail.com (Postfix) with ESMTP id 36A441C0010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:25:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=J5SBtMZy;
	spf=pass (imf21.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797395119;
	b=WMBjhgtEw1bzeLudOqBGcDuWohsu01HCxbuJuJgeZM5/RLuyubE9GbWq88y0EQ6fqrp93i
	UxbBXgonaZdNVCirhNBuhRvSfIWxWr1dSOM6hCXhGHZq4yJEcgqnfOLZwx5D2KPutDiySC
	zFIGtiq9eTgOee/F5aPjxpw910FVQ8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797395119;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
	b=G/XdsOkPxqTIf/0JlCLMDGggF0KMsa7KHQwYNjibeuc9cUqteiVJQl43zT7TsfmsbEaaxW
	X5emGS/74NOufwuORi6ZtqjjftZj04gHSWT2NiU32seV6ROKm2GAXBFCaJ2Wuvr/Czt7B9
	e86o4ryTorTiyS/5URyF583yIECPRK0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=J5SBtMZy;
	spf=pass (imf21.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce18ca183daso770271a12.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395118; x=1797999918; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
        b=J5SBtMZyFhTuM5wWqgBMH2EnAf8ffwslfSgp9Byq/BfvETFkkJGM3F1IqmXdSI75SR
         4nexc8bPimPDhm7dO+kP2UIGl+NLL6cqRofPey1aG+/x832e3PbMsK8kOy0LwTq9SUhq
         tA9Auh6un/FUiDryVYM+ARd4j+gL4TifLhdKmkPoxQcN06wdudZwQivrYHxY42R2hqQu
         qeFegPtAMf67E5Thpbf1+OcM3zn8mNgGR6vCqGZZOOM5A+wxGMdkHdXOibayigzEprxw
         nNZOzHYG+Sit5IOF5s2Zim83QQak7QqYBPxwv1q9Cw6/O+HrX59Nbn2C3dJgVTSOftP7
         7PYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395118; x=1797999918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
        b=yBvRl518jU31Q2ExoFOtfMiTS+Snmu6qQsJeVBPH9d31xH3yUXq2OHjFRCLjQfeKpE
         c3E8F/TT7NHzq6dm54F8tlv1F3k51Ltuj7bMMVcYuJIHaLHXd0LJwN5wKlyNNpuHW4Vn
         R3CHEEnkJB3OwhBQFtNWDbU6sv8Oorw+JJZWEJJuJ5QGYjU/pcOqet5WUE8fvQ6qGUvj
         wvHiUBXX4gVuD7RnuWMB1PTLycexDnN254KDgpA9iyvcznjVHEGUKQ6cReQhGp3OfbR3
         u1DAKfpWVHm9y6FnkInnQtJw1VdFX1/MDKJhf+EeGDoBuBHxa2QGv8jgwDpmvDC7KNvH
         iGNA==
X-Forwarded-Encrypted: i=1; AL+hErHhGJwtEpCKZGWlV4uX11snh73bq8x+ZXOTEBz1A2Fb4hndK7h16PfUS1y+t+2PTTYg560ktbaJDQ==@kvack.org
X-Gm-Message-State: AB4q+uEj8SBe8lL4sOVHjtjzO8NdyRHHTEABefPHuI0ayAOFCeVbxHhj
	UNZ7zfD9aD8mz3Cc7c6gceawdFF/y10KYOEH6x+PR3eaGa7ZYdpN/SYE
X-Gm-Gg: AZFdTZdnYuvEWf4bgf7tKHLgqZ0y8+U1jFKgDub5SgmKd2EXQuewZYeuVDKrzOeao9R
	ilhxgGcwUISJjgrQMrBsayRbBf+v5JI282JGNvTPNe2vYyD4MoWLNnMet1aVyPcUQ5FifLNk63o
	bR4wwARI+RseGO5lXD8FjFqQRw9YyfgfzfSejEh16dbkIr7aDyrvSuUz65t4DyMIMSun8JDDgy0
	zPDpTtTNBCbHWDRwOyjkqJqBrxg5t3jJ9NA5vRAtuztOqsdxZrsKb0b2xj8ZezpJQuic+m3IDnh
	7deUX1XTMfgisrKjaHx6KuNja21POoKMmRD8NFo4PpNXAGGD2CF++0KcrXUtxNDsWOx0teNuXom
	ZIiyr/ODuc/ujeOFO6R8fhMbxQWSNcZQp50RD4pNVhTd0TEdrVTxzBMFbaaZfeaegQxreszwy1e
	KC/fuQOAOHeYgnLm96gfbaYucuPd46Obka/YG/1VJxmKfbCFajCJ4k1VaK5SHxL4N68Ql3tb6+V
	YM+ZhfU2GQmV7GGlCLznLHw5R0Qf9Me5wJIGLh7pREB6GDE5FARJCWmTucSF+B1A+m004b0yK2s
	TiKsj1zC18JQFtxQCRupksi09azihUoaelH1Yf+SYAtW8VEl/+Q2WZnoy+0QfB0=
X-Received: by 2002:a05:6a00:1808:b0:8e3:ea71:84d0 with SMTP id d2e1a72fcca58-8f09d9bec48mr963513b3a.0.1797395117785;
        Tue, 15 Dec 2026 20:25:17 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm3741724b3a.6.2026.12.15.20.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:25:17 -0800 (PST)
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
Subject: [PATCH v3 3/3] mm/mlock: wait for migration entries during the mlock walk
Date: Wed, 16 Dec 2026 12:24:30 +0800
Message-ID: <20261216042430.3383748-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 36A441C0010
X-Rspam-User:
X-Stat-Signature: bbso17sykkdnespr8ikug6gut5q5z7ug
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797395119-572096
X-HE-Meta: U2FsdGVkX18tO9wctuZlTM4l2SKtyC3ab8hRNtR4p3x3bqSEoGNZkPSrGMdHEPfTQQFwR8PkaJuKMzhgEFV+fqZIJZi4lp8Kzpws/HNZnWuVdZ+fFnGy34ep977k9T1U0X41yKvB/C/g3ApLGjXUvTKpo5UXF4tHZa2adZVgN1P5m3/cOHRHaHndNQmhhN0oZA/czMxyNC5YviWWktMCA+ioStuKDjdBp9WuwF9Gi1ti/H56/qp+pa+L8IsCbXA6JdmQIUELaKjxe5sBVTx23yLO1zNs8eA2dOmk344mmXIOWr7d6IsbuNsqdn/zpYlrNpMBcQduogcRD6DSKsD1KsW7lzwst4CwNJD/WaHhEvKeALsFgqtsmTCWPZKC389NuMlNC7uV2dLZPXMCSiRNf4xsMDGAzYRYlpAmN7GYNhHBHvyvqHbwicYb0cCmmcuRMHbanR5sxcMuEaue5j8nnaY1ZkuaHhOQ1jWLki+OSFgO7XD1WdGhDw8qgjpBuTLZSnca8C2z5UQ//9pF5nNfsKVQl/cpdLSXYWN8LX8jByrh8uXoxFtwsX7OaS9Q++P2WV9V+zLW3zB1GO2cZSEaLaeOTe+yFOODJIdHRl4WgQO1FIKsK1M+uIJlv+yI0EynUlVNrIvzg4CSdy2gsU7KMLOxWq7iOiHPQQrY5tVzhq97CAE5pokdTooHHpR0ce1CdEtk127+5Asfsqi+3hxO/T4AQYL87M4znoAYpfF5IvObCEZEC5rmrrV+AWEK7eoeLg6xQms7NQcSEUbqfarOe/UphbkUOeWHtn6ZPOUWCfn1etiULeIcFyqlD15o67imkmn0B1T4JY2m1TBSAALOX1SL4OYT7TJUUVZJF5/OvMv67wCSC1oHVPiMZJjRT7SVc/XjTrH88JRANFh05Wqxf3iCfB3r5SdTs9BqKLRdbzhmvjsW7s/Yjlr5qOYeM5AmnAv/lyjLoymuIOeXM7P
 SBoAGBU5
 TesZcN/L3wohjqwZQQx0GGx3SdOMxNLv5wYVPBhCy+6zvVfWuRcaKV5gwMvrahsw1K1J4rdKPoqjH8e7tjYQDpjZ1x66jEtOYhgcfdRZ6ng+XE3Vw5jLmcH6693Vc+kPWcyYZwFdMH7OCj/OLpNtvQDjS/mvb8+MzkfEZjDQejYJhBfuE7HaG9YF3+b09dywDNxIfJQCIHg0Q/Dm+3Lls5cL+Fg4B/S5UtBdaSCj5A4BzKmjtmy+/wS1UfE1rJxI2kKEMX544MDM7ffm4N9FbseUynOq0GHwUHpV3zcRLl6ZSfZCQ9KNbIE9Av6FRcXpOTW4hJ0MLiG8Q6bpcnGTzf6iQ1oJTpY6g1l8u2MjWf2a16tOS4+3xb8qcif1VS05ag0C03DeonpMe+xqQFzAbjnU8NIYFuMV2FJowg9hTSUefrtMmP4ySi0NKW6L01w3dbG3Il8Y0DsCuNV1XginxTe/75RsQqfxAgKw3eIzgiyCLgO/4yG0/GtKIrKHREs29ndgCw/Ge4WP/fvKefNHGqrIZa1ESriSZhv/h3bYN7ArM1FWoO7cKVIDl0QTQ7O+R59PoUvwfEFrH6KrC+tx+aWnoIJhhRDgK8Lhydib8Ox4YDH2kKDbnJGIb4XS3XBpcE9hQgOYykeCq9qmy6K8RxVQdV82Qbs0KZNkEm2ObIQVpxTsnCBmL3A/D4z60wnn/xqMBVJEBLmJq+VDNMhuwbTtCgumO7ENEsdWNfVd37CNEUe/WoWwU2xPTTgMfcno53yMc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Compaction can install migration entries before mlock marks a VMA locked.
For mlock(), the subsequent __mm_populate() can fault in the pages and
wait for migration to complete. However, for mlock2() with MLOCK_ONFAULT
or mlockall() with MCL_ONFAULT, populate_vma_page_range() skips
VM_LOCKONFAULT VMAs. As a result, the syscall can return while migration
is still in progress.

A subsequent access to these pages may have to wait for migration to
complete without priority inheritance, causing latency spikes on RT
kernels.

Fix this by waiting for migration entries during the mlock walk when
compact_unevictable_allowed is set to 0.

Suggested-by: Vlastimil Babka <vbabka@suse.cz>
Link: https://lore.kernel.org/lkml/c8793c0f-7156-4cb7-9e6e-7909397e2fff@kernel.org
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 include/linux/leafops.h | 11 +++++++++++
 mm/mlock.c              | 32 +++++++++++++++++++++++++-------
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/include/linux/leafops.h b/include/linux/leafops.h
index 4c1476ae3234..2f91c0ec695d 100644
--- a/include/linux/leafops.h
+++ b/include/linux/leafops.h
@@ -626,6 +626,17 @@ static inline bool pmd_is_migration_entry(pmd_t pmd)
 	return softleaf_is_migration(softleaf_from_pmd(pmd));
 }
 
+/**
+ * pte_is_migration_entry() - Does this PTE entry encode a migration entry?
+ * @pte: PTE entry.
+ *
+ * Returns: true if the PTE encodes a migration entry, otherwise false.
+ */
+static inline bool pte_is_migration_entry(pte_t pte)
+{
+	return softleaf_is_migration(softleaf_from_pte(pte));
+}
+
 /**
  * softleaf_is_valid_pmd_entry() - Is the specified softleaf entry obtained from
  * a PMD one that we support at PMD level?
diff --git a/mm/mlock.c b/mm/mlock.c
index 1c70a7829394..83f93ec5ec18 100644
--- a/mm/mlock.c
+++ b/mm/mlock.c
@@ -25,6 +25,7 @@
 #include <linux/memcontrol.h>
 #include <linux/mm_inline.h>
 #include <linux/secretmem.h>
+#include <linux/leafops.h>
 
 #include "internal.h"
 
@@ -341,6 +342,7 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 {
 	struct vm_area_struct *vma = walk->vma;
 	const bool lock = walk->private;
+	const bool wait_migration = lock && !compaction_allow_unevictable();
 	spinlock_t *ptl;
 	pte_t *start_pte, *pte;
 	pte_t ptent;
@@ -348,13 +350,22 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 	unsigned int step = 1;
 	unsigned long start = addr;
 
+retry:
 	ptl = pmd_trans_huge_lock(pmd, vma);
 	if (ptl) {
-		if (!pmd_present(*pmd))
+		const pmd_t pmdval = pmdp_get(pmd);
+
+		if (!pmd_present(pmdval)) {
+			if (wait_migration && pmd_is_migration_entry(pmdval)) {
+				spin_unlock(ptl);
+				pmd_migration_entry_wait(vma->vm_mm, pmd);
+				goto retry;
+			}
 			goto out;
-		if (is_huge_zero_pmd(*pmd))
+		}
+		if (is_huge_zero_pmd(pmdval))
 			goto out;
-		folio = pmd_folio(*pmd);
+		folio = pmd_folio(pmdval);
 		if (folio_is_zone_device(folio))
 			goto out;
 		if (lock)
@@ -366,14 +377,21 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 
 	start_pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
 	if (!start_pte) {
-		walk->action = ACTION_AGAIN;
-		return 0;
+		if (pmd_none(pmdp_get_lockless(pmd)))
+			return 0;
+		goto retry;
 	}
 
 	for (pte = start_pte; addr != end; pte++, addr += PAGE_SIZE) {
 		ptent = ptep_get(pte);
-		if (!pte_present(ptent))
-			continue;
+		if (!pte_present(ptent)) {
+			if (!wait_migration ||
+			    !pte_is_migration_entry(ptent))
+				continue;
+			pte_unmap_unlock(start_pte, ptl);
+			migration_entry_wait(vma->vm_mm, pmd, addr);
+			goto retry;
+		}
 		folio = vm_normal_folio(vma, addr, ptent);
 		if (!folio || folio_is_zone_device(folio))
 			continue;
-- 
2.43.0


