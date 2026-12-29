Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CF9A606A6A0
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb1NZO1E
Received: by kanga.kvack.org (Postfix)
	id 7FB536B05B6; Mon, 28 Dec 2026 20:30:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AC646B05B7; Mon, 28 Dec 2026 20:30:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 679FC6B05B8; Mon, 28 Dec 2026 20:30:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3645E6B05B6
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:41 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8C33912078F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:40 +0000 (UTC)
X-FDA: 85595291040.01.7F1818C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id D041340009
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:38 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qb1NZO1E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507838;
	b=ExODl89HUlNdnBDsH+A3hBp/wH3tIrJSVzJEo0kf1QVHDy/5mi7zwIQgCd0TYrUWl5KL6C
	DNBX0SzOExTWW7NbEeoa2fcwnaTyQfz+zafWpT1tF6HDQ+fxkqDSGuIikA4kaXx3dhx1b4
	1eunFIuURtswrpdAevHPnOXB1BSepe0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507838;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kMhwz0AxcG4FRby4Y85y08bOnHZrRHhV2X5Z+suIjbE=;
	b=udNFZHW2iiIvenGkUbaZ8G/k77lvi1C6ND8ZHHyczQ1Cz8+rYESpnBx3kDFzl/FOqI+VFZ
	w3iVc/lhLFWPCeCBKjV3xnyPdjmEaGqEYpTyl1O3KIkAEu1mND5tpDItd0A56ZAnjTqdXG
	xh0AxWW2d7ic79/9tcpI4Bmqifn1DwY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qb1NZO1E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 686806142F;
	Tue, 29 Dec 2026 01:30:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2741F008B5;
	Tue, 29 Dec 2026 01:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507838;
	bh=kMhwz0AxcG4FRby4Y85y08bOnHZrRHhV2X5Z+suIjbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qb1NZO1EDMG0iskw4r6opMs41bfVSqOLaYYikvOQBMKvJsBz9P/CsjLobVU6hr3S6
	 rmxkDWG8j1wv+8m2XOmEZFh+1d0uWfrWDA+5JMA7lm2q2zGeQBr0YVt7/qN6fRmfYn
	 JUAtGUoSt0Dx+JmEs9oNqwh/KUG/I3CGK78yOvA30zDabs114L8GsOOCErOtrRnV9x
	 ortxd34j5bglg/7KVkoeTzEeCA4dwMMqwnGDZqwVkJS3BcyoqcDCANH68iVzZZjwLb
	 GlVb+WQmuaEdQwpnFqUpcgzefwfTUrpko4rQHVKmZ9KiGaCSjq8T+cudWny5tN/O82
	 Als+DYnm3F2Iw==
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
Subject: [PATCH v3 04/19] x86/smp: Serialize deferred WBINVD against CPU hotplug
Date: Mon, 28 Dec 2026 20:30:04 -0500
Message-ID: <20261229013019.4014719-5-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 65urrea3187fam3shyo8phjr7fm7p335
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: D041340009
X-HE-Tag: 1798507838-52548
X-HE-Meta: U2FsdGVkX1/Lvu8gFF+eLqHlAV2tLKGnWBOixohrhJYl4q128garAcyesEOB5PcnNzfiQv62qTh7DqMpMXEuHgkBuajbrm0DBQrdeEb8Tk1btxQwQbm6cOZdrQFkIvypwH26q3A5KY0mTkcEgT4UE7UUaN042RLCcyGAR/BzH9L9oWRICjptOdi3zO0LrMFqU0A1LFtfnsfzlw7HaDVZkMbXsbMobBcR6Y7UIK5CtMc6Wju/LJFrs/ZVgPrBpWb0oVD8yeh8x6iWSe0VmuhmS0DTcV+eky3e56+99JAO8e0BHjCcYZi6bbkm75gsS0tNIC2Zo9Nj5RBSS0Bya7ekYewpZh1aVIZms33mmJT2+E2NNO8MWhoWK5kLBAd0DTlYO8WMscz/0Sk854HlP97xKfnbmpoYEcvS3CoKHLAW1Qwq3z9ZokIzwfIWVcd3lsGfFXeI5TK/bsL1uwxC2MYEWV+s6gQg46OYjsNrmMomNC21JXdWNDBHDOAAI0xsd3MwW787swIv6jhdzxcY6w2S4LuD0nWrqMTQ2WCkb0bWAn57faOFCTRgi6xt/s8hfTWzqK56M9OnxPh3QsIMZiRRdv2pje5AzWiGu/dwakLroYIlAZIZ2ivb04EKBVNOeKfkor9OEzhRaxAdSJS+tMPnHadTeIZIDsOZ0e+lSq5fJQ5INbbGVENaVTtWMpGvp72g+LjQIO81p5n/A59Dw2DtUlS2cfyQ/ptv81encaZd90vQYDcqYqQJZsBxOXUqOstWmfM3JSB8eBPRsnADoE18JH3v6muAqFIY9HqQXoiixVORpnV2gGVyAnL8VNwdovNjx6ZaZ3KK0Gnw/vXF8aGzjJLCqwsajn/pVgl4ji70Rz6Z6Mil8OVa30mYrJfwsM0yZE3rMr0rQKd9Zx9TBfaMGA2POo4BBrqgpmAyaxe9ipx+znT6OPpMaQa3pEIqh41pAIFQl1Fpe8WhMDAbgac
 Ahbbs+p2
 AWfAbJjf0rEjVysY/1YWjUo5vjAEfoXQMtLz/8Tricnb+a/VfM5yh4Jwlj/ceRnHEfQZkb05Wln2Oaflw8ltGIP895+ptAe/1u4QDJl6xk8uXjAsnEAt5OEcYwl3aOV5S73kY6g99HFOA9fG0t3ipcIgEDweRYcViZcyXeb/8tvETpkOqRaaZmZSorvjnLpdvksdgFbtiXODIds08xb7SMxDFZB5u/xvzL8aSZAdO5ddP7VRaMNHnBr3vMeuBnQpBTPDI2fT1mn+OSQ7VsB5Esd/ICMsRwKaRV4lMf6dfb+zkzFbcpjbIz1ts1zjC5Ktl3RkjGhtVpQ56Z7gZkBQ8PJsW5/eh/GElEgYj51JlbiV95+zErb5NEBx/6OtbGeTTMOztWZFyJXuom1jZmq9p9ufBbGyYVpxzNQMXmDFxjdiwg0w2n8qSI+/RuMX9J7/IQcBOCpw0ZqcW3VQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With on-demand WBINVD in the MWAIT mailbox, a global cache flush can
