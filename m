Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A1F4606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=btRmos2P
Received: by kanga.kvack.org (Postfix)
	id C2EC66B05EE; Thu, 17 Dec 2026 17:31:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C055C6B05F2; Thu, 17 Dec 2026 17:31:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF4886B05F4; Thu, 17 Dec 2026 17:31:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F8516B05EE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:40 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0137580480
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:39 +0000 (UTC)
X-FDA: 85554923160.19.7227C1D
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	by imf17.hostedemail.com (Postfix) with ESMTP id 158AE4000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:37 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=btRmos2P;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.49 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546698;
	b=OCOKP+X/r3w9VYUD682WKhkLs9Un+tQDkW0SX00g7QOrJIqoNm307EICAd478Vg9AXEI0m
	dzpxLfy/jCmhFTsJABi8w0ge0yeA241SjywS0cQqm7PjLE5I8+PYTccf58APS1tVU5ry4J
	t5tV1nkvnbfrKdwqd7DkbH2OiF5LD2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
	b=qfIfpBro/ReBqSMkZhOgDJT6xieAtlyq1fMbGEDI0jFNhcsYB8fyE575DI8+jJoaxtDMEQ
	aHc7I60eLdgzVtS5d1L4juGcPNWWqhouAoWSZFp3JJyuVbADJco/KHh9QUm45QvXnqvgS0
	IGoidc+0s/AqfIchs++y8B72rIq+2Q8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=btRmos2P;
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.49 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92106d5371dso447406d6.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546697; x=1798151497; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
        b=btRmos2PK6D3OIl1TmLOO27bn8pvkrJjV6QCZixNdH9tmTNXNwveGyL0sEzdkTYDsR
         rWuhcV/UOMG9XVLntVoNaRayh2sIqrdBFa+5zk9VLr5eoUt7rbwaJDTI7plk6XRkYCbU
         pA8drv1aQYa183wTs50lzuTA1eDs3EQ/sVDov9mTsZHWGDF0K5FOPPy2vK/py7IIqh/d
         mGhJsLS32k6NMKWnuIaRWNQlb4Sx0+HOxMSnS9xbNhCZ9e4fs81an3TCkP4e5tJs147O
         XSO6d2tJe65nxvYRS8vfXNm6HcIWGIxtr9FXx1LISkqlj/8QnBxuTbodHoa8t323w3Yl
         HDYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546697; x=1798151497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
        b=I8NkdPpwUQSlyVJc269X0+Uhu4V5qxkTDWq8HK+M7qj0l0zQFKpRUFLADk9bG9sh5D
         dRzpO1641AphOwqfNPQ7zT5Kz4OUyArUw3fXx9qmZGMeedGnXwesN7bekS43DKY0alHI
         1dYHxhaJNxqnwc0co9/6m0yat1y+Q4qjml/BFudR3HVk+lRSsZLvWIlUX8icenVJAVRp
         NZdfMr9QTbyOtwFFan8uKjvrEznhPDg0itVZUa2AOTWIsBGBdJkxVprmD3HxNJa1pU3H
         hb8WCt/AZL5jDkAM0WhNvXuks4KiBf+mr+/87usLlOscVjiWZAfMx2iXcMs3bdhPxKFq
         sXVg==
X-Forwarded-Encrypted: i=1; AL+hErExChML/kKmI107tCVdrYjNeI/plMuUjnfIowrXjljol3Rsz3U6bAX8z88WcdQhCbx1s0s64tlkHA==@kvack.org
X-Gm-Message-State: AB4q+uFnm7IR+VR27IxWkXP4bFUVVLNrEJr2rYZr994rSyd2KZR/+lx7
	eFC39iqXTJ0Qu1yobXrQuwLROQDKte/0xOZSWULPSoOHZY68wJAV5YmwAIdI254z6L4=
X-Gm-Gg: AZFdTZf9SR4HDKLGk3ee1BySFsgMByardVN10cBGHM0a+36Laq9/+u9i26XpsCeogn4
	lbHV0dDS7Fq8Sw4zWuHbPFktb73GQcbGNEgooj4LPmI2lS31yo5ePTPwLYUowFQl4EjvAMtBweI
	4TFV/5soF7IieVg2lZ96iNkhGRgWKDEfilN6ww1HVzQobuoQYjn2O2tzI7Q4jnPZWd6BivAHVNm
	6ZljY5c/he+bhrCvxQyN1KpgiMWYKSPXE+aLHF1sdMHIFywFOwrPZvsRPP/jXNUgo1cATC+WjYD
	dwYymJHcfgnYWAKRkCF99AOPKR77AU7EMIK4JO33X/b8hQqvZThikghTcdttGRdE2Di5PerivmO
	UfVXlLuKFc/Jbqa9HRAkcLctjkwN1P5MQdORSdKOeoUCWnXqMJFkTJAJfvsP5qVI1rgKWmxAzwM
	dbOmCCc/FBu3rZZBeYnMGQpsIV1kITpiOpIAqp4QcEcAUwuFG1aBCjB1Dit+Z0aL4FdP3LIpT/u
	gmPb5IaRCeBFyB7Ce21ZOUPhtz+sPRVE4pJsv2oWzHNcZTLOjUjxuTTgxORWKdTwPZSjKv8dkAh
	KUgaBaQiEM7nVYrlD8dkkiRNMQXuuxwPB+gjYn6OT+jFYlSf2O7cfQgM02boow2etfLa5zThqW2
	QBvl3K/dILaIA8V6zoJRscZsP5ohLtOp+3J0YCsNNou0Hx3JgCg==
