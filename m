Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 360A6606A69B
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrHoIZID
Received: by kanga.kvack.org (Postfix)
	id 0A7B26B05B2; Mon, 28 Dec 2026 20:30:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07F4B6B05B3; Mon, 28 Dec 2026 20:30:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E89F76B05B4; Mon, 28 Dec 2026 20:30:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B2BF26B05B2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:34 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 22F854074E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:34 +0000 (UTC)
X-FDA: 85595290788.04.ED2DE09
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7C22220011
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:32 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RrHoIZID;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507832;
	b=QP5hOKbVTtXoee6sdFl7GeDYw186ue2rPSvQphwTW7/r0c8S4t6XJ5he+cUQwd0NQwjkiP
	Kx+e+3POqugLoalkWSSeyk+oyNIRraf9+d9LTz5IMHiW//lHenB/LscJmkOL1tysMCbRjT
	ww0WlHBALKN125bY628QIfWTPWm3X34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507832;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M/ulK3ow0/dFH9jD21Ip8qg9q+lV3lx0rPaCeLwWte8=;
	b=Vgd3GWsawryU77EPIRAc5h7yEL7Rinorgnul7mseZpJdmg0TI1KIWcuiXnprPMrK00J/wj
	H3mlTNbxLoj/piWcfK5hSC40MJlhyViM81HHIaL+iQzp7d6ro7AbZGDpFJhiNorifuPmiN
	c9rs5LXMvehUTufeXhjM+eOKlP5sGBg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RrHoIZID;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CDA1E6143A;
	Tue, 29 Dec 2026 01:30:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881F61F000E4;
	Tue, 29 Dec 2026 01:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507831;
	bh=M/ulK3ow0/dFH9jD21Ip8qg9q+lV3lx0rPaCeLwWte8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RrHoIZIDxOIBukA3gn+1HsNPLUvflVQLXGJXGSS2eT/Yzm9ABIiofmpxw6Y6vTAFu
	 uuzhISdeYHy2V221os4ekU+EBBaAnDbWXLCMoLjg3CLl3RRVFWRvlh6cWZBVFBNbaS
	 RBFHvLUrGCiEOVXNhhDnr6BfyxXUoenDH5dopTGgORlWxY5njdZU41Xw39D5B9tEnr
	 ZFDnkP+JdaFVMymBKN+DlLmVidu5Qtz8E2scB2M9dmaXnk3BC+gckrypBQ6YayZZyC
	 HnwFMeC3bUSZIv8Xf/Xgf1J2G3iSo5NoxS1GAzhLf0DBcJ2cJnShsekVvbzTKIf9ev
	 lynt4xI3zngAw==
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
Subject: [PATCH v3 02/19] x86/smp: Support on-demand WBINVD in mwait_cpu_dead
Date: Mon, 28 Dec 2026 20:30:02 -0500
Message-ID: <20261229013019.4014719-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mo8r7nyi5q3pmepxyybn1akhcdddzkej
X-Rspam-User:
X-Rspamd-Queue-Id: 7C22220011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507832-146340
X-HE-Meta: U2FsdGVkX1/C2suJEimEkyjbujWYSrkwe0ugHj/5KF5NSuHjYs+qswzbnnUffmcIDfsvpSLo5Riwr3xvuQ3a2N/RxE960I338ISWvjzmNjwL8fcKk0VakUJObN8QjbGMiZwIq+GqbPDmaBJtDaOVBGAm2j0a/RpJCVuw6j1GLwowfjNR8jrQICDC5QKnD54HFaIlkwqJ/ECGEOIEJ09PHoBxTNqy4uAyenQ3pcoyOxmjM7SwajAdR9wLr8J0XuTlqg1xL5Jn+Zrd3OgHAhv5pVBT1DuvgebN/pCNdfk2pds0rl7mHpJffYC3x9r9AfiNI+H97efsnmfOOmSUA0zoJPfIZZS+jBEatIZKy5M7OUySchnPLyEPcnwQlOnghR8GoWd71rKcXSbPnGAS/YbDqmenl7nZh6egecj+0svntnyhK4+3vyRt51bJpncNEp2/pj1bk3yXBMd5UDcCvbe8OSbzdkfG5JahmPCs88cJ3vNHAbjXMav/zxDlJWmeo+N8cse9QCdgpsEkngdPPxxrfNr9OvKIsgpzNfUxCik5ACEsSiRCo4w7HOgD+DNUBR0qMVpzr+0Vcr29DWpd/gcJnO44CBr7VGAcJZPtbXXCwtQBEZ17zzCaiucqnAGqaIfLcD4ZfFj3FXipcRLSiW6v8M6accWMABHOaP03Zk1NE7b2rPAro7pXaFmWdKWyxJsRt1GJtA8Q6aGEI538AUM+nSFln1HHEsm+ahKlre5D8XBq+AkwRJoVLsO3GQ9fdmXXo9eG/mv+g9zxloWrStQ1hV5ZADUCQxmwHKt1mPGO4m4r1DkP31GCEiiBFQhFdeEdqjX62r4s69zlcjwGZ8JUwCAPzy+gph6EAnSPWka3pLEzDp/N9pFAxoY1EesgT1rIuxok8pnBo8tVEkcddHtCuCxWLGI2T53efJhfaBnBfrNGtutCksmCO1jXq9eTrwiCCVfIZpO4g7KOSITf0z6
 HrBLYqFp
 njvfTvTXiiZlzPdhBU+iQ9CB995y2/bCbDtybW7FPycpexYaK0OlN+AYAAwb5B5iAQonZY+x5EsEwNqkWFcpZc4OCx6Ri0StTs1jJUej8Xpuv1vGaHsZ6A/Sdfx983v6aFjOz3LtMpRPz71BSGx9NHVxPejZHoQk6fpawB+QyEhm67mG7e/UV1Oox1d4oR/a00UVict0kb7Qm4JidqrlaMMteaptBN5Wo7AA2wdbO0SY2aewhW+vFx+DUXF3Tv2RBBIemwFjJ6/N15ggk/nRkaQi4tSg9/Y4H9zVLzXJKT3m5Th+mDupOz+kq7jwYJAANQTdEXzx6gNVd0KsNNrxb4+61450L8WlKk/ixDCs6PTv+8LqHWahKo1P2WSMziLNeR4cE11kNy+J7IiVF5BYtOWPuNzGIUxfKWBSyFxpQ8rxIU9h8I/Xqwe4YPkv7Sfkybvr1SrUJXn2Ltu1YJmErjyem/+uW9H4Ko7088QWCKC43fboS0YRz1n/TdIwmS7iWExk0NMTtbBrjMY5gN2FPMvMvaGa4GOaALVsmDO9RkzoJdT9GE8Mya+klDJfVIhOdNo4CCAAmPEi+++U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a CPU goes offline into MWAIT, it runs WBINVD up front so a later
