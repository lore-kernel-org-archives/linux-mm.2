Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23E86606A685
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxG3Pce2
Received: by kanga.kvack.org (Postfix)
	id 7ACC46B05B4; Mon, 28 Dec 2026 20:30:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75CCB6B05B6; Mon, 28 Dec 2026 20:30:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6269A6B05B7; Mon, 28 Dec 2026 20:30:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1C8AC6B05B4
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:38 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5B28D80319
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:37 +0000 (UTC)
X-FDA: 85595290914.06.9652FBA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id AA4BBC0005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:35 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NxG3Pce2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507835;
	b=3boJ9dxdARP51VNr/dnkg/4ic8XtUFXpEwYF3Z05hrMJLm2Z4AduU5dvmnr/IHrU7md+6/
	p6+61Rlqe7v1EcgdRmBuUN5TpX/WTghOkcHEkfHAnIsVxu7Q0DuS2GLGVzOQKnpSjXN8ik
	srQdbn5ZY9uDQZ6V9XnRgU8WeBOgqLA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i32c0122rMnERa1ln3DFm4oqEPdmtRfWmg3gUnFF4QU=;
	b=bPCjHmH7j5KFaucSQLto0d4sly49YvzQDmlOeAbplehVLSiwj0zfebn/YAA1sByJvk+Eds
	/r6whioHcofoI96soTc6nMmkHfq6Jk9vn3LVEi5j9+08d8geSJio7n3v5Uu5wtng+AgBO1
	E3avHVzONh8fdQJXxsOSk3lINhITd3Y=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NxG3Pce2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02DD740848;
	Tue, 29 Dec 2026 01:30:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54171F00AEC;
	Tue, 29 Dec 2026 01:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507834;
	bh=i32c0122rMnERa1ln3DFm4oqEPdmtRfWmg3gUnFF4QU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NxG3Pce2T+2xoGUUf5SCcfjN5UnmYxj7bnpnL81V1tRhqHBxwlWV7bwer8mI3ujEu
	 ATScLKbi28m0bJ7Hb3JU5xatu/6XMY24ZdmIfID5JB9kqd2kyHPM/2LDb8VGWKrEsR
	 0yf34slJjGz9lgty64A2MmblFYSeYQxNBI4DrJYCNUr8gYRtf22EMBhYIM2T8b5uDA
	 RH5+1SgTwAIaiXV1FO0fINBlf1fIGlMABLSOqkFbhk9QuoGune6lnHZQP+ns+9yPH1
	 bxW7yb+Vy+5h7jTtvjI5DJPnHGrDBwfi7HiwRW+8GxbSJqNXf6veZY1e4bhu1OaX09
	 Y+Gn880UFBQPw==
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
Subject: [PATCH v3 03/19] cpu/hotplug: Add arch hooks around offline and online transitions
Date: Mon, 28 Dec 2026 20:30:03 -0500
Message-ID: <20261229013019.4014719-4-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: AA4BBC0005
X-Stat-Signature: txdaoh1gfsmqdkurwi4s7hqa4p96yks4
X-Rspam-User:
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798507835-257147
X-HE-Meta: U2FsdGVkX1/OS5NsxWkw6RlmVTGjHG3zCSmIMqv40Dv4H6+p57vKQJe40fhBLtUP3FNUOBkxhiJSxDQNfFNk7m7rL5/yLYC1vLSBeIC6gmLzbg0+XMFMzjy0KNGp7HhHKauwEoIwV55st+BHLj7IOaoSfwmviCg+J4Mv7Mehfdj+ZMTkv260s29NIy9I3S6/W+iKqr8oDxQQEQpFjQdGk2iF85GhUGQH9f1rG4uR/YYEX+U2KMwofd2r+FwqlUjuBYQwuVfHV/jWWqQB3LU+E2p+3pHlqJPt639PrAVGyMOKqKDAVdab6QNVrycEguDhZPTcjniHjH8qOTwr+kCnI3DuQbwNBDd98hCAzPgmoZenzTt8d4XirfEMhfn/wM4R4i6zHewyWbplYkXENArI9U2aDgyZ0G2m63AGinEbSHQng/FLlRBbzuajwuA7OvAbrZ678+3M4PG2Ai0ulLhkDjgO8Ma7B15IZUzivhNXRYQAOzhbdzVkFeSvuCM9nd0KscDmfUY/TPq2FlgL0pjlbfKRiBsRTrpJqmISz0O/FgQsIGthcyCBUbt+Dtmnk/yFb5OUl5Fk5GIWR+DO2HOb39eCCvh+jC+Pk8DIP2pCY9W68k70U/Q1GNv3rn8ikrcSVipitPWKIcAbaK2QwPRccCJgAEm/fM3SW8ElZbjOUqYsQWFM5G6RHH8EcyHPB5LF9dLYh7iuGZGa5r2NMjV+dCFfUfsdwb11SteE2yn9RKo+VF7A1PLoJVqQRkSHB/wHFLtH+y7yPFi4tC0Oz7o1NqE4czN7Q94Uwvv0MaRgXpY1eTmHKbELG4H+lmlM3e90w4aKle+O9z/Z995mXJQdYBG5HS4m5NUft12KTg3wiaOY1lSyXG3WJh+qh+iUQQGhrgDQ6Pk9jR56W05cHhgIytm3AZ31fzq30MkEezSQvHQ1fch4ojlZ2eVFbFSuKCv24xOujuvz9kRG+gOOJr2
 E+mVbOW9
 hrjGovcgHf7eSCwuikjrO+fKgQ3kW0CZO8GEvGDx0Fzifsih+66xuk1TkSaqDGvSRgAh2Joxmoz06w0wsn7jDxnGq4Quoc4AogqcItwZ8+pdH01BRAZuOGetWpU3xoqYldLeIqBZLN8rvLvTqbVghFNYJBbdgnZ6s5AOXQHiyFW1fAcO714DJUYAIgDJsq4f9CgEO1Mpc0+OPuz+s0vz/HeM9RafxA8oGXyRqMLOp3/hBTLdiXgbdfzAR4qUtz067XinpPISobqL0EZ5dIOCL/WtzfomtJaNhWmjpWSB1moghTJ3jkReJ8ur+fuyHRfpLbpYG4b3YFjRkgQc+p8ay8++O2ksSFtGK9enA4O29BIXNZ9qZF0GTlznPuSjLH50sS801rR1RxQbEiv61/dcYk6TNJU8yRnDWKQPffU7QvYL10hPGyXAYdKFENOHSIU921ghx0LPEFKECqofb9WA76akpPQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Deferring WBINVD on offline x86 CPUs leaves a race against global cache