X-Received: by 2002:ad4:4ea9:0:b0:923:b3b7:4b76 with SMTP id 6a1803df08f44-924471cc96emr100075216d6.7.1797546696994;
        Thu, 17 Dec 2026 14:31:36 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:36 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:18 -0500
Subject: [PATCH v7 3/9] sched/numa: scan read-only file mappings in tiering
 mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-3-73f0f321026d@gourry.net>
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
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 158AE4000A
X-Rspam-User:
X-Stat-Signature: nsqakfp6aa9h4y4rqk5ga4mxzfccnch6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797546697-612269
X-HE-Meta: U2FsdGVkX1/7vWs4dStJ/I+EYCNiZfXiNw0AwQ/ClWgcK0KgQlyLO7ejdGKwV5OuISb+HWAA7UmpC379vHal3+VrXYCKA8qkV/anSvGCnHXBO84X+F6Yi2wdBrIjoe6KlDrI7chVGywtTcdQPDDxwss+s3HaaWuN9lMBp+ZyKm7YmS1Wut8HOjfIj0aOZZsCyrOqDKPXKWPVF0q9jm0jDR2UYzsr3A7/PyKitAmOhpz1NAdM1hIjbTed9FvGyFHC6Aw6tmoUYMzzBqpv/rPJCFuben3f5tYQeLqYu+sJFzBeCwjsCW9ohR8dS1K47E8JbX82xi0cPHhu5brWfDrZ1OeaAc//eJV09BHb26Kgrc8WCXT0siQvdZSsqyonPVrFKGLY+OBM/R1+O9Bf7U+tjJsGeOWm1LJTtYd7DkBYAuAAtGvninW2/P5QpcrJXhch+GB2uwwS7iiot032Z9uSOHubL9ERsbcDLtcozzL4ROYWJeJqDofJutC8mL8yuOtHrhosTng97VeA4hPmfmexmlxYF66J+iZAT6Z7MmSDmX91bGk5kH0xYbCvvYchYv8OJtqTEPuD0StYwPmTWDy7Z9CCdQNB6UavGbMe6SAxyBSirGvSs4bYTgJtPk99OrpB79iVQoG8XlMdcl0MD8cOwdr4DDxamaxqwkn71xqInzX0fXYGN6fGfSFMtVALiu32R7i/ngMXCtLJeqQvo5/E547PzLlFc8K0bkMc87nvGNoAqcgjtSheYWDJi1p3urZMJhbp2Rhmq/c/wqzlwe/kKYzjzoNb0jcZTES1jgj9QoSqJK5mPavbtLAx1i1Hsc0xCmRItCZKgySUSQYUfWbQzhMr4hk/AXZRA68EQzD3HFaKLJ/PZW6b1IWpGeoEs6F+cWEB1qB4CMIgH9Im8YKxbAO7KIkwFwc4YKY+tT42RLmRb8jFt18yClyuvLueFsVaT8cdKKZJ3GHkfQaCDbz
 0D2lNCvu
 Bpzu5UxslvnwFJ8+UyRSeQSn3B2qpop6IxDQeACJN1mn79GL5enTOLG8M77XGH0jlovRn9IWlbaAsdlYlgH/bA1CcRW+TXnwoyIqQgV4kQ0cmwJudzRfHDi6kZlWiqiiuh5FzHV1TSE7D5MtLvOWq6BFFiyt9JN/CkfuEtHcKbPpW6fBaGTqSTbNni0yOVujimeXb7F/GOAzzioilgW0QcoWCK4tk+GkXWVzmTZu9oQvskb7t4el0k9cJDujWbjc98Ywd1KZjY7A3aDkNd3Mo4k8DCF3p0FwGIff7yJKVBBTr9K1Rm68Nk9K2AHnZlVHyZ3cO9hpV3W8Git050Fshy07F6gWGabTZKqAX1SFVDwmBPDTYWx4dF7GwwShXl6sB74X/nNeUDzAwvLpDWsBDvfwVoGxZ8ZY9T4WgsVm9887PTNEEhAsDQApdgIeEMoA22b9FA+FF/vKTQH3Oaf+bcKr/BpHE08BhcNpkZK6vj34w2xSTKGqarfOAV8NPFAdC+jCqexVoTOSelkM4+bTewIzDLrltZHXNSyo0/gz+F9N9oXBjOVKVEGNHeROoER6T1bQxXN+EAa8iKb6B9o/YxV7xPg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4591ce4f2d22 ("sched/numa: Do not trap hinting faults for
shared libraries") excludes file-backed read-only VMAs from NUMA
hint faulting to prevent east-west placement bouncing.

This filter hides hot file folios on slow memory from promotion.

Scan those VMAs when tiering is enabled, but make their scans promotion
only to retain the existing restriction. Keep the historical VMA
predicate unchanged for backport-ability.

Decide the walk type for each VMA from the balancing-mode snapshot
taken in task_numa_work(). A VMA gets a placement scan only when normal
balancing is enabled and it is not a read-only file mapping. Otherwise
the walk is promotion-only, and without tiering the VMA is skipped as
before.

With neither mode bit set, which happens when balancing is disabled
after task_numa_work() was queued, every VMA would take that skip and
report a misleading NUMAB_SKIP_SHARED_RO trace event. Return before
walking the VMAs instead.

On a host with 768 GB of DRAM and 256 GB of CXL memory running two
database services using ~430GB each, 169 MB of their shared 185 MB
main binary accumulated on CXL and was permanently stuck there.

With the change, the binary tier residency tracks its runtime hotness.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 47 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index e859b4e5a78b..b031361527c1 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4280,22 +4280,21 @@ static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
 static void task_numa_work(struct callback_head *work)
 {
 	const unsigned int numab_mode = READ_ONCE(sysctl_numa_balancing_mode);
+	const bool tiering = numab_mode & NUMA_BALANCING_MEMORY_TIERING;
 	const bool balancing = numab_mode & NUMA_BALANCING_NORMAL;
 	unsigned long migrate, next_scan, now = jiffies;
 	struct task_struct *p = current;
 	struct mm_struct *mm = p->mm;
 	u64 runtime = p->se.sum_exec_runtime;
 	struct vm_area_struct *vma;
-	unsigned long cp_flags = MM_CP_PROT_NUMA;
+	unsigned long cp_flags;
 	unsigned long start, end;
 	unsigned long nr_pte_updates = 0;
 	long pages, virtpages;
 	struct vma_iterator vmi;
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
-
-	if (!balancing)
-		cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
+	bool placement_scan;
 
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
@@ -4311,6 +4310,10 @@ static void task_numa_work(struct callback_head *work)
 	if (p->flags & PF_EXITING)
 		return;
 
+	/* NUMA balancing was disabled after this work was queued. */
+	if (!balancing && !tiering)
+		return;
+
 	/*
 	 * Memory is pinned to only one NUMA node via cpuset.mems, naturally
 	 * no page can be migrated.
@@ -4383,13 +4386,22 @@ static void task_numa_work(struct callback_head *work)
 		}
 
 		/*
-		 * Shared library pages mapped by multiple processes are not
-		 * migrated as it is expected they are cache replicated. Avoid
-		 * hinting faults in read-only file-backed mappings or the vDSO
-		 * as migrating the pages will be of marginal benefit.
+		 * Shared library pages mapped by multiple processes are limited
+		 * to south->north migrations as it is expected they are cache
+		 * replicated. The benefit of east-west migration in this case
+		 * is at best marginal and may be harmful due to TLB/cache
+		 * invalidation.
+		 *
+		 * Allow promotion as a cold page incurring many cache-misses
+		 * under cache pressure can drive considerable bandwidth.
 		 */
-		if (!vma->vm_mm ||
-		    (vma->vm_file && (vma->vm_flags & (VM_READ|VM_WRITE)) == (VM_READ))) {
+		placement_scan = balancing;
+		if (placement_scan && vma->vm_file) {
+			if ((vma->vm_flags & (VM_READ | VM_WRITE)) == VM_READ)
+				placement_scan = false;
+		}
+
+		if (!vma->vm_mm || (!placement_scan && !tiering)) {
 			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_SHARED_RO);
 			continue;
 		}
@@ -4452,9 +4464,16 @@ static void task_numa_work(struct callback_head *work)
 			vma->numab_state->pids_active[1] = 0;
 		}
 
-		/* Do not rescan VMAs twice within the same sequence. */
+		/*
+		 * Do not rescan VMAs twice within the same sequence. With
+		 * tiering, once a VMA was skipped, stop moving the offset the
+		 * forced pass restarts from: read-only file VMAs complete
+		 * promotion-only scans there and would carry it past the
+		 * skipped VMA.
+		 */
 		if (vma->numab_state->prev_scan_seq == mm->numa_scan_seq) {
-			mm->numa_scan_offset = vma->vm_end;
+			if (!tiering || !vma_pids_skipped)
+				mm->numa_scan_offset = vma->vm_end;
 			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_SEQ_COMPLETED);
 			continue;
 		}
@@ -4469,6 +4488,10 @@ static void task_numa_work(struct callback_head *work)
 			continue;
 		}
 
+		cp_flags = MM_CP_PROT_NUMA;
+		if (!placement_scan)
+			cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
+
 		do {
 			start = max(start, vma->vm_start);
 			end = ALIGN(start + (pages << PAGE_SHIFT), HPAGE_SIZE);

-- 
2.56.1


