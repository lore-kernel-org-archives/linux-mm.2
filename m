Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A11F606A68A
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XSbs3in9
Received: by kanga.kvack.org (Postfix)
	id C557E6B05F4; Thu, 17 Dec 2026 17:31:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C2D596B05F5; Thu, 17 Dec 2026 17:31:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B421F6B05F6; Thu, 17 Dec 2026 17:31:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7B97B6B05F4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:42 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 02F5E120471
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:41 +0000 (UTC)
X-FDA: 85554923244.04.2BB2276
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	by imf22.hostedemail.com (Postfix) with ESMTP id 17FB0C0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:39 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=XSbs3in9;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.217.41 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546700;
	b=m0mNoySY35l6rC/jpNUAJ9Pses7P1jzb1kuK2DVekzVG2+dIrLI03SyNG2dmiKQq53jhj9
	0XC5F6OumERN5MwFEfpHuQa7e/hAc7jEhFPwASMmmSgy5QTPKfgpl7AZsdB7nQ9HezIh/x
	GGd7P0FNSatJdVcfVIi+XaLk48+8MuE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546700;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0pAlCZq8IfrLg1HWIh5DLnNlRAJetyxK7UR0V88/wVY=;
	b=cj3A6C1G1soksAYHN4S+Ozn/8lyInHBKmxwn2pmA0eXKW7non6KjZzY8l/eSMRSagAOhmQ
	fk+sunPo5chPRLrDVCjqb7Lo43FpaPp2coMYKfpeBy10veyElwWjzTUS+XjolAvRgsN4iU
	m4qwJv7KUNwHg+EeRre6Bvwl1gzX+4o=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=XSbs3in9;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.217.41 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dd7d7a42dcso38424137.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546699; x=1798151499; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0pAlCZq8IfrLg1HWIh5DLnNlRAJetyxK7UR0V88/wVY=;
        b=XSbs3in9HIRXy/0+riqXnbtpXX9fiNvDi12kuUYj4JmnlPXht1jZ/TuJbL7k2C21mA
         J1fmSJ0RdM9H76WuyFthjU30CwyZD3AggJc1iSllHSJb2sQpPZj1sDiz2dx6RfJVnIhp
         cgly5AKpCypaK0XIYuM5jJJj4B+LXqtkWMLBudsTNd03SdqkfE0Dca4J6eSA0s/fNUL6
         f7NG3uVP/QUSneztJAhTi4oCE/vgMhgcMG4bBDBrPEfF44HgAywoM0nC7TdiLOOsUsM9
         I8/rgU7N2mecOkPp0P+/UFax3+i+/5m8QUzWU34yTcAxY4iGZHMJB/NrxQ2ztTRr4Lwt
         Dltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546699; x=1798151499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0pAlCZq8IfrLg1HWIh5DLnNlRAJetyxK7UR0V88/wVY=;
        b=Nc44OgPJ+HTnkwzBh93tIGH7UA+Rt3LuSwBmQxsAjSth5HLW0CaUjqt9iLDaAEdUGw
         7cCWjk/BHziLJhJFiNhOzIzOYW0TGIuKMJWKt6MMLN36EbwTsRHMvT/CcxhsT/39OxvY
         oRn5lY68C5Ri9cqRYowfIKjtSCa2OXzJtTNIkA0MfthQtu+2KA8C8NS9vzcR03qKorlk
         DwtJG5rHv4Y/VHlD6oUmYm6wcwAsAAy5hM6D3fv2/tZanGppnHlcHaI7ZKhIdT8vICcv
         dTWHDF798mppaQxqD1W2AlhojOoRD/MgBIUt+YT/5IOmY7iOSUck58Yb2600V6V6+mSK
         uqBQ==
X-Forwarded-Encrypted: i=1; AL+hErE8BfRNZ7xr+zu1/nvDNFcNAo1JL4Ho6SEUx/Hu7uTuOdOXPDt/Q5A1ZrtaXMBSedVnEq/3fTvfuA==@kvack.org
X-Gm-Message-State: AB4q+uEk/das0aYKN7xlNj/9Dbr4Dg8yOk0QjTUJFI7KnM+RvfitzMPP
	0FrxTJshGX13TDWYhoUaFyKHfp4K5YVO0vKE2Y5uEU+wFyuINXRRhzVbMJfS5LypZXg=
