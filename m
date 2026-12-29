Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5AEC606A6AD
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9rPYtEh
Received: by kanga.kvack.org (Postfix)
	id 42AF46B05BB; Mon, 28 Dec 2026 20:30:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4025A6B05BC; Mon, 28 Dec 2026 20:30:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A3196B05BD; Mon, 28 Dec 2026 20:30:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5E156B05BB
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:53 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 54F1E140763
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:50 +0000 (UTC)
X-FDA: 85595291460.01.7E180CD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id A1AF0140013
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:48 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9rPYtEh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507848;
	b=gyFWa5wHSUQBepqzIk+9hJEhPYN7scWAiFjriBxuDXHkvxtgxUFaosMn3lZca5lRXXof2B
	6TrgOcEyRvHrtmrEJ5XfBsVJs/tWJen+Op4IigyYdU/avkKBb8jae/XOdoY/d4ysjfqIMf
	RTi8J5FCt3fVtK9a03wvyLcJtxe7bDk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507848;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=88ta9qPogMPVY6qcJFA/Fi7taPIHy89/Cdl/cqs6Xf4=;
	b=CnYsPigEozeoktY+Ulpno8SHxbRr1BnmtScAmZS5yEvmOtdTJthhDLDhw/wODILFSmacpd
	GnMFvZmkeocNN9+u3Tg0x+jt1T5kQrHLp/ZZaL7SMiiDU7ovX+dzPmgIhQZJvIhdgw7a4B
	ycbtESh9tjLI/5V/w79KDeAfd0WuvaY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9rPYtEh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1AAE43EA7;
	Tue, 29 Dec 2026 01:30:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDA11F000D9;
	Tue, 29 Dec 2026 01:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507847;
	bh=88ta9qPogMPVY6qcJFA/Fi7taPIHy89/Cdl/cqs6Xf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a9rPYtEh1tEgyS5oDu8a7lTHufXWzYGz3wh2ZOu4VFt8I2ZaXyFxytiPLYb2Warlh
	 i1xmEWVnCTVjjLSEjhY5dDT/em5exn8z2VW0y4rf9tw4cIQRURULlszpao032hf3IR
	 SJHow4kYRMijA6MCKDIxSSXr3Fbw+PdjXRElUhDVNBB4wbYCVxBTB0xejq1RvNsmlT
	 4DJ6a8hD9qCJV1yzJdBvWPhFZ0J9tr+ZldEnRT8rVaejAo8jLg2BnzSRyhzRLX65r5
	 qso/Rpxys1IeXarVCVRGJvo2eitKSbZkuMIOKk49fclb+syiXTQR7/NnGuGsYGmDBP
	 6wBh4IWfJuTFA==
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
Subject: [PATCH v3 07/19] x86/smp: Handle deferred WBINVD during kexec wakeup
Date: Mon, 28 Dec 2026 20:30:07 -0500
Message-ID: <20261229013019.4014719-8-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A1AF0140013
X-Stat-Signature: zxd6behzpnbf5jmaz5n3ske3kmch6c3c
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507848-583694
X-HE-Meta: U2FsdGVkX1/g7/uu3oM4DaH4BIb8CTm5kM9i/bNsk0D3OuIgq5roU/XbNHCUVB+BAQEU3/P+sO0mnevzJ1oufsHsy9xp2PV+yZ9Pxh50iM9x5mhCKLFB0xrrqoa9SS+bFc9YObjpPtI5JwJCZxHc45nt38dinl0DgtEQLKKsNcy1FtND4bzZGIRIhZBV542uCiJZXhjQfbRcSYyC5o7IsUWTDRUQRvqwjZORmpVd4Y0VsCS9ug1huc/KziabnDRy49RF9qfEsIUg11GZKWCaKoIbxHppt4NwSOKzgc6K6Ejwgj5725f7J1LqOtVQFd+zANeznlctnrTzePxDDMLHLHEvilpaIdeo3+A0kJRacbp6RmHlxZ20Z/UIzwfjc8tEenU0TvYxq7eMgyyqLwZkZyQjXBWC0kf17x58iTIa2QSISqbNDMNr3JoZtA80LQgj5M0P178UaNtkE6SVouO3HWae7q5nE3n++XoNugt4EbZt13tvu5THOLuI1jcqDRK8kDyYIEQNByvHwPPPui8UnGPbzRvuusJq9HOUd4tOzl7BsOkWvUGFZEOPkknTx+//KXwCOTLBg+O5Z7ZEV1ouJr5MlhKeXGkQ5QGWd8FwcJt3shSSOKInmZajpN2F0IuHrG9ulhPyL/7dId5YkLLPCCZ089x4pFAtWEX6xnajvySdYOcXtojZCe9UVIeqyE4d50cJVex3h4OyE/3fbPUQmtSaf4XlaAXC9BzE0DFV0csyC++DHO8xKmWp6DnVvsgi68c8bLB97Jwtf7MaLy3P1SVSm0BU9BF2Ayri2ICd7RJjd0RQnnZIs7sv9NNpefh9UvFZavEiqu2+HZh67lO/uRc1xOpAREtGGvh02f0ljlELYR/SJoU3zbmuUDcpOXsrNOCZQYC4ke7CmhOA+iPD5gp3w2rbK6qg7IyxmcVmFOVgJoj3WZW25t67ybv0818yoiwvecxkGNXkwaPApVt
 o7+3t9wf
 t8HvtKDqCydgLi8AFQild5IL1RLdHC7aKAsQsxAuFAkLIUeb9/V8ZZNN3NBwpoJStEvCuDC7H4Z86GIOivCUAndem8FH+opHf13KVQ4ffH6XS6meD0JZ6dwPadFGp5fT9/BIqA1Xs+YJ8xZLsXHESl1cDrvL7LOb0uPt9KlBlbKe0/cLhv9OnSOPPYv91/e2teOLLanqKiMnnie0oTP/e8awaK1IWVxgN6wmPGXTn1EPdbvkvkEv2p5BqK+K/0Ov/fSg1MewjbMhNoZ83JlgZMguqa/gfry6VzXgsXP/QwTBnxjl6F8zo/9j27FBevxoXhjYm02v3Y/DOOqmRudDgdQwCGVx7wJstL2bOvi9ekbAxQ+knNlromJLTMA5hcPvZGLdJGuhtNh5iz4ipeowj0ClghyjjTy3i27soMQZxdUMQCUPspo10SbvmeMyg/MCOuJhHHP3E9CxALyvvC0/R9ZNMqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During kexec shutdown, smp_kick_mwait_play_dead() wakes offline CPUs