global cache flush cannot miss dirty lines sitting in its private
caches. On processors with large shared last-level caches, each WBINVD
takes tens of milliseconds and stalls the physical core along with any
online SMT sibling, yet almost every offline CPU comes back online
without a global cache flush ever happening in between.

The MWAIT dead loop already monitors a dedicated per-CPU cache line so
kexec can wake parked CPUs into HLT. Extend that mailbox with a deferred
state so an offline CPU can skip the upfront WBINVD, mark its caches
dirty, and flush only when woken for a request. After running WBINVD on
demand, the CPU updates only its status field and loops back to flush
the mailbox line so no unrelated cache lines remain dirty. When deferral
is not armed, the loop keeps publishing its waiting state before WBINVD
to preserve existing behavior.

Route x86's global WBINVD/WBNOINVD helpers and cache-flushing PAT
flushes through a new helper that wakes dirty offline CPUs before
sending online IPIs and waits afterward under a shared timeout so both
flushes overlap. On timeout, the dirty flag stays set so a CPU stalled
behind a long SMI still flushes and still halts on kexec, while a
separate per-CPU flag keeps later flushes from stalling on it again
(and still returning -ETIMEDOUT while it remains dirty). The wait loop
continues checking the remaining CPUs in the mask before returning.
Single-CPU flushes stay on direct IPIs because callers such as KVM can
invoke them from non-preemptible paths where sleeping is forbidden and
the task's IPI wait mask must not be reused.

Add smp_mwait_wbinvd_init() to enable deferral on eligible 64-bit
bare-metal CPUs behind a static key. Nothing arms deferral or enables
the static key yet; the following patches add hotplug serialization,
lifecycle handling, and the enablement call.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/smp.h   |  14 ++
 arch/x86/kernel/smpboot.c    | 247 +++++++++++++++++++++++++++++++++--
 arch/x86/lib/cache-smp.c     |  12 +-
 arch/x86/mm/pat/set_memory.c |   5 +-
 4 files changed, 265 insertions(+), 13 deletions(-)

