Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44F27606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=dF+zLk1a
Received: by kanga.kvack.org (Postfix)
	id 98DC06B062F; Wed,  9 Dec 2026 21:28:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9640C6B0631; Wed,  9 Dec 2026 21:28:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 853456B0632; Wed,  9 Dec 2026 21:28:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5A6FF6B062F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:24 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B7AB1120609
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:23 +0000 (UTC)
X-FDA: 85526489286.29.29B1E95
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf06.hostedemail.com (Postfix) with ESMTP id E3775180009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:21 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=dF+zLk1a;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.182 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869702;
	b=OxUZmqGS9551nSbsRKSCXxiLF9koguCHZq8PpJ62Or29+SyxL3xALGdrK9w2WcX80au7II
	vkABb+MNowXzg1FWLQDSn6FwRmgRgrB85RaHRhTzpidT5X9d1VYIw07P+RFhrNy4lYOpRE
	Pb1skZ0Y5eBqaesDk70FcyY0mnNnoKU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869702;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mj9dj0GhLbQW11ZZ4V4U9W+BvyhKUGCPjXmGePpi9vU=;
	b=QuoTltZ6xiGEFvWuVQdvQ+e+Rrh/BAKJ2+axNxt7LyvjM9cJ274scsqynq8dvNkvahqajC
	hY0whawl5RChZP/d0XoBhljgCvxeslvqeFUd0qPKoF/auYnJLu+WGHUwzprtBQoOqcfXf2
	LXErDWFZW21PpA/F80ONaCDaiAQiKXI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=dF+zLk1a;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.182 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55d30c054dfso16963491cf.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869701; x=1797474501; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mj9dj0GhLbQW11ZZ4V4U9W+BvyhKUGCPjXmGePpi9vU=;
        b=dF+zLk1a3C/zr0o6qWTzdBLv7N4oGjYUW8JWs8MIMqgn7MU3MhT5eRvc7NSnyRebBP
         neRIjK7Fkwqtd4c+ovoZ2eFsGVsdPl/ft36ht41mc99IEzAMt5Bkb/LNuN1Ls4OthU0r
         joQT8/E37jgO5Y3S4i7+QWg7ee7HnUpl7Hbu09GSGf8rvqKyK03oKfsMDFI7w8YSFs6o
         MESbtIKSfU+NFH0Z8yMExGk2EuaHUEYpeuUhfd44P/y0xBwTjvO+NXGonnSfWJQXP9tZ
         R671dZD/Lkp3VJvD3tSoMt3oN/abSPM6DBV1ZVAUiD5X/B4jqYlBAOnSTYPXhnRsNLWL
         ZRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869701; x=1797474501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mj9dj0GhLbQW11ZZ4V4U9W+BvyhKUGCPjXmGePpi9vU=;
        b=YLmQngZrugxi4Z/A7TLOvJ+kNIbprpa5zP52nEJHl7Qbx0D/r/hsKCLkaWdC8JF4UB
         moNoijG+tYlOJDdr43gv15wmS/sb47e0LMWhzgLK2O/m9dEz22BKbMoSemogMFEuOb94
         Tgmtp3Bf7xypL31+3CEY0dxOJLyHqSTy0IXIyWIfTBI/PGElvrHc9SYnQreQv2W6IbjL
         h7H7J1M2lNnrlMAR4g1tS3iuxTnuXIm4pRIotkZfhiwmEfq7dulu8C4ibVFQW4Hev8QX
         bE+H4raBAhrv57wISOzSiRxmWjBk5RqbiUOnI22bsjhKmqGxl+C77ZNcFsls/31+d52D
         u3Iw==
X-Gm-Message-State: APuU4Z+40ytN5iR5TTRUvCq7RkZvDt8/c/x1OeDHOaODx06m9bXKPRPs
	Ak9WNcZlwPsHkjLY9+vtl7OSnPEIZH2S43OOdv5IhjlEqJAGlFXXZuSSfzWGt0vw92vEevybEvg
	ROlHz
X-Gm-Gg: AZFdTZfTRVtwb5+36v9/YrOLgGuF/Nfc3gokAW+wZa47q4WbhZVlmt2cI+g7lVLjatY
	i9Kc1IlaEnbP12lhG3c/TQC7PBey45gey91OE/x4DvSdGxoQYpQ3aLYGB0gAg/2R7cPPK7p95ro
	dk8MT0/lk8ImEeX0mUKenJps3BL7y1vhzo9IGO38qTN0HL9XpjDoOOJQaXtIQqT+K4zQ/WUClXn
	fM46oL6X1IqOg7VRxdtxnBqVFGYQuDkXGmSzYAnaURZRc5xKDbIBKCh/FWdyV6ODpb6Aq2la61L
	KDo/BeVv+3BYK1aDT+orW3IyNWXROYA54Q7samhBbwDt/lN0KWim1Suhqk7KD2U8gb69FmY1UoW
	y/HGWUby3qMSIAkfTv1sUm8MHn54xYSaugLO8oJhN7rVXvp/6PHAmmNBxBj7KqLZ/q1vAq4Beev
	RhK9hcrjuNwtN1697C3qDIaz6FBxquqPcs4Gb9BFlr6XLHdZHZa3TiBQU0IeAVlJ94XvlwbwOxg
	ege9wYT/cUzGTWBG+pdsJkBn3hLC1nOQ1kqnIn8xIjgWyfipdFfxGPnbYb7ieNk/j4PWrtNbjp3
	Kmap6FvzIgtqsJoFaYaAHDTJTQfn48BCLLKNrZxqnvYYstG4+snsSxZgErl9h4qEmAkgrr0gEme
	f62bpX3F4DaeIQXutOUTJzm+TgtVrVg==