flushes while a CPU is mid-transition, after leaving or before joining
the online mask and outside the parked MWAIT loop. Architectures need a
way to serialize those narrow windows against concurrent flushers
without holding a lock across unrelated startup callbacks.

Add weak offline and online lock and unlock hooks around CPU teardown
and single-phase bringup, leaving them as no-ops unless an architecture
overrides them. Both lock hooks return true only when a lock was taken,
and their matching unlock hook is called strictly once, tracking the
online lock state in struct cpuhp_cpu_state so early unlock after
bringup and fallback unlock on early failure never double-unlock.

On teardown, the hooks bracket the transition from before stopping the
CPU through completion or rollback on failure. On single-phase bringup,
they start just before kicking the AP and release once it is safely
online or if startup fails early. Two-phase bringup stopping at
CPUHP_BP_KICK_AP, such as boot-time parallel bringup or manual stepping
under CONFIG_CPU_HOTPLUG_STATE_CONTROL, skips the online lock so it is
never held across separate bringup calls. Document the locking and sleep
contract alongside the hook declarations.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 include/linux/cpuhotplug.h | 18 ++++++++++++
 kernel/cpu.c               | 57 ++++++++++++++++++++++++++++++++++----
 2 files changed, 70 insertions(+), 5 deletions(-)

diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..5b77f3d21874 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -516,4 +516,22 @@ static inline void cpuhp_ap_report_dead(void) { }
 static inline void arch_cpuhp_cleanup_dead_cpu(unsigned int cpu) { }
 #endif
 
+/*
+ * Optional architecture hooks bracketing CPU teardown and single-phase
+ * bringup (target >= CPUHP_BRINGUP_CPU). All four run under
+ * cpu_add_remove_lock and cpu_hotplug_lock (write); the bracketed regions
+ * sleep and acquire sparse_irq_lock, so any lock taken must be sleepable
+ * and ordered between cpu_hotplug_lock and sparse_irq_lock.
+ *
+ * Each *_lock() hook returns true only when it acquired a lock, in which
+ * case its matching *_unlock() hook is called exactly once (with @dead
+ * true after teardown completed and false on rollback). Two-phase bringup
+ * stopping at CPUHP_BP_KICK_AP (such as boot-time parallel bringup or
+ * CONFIG_CPU_HOTPLUG_STATE_CONTROL) skips arch_cpuhp_online_lock().
+ */
+bool arch_cpuhp_offline_lock(unsigned int cpu);
+void arch_cpuhp_offline_unlock(unsigned int cpu, bool dead);
+bool arch_cpuhp_online_lock(unsigned int cpu);
+void arch_cpuhp_online_unlock(unsigned int cpu);
+
 #endif
diff --git a/kernel/cpu.c b/kernel/cpu.c
index cb08b1784f54..2126d3f4f9ef 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -54,6 +54,7 @@
  * @rollback:	Perform a rollback
  * @single:	Single callback invocation
  * @bringup:	Single callback bringup or teardown selector
+ * @arch_online_locked:	arch_cpuhp_online_lock() is currently held
  * @node:	Remote CPU node; for multi-instance, do a
  *		single entry callback for install/remove
  * @last:	For multi-instance rollback, remember how far we got
