Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38D2D606A33B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=M/neOMfa
Received: by kanga.kvack.org (Postfix)
	id 263776B0629; Wed,  9 Dec 2026 21:28:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2122E6B062C; Wed,  9 Dec 2026 21:28:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 092866B0629; Wed,  9 Dec 2026 21:28:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CF8A96B0629
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:18 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5A0571C3B54
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:18 +0000 (UTC)
X-FDA: 85526489076.28.E37D5D9
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf05.hostedemail.com (Postfix) with ESMTP id 91DE910000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:16 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="M/neOMfa";
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869696;
	b=5odxlgJHjqMxI+o1qaagV0C56zzERV+NEc2xmEQpyHJqz88AlXxBYAtsbqTcIGWndQsUKV
	sfCr5BTg7UxiTMBeybBoXvJ1Thj/if+XBaFRifLXonmImrrWD03w6UcYo5Eb3lEenDDnkp
	jqTjBS+LmHSjV7Gt26rt/S0VbwkUQpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869696;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hh22DKvQ8lJpqg6YYBejhsApUK51MDGZRTwNaF6OJF4=;
	b=IVPYRwbkQSnRwL2WBc8qeKTPNYU8D5BmDLH9d3nmlAa3YQ7fRx/BGIQqTob4U0tkglVxZb
	vHlgP3prqBscIrlsEbi/JuSwUmsDaCl7yw7h2ljBsDU8bJN9zSqxh/SZmjF16Q7UCB2jep
	jzEfICqs5HJAAT2xwW70eRwYPXLodY4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="M/neOMfa";
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55b8cd4e2abso16903111cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869696; x=1797474496; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hh22DKvQ8lJpqg6YYBejhsApUK51MDGZRTwNaF6OJF4=;
        b=M/neOMfauMfhGtFJNH4JU3c0uxNMkZrrorwCxY3NRaDpaSclvM6z5qhm26IfcqpT2a
         eBstj1eIVtlXqKPsU6UaAfViB75SnzbgIdX8Hk5/2jFRDuHQphGAXVsXWNNLRFOCuhFY
         RZKaWHfcEKpycWz9iiRC9AvK8an/3EeQsyjoVPKtCOxGIvxqgtN8lP6nLdZ+bDRS4zoP
         kWaztDdKlD4KoomViNgt2ynmQienlg1DxLrcTfM1rTyNimS/lEvjdYr1+AlX7oXKDWOF
         eYSVS06+IQMAo6PcePCAl1BtMZ3zyG8JxBxBO4RKfkocJ9Ve4+oNfyvHT1DrP+TSpA6q
         LOBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869696; x=1797474496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hh22DKvQ8lJpqg6YYBejhsApUK51MDGZRTwNaF6OJF4=;
        b=pIB2xuft0LQd1wRa1s2RUHd3cP1V5AEcokle8rXeMmRMVzCvCTYLV1A8l7FktHXA8C
         sbknhqBcsT1Fi4EcQOOlgTmo154TtYQExD9n9sUVisXWZNE93qYRwTM9kXJGZTxCCRmz
         a86texhCAABROs9pBSv4mG4/JxWFj7oVqyR4JBAQz6VAPhVfJAcabicN4A8EP3CVoKXZ
         AV8w0FoR2Wy/WSENVR2gLONx0f5To/wGKE9Q3jPO5YnJ8Y17JVz9rvCCpoDLf0tk/Tu7
         VEupao3DXnSErXrckqKa/OroFVy8tPhwJycEJfso80JdrwMa+F4ComwJMWgIsDBIh6zh
         qBfQ==
X-Gm-Message-State: APuU4Z+II9XU/I5cDDlbE1yKGdd4OhLV5Jel0fLRgEFQkMiEKnnaTjLZ
	YrfzUk6ac3c3CD9/WoFiPO4Oabol36yHstPGLb34j97BpjDLCTIa2R0S81dq/ffflHRyxdDFE83
	O88yH
X-Gm-Gg: AZFdTZeN18gL8eVBNvQ6RM2yB4hGo8qtU4s5TgH3pT9M3jQkZL+ZGNS1Lli/gUbmlHq
	uDFHYYQOkv1McDiK+LeYUYZKt4HHnTcgiQy1Qb2d5b16AGKWISiHUEhdvcuRbQv9YToZIJ+Kt48
	+8JcIgfIn8nJ9mq7TClmgDXZzAubuLEdngGwpqOXNLGaY0gj3gFjMk5g9p27TTGrUTcReHp5qmE
	2fCYaOarKLDFVka0+D4vsnvzIO0XW6AM5sDSnFmccUJes8W0pPOUGSj7+tnTKy+IDTdHMa8AiRF
	AA1YnaJ1PhAF8/YNQEavxc7/ad/GM4ImWq6bRYrW0COWx/+OBZHfwf3hva5MoOZAs6soPY8AMDH
	u5movViqz4O7ezD96kG3gUsE7syZmq3dccZ92cjybxTPYRG+Tllw2eHffp5d9k3agnuc5A1gYYE
	wmIfm9L9ojuwe1T0+TZcsmqHYc74g5LCyJ9NemhXWvEKadh8fPixhZHYgsT0/cdNUuVasxWHR8B
	PCEKaoPHcpMnAtqZx3h5pjNRBPN9p3X5PAWqW5x3XbCvxwbRdHZPEb0jFeyXwl4LO64MbiCP3Aj
	rQrl0jmcF3235tSamVyHf8gCMWiAoFCVfoQReduaHrd1hKyBw+n2ezr0VQioh0LqHpxO26BVJks
	Wg6fLmGKXgql9Feohv/xLFdsJZhy7
