Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27F46606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3Cy2q/l
Received: by kanga.kvack.org (Postfix)
	id 5D9FC6B05C5; Mon, 28 Dec 2026 20:31:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B19E6B05C6; Mon, 28 Dec 2026 20:31:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A0396B05C7; Mon, 28 Dec 2026 20:31:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1562F6B05C5
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:31:17 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 73141160774
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:16 +0000 (UTC)
X-FDA: 85595292552.24.10E52A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id CF6E6180004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="R3Cy2q/l";
	spf=pass (imf06.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507874;
	b=HjfvAb2cVdCvdBuzwAqYjh5WGMzfKcQTe+fo6xm2dCREwYUqYXqSqWnvqN38hamhtFy1Ti
	QphRveTDAdgsT8aXnfr1LxgzsInnyEzp4N2sPmaIm41UCfaWUGk7vlts8Dq2iLYR3Xd1kL
	tsNSJG8L8UNGwbzIz5y1epciPcMy1mw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507874;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=86l505iRoqMXLVlCjJ+K4H6KcWlIfBzs1ZqbCdcyZfo=;
	b=c2jQkD+lMNOfEZtAB9Qz+iRS9pyNLUQth7GTVEwG0XzRAn6CmCF/7B6FFRhkWZ1YDM7vVq
	jkJHa/2rG13jsU1BEgSPP1URbJzu/Qru+Td9GkfekeGKzxmvTRjCKQSrySU6S9KoGPEefw
	z14jBOvY3c1v5m0Z3BELGsOanl7Dl2M=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="R3Cy2q/l";
	spf=pass (imf06.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 717286145C;
	Tue, 29 Dec 2026 01:31:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EEC21F000DD;
	Tue, 29 Dec 2026 01:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507874;
	bh=86l505iRoqMXLVlCjJ+K4H6KcWlIfBzs1ZqbCdcyZfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R3Cy2q/lrZjBJ08LJjwOBUqdk2GgCmeHe6SkjFGzRjStFZL+YpXZgTYeJdLhQfV5w
	 lgaA943ut0GRzbJlcNTtspzk7LIPj+25y7FDE2a2Y4ydB6s8l9v84vCsT+7h+gHV6q
	 aY97F3ZGgvsyrXwVNi7l9rRGmuE/Q9Mhsi8jTWMnPFSUGoBYgtHBbPDt7rqCHW1U++
	 37GNzV6ZbmDf/SDBNH7HPaJjIfdptCewIxKqYo8OF0uiji3JwxaQbvzSzoErWEkQr3
	 TSl7bBpw+YlgH4EvRa7qNZan2zL/Td5yEQVuRcy/2GbtdrWYTjrtW7BKcGpqfV+kqz
	 9k9buCAL+esPg==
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
Subject: [PATCH v3 15/19] x86/cacheinfo, mtrr: Skip stop_machine rendezvous in cache_ap_online() when MTRRs match
Date: Mon, 28 Dec 2026 20:30:15 -0500
Message-ID: <20261229013019.4014719-16-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: CF6E6180004
X-Rspamd-Server: rspam03
X-Stat-Signature: nf7xgscrkewnaijouhq5pf9j5xpyz6ow
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507874-342177
X-HE-Meta: U2FsdGVkX1/2ywgnUdRpYIVwWlXfJPVz0VSwb3urqw+NiJNhU+pURCokMfYPhgyIvnvikxwo1aE+sRWI+D76nlUf5FXoyK37aZ5d+Zfnd0iqupiF1uggxuiNjpe7Ys6QPTpV1Hh1da1NG832j1Z3jzzwvZhKScfZaHvDpmkcsR45gJWnDJTN2O2d6a2kwek8GUQ0fhAI5rirSwxhV+4gTxkvIsJKaSqp1bhdmS0t/SKUJYHNZTAlXg7NJamvCMvEPeWByQnVAU7D28nSDY5eu6+NKQwA1/UrhotXY3aNnf52fsfIFyIaC8l0PkvcxCFjnOMttg5vB1Iv/RL5ZWSuhPEb9lw9XMT6sJg+/EuGzdOhEngS+350jNxGdlwsLeuc+Qls+TtH/SCzWWaNAB3BJFjcFmlSCfOBkQlxtRY+Xd4ST6gjHmMuEGC8q6wjAszp/yvz0xKfERlV6i1D1g4Q2zyz20f1CvbJhiDfGWjbfZbzInRfma8Zg524k+aKMY2oVVJ5xZfI9x2GZ0orwR9sy0uPDQevcxMtHEdZoKbu0YD1MCrDyaIWF93V7kKVTmvciwyP0JpCglNXIFZO7q4inssiCfd15RWwUdAgoJzBoejt3+iVIs5et1pghLZx7/KVfy+cXAW/IVuGzCgQWKjYHl/z6rKsaqTVjLyfw87npFD4+doNbKe6stDPRxSfeGkDqkHPPGjNgW1g/Y5YhguosXOdHgdGn6iqUd5gq1C84ok/MXWpd5aC688mZwmJyFV6N4EAeWMwIVyl0lPJ74u2xpZ8iw86U7MuSGrQPw56t9hKvTLeUX1Y/pPFUG8O6FyWToOIFecYjU2QPZpAC048isGUzZijyxvkaYDBvYjb2MLxT9b0deZOXrX3MkLXqtDMGWY237iPwCJwaTA77sUGaBvL8pvSHO5PhspIrTpzGZbBbuGHwmti2hiBwtxtA1epX+Xaw4MB7w04FS/nq4a
 DzHS5lxe
 rXhpPjJLEmHClitNOLdybnfnXrckT9MJTCVJO1dyvuFo0AnJxpxmSY4wNS+/qGtJhzvi4avGAFqUEgzCVdD3uHYAAuOu4hqPfTrb1jDw4TsbQa3+PeJJfXgNkwDBu8VkScEOnGUPM8NYG7EsR9Qlgn7SFo6kHlHqo3z/6ZTtf8VN31XRCEubFIkSv6D0r6+RRufshrrw3fn2nzTiYyIJFwUhHP2x+K8i2iKXBTHwvYfaw0BsR2oIMSCu1dV17hdPxAa/78OOjxNrPHlmikIpPfJVwWy0ZCKUG3dkYQMcO/4IGwMM194NpYy7OQkB7hPSBN6lWSH6d9NUB2wLf4uJhQ4Xbdolxr1bPqmUctUJ+H1475/hFKtA34Rjdfp7WhKLpBqVytF6lhty10dukyaMU1axRqqv2FkfqF3ojaMiBRYZmPvgaEjBy7JKs0a8IJCl+x+3hxyuQqhyRcRiiPHU5B98aY4LQGzTkKfwESWdOuWxKTyghijLGI2JZiHnhg2zTZJLG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a CPU is brought online at runtime, cache_ap_online() always stops
every online CPU via stop_machine() so the incoming AP can disable its
caches, reprogram its MTRRs, and re-enable caches.

Across warm CPU offline/online cycles, however, the AP's MTRRs already
match the kernel's saved MTRR state, so halting the whole machine to
rewrite identical registers is unnecessary.

Compare the incoming AP's default, variable, and fixed MTRR state
against the saved state first (skipping disabled variable slots, since
deleting a range can leave stale base bits behind, and checking the AMD
SYSCFG DRAM modification bit). When everything already matches, just
initialize PAT locally on the AP and skip stop_machine().

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   8.75 s ->  8.87 s
  Online:   10.10 s ->  7.64 s (-24.4%)
  Total:    18.85 s -> 16.51 s (-12.4%)
  cache_ap_online() (cpu479 online):
    13,430.9 us -> 3.9 us (-99.97%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   4.55 s ->  4.63 s
  Online:    3.82 s ->  3.15 s (-17.5%)
  Total:     8.37 s ->  7.78 s (-7.1%)
  cache_ap_online() (cpu511 online):
    1,403.7 us -> 6.9 us (-99.51%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/mtrr.h        |  2 ++
 arch/x86/kernel/cpu/cacheinfo.c    |  7 ++++
 arch/x86/kernel/cpu/mtrr/generic.c | 52 ++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)

diff --git a/arch/x86/include/asm/mtrr.h b/arch/x86/include/asm/mtrr.h
index 76b95bd1a405..0527e216808c 100644
--- a/arch/x86/include/asm/mtrr.h
+++ b/arch/x86/include/asm/mtrr.h
@@ -61,6 +61,7 @@ extern int amd_special_default_mtrr(void);
 void mtrr_disable(void);
 void mtrr_enable(void);
 void mtrr_generic_set_state(void);
+bool mtrr_generic_state_matches(void);
 #  else
 static inline void guest_force_mtrr_state(struct mtrr_var_range *var,
 					  unsigned int num_var,
@@ -106,6 +107,7 @@ static inline int mtrr_trim_uncached_memory(unsigned long end_pfn)
 #define mtrr_disable() do {} while (0)
 #define mtrr_enable() do {} while (0)
 #define mtrr_generic_set_state() do {} while (0)
+static inline bool mtrr_generic_state_matches(void) { return true; }
 #  endif
 
 #ifdef CONFIG_COMPAT
diff --git a/arch/x86/kernel/cpu/cacheinfo.c b/arch/x86/kernel/cpu/cacheinfo.c
index 13ed16527905..64796d5b34fd 100644
--- a/arch/x86/kernel/cpu/cacheinfo.c
+++ b/arch/x86/kernel/cpu/cacheinfo.c
@@ -770,6 +770,13 @@ static int cache_ap_online(unsigned int cpu)
 	if (!memory_caching_control || get_cache_aps_delayed_init())
 		return 0;
 
+	if (!(memory_caching_control & CACHE_MTRR) ||
+	    mtrr_generic_state_matches()) {
+		if (memory_caching_control & CACHE_PAT)
+			pat_cpu_init();
+		return 0;
+	}
+
 	/*
 	 * Ideally we should hold mtrr_mutex here to avoid MTRR entries
 	 * changed, but this routine will be called in CPU boot time,
diff --git a/arch/x86/kernel/cpu/mtrr/generic.c b/arch/x86/kernel/cpu/mtrr/generic.c
index 4d8034a7fdc8..ac8bfca46067 100644
--- a/arch/x86/kernel/cpu/mtrr/generic.c
+++ b/arch/x86/kernel/cpu/mtrr/generic.c
@@ -981,6 +981,58 @@ void mtrr_generic_set_state(void)
 	}
 }
 
+bool mtrr_generic_state_matches(void)
+{
+	struct msr val;
+	unsigned int i;
+
+	if (!cpu_feature_enabled(X86_FEATURE_MTRR))
+		return true;
+
+	val.q = rdmsrq(MSR_MTRRdefType);
+	if ((val.l & MTRR_DEF_TYPE_TYPE) != mtrr_state.def_type ||
+	    ((val.l & MTRR_DEF_TYPE_ENABLE) >> MTRR_STATE_SHIFT) != mtrr_state.enabled)
+		return false;
+
+	for (i = 0; i < num_var_ranges; i++) {
+		struct mtrr_var_range *vr = &mtrr_state.var_ranges[i];
+
+		val.q = rdmsrq(MTRRphysMask_MSR(i));
+		if (!(vr->mask_lo & MTRR_PHYSMASK_V) &&
+		    !(val.l & MTRR_PHYSMASK_V))
+			continue;
+		if ((vr->mask_lo & ~MTRR_PHYSMASK_RSVD) != (val.l & ~MTRR_PHYSMASK_RSVD) ||
+		    (vr->mask_hi & ~phys_hi_rsvd) != (val.h & ~phys_hi_rsvd))
+			return false;
+
+		val.q = rdmsrq(MTRRphysBase_MSR(i));
+		if ((vr->base_lo & ~MTRR_PHYSBASE_RSVD) != (val.l & ~MTRR_PHYSBASE_RSVD) ||
+		    (vr->base_hi & ~phys_hi_rsvd) != (val.h & ~phys_hi_rsvd))
+			return false;
+	}
+
+	if (mtrr_state.have_fixed) {
+		u64 *saved = (u64 *)mtrr_state.fixed_ranges;
+		int block = -1, range;
+
+		/*
+		 * Ensure MtrrFixDramModEn is clear so fixed MTRR reads do not
+		 * expose K8 RdMem/WrMem bits and cause false mismatches.
+		 */
+		k8_check_syscfg_dram_mod_en();
+
+		while (fixed_range_blocks[++block].ranges) {
+			for (range = 0; range < fixed_range_blocks[block].ranges; range++) {
+				val.q = rdmsrq(fixed_range_blocks[block].base_msr + range);
+				if (val.q != *saved++)
+					return false;
+			}
+		}
+	}
+
+	return true;
+}
+
 /**
  * generic_set_mtrr - set variable MTRR register on the local CPU.
  *
-- 
2.98.0.rc2.307.g244b56dba8-goog


