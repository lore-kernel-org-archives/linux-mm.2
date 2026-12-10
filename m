Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF218606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PhONZDXL
Received: by kanga.kvack.org (Postfix)
	id 2D6056B0631; Wed,  9 Dec 2026 21:28:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2ADD06B0633; Wed,  9 Dec 2026 21:28:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 127596B0634; Wed,  9 Dec 2026 21:28:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A08506B0631
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:29 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 47B3A1C3F27
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:29 +0000 (UTC)
X-FDA: 85526489538.15.80A69D2
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf30.hostedemail.com (Postfix) with ESMTP id 833BE80007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=PhONZDXL;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869707;
	b=xw25O2ccTZIMPbJHDAKRVDdrO8ZqiTKMQzUqzFJqwp5CfViWiXfM9dPg+y05Tdc8oz4mHG
	woC4RnarqgReti/phpy2lrdL/URFWHggF+yhoY6r/acRrWo1Rrx4lsK2fHAYJ5c7nUdsA0
	/a5OOMBjOJaBjzbeqCC94fPjX4RYkk4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
	b=IdoDDeBwSAy1Plnzkzqm9VDz+eIyaMg3yn/x1S5BbVZH9BARhoZnd+fSG4MM00ywNrijFu
	j8e4XAH0XyrZRbTPuprGhT1DIcwghg7ItqK3hZ0n/+0eDlsrLiNyv/CSukBkaSqyVxgPB/
	bsawuXJe+obLgip12EoFoyUXcV5BMAg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=PhONZDXL;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53634b8328eso1637891cf.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869707; x=1797474507; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
        b=PhONZDXLpYB3G7me1QJMsp/96FEr9UQuG3MZi5zuvcF1NPb7NmLN+0b1vefFRN1lUK
         6aCuTTnMnV9eS801Q7d6WSRxVjWfSpoHQLVHxPMTCCXIvHAZiNPfCc4fbaS36SnS5Uwe
         Ie+iQFqIBRYgtoYFUSzMREiy/BmE6RWAubYx7g9Q98pLF+eYd/Z94mdzei17Qq2TGTDe
         m0pdWR/2hrbj8uf80DPPj6zV8zxUq3eJN8TBfS/MdaqNBbKcmrV9iEayKdKImk+SN3yW
         J8CvGOpqn7OhCGMImFp669zANqLJgg/bT7gfs35sDKt04AScqYWzeJp8C+/RrX7m6MAw
         bOnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869707; x=1797474507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
        b=BkYmmdQImkTx7xuchrkoUfSNg9PXWc4I20n+KosPeoZd2IDZ6PCG2DENoHqDxe59z4
         ol/Zv09/mhnGewvznoca6ShAuZ16+Hgt9vQRTDxp4O3T6KbY9UNEePirTwdhEIOYhLpM
         g52u/N1PdRk6PXgiYFrcB5vrjNa2gfchOjE+r3lc0FsTZWO51VcGovjz3ROkCCWbXL/z
         4xDNuq+8FqEJ5lEAQ7+I39GYb2KVgKnstw7OJVl/ojUo33jlzKGiQ/YBwcfx8sNa3FD8
         IgsY6BCLmAMi6l7zPzIhGNc+kDnIeMsEV86sEHHfDVo3EJDNepYsp2v+yy0R1k9vbRwQ
         PvQA==
X-Gm-Message-State: APuU4Z8JpL5KOoyRWotIe19A7jxWCuA8n2wqhsaAfF6qV3Ht6kQZfT/T
	YN3xi0/EELwLD07jxzJsSdgrNC+6wGGa/7YVmpcWFKFhxz+dFv8Zi6Vr91VFK8wUl7Eqo6rBczT
	pTwL2
X-Gm-Gg: AZFdTZcdHq5nExtIxH5rLCo/7RKwz/CSHcrlklr+Ulh/SHhEWKxoVCPveAuART9k+OY
	4P+yQ0tPZ0piXNdO88tBLNqJ3vy/hg3AT+qArUdl2QSnh2CZ6Q0Hgq73wcEVO1pug/PZcbUYZZR
	QLdoOepvYGqU8cKpkKE338uOGowWMtz9NeB0G/rETk+9FxBy3oqZkSg23G6n45P1HUaR5pkzGKL
	znsLnE5/rce/ycnlsg9iQ5lWNPW+blVMQEtLszigqrEWY6F7gVrWN0W2V9FvPgGpCBK8sVh+Mkv
	TroBv/ZKX9+jeDvA8TEKeVCbNGAGPRKPdDroZABqXc0N80EPhcxtTfjvxu48OLNLeRlyuBe3d3A
	Rk22bz7hzbUX+93okZ/MgghS3j894iplit/oE8g5T2PZrgvDGOAex8UTgGe/rRYoLHU17+1Y0fo
	sbEuW9+SHkF/MKhYOa20GcEB4H8QqXtIB2gipkFxgxqsmQDSIaCsEw4m05296LaSErebfMRSqBM
	RxLyXaOuc3stdUMwNAlN+EsoBnuQlULD2LE8LhZj6CpALyaTb7QCDB6CRxk6O/0/4dIgyVxIrqo
	5hvZnxgvXw9k+o6nnuciQSwmx/kv6u/2S/evoOjrPoAM1lLz4LgfJab5TfkauEj6dcqgDbX3mZh
	uMiydPiHakiJ3zvXz77yqsoz/DT0NSndD6PmLckHKCFyQdLqzVso=