X-Received: by 2002:a05:622a:420c:b0:536:780e:8f42 with SMTP id d75a77b69052e-55e7da314aamr62573731cf.33.1796869695573;
        Wed, 09 Dec 2026 18:28:15 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:15 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org,
	Bharata B Rao <bharata@amd.com>
Subject: [PATCH v6 2/8] mm: allow shared folios to be promoted to a fast tier
Date: Wed,  9 Dec 2026 21:27:59 -0500
Message-ID: <20261210022805.3519876-3-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 91DE910000A
X-Stat-Signature: ts37kpw5i3cq6igtnftxdwxtbj1mk4zr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796869696-989492
X-HE-Meta: U2FsdGVkX1/XKeXtZuOPT6OkyAzvc1nTwPVm8m5tGtvzDScWOjYLWzkLP6jUhRlc8hha1pnREgngJ1TnqfnAsJcTtCQCnLyZFzSXHmuyCG/Jg8O8yqSSS8qBbKDcUYJRZc/fHhoPcDTCAajCtwDHh3zdaa9CTrut4xJ+IN0pBpz3e93dMy6gcuoyUV+17JWWgOEo6VHhLoHeaNUqPmU+tRLqgdwwaz8Dr/7STTdgNwEVzKyQQFeNR7OzuB+u+JSeG2QYurqLlMYB5r6GyZT0txKTPD4bAkgIZquHIOmgqLvOiv9xNsltNtyiOWOWxvbRmZhfv606nsptC1aLvX9+Dyz/RhRog64O2SQt8KGIWq/ZJIFi0u7nsmRr33fF8YfnWy3cm6R2esMQL2lqXOeNX6BJloYGBqeLYvM0MSTtWCYMeAmj4fC5gfuvjGTwG5OpPczTlDpxb65wD7AxDKTyl11FApFHzlNeuOMis2fBeKweau82z4Ci9pBq31AkwuMhUxafdXL74q7eEm10K8KQYnO2cuIP/p4Yc6LiTILVeYmmnTl+xufH4qqkwSRtN/tLc+ZHeD4gBzWm9dNsciGC6SVBZpbhRnBGroxzNulK0rfzOIIS1VkU8T6Ud5+RLeklvHcUTW9SH9ntedjNSE0o8ac8ZWXxMLGdVaZha/NzMXVVrgRrtlp7qwuH86FTgOY1v+HCSwBOvwiafl3enxrd9z3K+TilMJTPHh2xay2L6uc1eg5PmWADAoAnZ2fdEBkWsLWSbTB853XMRIbc10+CkOcUgq11T5tWMASMsFe6tYdXt5aX3VMPz9dgmlxyg4aTnAWLZNtAnThnKAtRw6JFosqU/4oUD/hQZ8jaFdJDtm+FgoBd7ehx/7Sx8Ph8HCNKuSJgCT2k3xCIMQzJV350Yg+geVJWp1gRZcCiqFDE5m9a/OnSMN9n99L8zVd3Gr0nzKojIzzmgJyjr35BHmX
 +ZNAmUFI
 /5M0oY2oB+lwRFa3m7OFARlirFoJzobGHKiuV2yx7B4TKdMvC9I4jhfBS5hE/dIhy8bSkYS0rbcZm7AxQ7MoR3yze+Qjk/HzRSOQ0JiMbLnuQsJRbo/y7im0ilyORy5RffaZkUvBdAPDRE7Hy4gbl9VEqw6JZHQFtf7EE3CmXAGzk9lZsQ8LBhATxbxcb+KXmniMG5z/GKu9Ma49zM1KKdJzzAJDMCUtm3NAQBFP2Bb+NKTGy8s21NFe7XbJrVOrMYCvS+eFr6FjTwrzgNNlhumRwouCO0PFJJs1ZNNdCLuRr7rIXUdc+mayASG3kcL9mk2ORwNNpSyeGX+HwkpUd37MlMaE1wBhM12aSQ+mCILo3jkWzz9ZA4D2acZJ7xCsktmPZG3AImLhwRuQ5KO4SJalcQYOikW9dLIzRc8CjDx99IrfWiIBcT6/OSVDPxHIYADoEqM+iI1v2MFUOvIRscJpmSgMe/Asb+lkiE6tqCAKMY+zt3hmzluyC5v82cI3QXsc2LumdYI7QvXWZMiBImPquXxw0RYomZzTyNIHYOcoFCTtQoIVQRX6cNEFfNoMe+zoBviHranflBmZYsrel21Qjj1UVQrYv+P17RselsIab63v6EWOZvLO5jDI6A2z17ytL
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
index c0cc78a24a13..69375ccb7b40 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2758,7 +2758,7 @@ static inline void vma_set_access_pid_bit(struct vm_area_struct *vma)
 	}
 }
 
-bool folio_use_access_time(struct folio *folio);
+bool folio_numab_promotable(struct folio *folio);
 #else /* !CONFIG_NUMA_BALANCING */
 static inline int folio_xchg_last_cpupid(struct folio *folio, int cpupid)
 {
@@ -2812,7 +2812,8 @@ static inline bool cpupid_match_pid(struct task_struct *task, int cpupid)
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
index 124b816b066c..921b0f5916cf 100644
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
index 0f1e49c6c1cd..83b92f9ce7dd 100644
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
index d033f149d696..1b54bfccb584 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2781,14 +2781,19 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 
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