X-Gm-Gg: AZFdTZdAfkYBmyHeLvThVM0Fee14qDEsTgmx9M9vZIMQAxs/FHzNsKOWuvkn1GJcYe5
	4yD7za2tyFsJPWD8ruRF7wmI2GIZ2riIzC0ASNi86RYc+1quv/J1XfnLK0kiNchgkc2GaXCL/T/
	8hc3zzqQzzJGpCpihHgKlvF+9hHJMkGyMhCtNHp2CXto0bdq8fDbmEwW5EmIzG+sWpMIdzoyKOh
	hSlZCeYyw3dXfGmPxpJz+JXCtZ0WjlwubaCwM2astG35PXYb4sJqjgc1G5VXV/SCrMkCKTRHxSv
	zzuUik33bxMrIVnDEi1r66G082nLP0QFXn5XzzVPjqLmWwYyX5IrfAuL04c0zF92eNDMvr2DK0u
	dZc9HJ0RlMuO4k3qTvS6d36vAaASIj+Zdrva5LzZJj4lh+NONZA+pvyAlXS5ylvcQANEaxuK+5j
	yvzd4wUHvIlQaXkSlXQOxZ5AoCU6WomHhskanEzCoB6mO5UD8WZWzYTG4AhnnO7ftvP76N6MlYq
	dIqagsXAloyu6xYDGJqaGT7PkC+6rmQmahNKyA2UrbEkaRPNxLwP/Ihaf2dMdmGR+sw87/iTZBD
	Y4lIMrL8fbPzpr9gw5RmvSW7fa+BskxtsijIlzlWesVRxkCThXJVDmIgvJklqgC6V1gFfz7PRUW
	dek5byhQghNsd/YvZlxft9ploY5U=
X-Received: by 2002:a67:e709:0:b0:7db:1d04:1bd5 with SMTP id ada2fe7eead31-7dd6c1f8747mr1788657137.19.1797546699045;
        Thu, 17 Dec 2026 14:31:39 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:38 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:20 -0500
