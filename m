Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0481E606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=DNcPEdXT
Received: by kanga.kvack.org (Postfix)
	id 06E036B05F5; Thu, 17 Dec 2026 17:31:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04C306B05F6; Thu, 17 Dec 2026 17:31:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E764A6B05F7; Thu, 17 Dec 2026 17:31:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A4A1A6B05F5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:43 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 165E51404D6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:43 +0000 (UTC)
X-FDA: 85554923286.05.47BF61B
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3766D120005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:41 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=DNcPEdXT;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546701;
	b=iZBlMNiYCWWpGsFtRFaB+bohjgOzgA3uYch2r+jLViDa5J6xQq9w07f6IcyvwcTD7MXPXG
	NzoBhUaPcU90SiLeQCd6N/e2qz++mV/3vDN1vUYoCTV75VQ+4AhTdcXjBJnYgF8t+JAHwY
	zryRvB+Ei4GZIF6xm6smcpppuTUwS2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ed2g3GK0eUMOtDgY7eJq3C3Y8uD2QyNQ/7X/ziEGZZg=;
	b=Hn7SkupW0GUBrSjmPmdbQWKTDRTvt20DZUN2B8MLhXepk+Tude5fOdhFglSRjR1yGfV3pX
	VeyMRNeTrspIxrlNNPfSVBgPYJ46n5jsL/fwjrKZ5Qth/nAXYMWET9i3MqRX7mWV8f8v8S
	Ivy3teDqVbpRMX+bd2SW4VEJVoTa5ZA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=DNcPEdXT;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5366ae57896so10914351cf.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546700; x=1798151500; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ed2g3GK0eUMOtDgY7eJq3C3Y8uD2QyNQ/7X/ziEGZZg=;
        b=DNcPEdXTIpVwsNVL9chortEV74GM/d3HBH+KQx4AQ7zgfIpOBkZKJw1PfwXhYD47hH
         yap32mGSAALiMO3DN9PdWkR96ImhSyi1bAA1spcyNr4zEHA7bLacxgVcuTREo7Fbp6oy
         sIf8JLlPoFLmDjHtCk8Vc6GimDplMvbjRjbKDJllpILX6QTHLLt55jayEmkfcpKj5sXc
         nkRz5eAAeEyVxZjoiTDF4j6xRNYXHk+Tv6ibNumeWDwoNfblWoJSbaRd1Ve+GbR/YjPR
         dw2s2yM+SzzvIE1CfmnFMdq9Aws8xUdlARU9blIPK8D7kq0pnlSpxqLbX0kpGb+VqiVe
         FLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546700; x=1798151500;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ed2g3GK0eUMOtDgY7eJq3C3Y8uD2QyNQ/7X/ziEGZZg=;
        b=1TkLZ+BMMHNhNzoZ0ivPiuGXHslyhPHn8/UgkiamxxcegFHX8jIj1HrsFRhsuqhxa6
         oOT/h9U7uWJFG7iJ7+BhsMBudR11RyE+QwLaYXoGuQ8f6C82lRfLUjMEV0OYe9IBt7pQ
         A788198pgCZtKt2FXr+trWKw4zY/dXYuJiabK5UcYtIzz1w/Q6S8rqsB4B3FWiKRtf6l
         Q9Uq/IMlewyhq624b7pzoeau6YDiFEsfMaQp4xphQqTQBSuu1BHcONb8pDXMwFFVQur6
         cb3pdbX5DMsqLDvEWsBzQy5PNNA3dFc+abN6mULkvz+8sInaPygG+UGes/2rxMnVpgNC
         KkXA==
X-Forwarded-Encrypted: i=1; AL+hErH9yoAmWZ7mrnKUDv4MgUXSNOSxv41EHLZTC9qtIsNGGMruUgnVa5HWEuBG7YRCf9C/UI/JfoaU3g==@kvack.org
X-Gm-Message-State: AB4q+uG8Svd7aP7r+1UxcBfRuqWgkRpfMj8lkaz0NYEWhFKXhYwf9lJh
	Pdgt2U8eLXqQ5ehdtKyOOVayZEXdj2cqavo6WwohVogcAbcogBxuZo1H2KTzPwOaVNE=