X-Received: by 2002:a05:622a:580d:b0:55d:330f:e2d5 with SMTP id d75a77b69052e-55e7da59c90mr65969361cf.35.1796869706439;
        Wed, 09 Dec 2026 18:28:26 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:26 -0800 (PST)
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
Subject: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for promotion
Date: Wed,  9 Dec 2026 21:28:03 -0500
Message-ID: <20261210022805.3519876-7-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tzxoqjyj7w44me3ybho155npgqwajfto
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 833BE80007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796869707-430721
X-HE-Meta: U2FsdGVkX1/En0bxdzNUWbWBQUePgUrjriylN+ozn5lfHpat6X+naVtYwU9gVkOs88uzbVoGET8INWGVuoaHteaQVdktli+qdYvo97Pp+nYmp2GnqLuU4SEb7jRDgroAER0t8/wKHs6mhBnr1FiMtGDHdkzWtulwenWA9JxO6HPl6DS+HsZsK5dpg/l9clB6Ssv0BgBAAiDZNCk4y/ryhhkOS4n7mxZG8OU22Hxvgxm2yCbSjRwOkAIV9hNqDJo3QTCCqza8jo2fbhYvmecQWuT/R3CN+b/aR0hOzUeocnNC2MGZi1NXRkqWFhxRB87a9sZwTESqiBV/URMH+YfSlsU+Vc8ZI3NfavFjOj1N6boHmU5/jkycxRZeL9ymztXNCp4Lq3LgRH1ZNkUtgJxJmgBkssQeQTmgdaanItILRVOPHiiVoTfzLq999Vt2yEtH1OVEWmD9SNLdyYLw3b0GEy3s5pUUOuEmRDLLxo1rjEhxhfiTpzpi9S+IuL8YHO9gS+Xh6N8rr+Ghtqhd3jbl6TzhDpJg7migb9g7hBX6VGPl0qi4dQPOO71J34Y9md6qVFDFaWTZNSgL1EJAlu1mIsq1y6/2tjOCATpWydshi8nVR3HbysD4EeLQanyNSQwB24JqyT6k5/bwiUxPtVmZTZ5o11w2K0PIbMRbFRBrrSAt4HrQoOI42Y2C2KBa2iazdtRzvCQa1L8/DQJpITrdY+qieEM6P19TsABmXSs3Q87NVeL/QNO5nU4aQxb9AehpoIPrPCpQwXciUOp94A5hkNiYx4At7isJAHqHlv7Bl1Fx70YkW1pzh0HvND33BdYB5NCz1R/f8nf4OzvhRbHDl3Em5tQepDm6uc6FWylVHD8ZsTJY4JrlBXwSASLmBpLPGHqWhI5XvwqzvW3tuENUqFZdM9vefMt1xxFosU8umVbeeutH6TKQlh4COqSM4yba4H7IcDC/vojq4qpxGSz
 FI3kxHuY
 WhZAb2/y7Il+7C5rt85eVAsQAMn6XThu+q42bmznhaiK9gH1jzMXn8vJ9Uh3LrT9AHsvp4TXvKhrOyWiy6/mFNy7uz+8HkHMih1Ik0RZZS0rNfFbF2G7WJlNpfhRqccm/2hCL+YddygdzrsSytKLoUGiOtIP5uFX+sHoow+LZE0e/cPek6DYS7I17xGjSSv7DiUvjMqguqb4AnsTEOOjnP2rjlWwr+KagqHAnUhCHMdLucgesyiRdSoe0onghi89Rk3/MGHm/F5sGyYb4H9rGD6gKziIwcu0CifmJvbFkCF5TXSTbWEpVrgEj8Xmg/nlYvgLIUCf9LuvHfqV92gPLNh7X7qbDe/ixZzu56BlXdFS2eBw8OKHaJrsBzsHrMnzpST7/WVqCL0DO3vEKjrJ5OJG+4cdCwukkOYDHXByL5jFrwEjFoCq29eW22qCFtnza618ihyhrv+mJ/2vPsdz4snkD3/4KZWmYy4SKP4bYxL0swOl4MINxvdvNAvLAy0nRMS45v4XiPCi8vTOkR6gi5PWXiGpZZ393CzAt2c9WQgFzfhkwkraqmUJTsDXFB4ptQKNXqN8elqjYJBA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit fc137c0ddab2 ("sched/numa: enhance vma scanning logic") skips
