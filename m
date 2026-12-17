Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B841D606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TC3oN8D9
Received: by kanga.kvack.org (Postfix)
	id 5C5046B05F6; Thu, 17 Dec 2026 17:31:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59D306B05F7; Thu, 17 Dec 2026 17:31:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48D036B05F9; Thu, 17 Dec 2026 17:31:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D8A7B6B05F6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:44 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5B80D80459
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:44 +0000 (UTC)
X-FDA: 85554923328.29.D43EB31
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf02.hostedemail.com (Postfix) with ESMTP id 71EDE8001B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:42 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=TC3oN8D9;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546702;
	b=jwVyixoQ9LU/5jEXm9ZPhikfGMCI0icyJM3wgYcufg0oJv962/kjWHgx92LCXwlwXRsLfs
	IdHnoqfnz17Pij+NJzlF9pGpFM9p04zvVd6+Hw8JaSfaefrmL/vDcvNxxlls4cnbKAY0ku
	yxmPnVoHkQfskzzzIvlO+27SohvpUww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546702;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
	b=YxyI16+Sc1Pfy0Y3B5BxtYkpvu25cbwljqkRqIbNADeGmnoWeCir6LGaxqhtwZMA9L5i0Z
	spZdHdxc8ebvaxsWWWMief+uJE5DKaupSAeeeZA3SOorJqmsH5k1biB14BYiuRMe8wzDDb
	t7FZjEZCRLhNZtZV9IXNntMfPjlknwo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=TC3oN8D9;
	spf=pass (imf02.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0803169eso147857785a.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546701; x=1798151501; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
        b=TC3oN8D9TcEU+osh8HwOpdsXbfjGlFwLTEFdWmtobZKsq+ycvab0Z2NfYKT8u6GWYT
         2Veb0xQLzGrvO86IKX+Zr54w+Xws/3fHr9SbtfKLcItHweLuhyPb+CTjSP+Jb18XUD5S
         yZVQYxdsqTAipN6YOhLCP+7XZ5iyXqmmndGVKdtke+KZnhm9zStkQsmDGOhCPeMIbfqA
         DmTmpCQLAyDRQRerRoNWyVXZMcSV/zyXJOHLn4ndeWmAHpgzwX/nwFjJTL1xVWE7nP+v
         4vITIkR2hOQRu4qcqs6ShfLPh+O6bjhncnW6eoCdIXyVySCfGLpuR+vz27KnIgLLZfdV
         SEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546701; x=1798151501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
        b=I5HFl6EEfFHRPRXrLmsjwNynViMC2Vs6ofkMZFT02uounh/55ao6blBll+lvuwFPuF
         8Tc0WFC9Ofl1EiR5976WJicUdZdNuTpTA+KLEJva6z0Vh1AST4FNzifzCeRuFFlCOLTs
         6J2lJgUavPblAvQhzv2cC0ppNa250O5nBjSFRyjetWj+VPF6gOEQ7oO+ysqs0UFJen1P
         FqG89ZD6pIIoD+akJoYmXx76tlUDvJD7bbSWixfMi+oxPmqQkMKVs1/fYX91IITUVd4P
         UYtXgIpCnHtxgXI0ajpDOnE/M/CfkxculyDdM7pb18ZN80j0/Z/MfITY5fMgnuEz8lKl
         guKQ==
X-Forwarded-Encrypted: i=1; AL+hErE3dWL/nAYkKqisnvl3CpEfTEPYej5KuDv0xIrqeHFQ4vkKPB0rM9PKxwqZtrmFa5rkSGViIrpwnQ==@kvack.org
X-Gm-Message-State: AB4q+uFgjp2jY0hFPqpk12yJrWb87y4F+xJJ+maLS3+X0TZKURnkFlxg
	/z9mUc5UYRAZ/LGzn8FDOrTnM5P4C5VJGIL14aP5lktcqjNITghu9vHR81wZinvsF+E=
X-Gm-Gg: AZFdTZeA73LeFruypcQMm4s07PjtCkqiLAvoCWbiOVrwa6sKaV4odTwrAt/YBiRh/2s
	uJbNBZXonwSqiIhnvkB0HcEFvu6uOeAfQSB+8z/LEFsy0VPq0CbhWTJyTseFvde36PH9Ml0MgSt
	ima4Q4aAcXCFVxFXzbXHscv8jx8eL6gd/VBmzazBXKDls/8NQvCbhATyViEspoGp3qBKssKq+YU
	nq5Ge6TBAtScHuDmn4ermu0QfgNh6/M1x94Np42Ru/cRJrv7cDF5lUIzVFRRqD1wPUwFOd4VBEw
	mc4TUG1Ns+mZZ5Ha9Op2q4BtgW+uO2ykuiCWCMZPgapmpsxxUqnx+DM4YadfFf2kEWhQ7qbzW0C
	nJ+P1ghfmDZlG5CGuIKYjwLtwbAZ0zPaaop+WKH6wKYbf6VHA4K7CU7vbFHbrpD3GUlcA7aueZk
	jIM+NbciclrtKIftJ8O8Vh2vIWTO8l33wrGjLTR5gYi/kjPPG7gI88a8VS3HkO4gpD6uReJ5ARU
	+SmFnHxugE0JB+vfZarRlphhZTpUZjfZ8nkeF8u991HYmkq0fFoImdxF3YVqYQsZTjbJPHiK5qA
	T2fgL0YXNMkX7G44XV0tnbqD86yuMjQU0wqQKlj3qrY8NDXIb2XLEVMWmRhgOGDyrDx7giRsEsU
	mkA14BndZmHWYWWa18Ycy4JtdXZA=
X-Received: by 2002:a05:620a:400c:b0:949:615d:c79e with SMTP id af79cd13be357-94f120f32ddmr614423585a.53.1797546701386;
        Thu, 17 Dec 2026 14:31:41 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:41 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:22 -0500
Subject: [PATCH v7 7/9] sched/numa: scan PID-inactive VMAs for promotion in
 combined mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-7-73f0f321026d@gourry.net>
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 71EDE8001B
X-Rspam-User:
X-Stat-Signature: 1rou81oojyeog8k56kcepo31wpu15a9i
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797546702-714117
X-HE-Meta: U2FsdGVkX19aewp/3eq4XwBu1ZxQDOIlr1PyJWfUT/Jft21YEy9N6cT9iS/sjZGoV35oXDdryyWcNCaVUoa3MMgZWwwF0r/5YCt5rEeqzXVCt7iwOHM05qFhtcKnkWN1znuCp/OXqV5OjGgBqsphsbqvyjllWRYqdP+EUEa1kBs2/913jypA0yinwimyArpqWg5vhZVMWULVMgzzpbniC8JuyCPrh9BiqG6/tp9LQPWLHq3STAoBi2c+QyTQyuQImnB+wNXWOyYts9/M4TbkM6aKcm0PlAv+RXPjcJosDM8netLZano2mdyIgr+Z+xXj0ZScCn8pArG6S+oJBsbDubnXP58EYbyPjF9cDqUo6jLwKu2JZOVMaJC94k+2YSGWRITSrALmugvUTmPHryl7OB7btSC8vDWC2+Pd7Gg58y52v5hJviaQXAVM/rQUnRTQDAb7Bzfg+hjbAr9E+U7jKtod1QIdtU2kbJai+eomZokFYU8dCPSdO+U/6b/+QfZVGMi6C7qFtKMWMR5PRdpHpO/WIDmoRKzhKoJsyIETnuRzzHBoSd/9TDzs8NsFE2BmCze71mCdCvcjmKDyp8Z5wx6a0JJ4MRqsEAw4RKmUmEKApzZp6qQNzlqlYibQcxmZbQO9tffFUnTEQRQ+V9IDI1VHq42Qai69UIcoRpUm91V1FEfo7RUWAW7YAWA2UXGRXc1vnhHFojzGnA4+MdvtPcH2Vr1cmF6u8zM0L+sCh2nt/qCFjnElHlx8kMS5Y61pg2yJCMdrmjyJJbxBfF/AL3/jPnvzw48iHaNIwu/lev75nKHGN/LD6dsUd5e3M/YU+fGGSzHFp39RLCsywVleIo6yC9S68NBC9hyFVNO1Q75G7B+omkSv6NdQgNHHPSohglAJq/Y2mNBjAEU8PybZo0tW+HBf+McVsp/d8qJqf85gw3pKHta4QEo8aPBEjuTlumSw0tXKTtB2fU4lzpE
 T8tmN6LG
 1QCVpLRMUgDHs+T7vpV03qW1Hv2P1LcvD1m4CwZUqgp6TxPQ1hUaKu1GnxwmY/rD+Pj8qwGr7pTvsw2j5GLw6S73rAS/Zc9P+Jlp9h2Z9g10pWWGvLFpkQaCf0jS3Atnokkj0YT9ayKqd8u4uH6hv74vwtVjA6bY0d1+s9BUMd/YHfjnvAnu/9FxHHQHkQ1xnxaI3Z5pUUq++GK7YpUgL7CcGNymYwgxqKh3YVPsI2drSiFQ7wOzLAyGXtnndD0KjPy0X9jjKMOi8o24b864YBN8+Tw6Dv3eSlQvU7airSwiO6MoTrKVVJDWJ56fx+RdppTVxEUekg/FSDnoUFQdYbuyzQicjmKdZLJRm0S8I3ddg8s9YUHyv6e7QksOLtdDRgE6o5cQdZLn+33e5bLOONtfCmc5kxuay54fGsv8glKSxDJXjdp8vBgdaL1O2/0Ltg7N7oMFSk2rhqk+wI9yjztWbvB+TC/hTNIfPQplpkLwcJ9tjE+t5ottRzm+aILHHhw3AtnBIbqjdfeuO0N3DeiOkB8m+A4Lj4vNwVXOzscUO1ezshU6occ74rv9KhaYWWES3rrMjYGhWNuAgLuNAU1c4lw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In combined mode the PID filter of commit fc137c0ddab2 ("sched/numa:
enhance vma scanning logic") still skips PID-inactive VMAs.

Hot slow-tier memory in them waits for a forced pass to pick
up every VMA that hasn't been scanned in a while.

In combined mode, we can't just bypass the filter - a top-tier VMA
that takes no hint faults waits a long time for placement scans.

Keep the filter and the forced pass, but give a skipped VMA one
promotion-only scan per sequence. Record that in prev_promo_scan_seq,
not prev_scan_seq, so the VMA still counts as skipped.

Normal (placement only) mode is unchanged.

A 64-thread process in a 4-CPU VM read 32 MB from node 0 after
populating it on node 1 without hint faults. Seconds until 90% of it
was on node 0 in combined mode, in 3-4 runs:

  before this series        3.3-3.6
  PID filter bypassed      24.3-28.9
  this patch                0.2-5.1

Slow-tier memory behind a ton of these VMAs also improved.
With 40-such VMAs with a bunch of low-tier memory:

  before series combined mode:  21-25 seconds
  after series combined mode :  10-22 seconds
  after series tiering mode  :  <0.7 seconds

Basically this fixes both combined and tiering mode from causing
starvation issues due to these PID-inactive filters.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm_types.h |  6 ++++++
 kernel/sched/fair.c      | 34 ++++++++++++++++++++++++++--------
 2 files changed, 32 insertions(+), 8 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index f57e3c383c09..8e5d001a0087 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -792,6 +792,12 @@ struct vma_numab_state {
 	 */
 	int prev_scan_seq;
 
+	/*
+	 * MM scan sequence ID when the VMA was last scanned for promotion
+	 * only, after the PID filter deferred its placement scan.
+	 */
+	int prev_promo_scan_seq;
+
 	/*
 	 * The in-progress scan of this VMA is promotion-only.
 	 * Resumed scans finish with the policy they started with.
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b097772ab679..de2de79003f0 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4287,7 +4287,7 @@ static void task_numa_work(struct callback_head *work)
 	struct vma_iterator vmi;
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
-	bool placement_scan;
+	bool placement_scan, deferred;
 
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
@@ -4435,7 +4435,8 @@ static void task_numa_work(struct callback_head *work)
 			 * to prevent VMAs being skipped prematurely on the
 			 * first scan:
 			 */
-			 vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_promo_scan_seq = mm->numa_scan_seq - 1;
 		}
 
 		/*
@@ -4484,25 +4485,35 @@ static void task_numa_work(struct callback_head *work)
 		 * but track continuation separately from starting a new one.
 		 *
 		 * The PID filter must not gate promotion. Tiering-only scans are
-		 * promotion-only, so do not apply it to them.
+		 * promotion-only, so do not apply it to them. In combined mode a
+		 * skipped VMA still gets one promotion-only scan per sequence,
+		 * and its placement scan is deferred to the forced pass.
 		 */
 		placement_due = vma_needs_placement_scan(vma);
 		pid_scan_allowed = (tiering && !balancing) || vma_pids_forced ||
 				   placement_due;
+		deferred = false;
 
 		if (!pid_scan_allowed) {
 			if (scan_started) {
 				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
 			} else {
 				vma_pids_skipped = true;
-				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
-				continue;
+				if (!tiering || vma->numab_state->prev_promo_scan_seq ==
+						mm->numa_scan_seq) {
+					trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
+					continue;
+				}
+				deferred = placement_scan;
+				placement_scan = false;
 			}
 		}
 
 		/* Keep scan policy stable while processing a VMA in chunks. */
-		if (scan_started && READ_ONCE(vma->numab_state->promo_only))
+		if (scan_started && READ_ONCE(vma->numab_state->promo_only)) {
+			deferred = placement_scan;
 			placement_scan = false;
+		}
 
 		WRITE_ONCE(vma->numab_state->promo_only, !placement_scan);
 		cp_flags = MM_CP_PROT_NUMA;
@@ -4539,8 +4550,15 @@ static void task_numa_work(struct callback_head *work)
 		if (end != vma->vm_end)
 			goto out;
 
-		/* VMA scan is complete, do not scan until next sequence. */
-		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		/*
+		 * VMA scan is complete, do not scan until next sequence. A
+		 * deferred VMA has only been scanned for promotion and stays
+		 * eligible for the forced pass.
+		 */
+		if (deferred)
+			vma->numab_state->prev_promo_scan_seq = mm->numa_scan_seq;
+		else
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
 		WRITE_ONCE(vma->numab_state->promo_only, false);
 
 		/*

-- 
2.56.1