diff --git a/arch/x86/include/asm/smp.h b/arch/x86/include/asm/smp.h
index 05d1d479b4cf..316224db2348 100644
--- a/arch/x86/include/asm/smp.h
+++ b/arch/x86/include/asm/smp.h
@@ -178,6 +178,20 @@ static inline struct cpumask *cpu_llc_shared_mask(int cpu)
 static inline void __noreturn mwait_play_dead(unsigned int eax_hint) { BUG(); }
 #endif /* CONFIG_SMP */
 
+#ifdef CONFIG_HOTPLUG_CPU
+void smp_mwait_wbinvd_init(void);
+void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
+				void (*func)(void *), void *info);
+#else
+static inline void smp_mwait_wbinvd_init(void) { }
+#define smp_call_with_mwait_wbinvd(mask, func, info) do {	\
+	const struct cpumask *__m = (mask);			\
+								\
+	on_each_cpu_mask(__m ? __m : cpu_online_mask,		\
+			 (func), (info), 1);			\
+} while (0)
+#endif
+
 #ifdef CONFIG_DEBUG_NMI_SELFTEST
 extern void nmi_selftest(void);
 #else
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index e42319a1a5e1..e07d2e31a970 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -59,8 +59,13 @@
 #include <linux/overflow.h>
 #include <linux/stackprotector.h>
 #include <linux/cpuhotplug.h>
+#include <linux/atomic.h>
+#include <linux/delay.h>
+#include <linux/ktime.h>
+#include <linux/jump_label.h>
 #include <linux/mc146818rtc.h>
 #include <linux/acpi.h>
+#include <linux/rwsem.h>
 
 #include <asm/acpi.h>
 #include <asm/cacheinfo.h>
@@ -113,6 +118,8 @@ struct mwait_cpu_dead {
 
 #define CPUDEAD_MWAIT_WAIT	0xDEADBEEF
 #define CPUDEAD_MWAIT_KEXEC_HLT	0x4A17DEAD
+#define CPUDEAD_MWAIT_DEFER	0xDEFEDEAD
+#define CPUDEAD_MWAIT_WBINVD	0x5B1DDEAD
 
 /*
  * Cache line aligned data for mwait_play_dead(). Separate on purpose so
@@ -120,6 +127,24 @@ struct mwait_cpu_dead {
  */
 static DEFINE_PER_CPU_ALIGNED(struct mwait_cpu_dead, mwait_cpu_dead);
 
+#ifdef CONFIG_HOTPLUG_CPU
+/*
+ * Shared wait cap across all offline CPUs waiting on WBINVD (and for a single
+ * AP reaching play_dead()). Large enough to cover hundreds of offline CPUs
+ * serializing WBINVD on a big shared LLC plus SMI latency, without hanging
+ * forever if a CPU is stuck or gone.
+ */
+#define MWAIT_DEAD_TIMEOUT_US	(30 * USEC_PER_SEC)
+
+static DEFINE_STATIC_KEY_FALSE(mwait_wbinvd_supported);
+/*
+ * Outside mwait_cpu_dead so writes do not wake MWAIT. Cleared under
+ * mwait_dead_rwsem write before arming DEFER; readers only set true.
+ */
+static DEFINE_PER_CPU(bool, mwait_dead_stuck);
+static DECLARE_RWSEM(mwait_dead_rwsem);
+#endif
+
 /* Maximum number of SMT threads on any online core */
 int __read_mostly __max_smt_threads = 1;
 
@@ -1412,19 +1437,190 @@ void play_dead_common(void)
 	local_irq_disable();
 }
 
