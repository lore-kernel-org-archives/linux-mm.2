Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F308606A330
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2xyqDiH
Received: by kanga.kvack.org (Postfix)
	id 95D456B05CB; Mon, 28 Dec 2026 20:31:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 933CE6B05CC; Mon, 28 Dec 2026 20:31:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FBD06B05CD; Mon, 28 Dec 2026 20:31:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4E6156B05CB
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:31:35 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BD4B3140730
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:29 +0000 (UTC)
X-FDA: 85595293098.14.C44C9A2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0294880003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:27 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F2xyqDiH;
	spf=pass (imf02.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507888;
	b=hGqihflko5k04XKVP3pPVBuuUVA1T8wgX9oj6Z3emhLpCi1YVFwAgJd6dfFZIRQo8sQ74q
	yBGDigEDT+EB0/sFLnhOanlFBMhfZ9R8Oi+AKnmNPDA+Rk0Q9zkztPpK1GRDWKuTD66lVz
	LFrh/dc7JqFKW0rX9NZ+1LC9g1xQSIc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507888;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i8M6o02COTH233czR5mipcJljMeWryqkM6OgPafqNCc=;
	b=4u4TY8wC/djDj7SfJTnvNLG/W+6OKJm0OKkG7CZfLRMHAKLxOdqGaTIs0dJkdH9F2bI21m
	AJYZqiaKyA0zxlIkDhVe3iA7W3uk0qksmluTT8A3k6yQ7fnWT7r1zzyr/fAhpwJ33dzTZ+
	1ShGltOaII5oI0t5ulYLHrGOtBih9d8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F2xyqDiH;
	spf=pass (imf02.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56AE640B55;
	Tue, 29 Dec 2026 01:31:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3257E1F008B5;
	Tue, 29 Dec 2026 01:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507887;
	bh=i8M6o02COTH233czR5mipcJljMeWryqkM6OgPafqNCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2xyqDiHVbQAUp2FMugeUfjdQeHQeG27GLrhzQMZeE3UojWgWhHCeVeUYXdEvS1Ed
	 FlustK9f5fMXUCnA5KrW+7G7KHePrB9hTQiaNz0wRSoHJQgkMWR00Cf/AeF39UYDB9
	 8+ugmzxYfwCuJ6tOLJcyoWk5gFgizlmKVmOhAbgaMeuUQr/9go8LX7le7MhPgZrFhY
	 F2dX6DANTjwZAMQgaPQdtOyowOrbv/szJvV6dXiT6MXrgD1zPxatJVcoV8HVVJruXk
	 xdBFMgw+hZ0d9kxL00b6YUVgLzXRxgbuoaNVJeTxwMYX0rP41iUdIOx+HBizNUVHC1
	 M+Is1gLhnBcBg==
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
Subject: [PATCH v3 19/19] mm/vmstat: Avoid redundant per-CPU stat_threshold writes in refresh_zone_stat_thresholds()
Date: Mon, 28 Dec 2026 20:30:19 -0500
Message-ID: <20261229013019.4014719-20-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0294880003
X-Rspam-User:
X-Stat-Signature: kzcsgk96pu8iepgt87bdjqy3atwf8yd3
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507887-784746
X-HE-Meta: U2FsdGVkX1+JSH/mkoFs1AbzKsx+o9UBOZoCgB4bQELq82NosUb2Wbyj5xK4UR35AIU0uR0OrsDw0BGLQLbp5pddngZXdFPgki2QRlEo6a/mC+Sv+G1Gbhc8KsXE7dtRNb6XvEkFjfgNwy1siS6pqcVskCYU4a2NefllOt757SAb0bAvMYvcHTAvX4bu0+xxIQir5EwKlJ/qWeO3V3/S/+U2tiiyRvpTOKq4SoGWBUsrNMnDrafrRID2bh6LdYT6OD11Qdjoye3t8Y6Ol+D5ZnZtfxAmYhxol2IXAAIAZ97TeEWUQeV7jQcyTYH4s7yP89IKhnOtPLwmI+YHb44nRzYiygS7mD7HkCHduggJ37EHrGq8BFSdHkbYfIous/HVzN8f5pB04p8E+jPAwr4co5Mga5JBFuZoTG4IUEQdNtR3OggjzwAjx29gfPqD5ERZHcB/2fR76Vrvkm+wwU8tKfe4TBFERZzWsnlLvTDjIbKG55oyUjYJi9XDgCw2No4cDvAa5t44nSnaiiZRRDRhO1WUP7b7BQuTfX9GLx1FpyKcc2pO4GHMdzdCxngS6Apk1VF2xEXyDbDysT3lsqbPmljDv0FL/VKRA+xoofQKTErLGUJ/WrfS2xza0UvIOEJhnaocGkB/rUTrdARIAUlQppCjWz7WrmMraPVZjip4bEpWGI4C1ONsBT0BzDzuXdq2MDi3J7QczQfTDbRjJqavDGTV/X6cDK1gFxfvD5V5ZMua6ZeoBya1ke3gk5Af40PRBihYj+mJ2p/63biDnziOZwrLISDlDuOlDhF+oHTcwxLhdKlNz8u8e2cUmY1+pAPL1ELFi8dOOkFQacFhsVbl+MesFjbjuqe4tgW+/5eKEugC8qe84E9ns3EilTHggrVuaWYVJOViAPCwGNC8m/ftP3cJCwQpjpNFJRFWnuxvr6IyTmaPAGuTbLy0v+Z/ii6ONd/VkSH8S/BuI0xBT9M
 PHqijtVp
 lHlnNVQiK25J7I27bhVnt6rFd3uyhv3+Tee3N6+lOi7qxp6BEBktr5HdFBwDMN1nNTXu0/1iyUUoAtkL/uaLLekQOrIwzDMRJk+OQTgH8KIko5NL6olk7eYAMoM6TzjEBPAsfryDRg+MBucWGz6jixkMDI5X3gPh9dHZxFspv4zROFfSuQW653apAGIbyHSG4jyDKzpAiTplWmdqZpBSklDjavHDlNFCBHt+UKPU6p8K72hToDcSDMRQYn5CquDFjmFd04tL3VbnM3CW+J3nx0vgLr5QeW91rfPhrT4jPeTDuFEK0MimofoIf3Tpq4ZMS8yWzEkg3tCTXo8jZ1o1BB50Bmfac9bBSqNbMV3CQSZG72gkua7mVv5ELjkDX0PBN4RXL0w9k+MZ34XTX/BWrHZbZLju53T+1ls5crRkA+AIZEF2b9tvyVr1Xmn10Ky1CPiezlxKrCB0hRQTdlog5eBam6194o9/ZicZ3P++gKyVfExEet5g5K8XJMpsBN/3Ui4zwxX8oymyWXLeqbiGPA7TSJlzUXHkqXHlzMtkKq1bXCPA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every CPU online and offline step refreshes vmstat thresholds by first
zeroing every online CPU's per-node threshold across all nodes and then
unconditionally rewriting every zone and node threshold inside the zone
loop.

In practice, the threshold only changes when the online CPU count
crosses a power of two, and on large normal zones (>= 16 GB) it stays
clamped at 125 once 64 or more CPUs are online. Rewriting it every time
needlessly dirties remote per-CPU cachelines with the same value and
briefly exposes a zero threshold on live CPUs.

Compute each node's threshold across its populated zones first, update
per-node thresholds once outside the zone loop, and write a CPU's
threshold only when it actually changes (using READ_ONCE/WRITE_ONCE
against concurrent kswapd updates).

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   3.36 s ->  2.96 s (-12.0%)
  Online:    1.97 s ->  1.84 s (-6.7%)
  Total:     5.33 s ->  4.80 s (-10.0%)
  refresh_zone_stat_thresholds() (cpu479 offline / online):
    1,312.7 us -> 80.2 us (-93.9%) / 1,456.2 us -> 87.5 us (-94.0%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   2.57 s ->  2.48 s (-3.7%)
  Online:    1.24 s ->  1.23 s (-0.5%)
  Total:     3.81 s ->  3.71 s (-2.6%)
  refresh_zone_stat_thresholds() (cpu511 offline / online):
    56.9 us -> 26.1 us (-54.1%) / 38.9 us -> 28.6 us (-26.5%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/vmstat.c | 62 ++++++++++++++++++++++++++++-------------------------
 1 file changed, 33 insertions(+), 29 deletions(-)

diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be2bc..668c6f6a6937 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -280,41 +280,45 @@ void refresh_zone_stat_thresholds(void)
 	int cpu;
 	int threshold;
 
-	/* Zero current pgdat thresholds */
 	for_each_online_pgdat(pgdat) {
-		for_each_online_cpu(cpu) {
-			per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold = 0;
-		}
-	}
+		int pgdat_threshold = 0;
 
-	for_each_populated_zone(zone) {
-		struct pglist_data *pgdat = zone->zone_pgdat;
-		unsigned long max_drift, tolerate_drift;
+		for (int z = 0; z < MAX_NR_ZONES; z++) {
+			unsigned long max_drift, tolerate_drift;
 
-		threshold = calculate_normal_threshold(zone);
+			zone = &pgdat->node_zones[z];
+			if (!populated_zone(zone))
+				continue;
 
-		for_each_online_cpu(cpu) {
-			int pgdat_threshold;
+			threshold = calculate_normal_threshold(zone);
+			/* Base nodestat threshold on the largest populated zone. */
+			pgdat_threshold = max(threshold, pgdat_threshold);
 
-			per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold
-							= threshold;
+			for_each_online_cpu(cpu) {
+				s8 *pz = &per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold;
 
-			/* Base nodestat threshold on the largest populated zone. */
-			pgdat_threshold = per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold;
-			per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold
-				= max(threshold, pgdat_threshold);
+				if (READ_ONCE(*pz) != threshold)
+					WRITE_ONCE(*pz, threshold);
+			}
+
+			/*
+			 * Only set percpu_drift_mark if there is a danger that
+			 * NR_FREE_PAGES reports the low watermark is ok when in fact
+			 * the min watermark could be breached by an allocation
+			 */
+			tolerate_drift = low_wmark_pages(zone) - min_wmark_pages(zone);
+			max_drift = num_online_cpus() * threshold;
+			if (max_drift > tolerate_drift)
+				zone->percpu_drift_mark = high_wmark_pages(zone) +
+						max_drift;
 		}
 
-		/*
-		 * Only set percpu_drift_mark if there is a danger that
-		 * NR_FREE_PAGES reports the low watermark is ok when in fact
-		 * the min watermark could be breached by an allocation
-		 */
-		tolerate_drift = low_wmark_pages(zone) - min_wmark_pages(zone);
-		max_drift = num_online_cpus() * threshold;
-		if (max_drift > tolerate_drift)
-			zone->percpu_drift_mark = high_wmark_pages(zone) +
-					max_drift;
+		for_each_online_cpu(cpu) {
+			s8 *pn = &per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold;
+
+			if (READ_ONCE(*pn) != pgdat_threshold)
+				WRITE_ONCE(*pn, pgdat_threshold);
+		}
 	}
 }
 
@@ -333,8 +337,8 @@ void set_pgdat_percpu_threshold(pg_data_t *pgdat,
 
 		threshold = (*calculate_pressure)(zone);
 		for_each_online_cpu(cpu)
-			per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold
-							= threshold;
+			WRITE_ONCE(per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold,
+				   threshold);
 	}
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


