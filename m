Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63D24606A69D
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCnsBlJz
Received: by kanga.kvack.org (Postfix)
	id E3DE66B05B7; Mon, 28 Dec 2026 20:30:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E14676B05B8; Mon, 28 Dec 2026 20:30:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDC326B05B9; Mon, 28 Dec 2026 20:30:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9C6376B05B7
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 09BAC1C411D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:44 +0000 (UTC)
X-FDA: 85595291208.17.C5FF635
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 3CB6010000B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:42 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FCnsBlJz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507842;
	b=kTWR4ZeY727J7AUJW434Uyf83VtxzOhGTIXgq5c4KUpaOntKTchdvUvo2yIxzoGX1wn8T2
	KqE2ky3j8nHV2W5u3xMp+t5UIzAubdppV7iNacFyDtbtYZFR7DWMFLHstmaEtCnmFI4cC+
	7qHhaWHvQjfy3bewoNkUOojUNmdfxT0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4fh7bIWlyfUo/KK6Iq7yApQSkaAEJAvleIRSnEoiaVc=;
	b=BmrF6MEvykC1oFFaVr9BJMmLEOacofW8vcPkvEQIN6kgJ8Nwg71/ZumjcsAui+XG9Qcl/A
	YIS8w3yj3heki4IET+IayPgPEwgfirceG7tozuBno1+recHNrqPyH5jBH99pZGw+b2wxmX
	gneLs51UOHEGjdZkyhw7E3qC9BSUNCI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FCnsBlJz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76DF1404E4;
	Tue, 29 Dec 2026 01:30:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D461F000E4;
	Tue, 29 Dec 2026 01:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507841;
	bh=4fh7bIWlyfUo/KK6Iq7yApQSkaAEJAvleIRSnEoiaVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FCnsBlJz9aknFmPuMNJfTP4nuw69/6mIbZD9scUl/MwPJ8hYA7npQTakBGQk+WARO
	 nUyKfYBTq5x8yu1c1GwN4DKRV8DAIk0lhFh82K7iTgZvbmbfHbf4kH8WNZAyGLe4R+
	 SxwSpZdDCA7S0BPjydDrLfWGqIgoMSo/yMGhz2T3Zz+/qWrq+97UGc2ra0SetsmPos
	 9VtBIJpfVyWU4oxrAP6VhADOgHUbk566CWd9yua509GWdRB5YxDPrssbJu/RLhmDzG
	 5aSd204uiQSU0YQ2ArWY9IJKBRdoLO5oc5iaiSUK5XyYHsnMSHETB7eT9MaafQfNtk
	 bZQjj+f6aQDrg==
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
Subject: [PATCH v3 05/19] x86/smp: Add helpers to inhibit deferred mwait_play_dead() WBINVD
Date: Mon, 28 Dec 2026 20:30:05 -0500
Message-ID: <20261229013019.4014719-6-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3CB6010000B
X-Stat-Signature: houf6q31cg4414xjmzoygjhqz8zwdicx
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507842-723294
X-HE-Meta: U2FsdGVkX19A8+tU7o488T4gcUmOdHwRfdrA6vVW5SVQJEQkNdjCYTzrWlWuA2ebuHmNDr73lAk1Vxs4aDpfYeWWkCOrN5aPy+I4HOqy4vBdw75Jl8VD6nhfxIZzNIdd8/uFN/USILO2kQ/afxxRj3gk1UEecEgqYTcm+tjMW5nCwztG5EgVpE63DT7lQZ6lFVxgJUybMVIR7AacWtdPfTR9AaKidPXJQkt9EuQdxAsgb17V6QsMhOYjt/4NHaMGcRHNPWbtCC1qR3fhUJLscUzJiddv7W5VnLAVbTeNq9VOtqC98GrN6syHQBD7hhI7Y/55816eJWeye32+GH+I4NyOfSzxOoIrnkhLpEhMk3b67UltW07kHxcE9r6Vs0EEWYB0W6YeF4mU3CHN70bEBy/gmzJ0Tb7K6o41U1D4nVBuFdnm0NM4+JZHx+XDA602t5N3i+eRmX2Y/C3caW7gZUWheKzfzqhPU6H9HVsecoP5W8QOPiYXJcTZVrutnHxyje43lrHuvrK//3w5lpMsiD7U6YIE8uFY3/Su/XuFY9ZxsZz3Ye/MPUvz0pXDNaLHo3WZUIz7W9MJqH90RaUwYmgwSV76qYZAhmOVkM+Y+WVz2KaXX33xV6OcFYi0ex6tkTFKq5I1afqGqEf6XyJU7gd4phKhQQ4g/XNGB8zA8t+ZK4BIPRrByI/K950S62Zu57vExSBI32QYwhbbXLZxqBhd1ABLZguoTtEgiDZX55VqQqKuPIW7K/c8f8s1cTELNKBbYrmZZ92ChcSK0zq5L85tqEnaftNIpYuoUEy78glRcspKwWFi7aV95VJo+h2zR8D8ax84ze6H51F5waoU07xdTgjNtzTWOICn4sGTmyIx7Pw9aYDBTyK/Z8iIqv83srXagLhwWJSvePUMWClCK3qrratVzJ564P0Qy+8H03tLOrBLtYu2Ag97FyhaBZMBi7HiCT+ywmUS/U4XqgP
 hmxDtl7b
 JZuqOon+VPsxiLD6DGldMeoBbYK19CxePa+G0oUMNXvqb5CjMCIMxzx7X+x8DWXpJ+RmHRc/pw+lxFDt0gy9u0wLyENg2NSEnu2ongo3DkLdRBY0Vvm8diSAXidNfDkF6qKFYqB7nrckLo3syUK3fGK3b0wcmU/34JnNXBxmO5bVDrGCcBC5FsbP7/nJTOXrHQMJxL8D3hM+PtuFMBiU8WCy6sWpiOyAjF96hZjroLzXei/eMv8gyz7niEi6UVHU3mtkF+uTQFXQ8Rp4W34W1+xDVTTKpAvnIwrbazGOqbi47mVeNsl2mMO2oznZMeU3x23yGhuvVaunnkVlPz8n4SmY6k9yDEQxhyuOVdRHMah3G4oPg1KGNXiUVJA6yArY4qK/81DMkpUMHR9ZHwKDW4i/V3U0xJIoo50lOY+ES3cOGoBnXyNnimZMLjKDF/bQAVrWxvgAz2BaJd+TXKfZ/Dt4rV/echTT2oEAysqJJWicJZc8CFlQtz7aI2CZGwBTewOScrkAVloXHhra1CIf9+rhRwqPUe7ZfoZ6m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Global cache flushers serialize against deferred WBINVD by taking