X-Received: by 2002:a05:622a:98e:b0:55a:5056:d3b9 with SMTP id d75a77b69052e-55e7da42f28mr65237381cf.19.1796869700950;
        Wed, 09 Dec 2026 18:28:20 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:20 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH v6 5/8] sched/numa: separate VMA placement from scan continuation
Date: Wed,  9 Dec 2026 21:28:02 -0500
Message-ID: <20261210022805.3519876-6-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E3775180009
X-Rspam-User:
X-Stat-Signature: fbkyp4jto9645qkpr5wg5h53ke89wdkr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796869701-370242
X-HE-Meta: U2FsdGVkX18oqAUQDMCauroCM3ovyV1NCGkEr8AzaIBmW3FtdegqydEZrakUHuUlEprKILonne2t03926mpkXvqNLafRQ4yvWGUEjI5uAABN8ybttJTsx8wzUZcGVUQO0HZ7vAjTNRYHdV0+bJ0ng/u8Ea5E7zwPpErzu/UBgMgzOixzp0IcFmSzIjfXsf9kjwRFnFei5QhcHCQiz2cp2Mc7b0U9tMmB5eavtYZuLLPCcKSke8OqEzEWbvSQQoFS6jDoniyi4dKoXmfaBklFb+tkxYPWrXrakvgUYWyUsHX7l20C+JFd9BRSbnNsX+N/n2gvz1sOEwp4RcvdRE1VUiUrB7dWkymSE5AMdQAzUg3H11Wx/KrH5FuijJPaVeTwLTnsBEKUlTvM1YriBo/kLSLRVW0paaefGJYToQFVwOEgnxI9xqDGzrCKiqDn63kbxsbm9SWvoL9Vz6H24yFJqgW8tVLI5KobhRLd1eDWIKzyQq+xpnftzv7+KdjGp6F3dtiyoOA/4JEjXT3GIRK9Jflr0vRP2QA7taJXO5Kz0ccRdGNkOGRFz3iHalR9hCu07JsdG7ZC06+3xoCwadfsm/5YAc0JxAEzj9wU5noq59KXjb4Tnq/SOgUUfdBTbom2mn9Bo7OiGtKoCbVgOXwUbWu4oEbFoRJuro1eenkL75kuXqsbhpy3vZzXCMFzaSeALvJGmq7eNeMXUHKHiD23a8fQdChKbyc1EdnBc6qlK/x0fKCDUwN0O8LfTFkvpDdn0/Z2t9w3VK8AZloTdX3g0rHpttevumz6qcpgAAeVFzfpwnL2k3tcowv97hK4defKU2BgyzFb7frK8RfWI4sMiss73VWmJSgNVmKEhURvAvuPCGEJDgQDLobj0yrII3Ll10s5emkaqDZKlhj7dR8/PI2a+2PvPbIV51N6UXTtTqFYmzw0UMWeCKV+KgoKmjbqK5G+T4YqLZSo8dv4eSj
 CzWOokyZ
 scTWcUnweB92rquSQnJQT+tW4h9Ew0Dxq4ucEkCxKsEfC/rujqmjwYGA8WbMtqgXWX10t+6por4gBZ/8qB5vMoVCBKzmSHJizfCo5zpioJIi04tpj2GpYtk51+WFTBZF8UBIXS7TrJo2258EjeQkwO453gVgsljkqVK0U+Tkfx5h/BKwB/NKNm/VIPQ+gMv7FruBJh49LqQ1SmiEb3xghs9pzHTfxNNe5v+IMlZNb9tgYK73vm3Qw9FgdFL+9wuheeWQjov8xToGp36Lx905OA6WlOA8PtZDc/5tOej/Bb++oBdVfKkHTwwnEQN8DjBouo2tE+pv/mJgsYonwoOQOZZIY47alUuykXOzIF7/kf/A7oUfZ7IuZDJe5WKFJpELkks8Hu5D6FKE7fxFdt5O0323N8GSoHpedo6qzNbhbPHiarhHJ+tx/wtBFH+pEvrM2g6s3XvCfZXtuxv7s/fbRqGM4EOVtznnQpwEbBJTMy0N9v5THgfXKPh6aSsIMDMeRYsX5lyy2xpLakq0vF0WJcQbm5oPlFK1uiZAKjZhBchs9AVkVxJhtBPcZEemcSQSBuzGX5WvKbecDgww=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vma_is_accessed() returns true both when a VMA needs placement