+static void mwait_dead_request_wbinvd(struct mwait_cpu_dead *md)
+{
+	unsigned int ctrl = CPUDEAD_MWAIT_WAIT;
+
+	/* Never overwrite CPUDEAD_MWAIT_KEXEC_HLT; avoid repeated RMWs. */
+	if (READ_ONCE(md->control) == ctrl)
+		try_cmpxchg(&md->control, &ctrl, CPUDEAD_MWAIT_WBINVD);
+}
+
+static void mwait_dead_wait_step(ktime_t *start, unsigned int *waited_us)
+{
+	if (preemptible()) {
+		if (!*start)
+			*start = ktime_sub_us(ktime_get(), *waited_us);
+		if (*waited_us < USEC_PER_MSEC)
+			usleep_range(50, 100);
+		else
+			usleep_range(USEC_PER_MSEC, 2 * USEC_PER_MSEC);
+		*waited_us = clamp_t(s64, ktime_us_delta(ktime_get(), *start),
+				     *waited_us, MWAIT_DEAD_TIMEOUT_US);
+		return;
+	}
+	udelay(10);
+	*waited_us += 10;
+	if (!(*waited_us % USEC_PER_MSEC))
+		touch_nmi_watchdog();
+}
+
+static bool mwait_dead_kick_wbinvd(const struct cpumask *mask)
+{
+	bool dirty = false;
+	unsigned int cpu;
+
+	for_each_cpu_and(cpu, mask, cpu_present_mask) {
+		struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+
+		if (cpu_online(cpu))
+			continue;
+		/* Pairs with smp_store_release() in mwait_play_dead(). */
+		if (smp_load_acquire(&md->status) == CPUDEAD_MWAIT_DEFER) {
+			mwait_dead_request_wbinvd(md);
+			dirty = true;
+		}
+	}
+	return dirty;
+}
+
+static int mwait_dead_wait_wbinvd(const struct cpumask *mask)
+{
+	unsigned int cpu, waited_us = 0;
+	ktime_t start = 0;
+	int ret = 0;
+
+	for_each_cpu_and(cpu, mask, cpu_present_mask) {
+		struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+
+		if (cpu_online(cpu))
+			continue;
+		/* Pairs with smp_store_release() in mwait_play_dead(). */
+		while (smp_load_acquire(&md->status) == CPUDEAD_MWAIT_DEFER) {
+			if (READ_ONCE(per_cpu(mwait_dead_stuck, cpu))) {
+				ret = -ETIMEDOUT;
+				break;
+			}
+			if (waited_us >= MWAIT_DEAD_TIMEOUT_US) {
+				/*
+				 * Leave DEFER so a late-resuming CPU still
+				 * flushes and kexec still halts it, but skip
+				 * re-waiting on later flushes.
+				 */
+				WRITE_ONCE(per_cpu(mwait_dead_stuck, cpu), true);
+				pr_err_once("CPU%u stuck in mwait_play_dead()\n",
+					    cpu);
+				ret = -ETIMEDOUT;
+				break;
+			}
+			mwait_dead_wait_step(&start, &waited_us);
+		}
+	}
+	return ret;
+}
+
+void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
+				void (*func)(void *), void *info)
+{
+	/*
+	 * Callers must be able to sleep. Atomic and reclaim callers must
+	 * inhibit deferral with smp_mwait_wbinvd_disable() and use
+	 * smp_call_function_single() or on_each_cpu() directly instead.
+	 */
+	bool lock = static_branch_unlikely(&mwait_wbinvd_supported);
+	const struct cpumask *offline_mask = mask ? mask : cpu_present_mask;
+	bool wait = false;
+
+	if (lock) {
+		down_read(&mwait_dead_rwsem);
+		wait = mwait_dead_kick_wbinvd(offline_mask);
+	}
+	if (mask)
+		on_each_cpu_mask(mask, func, info, 1);
+	else
+		on_each_cpu(func, info, 1);
+	/* Callers are void like on_each_cpu(); -ETIMEDOUT is already logged. */
+	if (wait)
+		mwait_dead_wait_wbinvd(offline_mask);
+	if (lock)
+		up_read(&mwait_dead_rwsem);
+}
+
+/* Called only once intel_idle registers (Intel-only, always mwait_play_dead). */
+void __init smp_mwait_wbinvd_init(void)
+{
+	if (!IS_ENABLED(CONFIG_X86_64) ||
+	    IS_ENABLED(CONFIG_CPU_HOTPLUG_STATE_CONTROL) ||
+	    smp_ops.play_dead != native_play_dead ||
+	    smp_ops.kick_ap_alive != native_kick_ap || tboot_enabled() ||
+	    cpu_feature_enabled(X86_FEATURE_HYPERVISOR) ||
+	    boot_cpu_has_bug(X86_BUG_MONITOR) ||
+	    !cpu_feature_enabled(X86_FEATURE_CLFLUSH) ||
+	    !cpu_feature_enabled(X86_FEATURE_SELFSNOOP))
+		return;
+
+	static_branch_enable(&mwait_wbinvd_supported);
+}
+
+static __always_inline void mwait_play_dead_enter(struct mwait_cpu_dead *md)
+{
+	unsigned int ctrl = CPUDEAD_MWAIT_DEFER;
+
+	/*
+	 * 1. Deferral was not armed (feature disabled, inhibited, or already
+	 *    excluded during offline setup). Nothing is waiting on md->status,
+	 *    so publish WAIT before WBINVD so kexec can observe this CPU while
+	 *    WBINVD runs. Pairs with smp_store_release() in
+	 *    arch_cpuhp_offline_lock().
+	 */
+	if (smp_load_acquire(&md->control) != CPUDEAD_MWAIT_DEFER) {
+		WRITE_ONCE(md->control, CPUDEAD_MWAIT_WAIT);
+		/* Avoid clobbering KEXEC_HLT once kexec observes WAIT. */
+		smp_store_release(&md->status, CPUDEAD_MWAIT_WAIT);
+		wbinvd();
+		return;
+	}
+
+	/*
+	 * 2. Deferral was armed, but suspend or local cache incoherence (such
+	 *    as a TDX SEAMCALL) took effect before we got here, or
+	 *    arch_cpuhp_offline_unlock() already timed out and cleared DEFER
+	 *    back to 0. Flush before publishing WAIT so a waiting offline path
+	 *    knows our caches are clean before releasing mwait_dead_rwsem.
+	 */
+	if (cpuhp_tasks_frozen || raw_cpu_read(cache_state_incoherent) ||
+	    !raw_try_cmpxchg(&md->control, &ctrl, CPUDEAD_MWAIT_WAIT)) {
+		wbinvd();
+		WRITE_ONCE(md->control, CPUDEAD_MWAIT_WAIT);
+		/* Finish WBINVD before unlock; avoid clobbering KEXEC_HLT. */
+		smp_store_release(&md->status, CPUDEAD_MWAIT_WAIT);
+		return;
+	}
+
+	/*
+	 * 3. Claimed DEFER -> WAIT atomically, preventing the timeout path
+	 *    from resetting md->control to 0 underneath us. Skip WBINVD and
+	 *    publish DEFER so a later global flush knows to wake us.
+	 */
+	smp_store_release(&md->status, CPUDEAD_MWAIT_DEFER);
+}
+
 /*
  * We need to flush the caches before going to sleep, lest we have
- * dirty data in our caches when we come back up.
+ * dirty data in our caches when we come back up (or during a global
+ * cache flush, suspend, or kexec). When deferral is armed via
+ * CPUDEAD_MWAIT_DEFER, skip the upfront WBINVD and publish
+ * CPUDEAD_MWAIT_DEFER instead; the loop below runs WBINVD on demand
+ * when woken with CPUDEAD_MWAIT_WBINVD, then transitions to
+ * CPUDEAD_MWAIT_WAIT and flushes the mailbox cache line on the next
+ * iteration.
  */
 noinstr void __noreturn mwait_play_dead(unsigned int eax_hint)
 {
 	struct mwait_cpu_dead *md = raw_cpu_ptr(&mwait_cpu_dead);
+	unsigned int ctrl;
 
-	/* Set up state for the kexec() hack below */
-	md->status = CPUDEAD_MWAIT_WAIT;
-	md->control = CPUDEAD_MWAIT_WAIT;
-
-	wbinvd();
+	mwait_play_dead_enter(md);
 
 	while (1) {
 		/*
@@ -1439,9 +1635,23 @@ noinstr void __noreturn mwait_play_dead(unsigned int eax_hint)
 		mb();
 		__monitor(md, 0, 0);
 		mb();
-		__mwait(eax_hint, 0);
 
-		if (READ_ONCE(md->control) == CPUDEAD_MWAIT_KEXEC_HLT) {
+		/* Pairs with try_cmpxchg()/WRITE_ONCE() on md->control. */
+		ctrl = smp_load_acquire(&md->control);
+		if (ctrl != CPUDEAD_MWAIT_KEXEC_HLT &&
+		    !(ctrl == CPUDEAD_MWAIT_WBINVD &&
+		      READ_ONCE(md->status) == CPUDEAD_MWAIT_DEFER)) {
+			__mwait(eax_hint, 0);
+			/* Reload after MWAIT wake; pairs with try_cmpxchg(). */
+			ctrl = smp_load_acquire(&md->control);
+		}
+
+		if (ctrl == CPUDEAD_MWAIT_WBINVD &&
+		    READ_ONCE(md->status) == CPUDEAD_MWAIT_DEFER) {
+			wbinvd();
+			/* Order WBINVD before WAIT; next loop runs clflush(md). */
+			smp_store_release(&md->status, CPUDEAD_MWAIT_WAIT);
+		} else if (ctrl == CPUDEAD_MWAIT_KEXEC_HLT) {
 			/*
 			 * Kexec is about to happen. Don't go back into mwait() as
 			 * the kexec kernel might overwrite text and data including
@@ -1492,9 +1702,30 @@ void smp_kick_mwait_play_dead(void)
 
 noinstr void __noreturn hlt_play_dead(void)
 {
+	struct mwait_cpu_dead *md = raw_cpu_ptr(&mwait_cpu_dead);
+	unsigned int ctrl = CPUDEAD_MWAIT_DEFER;
+
 	if (raw_cpu_read(cpu_info.x86) >= 4)
 		wbinvd();
 
+	if (READ_ONCE(md->control) == CPUDEAD_MWAIT_DEFER) {
+		if (raw_try_cmpxchg(&md->control, &ctrl, 0)) {
+			/*
+			 * Report HLT only after WBINVD so offline unlock cannot
+			 * drop mwait_dead_rwsem while our caches are still
+			 * dirty, and so kexec skips this already-halting CPU.
+			 */
+			smp_store_release(&md->status, CPUDEAD_MWAIT_KEXEC_HLT);
+		}
+		/*
+		 * Storing status -- or a failed LOCK CMPXCHG write cycle -- can
+		 * leave md dirty after WBINVD, and the HLT loop never flushes
+		 * it again; evict it so no dirty line stays trapped.
+		 */
+		clflush(md);
+		mb(); /* Drain weakly ordered clflush before HLT parks the CPU. */
+	}
+
 	while (1)
 		native_halt();
 }
