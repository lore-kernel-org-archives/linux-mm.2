Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14DC7606A335
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOVkovFi
Received: by kanga.kvack.org (Postfix)
	id 00DCF6B05CA; Mon, 28 Dec 2026 20:31:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F28A16B05CB; Mon, 28 Dec 2026 20:31:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC92F6B05CC; Mon, 28 Dec 2026 20:31:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 67BEE6B05CA
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:31:31 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6A2211A0729
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:26 +0000 (UTC)
X-FDA: 85595292972.30.F51EED3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id C610420014
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:24 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OOVkovFi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507885;
	b=48vmqfZL68nPTJX8/BtJlrDZTo8eLsjte0smk4cV668/LOsc4XReZJwNUde4ilmhvt35f1
	I85Z4xFRu0i2rNq39r9q117IJU+yUtsTGmxOtVXNvgvI1zzvjkLaexlXKnsc8gZGZkt4e1
	Q+zYixg9DgEcC3cZiW2Wm8JGrHPLaEM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jzcMzk3KUgum5gTLb8LclPnDEPDUJ6fiT1y0W/o1Q4w=;
	b=aFR9/Ge8Rl0rGtnLRIFaZVfGBhA4la6vWdWT9c+eWxhqbXa0K5K/ggJCa1UjoTkZBxbiZC
	pXP8pEksh5jGrZxjq3BRzhbn1YeexdEGtfoUwrAGgbthGoeeAOfO5x8qtQ18c61MHCQhKn
	CyBgX62xguT1GNyo+RvWumzPBidvev8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OOVkovFi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A3EF40A99;
	Tue, 29 Dec 2026 01:31:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB54D1F000E4;
	Tue, 29 Dec 2026 01:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507884;
	bh=jzcMzk3KUgum5gTLb8LclPnDEPDUJ6fiT1y0W/o1Q4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OOVkovFiDeYMLj7aOJ66mM1CvjC23mF4YciLtNd8M71glmfL3TdZw8BnQZ9z+EtIH
	 DW+Ocb5vd85EQFwkWHsGcnhf63cOv/2UUIO1oyda9gukAaZJC7xD4fTQ8au6eFkaYg
	 LuqQwZbX88n7muTPi0k05WnMFd7iFB4y0k5RUb9CUzEj55Z8Tig4wt/hrLfxGpNiCQ
	 fT+Tox1yzEGp8XQ90HvhaJv2vkCIEYmuZmV343XMqoT1lG+6dUTNHhn9Avt3DG6bPv
	 nTSfI5DquDmGOyWHyG6NyArPZDpk6hdFcL/rQ5w8MD+KzS+Pi0YnqBdDyj33jJ/RB3
	 YnCafXYdUY/WA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	artem.bityutskiy@linux.intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	dmatlack@google.com,
	graf@amazon.com,
	juri.lelli@redhat.com,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	luto@kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	peterz@infradead.org,
	pratyush@kernel.org,
	rafael@kernel.org,
	seanjc@google.com,
	ssengar@linux.microsoft.com,
	tglx@kernel.org,
	tim.c.chen@linux.intel.com,
	tony.luck@intel.com,
	vincent.guittot@linaro.org,
	vinicius.gomes@intel.com,
	x86@kernel.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	eddie.dong@intel.com,
	hpa@zytor.com,
	kprateek.nayak@amd.com,
	kvm@vger.kernel.org,
	lenb@kernel.org,
	liam@infradead.org,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	mgorman@suse.de,
	mhocko@suse.com,
	mtosatti@redhat.com,
	riel@surriel.com,
	rostedt@goodmis.org,
	rppt@kernel.org,
	sheng@linux.intel.com,
	vbabka@kernel.org,
	vschneid@redhat.com
