Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92839606A6AC
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=OlFDSR2N
Received: by kanga.kvack.org (Postfix)
	id 8F92C6B05ED; Thu, 17 Dec 2026 17:31:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AA256B05EE; Thu, 17 Dec 2026 17:31:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 798896B05F2; Thu, 17 Dec 2026 17:31:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 507186B05ED
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:39 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C53BF804A0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:38 +0000 (UTC)
X-FDA: 85554923076.30.68B46C0
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	by imf23.hostedemail.com (Postfix) with ESMTP id E0A99140014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=OlFDSR2N;
	spf=pass (imf23.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.42 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546697;
	b=tuwv20fNm7sROYBDv2W/MHnMyjJiBJPkq9NVaDNk4/r0F6hgLAlaMI/smk1UKWKHHsBnyc
	v9r6QXyLB187qosZb2tYVz/ww395R4C1GK55dhrYpSOjHeg/BsXCFiqJzYN4jhpR5FQ4DS
	qRFN0y1pjYh3bwoOtqKZqNSSNEqiQMk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546697;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DfvmkRGh4AQLrbPIHbV2IhbobhrWjb+FfGthkx+hEDc=;
	b=2XP9pAaXeVfvRw3u/XWvqTYPL3v5Oe2JmJdNi1pxbwP7/ZShsN27vZ/L4fuJLvMrBY5cPr
	Xlgki0LTyF/aior4PU9CkRu3eGlQ/pDIZtfeIXRQWO8wjaTcNfPGgR7E18jUq8GkexCqY4
	WImgHMy+Rr0rA2qut3PKpbYLqcjKaK0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=OlFDSR2N;
	spf=pass (imf23.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.42 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a19f3f34e9so207035241.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546696; x=1798151496; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DfvmkRGh4AQLrbPIHbV2IhbobhrWjb+FfGthkx+hEDc=;
        b=OlFDSR2NQXYDbVG3+1fiUuECoJQCYyyi0+AnaKyW8h6sa5u8Of+EZfErC5mgTqcL/Y
         AP3yOhFAs3F2qzKR/pWQJj9aN4ULDN0ghjIv2ziSpxh4YvoMFjNi3NNSteQ1RGTWaHPJ
         owzLqTK8y/muSxcTPOBxvfUxVEYfPQSSFVU0aYDcOcysqX6GD3UpfJirVjZybeeeQ4PF
         4PD/3A/q6Zx7HQh+NJYsiFBBKu8nImpeLjm11sGU8Re3NFNwd2Q6WDPg2CSjuvQHM78a
         vzzMwy8pOThXjrS1YC+GVUR53jC4PyC+jyHpgnP3zA2vjAm63TdETOnCxS495a1z+Cb/
         Ss8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546696; x=1798151496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DfvmkRGh4AQLrbPIHbV2IhbobhrWjb+FfGthkx+hEDc=;
        b=RbdkSvt3U6L+/DicG+bUyER47x5F0aEVIoJVjrjtSIOIOiF+thLHJE4xNtChlvY9Aq
         2dbqJFDaQzRhGtvgakgJPtNxuq2GMBRzP4NE4wJpiqtW5rzzReCF7S3ZG2bTr012UTZC
         73ghP5uRsPrgviNBBb62vtC+/NfYMPhJbqlTXwkfTboYJnM0fQCDG8ZFUV6QNpHGXYu3
         7GoBmHo4xfZZ9rkprl9QSyYcwKkktx8doki/f2oBmGYwODiSnJ7982WhQmE1I9bk3RsA
         /wZYuQn/isd4bE03sJ9H3G+CEtaYXBCnPma1XCIW70J8c12WXv96bw1tqWl23FSAfZ0i
         ZirQ==
X-Forwarded-Encrypted: i=1; AL+hErHCCxvbouTgZqP4GI56/u5wKGjf3fFiB/nsyoSUnXQc7oXynHcEajPrN3mGBqQLZ0FYsQ/68PhLVw==@kvack.org
X-Gm-Message-State: AB4q+uGp2he41qWPDizmvCpgVVYyENPAqPxmgZYsxNggpd7/GQf2i1iG
	MiUE2a1LGbUCC3BpXiaN26zBFryIr2Kp1gvzq0QoV7/BheRNzx965vDEUv2GWGCz/a4=
X-Gm-Gg: AZFdTZfRfs0zR+t5hd9s1wEEHClLECROfytlqEByZIn9gGBT96fFG9N7II1EBMY3TCv
	WBtC9RWKaQanCY3/kr+DMIAwny2ktNobzXgbHmdtVVUwG+xAvBRNyMs25oKvrNFY5xdue0w4OaU
	tDwQ1Ge9NQrsyYLwdKAbLIXTn+2kZ3AEV5YTGMhiBTe/z54xr/AWEH06IYuJswVjyLFrLUE4uVn
	DVtzrqUrTtgF4V0kjeklDpDbLDBlPP73YRvmi5g5Q/5vyhaovs3JsI3vISVBbGtCih7HLhDbqjM
	KpPICQDsMd1UtilaFr64mDA81+nrwPMDpqH3cRBjnV753z2hd2LeEbyzsi5rvF+iHrpA1othqXi
	KuY42cxmJeQZbHeClNUNmj60DxOknxFdKlRHfpEUps2eZCfqvCdNFIpQSTgGBNj2vhVoeVURs4+
	nqvbcmRW5ePkMGx3cpGQdxjJcoy29cwNZH8aNk6CrFaPa8zo7A0zUR/NPrBak4Na5uetGXlDQwp
	pJ2AJEM5Ekn/d2Pp/NzKVq9qbqI6obLKGOd84mP2sL3LvSEs/v+rJsIt+2pJ8gToVJw96ksenKw
	qSjuYFZsvq1XoF7B9V+mj0Yi2XEiVkeZ1iItqJrEsrLjP70//05bv9lF0aOo+oYjdg/EjuPgFXR
	srkfceJQ8yNvnGA+wejMrmiSVF3I=
X-Received: by 2002:a05:6102:2925:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7dd6c3273d2mr1846183137.23.1797546695786;
        Thu, 17 Dec 2026 14:31:35 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:35 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:17 -0500
Subject: [PATCH v7 2/9] mm: allow shared folios to be promoted to a fast
 tier
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-2-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bharata B Rao <bharata@amd.com>, Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev
X-Stat-Signature: n9dymnwd786dkc9cpftcdf4185wsuypz
X-Rspam-User:
X-Rspamd-Queue-Id: E0A99140014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797546696-317764
X-HE-Meta: U2FsdGVkX19OHBa2JC8wo4FJFzeBuEHXSk21p9taxVBP/+nui6LFcgxL41COsuHuHmMs+mdN70iIdTfc2wYveYY5hbMP0Ty/fTXVU2eGIsyKu0xDB/ssBzoR3pG9U3YiA9S4OWcRuexY2ukQD9AWZhWBB1tWBcdxE2uM6u0TPc+x+Tu+GX6aSE68UyfqTxEUGKugpr0+xplT+kNbK26G4gjsQFBG7KPGuPZdmwcdvUulZ2NLDxqwXjw79CvYpaZ6mTBN/vRoLeAMw7SSQhPKszFgDkVx1hbTDxqlgS3AxMM17lgys2hya2AHmfKmz/EXPNYXoxYXoemoR3zTIGeyMc1IVnCC2SGT/hHVfkF4S5P3GoUf5/dTT8FpopaYQwoqwEDGhDg7LSpsvA/lw2iRLzUA2Aq0HejbYd7y81bEOPhdRnXPJ5Cv2jskR0kCzdlienHBus+z2jVQEMfKFG30oj0ACsA+5iGvh+zQI/zOmIYAkJB2SKsqL5kcWH3trvT8lmflUgM36uECbO1bPr/kakh6HPeBVvXKC6akaWdOuzCNfJgAR1bz0XwXDXUGVaDLDfN8/NZT64LHrgqbvSfIQG+ggSS7qBdLFm2Bxe3eEyMDsH2bklq56VlF4hxYWcywp2Jmacvb7ozzAtH1dXqvaRnMzyPSp3g3+uGM8Z8NiwRwbrRzbj+zxPrF6s5J9PQHGszkl7emkbKRFsMTPIoPFg6BA/6rrPEP0i0eVdPU14kLxV65HjgdD/d7b/MyWQzQRFB1WQVnL+CUIP5z3WCPXmRlUC2gkQoIrMxvrD+fG9enrfcIjP8tf93Y2EwdBfx6zBJR/V7rsaE88eSYxZ5WpxVe3SaXU0PNWT6r8YrMUs+mkBvxDidkaVfhNYECMKf0ZRUzS0RLTBlORjzr1F3sIwOqaYZvPzg00ZHQXggok1U4x2o6tFIy12N4vBEL/f3Sbr2T6P1XnbTX6b1wik3
 GdGMSksG
 jQT//s69eV9FIVD1+bjrRX3L2jCYP6Adm25HSZZPqA1Nv3QBU/ZE//V3s8vCJkjhDsMptqXqO/MJ4Ghj9Z7bV9PLpL5zrlEJKTrRZ8eqRN2gdibiSD7f142q+pQ3E8uTIQNkV8CIFcl707FA7UNrbdm06Q2GhKsEDFt0XGLqD5jKob/X/0PBItfrWy1MsgcHbIYmTtKAIbUaB8cZHyGSy2OD1xKsQrF24ek3MARe3lot1PHA9EmGoBbds15l/dc61XbPDl4r+gTNi2MvIhVOtphiT0iX2YBX7nDgKMJb4ndMhGypTALgUOfmsgQAhxsVXWBSwPNpP/Rv5K9E0JoJ0sDyinIGIIGFkUmlJdEvkZtnYqQxDLCTCdtotU5+gG4vRDwFscL+plAeDLzmxefDUa1HFfFONN/vWM7EvhVwhP250gZiwSvobqjTKUJwm0Fpl29v0ehieW0ExyUAYkWQEnqFWPe6/z8YNe7hGB6gsNLtWWV+O4HhAXDxHs+AzL2jKMU87XA+lKIywCZ7CRmWurtmYyvKomGaoPry80k5ogdQTISaNWzd7qFbgb0FYhuAvLCiSyqsp5C5DQipR5jJsvN+RFrjyoFFm63g1rFCvEibSpXZKHPYgEcspDYsAxhHl3DjKelpWRXNa3GA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NUMA balancing rejects shared copy-on-write folios and executable
file folios mapped by multiple processes to avoid east-west
migration bouncing. These checks break promotion from slow memory.

Allow such folios to participate when the folio being migrated is
a low-tier folio and the destination is top-tier (south->north).
This allows promotion, but prevents east-west or north->south
migrations (north->south is handled by reclaim demotion).

Keep the existing restrictions for ordinary placement and for
migrations that are not slow-to-top-tier promotions.

Rename folio_use_access_time() to folio_numab_promotable() so the name
captures the combined memory-tiering and source-tier test. The helper
retains its existing behavior.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Suggested-by: Zi Yan <ziy@nvidia.com>
Link: https://lore.kernel.org/r/DLHS4KFPQ86I.1J4LN3352RI71@nvidia.com
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Bharata B Rao <bharata@amd.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm.h  |  5 +++--
 kernel/sched/fair.c |  2 +-
 mm/memory-tiers.c   |  9 ++++++---
 mm/memory.c         |  2 +-
 mm/mempolicy.c      | 11 ++++++++---
 mm/migrate.c        | 13 +++++++++----
 6 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 7189c6417178..f0e5c2260459 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2717,7 +2717,7 @@ static inline void vma_set_access_pid_bit(struct vm_area_struct *vma)
 	}
 }
 