diff --git a/arch/x86/lib/cache-smp.c b/arch/x86/lib/cache-smp.c
index 7d3edd6deb6b..1ad1142659ee 100644
--- a/arch/x86/lib/cache-smp.c
+++ b/arch/x86/lib/cache-smp.c
@@ -8,6 +8,10 @@ static void __wbinvd(void *dummy)
 	wbinvd();
 }
 
+/*
+ * May run from a sched-in notifier, so it must not sleep or reuse the task's
+ * IPI wait mask. Does not flush offline CPUs with deferred WBINVD.
+ */
 void wbinvd_on_cpu(int cpu)
 {
 	smp_call_function_single(cpu, __wbinvd, NULL, 1);
@@ -16,13 +20,13 @@ EXPORT_SYMBOL_FOR_KVM(wbinvd_on_cpu);
 
 void wbinvd_on_all_cpus(void)
 {
-	on_each_cpu(__wbinvd, NULL, 1);
+	smp_call_with_mwait_wbinvd(NULL, __wbinvd, NULL);
 }
 EXPORT_SYMBOL(wbinvd_on_all_cpus);
 
 void wbinvd_on_cpus_mask(struct cpumask *cpus)
 {
-	on_each_cpu_mask(cpus, __wbinvd, NULL, 1);
+	smp_call_with_mwait_wbinvd(cpus, __wbinvd, NULL);
 }
 EXPORT_SYMBOL_FOR_KVM(wbinvd_on_cpus_mask);
 
@@ -33,12 +37,12 @@ static void __wbnoinvd(void *dummy)
 
 void wbnoinvd_on_all_cpus(void)
 {
-	on_each_cpu(__wbnoinvd, NULL, 1);
+	smp_call_with_mwait_wbinvd(NULL, __wbnoinvd, NULL);
 }
 EXPORT_SYMBOL_FOR_KVM(wbnoinvd_on_all_cpus);
 
 void wbnoinvd_on_cpus_mask(struct cpumask *cpus)
 {
-	on_each_cpu_mask(cpus, __wbnoinvd, NULL, 1);
+	smp_call_with_mwait_wbinvd(cpus, __wbnoinvd, NULL);
 }
 EXPORT_SYMBOL_FOR_KVM(wbnoinvd_on_cpus_mask);
diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index b14988566056..23d9053dc3a8 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -397,7 +397,10 @@ static void cpa_flush_all(unsigned long cache)
 {
 	BUG_ON(irqs_disabled() && !early_boot_irqs_disabled);
 
-	on_each_cpu(__cpa_flush_all, (void *) cache, 1);
+	if (cache && boot_cpu_data.x86 >= 4)
+		smp_call_with_mwait_wbinvd(NULL, __cpa_flush_all, (void *)cache);
+	else
+		on_each_cpu(__cpa_flush_all, (void *)cache, 1);
 }
 
 static void __cpa_flush_tlb(void *data)
-- 
2.98.0.rc2.307.g244b56dba8-goog


