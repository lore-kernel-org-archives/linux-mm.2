Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 412F2606A69F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MuNQ65R8
Received: by kanga.kvack.org (Postfix)
	id 100E46B062C; Wed,  9 Dec 2026 21:28:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B2136B062D; Wed,  9 Dec 2026 21:28:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE3396B062E; Wed,  9 Dec 2026 21:28:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C1F1B6B062C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:20 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4CD6A16060E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:20 +0000 (UTC)
X-FDA: 85526489160.22.1A53B62
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	by imf26.hostedemail.com (Postfix) with ESMTP id 84A1D140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:18 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=MuNQ65R8;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869698;
	b=WllsSdCk/QoNXAoFF0LgYHDlvy3/FG4bF9/7udhirLipTXWIu0foqkTuCw5g7qEcvTjwa6
	dOEYeBKKdO8JbL+odJlkYzy1apBJdlo2FRHR/Us/bf45o8mT2WGVdJwcO0erqMOjSvJ1F6
	v/MwdLcZGDWMB0YaWpE/quqDsR84Uo0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
	b=cscX0yYpjdB9eMW28n/YVHB61LNMryIDeMgpVSJC3M9ddVMH/STY/Ay722+6jrnR+rgkoO
	+1D84zTi86c9mbLLiKWWf4KjWCf+53WZXcKzVU0cfPysJS++x/92d7WVkiR9Kjg/nC1h4r
	rF62QRCKySeGTFwKKC4lQm/VP6APoIw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=MuNQ65R8;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so16562786d6.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869698; x=1797474498; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
        b=MuNQ65R8F9jlXaoRnhlllWvLhcYVyZBaBFVu6SrW0JKwewD0fKagvhEZaxGvvK5g8E
         P5fugP66xGavXICCfbN+mqozXujXmZB3AjOjXBLND7HqVlfJxZoL0PnczzQ5j7x5V+Gf
         dnEr9+2aDd0SG/yYU+CFcLO5voHpHw5CBbzQZ8pkGa9tMM6LVF52TFA2hwYwbJlhXL/2
         2QTTGwU0lobu+AswHSsvMw81TqfBM/cOdbIx/FDGW/qwHUS+JsYye2Vr33fq+fXYSr1s
         ujPyVX6KytyAuvY3S3bVNvwEZoJBPkNWo1Z9CWI7Fnhmjvek8sKQs3SoXsOmkd1yq7yi
         HBXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869698; x=1797474498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
        b=k84ddnF3fOUQpncOm89rEzk0Uu4dv+/r9thKgu5XlPVqxWxS8CWyk6W46wK/61NK6A
         2ote3qsDWNbFQuxL0mfzzmGAjvXCsxIPTagdy5A78shYMsx1cxMOF/JeKyKk6kICNDR0
         GAVAjZ+9T5RQBzZ1Vmbry1IDNTulAPvYkqmo/2ZWXlfCTjvjCBni/H7ToRsy/88jQ2Ek
         uITyPeyhOMnzTbsF7oNmhTE0RSy8wb2FvQCsrlbyo0i2FuV6CeVIb/f1UVoTqoi8Ml71
         lQRawKFaKs5gKgY/FDV+pUx2ADHUJC/FsKGYrTuQn8GUOi/ow//q0ISp3iS8XlVqY/Qm
         3gkQ==
X-Gm-Message-State: AB4q+uFAyBcr5iqCeMgbKa7fatqN9szRbOpdMN6sW0ZW2WCBv8eK0pnd
	3D/EL97ZB8ZFry1yVTPKTh+lancGDRX63wgdpn6tsYAz/3tmymZNaUE3KPZ1Q+VtrWQH0u0NJqp
	Ewi7n
X-Gm-Gg: AZFdTZd+rfT77kJJXPQinD81Xame44XnTkjgP6AEVlKWS7gzQsRs2NwdmcA386bbFps
	dSV5ubA6HF2G/XGpQVJT974U1LL7pSIjZxaMMGK+CuAFs1m1CihD36719m5NdCoV9pU8JpxnLQV
	/pNrN1NjQndiC9tOSyxdI+UwToCfzxvOSeO0agUKDWIZiuBe1rmhjz+c01DemJUPFUfbxBHv8Zj
	/9YN3HDPNiciz1AZNykIr4zG/by49MEETGKTYw6oTnZegkD8p9qjHovOGQAJ75zkxqoFolpu4DP
	0lO5zxHzcLVIF3tyCnn5GWaP/foblVbXrCgx2wVbNNIJHM+dF+MFIww/W0KbAc0isZydA0YiA83
	b4/+Jn9BZQNmPX4FOlnEw/EGjiq+9z5o2bk8fnftYEwjwpDtjdyQY5pP9EdT5/FmjcMjzLw4R3a
	YyHGcPUsR+YvQAMQ4+Y3vUJnFsXCXgsfEGLQhTpYzU01E/3opfX1rZ7Y26T3wJ4EvpfX73n32Zz
	MmDxlhOMwh6zU2kYykI09zRzhwtPGyz/c7e9gZq662/RM/HuBEqYGEBtX9RNxp9TWHuSGZgDIgS
	U3Hb4541xeiDG/RGEusoiKcsJ5yAnqy/GuinPVyjOjAFyrYuKGuOYO8Ivp3eYidvRLTo2oVrLWQ
	csZdhAV2fBijdnz4pS8p23rrRTkBP