@@ -73,6 +74,7 @@ struct cpuhp_cpu_state {
 	bool			rollback;
 	bool			single;
 	bool			bringup;
+	bool			arch_online_locked;
 	struct hlist_node	*node;
 	struct hlist_node	*last;
 	enum cpuhp_state	cb_state;
@@ -459,6 +461,11 @@ static DEFINE_MUTEX(cpu_add_remove_lock);
 bool cpuhp_tasks_frozen;
 EXPORT_SYMBOL_GPL(cpuhp_tasks_frozen);
 
+bool __weak arch_cpuhp_offline_lock(unsigned int cpu) { return false; }
+void __weak arch_cpuhp_offline_unlock(unsigned int cpu, bool dead) { }
+bool __weak arch_cpuhp_online_lock(unsigned int cpu) { return false; }
+void __weak arch_cpuhp_online_unlock(unsigned int cpu) { }
+
 /*
  * The following two APIs (cpu_maps_update_begin/done) must be used when
  * attempting to serialize the updates to cpu_online_mask & cpu_present_mask.
@@ -819,6 +826,15 @@ static int bringup_wait_for_ap_online(unsigned int cpu)
 	return 0;
 }
 
+static inline void cpuhp_arch_online_unlock(unsigned int cpu,
+					    struct cpuhp_cpu_state *st)
+{
+	if (st->arch_online_locked) {
+		st->arch_online_locked = false;
+		arch_cpuhp_online_unlock(cpu);
+	}
+}
+
 #ifdef CONFIG_HOTPLUG_SPLIT_STARTUP
 static int cpuhp_kick_ap_alive(unsigned int cpu)
 {
@@ -849,6 +865,7 @@ static int cpuhp_bringup_ap(unsigned int cpu)
 		goto out_unlock;
 
 	irq_unlock_sparse();
+	cpuhp_arch_online_unlock(cpu, st);
 
 	if (st->target <= CPUHP_AP_ONLINE_IDLE)
 		return 0;
@@ -857,6 +874,7 @@ static int cpuhp_bringup_ap(unsigned int cpu)
 
 out_unlock:
 	irq_unlock_sparse();
+	cpuhp_arch_online_unlock(cpu, st);
 	return ret;
 }
 #else
@@ -893,6 +911,7 @@ static int bringup_cpu(unsigned int cpu)
 		goto out_unlock;
 
 	irq_unlock_sparse();
+	cpuhp_arch_online_unlock(cpu, st);
 
 	if (st->target <= CPUHP_AP_ONLINE_IDLE)
 		return 0;
@@ -901,6 +920,7 @@ static int bringup_cpu(unsigned int cpu)
 
 out_unlock:
 	irq_unlock_sparse();
+	cpuhp_arch_online_unlock(cpu, st);
 	return ret;
 }
 #endif
@@ -988,12 +1008,33 @@ static int __cpuhp_invoke_callback_range(bool bringup,
 	return ret;
 }
 
-static inline int cpuhp_invoke_callback_range(bool bringup,
-					      unsigned int cpu,
-					      struct cpuhp_cpu_state *st,
-					      enum cpuhp_state target)
+static int cpuhp_invoke_callback_range(bool bringup,
+				       unsigned int cpu,
+				       struct cpuhp_cpu_state *st,
+				       enum cpuhp_state target)
 {
-	return __cpuhp_invoke_callback_range(bringup, cpu, st, target, false);
+	enum cpuhp_state kick = IS_ENABLED(CONFIG_HOTPLUG_SPLIT_STARTUP) ?
+				CPUHP_BP_KICK_AP : CPUHP_BRINGUP_CPU;
+	int ret;
+
+	/*
+	 * Skip two-phase bringup that stops at CPUHP_BP_KICK_AP (boot-time
+	 * parallel bringup or CONFIG_CPU_HOTPLUG_STATE_CONTROL) so the arch
+	 * lock is never held across separate cpu_up() calls.
+	 */
+	if (!bringup || st->state >= kick || target < CPUHP_BRINGUP_CPU)
+		return __cpuhp_invoke_callback_range(bringup, cpu, st, target,
+						     false);
+
+	ret = __cpuhp_invoke_callback_range(true, cpu, st, kick - 1, false);
+	if (!ret) {
+		st->arch_online_locked = arch_cpuhp_online_lock(cpu);
+		ret = __cpuhp_invoke_callback_range(true, cpu, st, target,
+						    false);
+		/* Also unlocks if kick or bringup exited before unlocking. */
+		cpuhp_arch_online_unlock(cpu, st);
+	}
+	return ret;
 }
 
 static inline void cpuhp_invoke_callback_range_nofail(bool bringup,
@@ -1302,10 +1343,12 @@ static int take_cpu_down(void *_param)
 static int takedown_cpu(unsigned int cpu)
 {
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
+	bool arch_locked;
 	int err;
 
 	/* Park the smpboot threads */
 	kthread_park(st->thread);
+	arch_locked = arch_cpuhp_offline_lock(cpu);
 
 	/*
 	 * Prevent irq alloc/free while the dying cpu reorganizes the
@@ -1317,6 +1360,8 @@ static int takedown_cpu(unsigned int cpu)
 	if (err) {
 		/* CPU refused to die */
 		irq_unlock_sparse();
+		if (arch_locked)
+			arch_cpuhp_offline_unlock(cpu, false);
 		/* Unpark the hotplug thread so we can rollback there */
 		kthread_unpark(st->thread);
 		return err;
@@ -1341,6 +1386,8 @@ static int takedown_cpu(unsigned int cpu)
 	__cpu_die(cpu);
 
 	cpuhp_bp_sync_dead(cpu);
+	if (arch_locked)
+		arch_cpuhp_offline_unlock(cpu, true);
 
 	lockdep_cleanup_dead_cpu(cpu, idle_thread_get(cpu));
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