parked in MWAIT so they halt before the new kernel overwrites memory.
Currently it checks only for CPUs waiting with clean caches and waits
for each one sequentially, which skips CPUs with deferred WBINVD and
serializes wakeups across hundreds of offline cores.

Idle deferred CPUs hold only coherent caches because incoherent CPUs
never defer, so they can halt directly without running WBINVD, matching
the online CPUs stopped in stop_this_cpu(). However, calling the wakeup
before stopping the other online CPUs would let a concurrent flush
caller observe the halt transition and proceed assuming a deferred CPU
flushed while kexec is still waiting on another offline CPU. Move the
wakeup in native_stop_other_cpus() after the other online CPUs have
stopped so no flush caller remains active and kexec avoids forcing an
unnecessary WBINVD on every offline core.

Signal both waiting and deferred CPUs up front in a first pass, then
wait for them to halt in parallel. Extend the wait to a single shared
timeout across non-stuck deferred CPUs in case an on-demand WBINVD
started earlier is still in flight, and touch the NMI watchdog
periodically while spinning with interrupts disabled.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/smp.c     | 13 +++++++---
 arch/x86/kernel/smpboot.c | 54 +++++++++++++++++++++++++++++++--------
 2 files changed, 53 insertions(+), 14 deletions(-)

diff --git a/arch/x86/kernel/smp.c b/arch/x86/kernel/smp.c
index 985103cab16c..90cfda77cfe7 100644
--- a/arch/x86/kernel/smp.c
+++ b/arch/x86/kernel/smp.c
@@ -161,10 +161,6 @@ static void native_stop_other_cpus(int wait)
 	if (!atomic_try_cmpxchg(&stopping_cpu, &old_cpu, this_cpu))
 		return;
 