Subject: [PATCH v3 18/19] sched/topology: Avoid redundant percpu allocations and bitmap walks in build_sched_domains()
Date: Mon, 28 Dec 2026 20:30:18 -0500
Message-ID: <20261229013019.4014719-19-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tiogkx4ghxxerijf9stsgwnyfo6z6t3o
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: C610420014
X-HE-Tag: 1798507884-242108
X-HE-Meta: U2FsdGVkX1982pMNgeDy8cEmEMJAR7horo79sHGzUBAw+7iAapmoK2JVel34JqqDJQRO1Guo23mJTQXo5mgX2aFxVd3fCeXDtNOUpN6s06SIhvx0s5G7Zo9xzezqMO7TzmN/TBm+5ZprhXG5chQE8sQr4EG4vykcmQtKZZjns+UdY73pAB9+Z/jNcCFg7magU1CvnVVXzr8KVU8AnFZfJyVcD/UcgDku+6Z6R9i7UJajT7xHrn9A5xM15i9ug2cKzYPT0SsXmF8ZjOo2d+tWC1qHv+nH5zywk7+PEy5yDXFxMDeNGD76OxRR8ckAmgBhls9Uaen0NJXTjPANwP6H+Xwb9IAnnmoGWQW/ZFYEqRotnh7KE6c+msWYSmyI3Y8bNctO0uaPPLnoWAx0TSElU6ThBXiIN70Z8o2kRZF5Wg2nDdSak1Z3lTZsxHb9ggIQ6HLxj2ufuqR/p24hvb2bpFHgojWpdiv7qOThTKYueUJJJ2EsU5R02s4RybFDzFsus5M4m4Y+cH5UHZPh8JbxQfiivExP3IVgeLsQ+7bVA+08WKwAlN8qq/JGNcuVELEq9geWoafzQrD4a/f4hbfQVOWTxPKpyhL5ZL5v76U0ArpiDt9LNvJCW//aq6SKVgs2L0NkFa8X6glH09/1OCGP1M5RovK65C5jbvhh3r7t6Zq2yGlZK2qUIzBbdkUfyoszkI+gzihhMbEZkFyGKIm2Mc5W6Rlkgk0c8l9pAGRDpMiboO+PWEpdkzqOaBMYmAF6gBwzc4Jq+/VwR34Tu0fksxDaJp5mRdeHcuA0+Si5FGBIAbFAeH6k2MhHv263JUotMzCeH7JO11jJm3mweCbo44+SrgXwjEnDsZCbDTIBwi5zjCf+JTeP0fVswkX2UaQdHRWVF9BqTq0MHU7zrKqkGFTtcRmLFT8VDVxppku95XMbvCRnos1AOthIogx53a6Q4NQXGJUm0kGlbCN3Abe
 KemQhx0C
 Tg9fdoldPvo0M5iOCVua2g+eDTEQqmK3Wnz5nwxAxvpr+Pw1PzZ+WXsasJIrAJBaxL/ZCxPY2pIqh2NlNj37z6p83XRLt/22oCpeHAOYCCcYFfh236D7VNNKYZ72dgUJyA+PhgU18VBsKnvH/gjM8zx1zAAcO7qZ42lG8kzCG+TjSRT30ENAHm8Oh1E5aR4KCNsimgPdhvRL58hgORU4rUnQv4RIXK2oo/iUocbHSBgW2tti+kCHIbps5XAkA4v7MuBFvaTtDY4ITghkDMJbaYU4m2ksW7oCHE/hkuTajAOt2Zde3Jhh78rygUyDsft5Exk3uK2LW5HEZH2PHNsPIAKlhm2C2eRRBZE1+lxaI9CcIH1MtC7AGLAAUeqdCvppXT8xaZtLJfEEfsIxdpIV5sUbc1tQEvTiousuqwPwLycnzbl6puHkFGlr3Pau70RvC6HrsZNnE/IIvCGSzEL4p0F+ECAsX9+vRiP/7ynT7rBcjpwGLFmWmWJElRWdkU2FYb7sYZeuACfwmQ1c/EbHuqZ/ZLgWnrD/rMz+z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Profiling build_sched_domains() during sequential CPU hotplug on 480-CPU
Intel and 512-CPU AMD systems shows four remaining sources of avoidable
per-step work:

1. Group construction scans every CPU in a domain span one bit at a time
   even after adding an entire child group (such as a 120-CPU NUMA
   node). Track the remaining uncovered CPUs and clear each built
   group's span with cpumask_andnot() to jump straight to the next
   uncovered CPU.