X-Gm-Gg: AZFdTZeHRmbMuu6Aorugj4C4PNuHTT2UPWlK8x3kR/zinggLZhR8B6Q4G1R9J3ttjDB
	QftfWK2RQSKAzKG2Y0svuD8cU3ST+SwvKM7WbJUvOtauC676BVPiHwzZCQ7PXbK3fzAbwwLNxf/
	k5ynQbFfuTmCXm4z157mpfYw+Ct2K8mYhiiQF6WShkuLhNwpu5au+BxmQUYrDo057Z6vXNknak7
	YXvv7BV2Ct2gaKFi3GP6Uv6lm+VJ6NFg0WbDnjDy4pRhiG2C1SKqZN+UQ63O91kt7mtTWR0bq+/
	AAFv5cwnUmuYeUGKveBKz4Ms2ZpHF/zi2+gefCJ8ExyMpkrTEDKaN0+nRqh4vd16XQKT/+Xlbn8
	VIjcSRTLvr2d+YY+Ue1Ag4J7k8TxgFO1Sm1Jj/IHykodBBR52Ub+BHVVVAJA0hyTWcRbwYpqY6C
	iOmyoTrwRJRDYVjUSZe9zeSgeYcpJ/at0DSLrJ3LlVnvocrAqyofjSVFAc1dHhljsxwxtJdZDMW
	AsF/REDqZOz9+Wv2JXKI3UOVTzXzIIweL4r5dIpKsLNIqowTgF2/MOEPlJfCDh1TqVLzizi27AU
	QzTOKgkRMEZzQoBG2MGXZ+VMBJVLoXHFzVKuXM0EmBfIKhwzKBqcAej/qj2ceTE6A9DS5bP00I2
	2CfLfFzi87E7GDyv1aJddRH+WeTw=
X-Received: by 2002:a05:622a:120b:b0:560:30d5:737f with SMTP id d75a77b69052e-56050a42549mr56849971cf.53.1797546700255;
        Thu, 17 Dec 2026 14:31:40 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:39 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:21 -0500