mwait_dead_rwsem for read, which requires sleeping context. Atomic and
reclaim callers, such as KVM on CPUs without WBINVD exiting, must send
direct IPIs instead and therefore need a guarantee that no offline CPU
is sitting in MWAIT with unflushed dirty caches.

Add helpers to check whether deferral is active, inhibit it by flushing
all dirty offline CPUs under mwait_dead_rwsem before incrementing a
reference count, and re-enable it afterward. Re-enabling drops the count
locklessly so teardown paths cannot invert against mwait_dead_rwsem,
and offline transitions fall back to an immediate WBINVD whenever the
inhibit count is non-zero.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/smp.h |  6 +++++
 arch/x86/kernel/smpboot.c  | 55 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/smp.h b/arch/x86/include/asm/smp.h
index 316224db2348..c25c4560ed13 100644
--- a/arch/x86/include/asm/smp.h
+++ b/arch/x86/include/asm/smp.h
@@ -182,6 +182,9 @@ static inline void __noreturn mwait_play_dead(unsigned int eax_hint) { BUG(); }
 void smp_mwait_wbinvd_init(void);
 void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 				void (*func)(void *), void *info);
+bool smp_mwait_wbinvd_active(void);
+void smp_mwait_wbinvd_disable(void);
+void smp_mwait_wbinvd_enable(void);
 #else
 static inline void smp_mwait_wbinvd_init(void) { }
 #define smp_call_with_mwait_wbinvd(mask, func, info) do {	\
@@ -190,6 +193,9 @@ static inline void smp_mwait_wbinvd_init(void) { }
 	on_each_cpu_mask(__m ? __m : cpu_online_mask,		\
 			 (func), (info), 1);			\
 } while (0)