2. Temporary per-CPU pointer arrays are allocated and freed on every
   domain rebuild. Reuse them across rebuilds under the existing
   sched_domains_mutex, clearing entries afterward; sched_domains_sd
   and sched_domains_sds persist across rebuilds, while the per-level
   topology slot arrays are freed under cpu_hotplug_lock only when the
   NUMA topology itself changes.

3. Domain initialization already counts the domain span weight; record
   it directly and reuse the child's weight when building groups
   instead of recounting cpumasks repeatedly.

4. Reuse the first verified LLC sibling's cached LLC size instead of
   recomputing it for every sibling, both during build_sched_domains()
   and when cacheinfo hotplug updates LLC sizes.

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   3.71 s ->  3.36 s (-9.5%)
  Online:    2.31 s ->  1.97 s (-14.4%)
  Total:     6.02 s ->  5.33 s (-11.4%)
  build_sched_domains() (cpu479 offline / online):
    8.54 ms -> 5.14 ms (-39.8%) / 9.32 ms -> 5.53 ms (-40.6%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   2.99 s ->  2.57 s (-13.9%)
  Online:    1.61 s ->  1.24 s (-23.2%)
  Total:     4.60 s ->  3.81 s (-17.2%)
  build_sched_domains() (cpu511 offline / online):
    4.65 ms -> 2.22 ms (-52.3%) / 5.20 ms -> 2.88 ms (-44.6%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Tested-by: Saurabh Sengar <ssengar@linux.microsoft.com> # boot
---
 kernel/sched/topology.c | 178 +++++++++++++++++++++++++++++-----------
 1 file changed, 130 insertions(+), 48 deletions(-)

diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 016b061848d3..8eebe673a02b 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -19,6 +19,8 @@ void sched_domains_mutex_unlock(void)
 }
 
 /* Protected by sched_domains_mutex: */
+static struct sched_domain_shared * __percpu *sched_domains_sds;
+static struct sched_domain * __percpu *sched_domains_sd;
 static cpumask_var_t sched_domains_llc_id_allocmask;
 static cpumask_var_t sched_domains_tmpmask;
 static cpumask_var_t sched_domains_tmpmask2;
@@ -929,9 +931,17 @@ static bool alloc_sd_llc(const struct cpumask *cpu_map,
 			top_llc = parent;
 
 		if (top_llc->flags & SD_SHARE_LLC) {
+			int first = cpumask_first(sched_domain_span(top_llc));
+			struct cacheinfo *first_ci = NULL;
+
 			sd->llc_max = max_lid + 1;
 			sd->llc_counts = p;
-			sd->llc_bytes = get_effective_llc_bytes(i, top_llc);
+			if (first < i)
+				first_ci = get_cpu_cacheinfo_llc(first);
+			if (first_ci && cpumask_test_cpu(i, &first_ci->shared_cpu_map))
+				sd->llc_bytes = (*per_cpu_ptr(d->sd, first))->llc_bytes;
+			else
+				sd->llc_bytes = get_effective_llc_bytes(i, top_llc);
 		} else {
 			/* avoid memory leak */
 			kfree(p);
@@ -1030,12 +1040,25 @@ void sched_update_llc_bytes(const struct cpumask *cpus)
 	 * own LLC domain to scale its share of the physical cache.
 	 */
 	for_each_cpu(i, cpus) {
+		struct sched_domain *first_sd = NULL;
+		unsigned int first;
+
 		sdp = rcu_dereference_sched_domain(per_cpu(sd_llc, i));
 		if (!sdp)
 			continue;
 
 		sd = rcu_dereference_sched_domain(cpu_rq(i)->sd);
-		if (sd)
+		if (!sd)
+			continue;
+
+		first = cpumask_first(sched_domain_span(sdp));
+		if (first < i && cpumask_test_cpu(first, cpus) &&
+		    rcu_dereference_sched_domain(per_cpu(sd_llc, first))) {
+			first_sd = rcu_dereference_sched_domain(cpu_rq(first)->sd);
+		}
+		if (first_sd)
+			sd->llc_bytes = first_sd->llc_bytes;
+		else
 			sd->llc_bytes = get_effective_llc_bytes(i, sdp);
 	}
 
@@ -1392,19 +1415,19 @@ build_overlap_sched_groups(struct sched_domain *sd, int cpu)
 {
 	struct sched_group *first = NULL, *last = NULL, *sg;
 	const struct cpumask *span = sched_domain_span(sd);
-	struct cpumask *covered = sched_domains_tmpmask;
+	struct cpumask *uncovered = sched_domains_tmpmask;
 	struct sd_data *sdd = sd->private;
 	struct sched_domain *sibling;
 	int i;
 
-	cpumask_clear(covered);
+	cpumask_copy(uncovered, span);
 
-	for_each_cpu_wrap(i, span, cpu) {
+	for (i = cpumask_next_wrap(cpu - 1, uncovered); i < nr_cpu_ids;
+	     i = cpumask_next_wrap(i, uncovered)) {
 		struct cpumask *sg_span;
 
-		if (cpumask_test_cpu(i, covered))
-			continue;
-
+		/* Clear before skipping or if a broken span omits i. */
+		__cpumask_clear_cpu(i, uncovered);
 		sibling = *per_cpu_ptr(sdd->sd, i);
 
 		/*
@@ -1460,7 +1483,7 @@ build_overlap_sched_groups(struct sched_domain *sd, int cpu)
 			goto fail;
 
 		sg_span = sched_group_span(sg);
-		cpumask_or(covered, covered, sg_span);
+		cpumask_andnot(uncovered, uncovered, sg_span);
 
 		if (init_overlap_sched_group(sibling, sg)) {
 			kfree(sg);
@@ -1599,12 +1622,13 @@ static struct sched_group *get_group(int cpu, struct sd_data *sdd)
 		cpumask_copy(sched_group_span(sg), sched_domain_span(child));
 		cpumask_copy(group_balance_mask(sg), sched_group_span(sg));
 		sg->flags = child->flags;
+		sg->sgc->capacity = SCHED_CAPACITY_SCALE * child->span_weight;
 	} else {
 		cpumask_set_cpu(cpu, sched_group_span(sg));
 		cpumask_set_cpu(cpu, group_balance_mask(sg));
+		sg->sgc->capacity = SCHED_CAPACITY_SCALE;
 	}
 
-	sg->sgc->capacity = SCHED_CAPACITY_SCALE * cpumask_weight(sched_group_span(sg));
 	sg->sgc->min_capacity = SCHED_CAPACITY_SCALE;
 	sg->sgc->max_capacity = SCHED_CAPACITY_SCALE;
 
@@ -1624,25 +1648,25 @@ build_sched_groups(struct sched_domain *sd, int cpu)
 	struct sched_group *first = NULL, *last = NULL;
 	struct sd_data *sdd = sd->private;
 	const struct cpumask *span = sched_domain_span(sd);
-	struct cpumask *covered;
+	struct cpumask *uncovered;
 	int i;
 
 	lockdep_assert_held(&sched_domains_mutex);
-	covered = sched_domains_tmpmask;
+	uncovered = sched_domains_tmpmask;
 
-	cpumask_clear(covered);
+	cpumask_copy(uncovered, span);
 
-	for_each_cpu_wrap(i, span, cpu) {
+	for (i = cpumask_next_wrap(cpu - 1, uncovered); i < nr_cpu_ids;
+	     i = cpumask_next_wrap(i, uncovered)) {
 		struct sched_group *sg;
 
-		if (cpumask_test_cpu(i, covered))
-			continue;
-
+		/* Ensure forward progress even if a broken span omits i. */
+		__cpumask_clear_cpu(i, uncovered);
 		sg = get_group(i, sdd);
 		if (!sg)
 			return -ENOMEM;
 
-		cpumask_or(covered, covered, sched_group_span(sg));
+		cpumask_andnot(uncovered, uncovered, sched_group_span(sg));
 
 		if (!first)
 			first = sg;
@@ -1943,13 +1967,16 @@ static int __sds_alloc(struct s_data *d, const struct cpumask *cpu_map);
 static void __free_domain_allocs(struct s_data *d, enum s_alloc what,
 				 const struct cpumask *cpu_map)
 {
+	int j;
+
 	switch (what) {
 	case sa_rootdomain:
 		if (!atomic_read(&d->rd->refcount))
 			free_rootdomain(&d->rd->rcu);
 		fallthrough;
 	case sa_sd:
-		free_percpu(d->sd);
+		for_each_cpu(j, cpu_map)
+			*per_cpu_ptr(d->sd, j) = NULL;
 		fallthrough;
 	case sa_sd_shared:
 		__sds_free(d, cpu_map);
@@ -1971,9 +1998,12 @@ __visit_domain_allocation_hell(struct s_data *d, const struct cpumask *cpu_map)
 		return sa_sd_storage;
 	if (__sds_alloc(d, cpu_map))
 		return sa_sd_shared;
-	d->sd = alloc_percpu(struct sched_domain *);
-	if (!d->sd)
-		return sa_sd_shared;
+	if (!sched_domains_sd) {
+		sched_domains_sd = alloc_percpu(struct sched_domain *);
+		if (!sched_domains_sd)
+			return sa_sd_shared;
+	}
+	d->sd = sched_domains_sd;
 	d->rd = alloc_rootdomain();
 	if (!d->rd)
 		return sa_sd;
@@ -2101,6 +2131,7 @@ sd_init(struct sched_domain_topology_level *tl,
 
 		.last_balance		= jiffies,
 		.balance_interval	= sd_weight,
+		.span_weight		= sd_weight,
 
 		/* 50% success rate */
 		.newidle_call		= 512,
@@ -2236,6 +2267,28 @@ void __init set_sched_topology(struct sched_domain_topology_level *tl)
 }
 
 #ifdef CONFIG_NUMA
+static void __sdt_free_percpu(void)
+{
+	struct sched_domain_topology_level *tl;
+
+	/*
+	 * Runtime callers hold cpu_hotplug_lock for write, excluding
+	 * partition_sched_domains(); boot runs before SYSTEM_RUNNING.
+	 */
+	lockdep_assert_cpus_held();
+
+	for_each_sd_topology(tl) {
+		struct sd_data *sdd = &tl->data;
+
+		free_percpu(sdd->sd);
+		sdd->sd = NULL;
+		free_percpu(sdd->sg);
+		sdd->sg = NULL;
+		free_percpu(sdd->sgc);
+		sdd->sgc = NULL;
+	}
+}
+
 static int cpu_numa_flags(void)
 {
 	return SD_NUMA;
@@ -2526,6 +2579,7 @@ void sched_init_numa(int offline_node)
 	/*
 	 * Copy the default topology bits..
 	 */
+	__sdt_free_percpu();
 	for (i = 0; sched_domain_topology[i].mask; i++)
 		tl[i] = sched_domain_topology[i];
 
@@ -2584,6 +2638,7 @@ static void sched_reset_numa(void)
 		kfree(masks);
 	}
 	if (sched_domain_topology_saved) {
+		__sdt_free_percpu();
 		kfree(sched_domain_topology);
 		sched_domain_topology = sched_domain_topology_saved;
 		sched_domain_topology_saved = NULL;
@@ -2785,21 +2840,38 @@ static int __sdt_alloc(const struct cpumask *cpu_map)
 	for_each_sd_topology(tl) {
 		struct sd_data *sdd = &tl->data;
 
-		sdd->sd = alloc_percpu(struct sched_domain *);
-		if (!sdd->sd)
-			return -ENOMEM;
+		if (!sdd->sd) {
+			sdd->sd = alloc_percpu(struct sched_domain *);
+			if (!sdd->sd)
+				return -ENOMEM;
+		}
 
-		sdd->sg = alloc_percpu(struct sched_group *);
-		if (!sdd->sg)
-			return -ENOMEM;
+		if (!sdd->sg) {
+			sdd->sg = alloc_percpu(struct sched_group *);
+			if (!sdd->sg)
+				return -ENOMEM;
+		}
 
-		sdd->sgc = alloc_percpu(struct sched_group_capacity *);
-		if (!sdd->sgc)
-			return -ENOMEM;
+		if (!sdd->sgc) {
+			sdd->sgc = alloc_percpu(struct sched_group_capacity *);
+			if (!sdd->sgc)
+				return -ENOMEM;
+		}
 
+		/*
+		 * The slot arrays are kept between builds. Every slot for a CPU
+		 * in cpu_map must be NULL here; lazy allocation treats NULL as
+		 * "not allocated in this build". claim_allocations() and
+		 * __sdt_free() clear the slots, but only for cpu_map, so a
+		 * build must not fill slots outside cpu_map.
+		 */
 		for_each_cpu(j, cpu_map) {
 			struct sched_domain *sd;
 
+			WARN_ON_ONCE(*per_cpu_ptr(sdd->sd, j) ||
+				     *per_cpu_ptr(sdd->sg, j) ||
+				     *per_cpu_ptr(sdd->sgc, j));
+
 			sd = kzalloc_node(sizeof(struct sched_domain) + cpumask_size(),
 					GFP_KERNEL, cpu_to_node(j));
 			if (!sd)
@@ -2825,30 +2897,39 @@ static void __sdt_free(const struct cpumask *cpu_map)
 
 			if (sdd->sd) {
 				sd = *per_cpu_ptr(sdd->sd, j);
-				if (sd && (sd->flags & SD_NUMA))
-					free_sched_groups(sd->groups, 0);
-				kfree(*per_cpu_ptr(sdd->sd, j));
+				if (sd) {
+					if (sd->flags & SD_NUMA)
+						free_sched_groups(sd->groups, 0);
+					kfree(sd);
+					*per_cpu_ptr(sdd->sd, j) = NULL;
+				}
 			}
 
-			if (sdd->sg)
+			if (sdd->sg) {
 				kfree(*per_cpu_ptr(sdd->sg, j));
-			if (sdd->sgc)
+				*per_cpu_ptr(sdd->sg, j) = NULL;
+			}
+			if (sdd->sgc) {
 				kfree(*per_cpu_ptr(sdd->sgc, j));
+				*per_cpu_ptr(sdd->sgc, j) = NULL;
+			}
 		}
-		free_percpu(sdd->sd);
-		sdd->sd = NULL;
-		free_percpu(sdd->sg);
-		sdd->sg = NULL;
-		free_percpu(sdd->sgc);
-		sdd->sgc = NULL;
 	}
 }
 
 static int __sds_alloc(struct s_data *d, const struct cpumask *cpu_map)
 {
-	d->sds = alloc_percpu(struct sched_domain_shared *);
-	if (!d->sds)
-		return -ENOMEM;
+	int j;
+
+	if (!sched_domains_sds) {
+		sched_domains_sds = alloc_percpu(struct sched_domain_shared *);
+		if (!sched_domains_sds)
+			return -ENOMEM;
+	}
+	d->sds = sched_domains_sds;
+
+	for_each_cpu(j, cpu_map)
+		WARN_ON_ONCE(*per_cpu_ptr(d->sds, j));
 
 	return 0;
 }
@@ -2860,10 +2941,11 @@ static void __sds_free(struct s_data *d, const struct cpumask *cpu_map)
 	if (!d->sds)
 		return;
 
-	for_each_cpu(j, cpu_map)
+	for_each_cpu(j, cpu_map) {
 		kfree(*per_cpu_ptr(d->sds, j));
+		*per_cpu_ptr(d->sds, j) = NULL;
+	}
 
-	free_percpu(d->sds);
 	d->sds = NULL;
 }
 
@@ -2887,6 +2969,7 @@ static struct sched_domain *build_sched_domain(struct sched_domain_topology_leve
 			cpumask_or(sched_domain_span(sd),
 				   sched_domain_span(sd),
 				   sched_domain_span(child));
+			sd->span_weight = cpumask_weight(sched_domain_span(sd));
 		}
 
 	}
@@ -3239,7 +3322,6 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
 	/* Build the groups for the domains */
 	for_each_cpu(i, cpu_map) {
 		for (sd = *per_cpu_ptr(d.sd, i); sd; sd = sd->parent) {
-			sd->span_weight = cpumask_weight(sched_domain_span(sd));
 			if (sd->flags & SD_NUMA) {
 				if (build_overlap_sched_groups(sd, i))
 					goto error;
-- 
2.98.0.rc2.307.g244b56dba8-goog