-	/* For kexec, ensure that offline CPUs are out of MWAIT and in HLT */
-	if (kexec_in_progress)
-		smp_kick_mwait_play_dead();
-
 	/*
 	 * 1) Send an IPI on the reboot vector to all other CPUs.
 	 *
@@ -230,6 +226,15 @@ static void native_stop_other_cpus(int wait)
 			udelay(1);
 	}
 
+	/*
+	 * For kexec, ensure offline CPUs are out of MWAIT and in HLT. Run
+	 * after stopping other online CPUs so a concurrent flush caller
+	 * cannot observe the HLT transition and proceed assuming an offline
+	 * CPU with deferred WBINVD flushed its caches.
+	 */
+	if (kexec_in_progress)
+		smp_kick_mwait_play_dead();
+
 	local_irq_save(flags);
 	disable_local_APIC();
 	mcheck_cpu_clear(this_cpu_ptr(&cpu_info));
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index c78eee9cc8b6..e93a967f42c7 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -139,6 +139,9 @@ static DEFINE_PER_CPU_ALIGNED(struct mwait_cpu_dead, mwait_cpu_dead);
 #define MWAIT_DEAD_TIMEOUT_US		(30 * USEC_PER_SEC)
 /* Coarse post-timeout poll; avoids hrtimer churn if an AP stays wedged. */
 #define MWAIT_DEAD_STUCK_POLL_MS	20
+/* Per-CPU poll step and wait budget while kicking MWAIT CPUs on kexec. */
+#define MWAIT_DEAD_KEXEC_POLL_US	5
+#define MWAIT_DEAD_KEXEC_WAIT_US	(5 * USEC_PER_MSEC)
 
 static DEFINE_STATIC_KEY_FALSE(mwait_wbinvd_supported);
 /*
@@ -1834,24 +1837,55 @@ noinstr void __noreturn mwait_play_dead(unsigned int eax_hint)
 void smp_kick_mwait_play_dead(void)
 {
 	u32 newstate = CPUDEAD_MWAIT_KEXEC_HLT;
+	unsigned int cpu, st, waited_us = 0;
 	struct mwait_cpu_dead *md;
-	unsigned int cpu, i;
 
 	for_each_cpu_andnot(cpu, cpu_present_mask, cpu_online_mask) {
 		md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+		/*
+		 * Order after the AP's release store so KEXEC_HLT cannot
+		 * precede and be clobbered by its md->control = WAIT store.
+		 */
+		st = smp_load_acquire(&md->status);
+		if (st == CPUDEAD_MWAIT_WAIT || st == CPUDEAD_MWAIT_DEFER)
+			WRITE_ONCE(md->control, newstate);
+	}
 
-		/* Does it sit in mwait_play_dead() ? */
-		if (READ_ONCE(md->status) != CPUDEAD_MWAIT_WAIT)
-			continue;
+	for_each_cpu_andnot(cpu, cpu_present_mask, cpu_online_mask) {
+		unsigned int limit_us = waited_us + MWAIT_DEAD_KEXEC_WAIT_US;
 
-		/* Wait up to 5ms */
-		for (i = 0; READ_ONCE(md->status) != newstate && i < 1000; i++) {
-			/* Bring it out of mwait */
-			WRITE_ONCE(md->control, newstate);
-			udelay(5);
+		md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+		for (;;) {
+			/* Same ordering as above before re-writing control. */
+			st = smp_load_acquire(&md->status);
+			if (st != CPUDEAD_MWAIT_WAIT && st != CPUDEAD_MWAIT_DEFER)
+				break;
+			/*
+			 * Catch an AP that published status after the first
+			 * pass without re-dirtying md while it flushes.
+			 */
+			if (READ_ONCE(md->control) != newstate)
+				WRITE_ONCE(md->control, newstate);
+			/*
+			 * Share one timeout across non-stuck deferred CPUs so
+			 * an in-flight WBINVD can finish without waiting that
+			 * full timeout on CPUs already marked stuck.
+			 */
+			if (st == CPUDEAD_MWAIT_DEFER &&
+			    !READ_ONCE(per_cpu(mwait_dead_stuck, cpu))) {
+				limit_us = max_t(unsigned int, limit_us,
+						 MWAIT_DEAD_TIMEOUT_US);
+			}
+			if (waited_us >= limit_us)
+				break;
+			/* syscore_shutdown() already ran, so avoid ktime. */
+			udelay(MWAIT_DEAD_KEXEC_POLL_US);
+			waited_us += MWAIT_DEAD_KEXEC_POLL_US;
+			if (!(waited_us % USEC_PER_MSEC))
+				touch_nmi_watchdog();
 		}
 
-		if (READ_ONCE(md->status) != newstate)
+		if (st == CPUDEAD_MWAIT_WAIT || st == CPUDEAD_MWAIT_DEFER)
 			pr_err_once("CPU%u is stuck in mwait_play_dead()\n", cpu);
 	}
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