VMAs without recent PID activity. Since only NUMA hint faults record
that activity, the filter can suppress the fault needed to promote hot
slow-tier memory.

Let memory tiering bypass the PID scan filter. In combined mode, use the
placement decision to restrict top-tier sampling to VMAs that need it,
while inactive VMAs still receive promotion-only scans.

Make this decision only when a VMA scan starts. placement_due is
evaluated for the current task, and a partially scanned VMA is usually
resumed by a different thread, so re-evaluating it for each chunk would
demote in-progress placement scans and starve large VMAs of placement
sampling in multi-threaded processes.

Track the last completed placement scan separately from scans of any
kind. Promotion-only scans still update prev_scan_seq, but do not
advance the placement-starvation horizon.

On a host with 768 GB of DRAM and 256 GB of CXL memory, one large shmem
VMA consumed most scanning activity, while 2,537 other VMAs covering
84 GB were skipped as inactive. One stand-out result: a hot 20 GB hash
table ended up trapped entirely on CXL and drove CXL bandwidth
utilization beyond sustainable levels - resulting in a large regression.

With this series, the hot hash table ends up split evenly between DRAM
and CXL, tier residency tracks runtime load, and CXL bandwidth
utilization drops from 45GB/s (maxed) to 5-10GB/s, while DRAM bandwidth
utilization increases from ~200GB/s to 250GB/s+, resulting in major
throughput improvements for the database workload.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm_types.h |  7 +++++++
 kernel/sched/fair.c      | 31 +++++++++++++++++++++++++------
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index b825645cfe75..14aab309d49b 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -793,6 +793,13 @@ struct vma_numab_state {
 	 */
 	int prev_scan_seq;
 
+	/*
+	 * MM scan sequence ID when the VMA was last scanned for placement.
+	 * The starvation horizon in vma_needs_placement_scan() counts against
+	 * this, so promotion-only scans cannot postpone placement indefinitely.
+	 */
+	int prev_placement_scan_seq;
+
 	/*
 	 * The in-progress scan of this VMA is promotion-only.
 	 * Resumed scans finish with the policy they started with.
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 7cd8a667f194..3e1faacca6c8 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4257,7 +4257,7 @@ static bool vma_needs_placement_scan(struct vm_area_struct *vma)
 	 * threads can help scan this vma, force a vma scan.
 	 */
 	if (READ_ONCE(mm->numa_scan_seq) >
-	   (vma->numab_state->prev_scan_seq + get_nr_threads(current)))
+	   (vma->numab_state->prev_placement_scan_seq + get_nr_threads(current)))
 		return true;
 
 	return false;
@@ -4431,7 +4431,8 @@ static void task_numa_work(struct callback_head *work)
 			 * to prevent VMAs being skipped prematurely on the
 			 * first scan:
 			 */
-			 vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_placement_scan_seq = mm->numa_scan_seq - 1;
 		}
 
 		/*
@@ -4464,10 +4465,13 @@ static void task_numa_work(struct callback_head *work)
 		 * Do not scan the VMA if a task has not accessed it, unless no other
 		 * VMA candidate exists. If a scan is already in-progress, finish it,
 		 * but track continuation separately from starting a new one.
+		 *
+		 * The PID filter must not gate promotion. Allow PID-inactive VMAs
+		 * to proceed when memory tiering is enabled.
 		 */
 		placement_due = vma_needs_placement_scan(vma);
 		scan_started = mm->numa_scan_offset > vma->vm_start;
-		pid_scan_allowed = vma_pids_forced || placement_due;
+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;
 
 		if (!pid_scan_allowed) {
 			if (scan_started) {
@@ -4479,9 +4483,18 @@ static void task_numa_work(struct callback_head *work)
 			}
 		}
 
-		/* Keep scan policy stable while processing a VMA in chunks. */
-		if (scan_started && vma->numab_state->promo_only)
+		/*
+		 * Keep scan policy stable while processing a VMA in chunks.
+		 * placement_due is evaluated for the current task, and a
+		 * different thread will usually resume the scan. Finish an
+		 * in-progress scan with the policy it started with.
+		 */
+		if (scan_started) {
+			if (vma->numab_state->promo_only)
+				placement_scan = false;
+		} else if (tiering && !placement_due) {
 			placement_scan = false;
+		}
 
 		vma->numab_state->promo_only = !placement_scan;
 		cp_flags = MM_CP_PROT_NUMA;
@@ -4518,8 +4531,14 @@ static void task_numa_work(struct callback_head *work)
 		if (end != vma->vm_end)
 			goto out;
 
-		/* VMA scan is complete, do not scan until next sequence. */
+		/*
+		 * VMA scan is complete, do not scan until next sequence.
+		 * A promotion-only scan did not cover top-tier folios, so it
+		 * does not count towards the placement-scan starvation check.
+		 */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		if (placement_scan)
+			vma->numab_state->prev_placement_scan_seq = mm->numa_scan_seq;
 		vma->numab_state->promo_only = false;
 
 		/*
-- 
2.56.1