+static inline bool smp_mwait_wbinvd_active(void) { return false; }
+static inline void smp_mwait_wbinvd_disable(void) { }
+static inline void smp_mwait_wbinvd_enable(void) { }
 #endif
 
 #ifdef CONFIG_DEBUG_NMI_SELFTEST
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index 41f8b79ad150..aff74511d019 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -62,6 +62,7 @@
 #include <linux/atomic.h>
 #include <linux/delay.h>
 #include <linux/ktime.h>
+#include <linux/kvm_types.h>
 #include <linux/jump_label.h>
 #include <linux/mc146818rtc.h>
 #include <linux/acpi.h>
@@ -145,6 +146,7 @@ static DEFINE_STATIC_KEY_FALSE(mwait_wbinvd_supported);
  */
 static DEFINE_PER_CPU(bool, mwait_dead_stuck);
 static DECLARE_RWSEM(mwait_dead_rwsem);
+static atomic_t mwait_wbinvd_inhibit;
 #endif
 
 /* Maximum number of SMT threads on any online core */
@@ -1521,6 +1523,15 @@ static int mwait_dead_wait_wbinvd(const struct cpumask *mask)
 	return ret;
 }
 
+static int __smp_wbinvd_mwait_play_dead(const struct cpumask *mask)
+{
+	if (!mask)
+		mask = cpu_present_mask;
+	if (!mwait_dead_kick_wbinvd(mask))
+		return 0;
+	return mwait_dead_wait_wbinvd(mask);
+}
+
 void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 				void (*func)(void *), void *info)
 {
@@ -1548,6 +1559,48 @@ void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 		up_read(&mwait_dead_rwsem);
 }
 
+/* True if deferred WBINVD was enabled at boot, even while inhibited. */
+bool smp_mwait_wbinvd_active(void)
+{
+	return static_branch_unlikely(&mwait_wbinvd_supported);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_active);
+
+/*
+ * May sleep (takes mwait_dead_rwsem inside cpu_hotplug_lock and outside
+ * sparse_irq_lock). Pair 1:1 with smp_mwait_wbinvd_enable().
+ */
+void smp_mwait_wbinvd_disable(void)
+{
+	might_sleep();
+	if (atomic_inc_not_zero(&mwait_wbinvd_inhibit))
+		return;
+	down_write(&mwait_dead_rwsem);
+	/*
+	 * Ignore -ETIMEDOUT (already logged) and still increment below:
+	 * callers are infallible and future offlines must flush immediately.
+	 * Pairs with smp_mb__before_atomic() in smp_mwait_wbinvd_enable().
+	 */
+	if (!atomic_read_acquire(&mwait_wbinvd_inhibit) &&
+	    static_branch_unlikely(&mwait_wbinvd_supported))
+		__smp_wbinvd_mwait_play_dead(NULL);
+	/*
+	 * Publish after flushing so concurrent disable() callers cannot take
+	 * the atomic_inc_not_zero() fast path before DEFER CPUs finish.
+	 */
+	atomic_inc_return_release(&mwait_wbinvd_inhibit);
+	up_write(&mwait_dead_rwsem);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_disable);
+
+void smp_mwait_wbinvd_enable(void)
+{
+	/* Lockless so teardown paths cannot invert against mwait_dead_rwsem. */
+	smp_mb__before_atomic();
+	atomic_dec(&mwait_wbinvd_inhibit);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_enable);
+
 bool arch_cpuhp_offline_lock(unsigned int cpu)
 {
 	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
@@ -1555,7 +1608,7 @@ bool arch_cpuhp_offline_lock(unsigned int cpu)
 	if (!static_branch_unlikely(&mwait_wbinvd_supported))
 		return false;
 	down_write(&mwait_dead_rwsem);
-	if (cpuhp_tasks_frozen ||
+	if (cpuhp_tasks_frozen || atomic_read_acquire(&mwait_wbinvd_inhibit) ||
 	    READ_ONCE(per_cpu(cache_state_incoherent, cpu))) {
 		up_write(&mwait_dead_rwsem);
 		return false;
-- 
2.98.0.rc2.307.g244b56dba8-goog