-bool folio_use_access_time(struct folio *folio);
+bool folio_numab_promotable(struct folio *folio);
 #else /* !CONFIG_NUMA_BALANCING */
 static inline int folio_xchg_last_cpupid(struct folio *folio, int cpupid)
 {
@@ -2771,7 +2771,8 @@ static inline bool cpupid_match_pid(struct task_struct *task, int cpupid)
 static inline void vma_set_access_pid_bit(struct vm_area_struct *vma)
 {
 }
-static inline bool folio_use_access_time(struct folio *folio)
+
+static inline bool folio_numab_promotable(struct folio *folio)
 {
 	return false;
 }
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index a980bf796481..e859b4e5a78b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2885,7 +2885,7 @@ bool should_numa_migrate_memory(struct task_struct *p, struct folio *folio,
 	 * The pages in slow memory node should be migrated according
 	 * to hot/cold instead of private/shared.
 	 */
-	if (folio_use_access_time(folio)) {
+	if (folio_numab_promotable(folio)) {
 		struct pglist_data *pgdat;
 		unsigned long rate_limit;
 		unsigned int latency, th, def_th;
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 8eda313cf619..3adf6fb2ede3 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -53,16 +53,19 @@ static const struct bus_type memory_tier_subsys = {
 
 #ifdef CONFIG_NUMA_BALANCING
 /**
- * folio_use_access_time - check if a folio reuses cpupid for page access time
+ * folio_numab_promotable - check if NUMA balancing can promote a folio
  * @folio: folio to check
  *
  * folio's _last_cpupid field is repurposed by memory tiering. In memory
  * tiering mode, cpupid of slow memory folio (not toptier memory) is used to
  * record page access time.
  *
- * Return: the folio _last_cpupid is used to record page access time
+ * If memory tiering is disabled, then lowtier has no appreciable meaning,
+ * so we return false (the folio should not be migrated on this distinction).
+ *
+ * Return: true if memory tiering can promote the folio.
  */
-bool folio_use_access_time(struct folio *folio)
+bool folio_numab_promotable(struct folio *folio)
 {
 	return (sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
 	       !node_is_toptier(folio_nid(folio));
diff --git a/mm/memory.c b/mm/memory.c
index 0d30cdf3eea4..ef13ca399ea2 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6321,7 +6321,7 @@ int numa_migrate_check(struct folio *folio, struct vm_fault *vmf,
 	 * For memory tiering mode, cpupid of slow memory page is used
 	 * to record page access time.  So use default value.
 	 */
-	if (folio_use_access_time(folio))
+	if (folio_numab_promotable(folio))
 		*last_cpupid = (-1 & LAST_CPUPID_MASK);
 	else
 		*last_cpupid = folio_last_cpupid(folio);
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 5ed4cf1acba6..195e8f6f5261 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -866,8 +866,13 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
 	if (!folio || folio_is_zone_device(folio) || folio_test_ksm(folio))
 		return false;
 
-	/* Also skip shared copy-on-write folios */
-	if (vma_is_cow_mapping(vma) && folio_maybe_mapped_shared(folio))
+	/*
+	 * Shared copy-on-write folios are poor east-west placement candidates.
+	 * When tiering is enabled, folio_numab_promotable() identifies a
+	 * low-tier folio that needs a hint fault for promotion.
+	 */
+	if (vma_is_cow_mapping(vma) && folio_maybe_mapped_shared(folio) &&
+	    !folio_numab_promotable(folio))
 		return false;
 
 	/* Folios are pinned and can't be migrated */
@@ -894,7 +899,7 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
 	if (vma_is_single_threaded_private(vma) && nid == numa_node_id())
 		return false;
 
-	if (folio_use_access_time(folio))
+	if (folio_numab_promotable(folio))
 		folio_xchg_access_time(folio, jiffies_to_msecs(jiffies));
 
 	return true;
diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f5..3b6ef8d81ea1 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2774,14 +2774,19 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 
 	if (folio_is_file_lru(folio)) {
 		/*
-		 * Do not migrate file folios that are mapped in multiple
-		 * processes with execute permissions as they are probably
-		 * shared libraries.
+		 * Limit east-west migration of file folios mapped in
+		 * multiple processes with execute permissions as they
+		 * are probably shared libraries (limits bouncing).
+		 *
+		 * If this is a low-tier folio, only migrate if the target
+		 * node is toptier (this allows south->north migration while
+		 * disallowing east-west migration between slow tiers).
 		 *
 		 * See folio_maybe_mapped_shared() on possible imprecision
 		 * when we cannot easily detect if a folio is shared.
 		 */
-		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio))
+		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio) &&
+		    (!folio_numab_promotable(folio) || !node_is_toptier(node)))
 			return -EACCES;
 
 		/*

-- 
2.56.1