(east-west) sampling and when a VMA is already mid-scan across
multiple scan windows.

Callers cannot distinguish placement eligibility from scan progress.

Rename the helper to vma_needs_placement_scan() and handle continuation
state in task_numa_work(). Record whether an in-progress VMA scan is
promotion-only so a scan resumed in a later scan window finishes with
the policy it started with. The zeroed initial state places no
restriction, so a resumed scan that finds freshly allocated NUMAB state
falls back to the default policy.

This separation allows PID-inactive VMAs to be scanned for promotion
without treating scan continuation as evidence of placement eligibility.
It is a prerequisite for the following fix and must accompany it when
backported.

NUMA hint faults always target the faulting CPU's node, which is
top-tier by definition (any node with a CPU is top-tier), so a low-tier
folio can only be promoted, never migrated between slow tiers.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm_types.h |  6 ++++++
 kernel/sched/fair.c      | 40 ++++++++++++++++++++++++----------------
 2 files changed, 30 insertions(+), 16 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 0062294120d7..b825645cfe75 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -792,6 +792,12 @@ struct vma_numab_state {
 	 * A VMA is not eligible for scanning if prev_scan_seq == numa_scan_seq
 	 */
 	int prev_scan_seq;
+
+	/*
+	 * The in-progress scan of this VMA is promotion-only.
+	 * Resumed scans finish with the policy they started with.
+	 */
+	bool promo_only;
 };
 
 #ifdef __HAVE_PFNMAP_TRACKING
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 45c1e5990420..7cd8a667f194 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4234,8 +4234,9 @@ static void reset_ptenuma_scan(struct task_struct *p)
 	p->mm->numa_scan_offset = 0;
 }
 
-static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
+static bool vma_needs_placement_scan(struct vm_area_struct *vma)
 {
+	struct mm_struct *mm = vma->vm_mm;
 	unsigned long pids;
 	/*
 	 * Allow unconditional access first two times, so that all the (pages)
@@ -4250,15 +4251,6 @@ static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
 	if (test_bit(hash_32(current->pid, ilog2(BITS_PER_LONG)), &pids))
 		return true;
 
-	/*
-	 * Complete a scan that has already started regardless of PID access, or
-	 * some VMAs may never be scanned in multi-threaded applications:
-	 */
-	if (mm->numa_scan_offset > vma->vm_start) {
-		trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
-		return true;
-	}
-
 	/*
 	 * This vma has not been accessed for a while, and if the number
 	 * the threads in the same process is low, which means no other
@@ -4282,6 +4274,7 @@ static void task_numa_work(struct callback_head *work)
 	const unsigned int numab_mode = READ_ONCE(sysctl_numa_balancing_mode);
 	const bool tiering = numab_mode & NUMA_BALANCING_MEMORY_TIERING;
 	const bool balancing = numab_mode & NUMA_BALANCING_NORMAL;
+	bool pid_scan_allowed, placement_due, scan_started;
 	unsigned long migrate, next_scan, now = jiffies;
 	struct task_struct *p = current;
 	struct mm_struct *mm = p->mm;
@@ -4468,15 +4461,29 @@ static void task_numa_work(struct callback_head *work)
 		}
 
 		/*
-		 * Do not scan the VMA if task has not accessed it, unless no other
-		 * VMA candidate exists.
+		 * Do not scan the VMA if a task has not accessed it, unless no other
+		 * VMA candidate exists. If a scan is already in-progress, finish it,
+		 * but track continuation separately from starting a new one.
 		 */
-		if (!vma_pids_forced && !vma_is_accessed(mm, vma)) {
-			vma_pids_skipped = true;
-			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
-			continue;
+		placement_due = vma_needs_placement_scan(vma);
+		scan_started = mm->numa_scan_offset > vma->vm_start;
+		pid_scan_allowed = vma_pids_forced || placement_due;
+
+		if (!pid_scan_allowed) {
+			if (scan_started) {
+				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
+			} else {
+				vma_pids_skipped = true;
+				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
+				continue;
+			}
 		}
 
+		/* Keep scan policy stable while processing a VMA in chunks. */
+		if (scan_started && vma->numab_state->promo_only)
+			placement_scan = false;
+
+		vma->numab_state->promo_only = !placement_scan;
 		cp_flags = MM_CP_PROT_NUMA;
 		if (!placement_scan)
 			cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
@@ -4513,6 +4520,7 @@ static void task_numa_work(struct callback_head *work)
 
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		vma->numab_state->promo_only = false;
 
 		/*
 		 * Only force scan within one VMA at a time, to limit the
-- 
2.56.1