Subject: [PATCH v7 5/9] sched/numa: separate VMA placement from scan
 continuation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-5-73f0f321026d@gourry.net>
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
X-Stat-Signature: 1mtfk1fhzarm7bpi9fak36bdfpk91k9e
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 17FB0C0007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797546699-35921
X-HE-Meta: U2FsdGVkX1+lMW9lBy8nEZPtRNWZvhzmlXwTfSfL8P/1RFJruQT61P6iuB4raN5JtvQ5qhv39iYW46FuFYxchq/58z0Zg306Q8spp14rBEyYVmkPjMVG+Ca9ehy6WoDPAezK5WglxdimduxVwfP8acCj3AzF88nWtaa3OwQQ9iCnIYafmmPF7b7hAyHvjDFh2Kh/mOQA8nvZR0zwBaZdLgQxN3X7wg3br1ZW2k+LmimGQMmVVPHDV5S3VKMHOcFi8Xy1XH+HOBobgd9O4KNf1U7dxL7sGzMW58Pc/R6Bf0+dIvtAUt0Bub02ibL0Y33hClkx6RSg/Yxuo9WsJjJH/em2HGyLmG/ggBAup3muAabohiSIxCGuf8WkaAb10klITjkv8XffRS54PZlnpCxKah0TL3/jur5vIYAOlIMP6ohmKGOTwx8z+sp+5uJwbbpaKpCaDlpr5mTbmK5nqu7krx6fu1p59Esy59/MOnTYXFGCpwCZESgfLp2jmzF0WHYiFkMi3qq1bxs8yk4Ux43I8VYDBXvzLHlVN9aQbzPXiS3cEqJWsubvRSIh7Kkei2deslBuzf+aH3MBaz5C489XA1501TZ0S8MmBYA00Lr2D79LWHmkgAnYhsubHScBL/16Jk8mBIUYPqTHVSet/PIc8mB/+4rPFzWo0i82zmLlRFZo9M/BU4UoUsX4Ltsoy/XJ6I77oDQUcK5mwY/ziWOXkBO9CCBHK7XK9CVnCwNvuwXxxtk75gvfca8bUPapo+YzET8tezztOALL/yUJge+yxVSkzyJiwC00YH731GMdaWA7S25ClSplax+gp2k3F6Dkc6Vd/glJaVtipStajj7AqsrJ9z5WaY5U2Pj0s+9kpEtAibH914N7kz0ICpQcHQXimmxTXNTjeewSWb97DgKBrj9a0JXF9CAj6SDMucBU2UukZuJOtzwURARiQOJCDkofwLGBe475rvLEu604mT5
 sDWueg+s
 /wDSA00drHDg4hSUiWbeuyes8je+OxdDUPpQfDOUPd5IkLOeDn0nSMlov7Blcpa2CgtnYR/lUDRdRJBX2JNi6PuENC0t/GXEzcnXjf8ZlA1OnN9+1f6OcO66WPzqCobKKr0pvxVEBBuUHrjbHaJX1VJgJRJrHAQ0d422Hx0mWX+aRuWaekzpR+mIT4Y03U+OdIbII1gE1C5TStW3/pIeAusTIHZ+HX1TMHrQkoy0wPqAS9YuBYSZzJQm+JSIxYq7wsTRFY3olGmRBnlMInhjx7szt3cGP6bJ177ZL6XmJmIF5mNg++N7i9t+OaBBrEl9MzJvDsmsEDZmE2Y3Ga1bV+CNH2xLTvYdTyORQGzvSZlHaCFKUQUi4KydH1mQjQ3KcM9pYc7Ma8xI2lHsBTsSKQLFiV0++btSSbLKWJr1csyMJ8YxKLov8bV1h5JmpO+Opis9W7XqxQWrJH9P+eRej3C0t9FheXSzVVQIU/fa3dgR1cu8b691qgfKKF3QTtWq1CXKh8STf8Sij9dOCTON3qnkH4nnOq2s9w1Sas+8hkJapwBxf+XHn62QvGYLXKw84jzM4+jHk5i7CnWBejTb7Xrosdg==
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

Test continuation against the window's local scan cursor, not
mm->numa_scan_offset. task_numa_work() holds mmap_lock only for read,
so another thread's overlapping window can move the shared offset past
vma->vm_end, and vma_is_accessed() then treated a VMA never started as
being resumed.

Only the VMA the window resumed in can begin below the local cursor.
promo_only is shared by those windows in the same way, so mark its
accesses with READ_ONCE()/WRITE_ONCE().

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
 kernel/sched/fair.c      | 46 ++++++++++++++++++++++++++++++----------------
 2 files changed, 36 insertions(+), 16 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index dc73f9f5a51b..f57e3c383c09 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -791,6 +791,12 @@ struct vma_numab_state {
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
index cd16e2b07a98..35819f566534 100644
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
@@ -4464,6 +4457,13 @@ static void task_numa_work(struct callback_head *work)
 			vma->numab_state->pids_active[1] = 0;
 		}
 
+		/*
+		 * Test the local cursor rather than mm->numa_scan_offset, which
+		 * other threads may move. Only the VMA this window resumed in can
+		 * start below it.
+		 */
+		scan_started = start > vma->vm_start;
+
 		/*
 		 * Do not rescan VMAs twice within the same sequence. With
 		 * tiering, once a VMA was skipped, stop moving the offset the
@@ -4479,15 +4479,28 @@ static void task_numa_work(struct callback_head *work)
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
+		if (scan_started && READ_ONCE(vma->numab_state->promo_only))
+			placement_scan = false;
+
+		WRITE_ONCE(vma->numab_state->promo_only, !placement_scan);
 		cp_flags = MM_CP_PROT_NUMA;
 		if (!placement_scan)
 			cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
@@ -4524,6 +4537,7 @@ static void task_numa_work(struct callback_head *work)
 
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		WRITE_ONCE(vma->numab_state->promo_only, false);
 
 		/*
 		 * Only force scan within one VMA at a time, to limit the

-- 
2.56.1