race with a CPU leaving or joining the online mask before it parks in
MWAIT or after it wakes for bringup. Rather than building a lockless
state machine across INIT/SIPI startup, serialize those narrow windows
with the same mwait_dead_rwsem that global flushers take for read.

Implement the hotplug lock and unlock hooks on x86 using the write side
of mwait_dead_rwsem. During offline, arm deferral when allowed and wait
for the dying CPU to report its mailbox state before dropping the lock,
clearing the request if teardown fails or revoking it safely on timeout.
On bringup, skip the lock entirely when the CPU is not dirty, and leave
DEFER and mwait_dead_stuck untouched on a failed boot so an AP still
parked in MWAIT completes the next flush before it returns, while a hung
AP is marked stuck once a flush times out instead of stalling subsequent
flushes. Because only the MWAIT dead loop reports dirty, other halt
paths leave no stale state behind.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/smpboot.c | 88 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 87 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index e07d2e31a970..41f8b79ad150 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -134,7 +134,9 @@ static DEFINE_PER_CPU_ALIGNED(struct mwait_cpu_dead, mwait_cpu_dead);
  * serializing WBINVD on a big shared LLC plus SMI latency, without hanging
  * forever if a CPU is stuck or gone.
  */
-#define MWAIT_DEAD_TIMEOUT_US	(30 * USEC_PER_SEC)
+#define MWAIT_DEAD_TIMEOUT_US		(30 * USEC_PER_SEC)
+/* Coarse post-timeout poll; avoids hrtimer churn if an AP stays wedged. */
+#define MWAIT_DEAD_STUCK_POLL_MS	20
 
 static DEFINE_STATIC_KEY_FALSE(mwait_wbinvd_supported);
 /*
@@ -1546,6 +1548,90 @@ void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 		up_read(&mwait_dead_rwsem);
 }
 
+bool arch_cpuhp_offline_lock(unsigned int cpu)
+{
+	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+
+	if (!static_branch_unlikely(&mwait_wbinvd_supported))
+		return false;
+	down_write(&mwait_dead_rwsem);
+	if (cpuhp_tasks_frozen ||
+	    READ_ONCE(per_cpu(cache_state_incoherent, cpu))) {
+		up_write(&mwait_dead_rwsem);
+		return false;
+	}
+	WRITE_ONCE(md->status, 0);
+	WRITE_ONCE(per_cpu(mwait_dead_stuck, cpu), false);
+	/* Clear status/stuck before DEFER so it cannot wipe the AP's reply. */
+	smp_store_release(&md->control, CPUDEAD_MWAIT_DEFER);
+	return true;
+}
+
+void arch_cpuhp_offline_unlock(unsigned int cpu, bool dead)
+{
+	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+	unsigned int waited_us = 0;
+	ktime_t start = 0;
+
+	if (!dead) {
+		WRITE_ONCE(md->control, 0);
+		up_write(&mwait_dead_rwsem);
+		return;
+	}
+	/* Pairs with mwait_play_dead_enter() / hlt_play_dead() status store. */
+	while (!smp_load_acquire(&md->status)) {
+		if (waited_us >= MWAIT_DEAD_TIMEOUT_US) {
+			unsigned int ctrl = CPUDEAD_MWAIT_DEFER;
+
+			pr_err_once("CPU%u failed to reach play_dead()\n", cpu);
+			if (try_cmpxchg(&md->control, &ctrl, 0))
+				break;
+			/*
+			 * AP already updated control with IRQs off and is one
+			 * store away from writing status; keep waiting because
+			 * dropping the rwsem early could let a flusher miss a
+			 * DEFER reply if the AP is only delayed by an SMI.
+			 */
+			while (!smp_load_acquire(&md->status))
+				msleep(MWAIT_DEAD_STUCK_POLL_MS);
+			break;
+		}
+		if (waited_us < USEC_PER_MSEC) {
+			/* AP is already in play_dead_common(); avoid sleep. */
+			udelay(1);
+			waited_us++;
+		} else {
+			mwait_dead_wait_step(&start, &waited_us);
+		}
+	}
+	up_write(&mwait_dead_rwsem);
+}
+
+bool arch_cpuhp_online_lock(unsigned int cpu)
+{
+	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+
+	if (!static_branch_unlikely(&mwait_wbinvd_supported) ||
+	    READ_ONCE(md->status) != CPUDEAD_MWAIT_DEFER)
+		return false;
+	down_write(&mwait_dead_rwsem);
+	if (READ_ONCE(md->status) != CPUDEAD_MWAIT_DEFER) {
+		up_write(&mwait_dead_rwsem);
+		return false;
+	}
+	return true;
+}
+
+void arch_cpuhp_online_unlock(unsigned int cpu)
+{
+	/*
+	 * On a failed boot before ap_starting(), leave DEFER and
+	 * mwait_dead_stuck intact so an AP still parked in MWAIT completes the
+	 * next flush, while a hung AP is marked stuck once a flush times out.
+	 */
+	up_write(&mwait_dead_rwsem);
+}
+
 /* Called only once intel_idle registers (Intel-only, always mwait_play_dead). */
 void __init smp_mwait_wbinvd_init(void)
 {
-- 
2.98.0.rc2.307.g244b56dba8-goog