X-Received: by 2002:a05:6214:4115:b0:921:d850:34cf with SMTP id 6a1803df08f44-923c36c849bmr72167506d6.44.1796869697497;
        Wed, 09 Dec 2026 18:28:17 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:17 -0800 (PST)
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
Subject: [PATCH v6 3/8] sched/numa: scan read-only file mappings in tiering mode
Date: Wed,  9 Dec 2026 21:28:00 -0500
Message-ID: <20261210022805.3519876-4-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jm3f911cq7zsbxirwd3a8e73u53g4pk8
X-Rspam-User:
X-Rspamd-Queue-Id: 84A1D140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796869698-673685
X-HE-Meta: U2FsdGVkX18a8Z73j7LEo7cERkuI8YYvFfedpay37vYsEOkxDqVqylmhqza2ib5/K7B7Ga8mZGAz5e2+P1/vNcvbJnN5cNF/V1YqY2oVniVYKZBIjR7zBkf1g2rTf8SVecR793k4lkYX0BVdsXxkLDBGbkhiQ3IvVV12yxWtk3zw30FyGi6W5+mtm1E1XAZdydIsQJDAUYFi9zQysHgMazzBD81EZDaZombHh5WJwlJHf4RiKYwp6GHx3FOK1VVGFnLWVsQqQhDDlwxT2I1uz9ApA7JNAyWO/nepkiwRH0ZJnq/3pC+PmltPDxZVb3u4xHRHJAa5ekFyhYRt0pl21+hPsRLKlI/3U6z1hEQSpqNCVy4sAfC6nyGWbjhpfuF/3fIv6IwMdO1xw1x1ArNaIe6YpdgtJWW2TszXdskKC+bZH+ZbLwXsSselLO8A+K9ttPIkkip2lPUQd3HMRSyFvAhjgpNvYp4d49wW1EnITr28mWZg9bqZPBWE5ENBz0caDg1Yi5g7Sve+deQB+pmfsdJ/vfY/PFKLZCt7R26qvspcY0/QyP1+V9NVQAcHjgxumctKX55pq2hT0UOXftNeO7cVlSTlIGAz5ps1oi2EbtvYm2CgMqih1Qw7A/1C8AvFrmyyREqgpEUVXLaIaG9K8/q4JDy/UZAzf9BW5DiHoawTlumZypW9gLmZOC+l247+AZsBDymew6nIxvpe+WXhQ+doTjK3dJaQs/aopZAaa19ejMRuu+ZK5vh9Dj9jS0fRVcREiKHi/L3Veh2xWR+DLeVfztcXRAQMbMPArhXKLvFLQRGYhaoRUER0H4rcFckpZORHUPjzw+Ba91yi0GOqoXCJsVNpSav0PuL5W+iwQzBWKGCe35F0wQ55Xyk07CfFfCvs40troxTgLtNCzKy83LUW8ZGP2ICfmqkrZULryFOanGJrWvRYAoF4BG3VC845bfFA2ZjObsP+NWHKexN
 LJulyTQ9
 XjF5iJQBDRsCbjXUjp0M7zFQPpe2nTcbr2ZQ9azbMldxOO8UBKPKG+qvaBUm4/bj2dgvP6/AKb9trL/iJNAkE2F8Zd7Vfzi9PGXbi5Ag24lBVy0OuClWcAyJ/dxVT64G5LmZOtpn+0Ea4jZzoq/aRS/CVwOnclDYna4V8ru8+Kr2Qr5pMHnPg0DtPSm9XIsvcTkRawvLya7gNmUqK9JC1SUP9a9d57yjC2h3M4eg3gkNTtLC2JXEL6S8YjqJKKYLLFZ8pDOhQfNmrA7WOXaMZsb4HgkrrQ2olz8CmCSWNSATknM+5R0ir/WiK9BfyepRsUeMLV2cmrsGspsJMDNDWDjakl48i5rY4vhVeYx/k2ZeHMjZ01R5NSoP8SVZmt69sp/kqAEGgTepKFMTy4Mg/xB9t+0/Tq2V+Dvx72T3E7/358izw2z8Pv8SYcqE/BnBYMiRimb58Fo+zIXkAfkn4ch8TNaQATRrvWmS1PliJ1eJT431de4h9tQQCFJXVvMqAGVBYgAraYZ6gaNhctohkObQPUTCrELAgFYhIrVVRClLSE9vg8N639pnukh+UIJcbK1wwDCSJS2WvpoA=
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

On a host with 768 GB of DRAM and 256 GB of CXL memory running two
database services using ~430GB each, 169 MB of their shared 185 MB
main binary accumulated on CXL and was permanently stuck there.

With the change, the binary tier residency tracks its runtime hotness.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index e859b4e5a78b..18b77a31c1be 100644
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
 
@@ -4383,13 +4382,22 @@ static void task_numa_work(struct callback_head *work)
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
@@ -4469,6 +4477,10 @@ static void task_numa_work(struct callback_head *work)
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