Subject: [PATCH v7 6/9] sched/numa: scan PID-inactive VMAs for promotion in
 tiering mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-6-73f0f321026d@gourry.net>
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
X-Stat-Signature: b9mzp597jrzwqogxbhac77ekbusofq8b
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3766D120005
X-HE-Tag: 1797546701-7940
X-HE-Meta: U2FsdGVkX18DUacW/whUkyuHvQldTVY/kwbWNGwkz5oclu/NXyBUcXDjVefy0tV5yAlYw147bRGFFnnCJtoVwkU1owYk6eDd5LlhUDqvvXDAWXEKW6r7YWdPvFscdKHq6M2MxuuPh5HZZAc+7haDw+C/dOtVZv+yBKO32mevS+YDYHpbYiwulPYSbhT8BuMWQvqhx82hIMHjx0NBLVyMHi5Wte2M5BEAw9DfIMJrApULT7BV2fOuVuXNZy+iORChGIDCCwSMBOVP17eeujivnzcRIK/4SdDJY5/4bTXHK7mr38owyyxrKYNqBeaOW6J+AQk27EgKYzuSoU0ee14nbj64cnSqwktKLKry/aQBxD3g3a/hSMXKVlrFAd1S2vrjK3dgoFAvYYK9fh8O5EaAjtv4FRKXa0GWHUZv9gCL1E65jb7qoRp2YRxv4MswU5HdvSYX3hQcNe4l7SWJ4faTdiF76la/XLDaXPuY3QkkGvH4mYZEM/RJR5jg75st+7YZURGBLSht8LJHMw/q/9vaI/ySXObJgE+53GyB36mRNIOT/M5rUq6+hxgHp52u/Vm4zkq9Yf4ju4Vy4IeIZq1RZl2tTFC27d7668vvZpQAuiGJFo5BPgIvK4q9J2V+IYUq3xCVrLu+Rv6Dp9U89WNELZkQP5O6J5FrLTkmnm14vrxauuZr21v3aQOq/Ms+/8ltzOJQE2CXXunw5iLmyhHqrhZc3j75T9d7Z1rHBL/Rgl8xb0Gc5Kgfl4cGkvsxNuLTZSr7KaYtESrYdPKWsjP+nEPYk3DAT1n9efEYnrqBFOCNEqgEvYOFaFRe24sWsXJt4CwrCMYtyPubiWLEcN6rMU7e9o156+lJZmUTmUWPxVLFdYovCaRCC4ncLpc4YiNY1ZOLakjYy2lDybTEM9JDaJivkq4CDcazrRbTaiedatObMrOy7g+dHeYW7OR5WIIxw/xXQiVfCpwGxsZ4Cpu
 2RnZolN2
 DZGbXsUleLbpoQ/uda/3D+Ea/VaRt1XLhmJ0QXpZL0YhKF9wYadbJoH1omYfs2FaCkzLWP1Oo/4BXKf3xEhVp6f9exENrIAQc1DjSVUpgSvI0Y3CLUn3R414uZV6mSd9z/8Qq7+MZjEzq7KYPWAEb4pM3sKTdGE5HoQj6kHTdl5LP4bi2o2fAFn1WnvBL0U90baR4jKQmsOteQH9XZkIyXSSlLxpA6ySsN5egNli/N6lO/uZA3dPBc0pZUR89xF62EHJ2v5R+fwZfP3PqP8mz6As7KQ/nE/ERN+4UlE1Qe1iU5juFq4oDtf3Ih5uovo3efg6MDtAmVLPCvF9VJfJ4zf8b1MR1MD9N/aiHrSchW3rIWMC+OO04e3b0PwcJ8yIHOF7eUP8208F+wKOKXzeFV8y6ZjXRfeYQeGAQOSmTDXGXWOrIlRS0GSysNfAtxIodfC2afZ7N5jAUc9lT44047PV01QBX3Jzm04dplLK1B6HCxa+zsL0mh9gfAyv+H61mcwaW9Fm9DZYL3LGmvpPN9GZJ4X+ysyyUnQQzHKuBMZrK/k1R8HXkpMR1ezg7SL7V5j19AQ5CxlvFyFpJXF8ZUxKO6Q==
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

In tiering-only mode every scan is promotion-only and never marks
top-tier memory, so a top-tier VMA takes no hint faults and stays
PID-inactive. The filter then only holds back slow-tier memory in
inactive VMAs until the forced pass reaches them, one VMA per window.

Do not apply the PID filter when memory tiering is enabled without
normal balancing. Combined mode also uses the filter to choose VMAs
for placement scans and is handled separately.

A 64-thread process in a 4-CPU VM read 32 MB on the lower tier, behind
40 VMAs that no thread had faulted on. Seconds until 90% of it was
promoted in tiering mode, in three runs each:

  before this patch    0.4  12.2  12.3
  this patch           0.3   0.4   0.5

Walking PID-inactive VMAs costs page-table walks over top-tier memory
that change no PTEs. They stay within the per-window virtpages budget.

change_pud_range() also starts a secondary-MMU invalidation for every
populated PUD before checking any PTE. That affects every prot_numa
walk and is left for a separate change.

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
 kernel/sched/fair.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 35819f566534..b097772ab679 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4482,9 +4482,13 @@ static void task_numa_work(struct callback_head *work)
 		 * Do not scan the VMA if a task has not accessed it, unless no other
 		 * VMA candidate exists. If a scan is already in-progress, finish it,
 		 * but track continuation separately from starting a new one.
+		 *
+		 * The PID filter must not gate promotion. Tiering-only scans are
+		 * promotion-only, so do not apply it to them.
 		 */
 		placement_due = vma_needs_placement_scan(vma);
-		pid_scan_allowed = vma_pids_forced || placement_due;
+		pid_scan_allowed = (tiering && !balancing) || vma_pids_forced ||
+				   placement_due;
 
 		if (!pid_scan_allowed) {
 			if (scan_started) {

-- 
2.56.1


