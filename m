Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 963E5606A69C
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3S1exzD
Received: by kanga.kvack.org (Postfix)
	id 145A66B05BC; Mon, 28 Dec 2026 20:30:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11CFA6B05BD; Mon, 28 Dec 2026 20:30:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED7FB6B05BE; Mon, 28 Dec 2026 20:30:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5F7446B05BC
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7F5AB1206CA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:53 +0000 (UTC)
X-FDA: 85595291586.04.A4D0618
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id E0AAC1C0016
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:51 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o3S1exzD;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507852;
	b=MogMGAKlhZGNbIGoAD+1UT9quKaE5rUul62SQQMBUNBGZwALyPQpESEgV9RxtMhe/1tycy
	sZvpw/h+VZeKLHGSsP7OeOnO9CFz/R9zwY0rFNI57PeZfFfzzOtKsfQ38i+ApYGERSqLTZ
	0MFyfeCP951dQ1O24f5l0cEwi+ulojw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IZ2cdcQE5c4qGa8d+uYVOo6uBPa++QUePSeoA/X4IQk=;
	b=2PAe2Dc5u96ZjnLXsCX6DMzYZ5eriWkDBuiT8N5ivMFhVNdYyi8f2g9aw1YhkBJwXm9SPO
	uaTQdhRr55wHh9+8qBLC52EshrwVIdO+kugLNIWc3h20KJsPl6E6hYsmjr3FwPkfO++fL4
	smUX2dVP/2JT+96PIfUmzmDHaJ1EVoA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o3S1exzD;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EDD443FE3;
	Tue, 29 Dec 2026 01:30:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161A01F000DE;
	Tue, 29 Dec 2026 01:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507851;
	bh=IZ2cdcQE5c4qGa8d+uYVOo6uBPa++QUePSeoA/X4IQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o3S1exzD+Gi8rEAEKTK/MVmrGGDgMYTVO8Yhfv8WkzmZSK/LgtHe0SusHhc2c0P9t
	 SxrYPfnpIpqmBSDFJSqsto7vNwyFndHnZyezIDV0xLKjdCBdFYObvVO6vJVy9ymV0d
	 Y9iaZQeYxfWmEjPYNfdd01FA91uZ5opKlzxag/FHSj0Cz1BtKCXKqwsqhpVyTJ5wRi
	 b5xEUpMVFHuF6KPujsAlXdePz/Zu7tPpAa4zH8anMEhLkVsuskMcsfh4wLYrHjLqGO
	 kQvcz8cGW+Y42vAcSOluVhUiQJ81HoTOvSzrAsIUNL9DLMVc7FUDUOoxGsQdo0tVDn
	 7Pgz47kmDrJmw==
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
Subject: [PATCH v3 08/19] x86/smp, acpi: Flush or clear deferred WBINVD on CPU hot-unplug
Date: Mon, 28 Dec 2026 20:30:08 -0500
Message-ID: <20261229013019.4014719-9-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E0AAC1C0016
X-Rspam-User:
X-Stat-Signature: 7d9t56s3811ajd1f6akped3g5ws9phyd
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507851-652895
X-HE-Meta: U2FsdGVkX1/kHsbNsn2nG1DN9AJXSXbR26AugdaweDRk8uCjvjVZFLmk/ANvSpw4RmyjX/Vdkc6RqgkS4+lfDMKGtFWSe81nplm4HzRvjaV4sUILMRCW43PwlZ0+qqAjeXk4K3E/u6g2OTDZfFA0W70dmBXXKjo2XNlgfBzFDroJpgQ3Ne+gPaeXpnNbtInyH5EuNik5pb0QwpcmDh3ksNvd+3MF9Cu1odrRqF3WKwPLDspz6O/T2k02Rtf0CrUXvtMzQ2zWGF2mr496Rct3XVnWfdVIksqpXFVxGxPhIWhbwccJ62Vb8aKAj0E9rWQHlN+RcCGR3Zw2ZUDSlHFbHuIkx9yH8AOqHMJQo6RuwW/f/KQGLKTmZ123PYmXDnrHtZ7IxnGdk3RWgHPaGW03/keanLL7A7xrOBDsGD19IkiJ234dICtgyVHOiEC8VhqDHTHmoffJHZx7N22ykCOlKfjXfq9/JmndF78Z5mt8gouj2l1T6hLEkAgD+9BROjgof2PHyO+WaYuXnnIeJB60gpbrPoAvaYL5N35peb1lUA4OvXGEH2TxpmHFSV2U5noyGrLxsIvDYLD8iMDG5Wm95jEfIurFpqJ0vQ/TpnfOWWIarx+b2noTuXdvrzz1hL3jIvfipDvhSZZu6ROlKi0Oq7uaeNmx4HDHrWWhhUkqxSdHb+3eVlGLOmb5Qp8qlY1tmA5gK/Dc0WMKCsq50pZeH2YwRszcP1j4sq5PllmNQEK3By+oo01YH7A6nfzGJSmrJHOrISViV9B5Mtt/6woOJcGdsehXRAE3GxegFPDSuPTzfo8OGQEroBFKq58BRUGf1f5yUOlZgaoPG/ozWlnh/RIMI+K4mOi0f9R93DaFbLNEJMshuz26Lo99NEQ9ilqJHrY4m1jhwEe+plNLv84bRFPR7/rLi/sxnyeoN7ND4qRbFGrD/rzv6I7q1Ma2plEvu+WRhZ8rM0mqtdcXHww
 hp6ylM+T
 7yYs9kTwOed/5dEHOJdTqlvAIurWZRRp62hGUiH2gTClh79VBd10vVcvbTn4yWlfDD1lcC15dGJWBpFfVf2ZsZLW3NVIc1vURmb1qgL/zSWQ2rioTt5w8qayUduYe84GEpHzIIrA5EixB4/1lMsww0oGqNE2o3DMk6IUehJBhk6SVFZBuBCduMYJCSbuO1EXpOyAcsLyfbIY/rGpRqFt0UQYxOWspDM6WoSy3pfjxOs9aGY+60f/4MvZHECYLeKT4LNdsUR+asbyGNKssGwB8lfLwaQzn4b/tIj0zdN4gpziipsrw1UQjtAgGFKzSdxk2m8QRI36n41fFy/jp7eTskRdtV3LmSafrXkj+b3CYQY+CMv5zQUSuacDkYonCIwAraZ0usrcxB+5Nc98nObSpFXvHuBVmaVtcFunFiUyG9bRs4miv8a9D0en0rOBvmLk3bX8/OacoEFVgudCktrUw0Sg9DQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an offline x86 CPU defers WBINVD inside mwait_play_dead(), its
private caches stay dirty until it comes back online or a global flush
wakes it. Physical CPU hot-unplug breaks that assumption in two ways:
ejecting an offline CPU can drop dirty lines before firmware powers it
down, and a surprise-removed or unmapped CPU can no longer answer a
flush wake, leaving stale deferred state in its mailbox to stall future
flushes or linger when a hot-added CPU later reuses that slot.

Add weak arch_cpuhp_offline_deferred(), arch_cpuhp_offline_flush(), and
arch_cpuhp_offline_clear() hooks, with x86 implementations serialized
by mwait_dead_rwsem, so generic ACPI code can handle both cases without
calling into x86 SMP directly and can skip AML _STA evaluation when
deferred flushing is inactive. Clear the mailbox when unmapping a
hot-unplugged APIC as well so a newly added CPU never inherits stale
state.

On ACPI processor detach, refresh _STA unconditionally because
hot-remove, trim, and eject retries after a failed or incomplete _EJ0
can otherwise leave device->status stale. Flush whenever _STA fails or
reports the device present or enabled (a logged timeout cannot abort
_EJ0 because detach cannot fail, and leaving the mailbox intact avoids
racing with a delayed CPU while the stuck flag prevents later flushes
from re-waiting). When the target CPU is deferred and not stuck, flush
all deferred offline CPUs together under one timeout so multi-CPU
container eject does not serialize wakeups or multiply the timeout
across CPUs. That can also wake unrelated deferred offline CPUs on a
single-CPU or single-socket eject (already-stuck CPUs are still
skipped), which is acceptable because bare-metal physical CPU hot-unplug
is rare (hypervisors are excluded) and this avoids adding a subtree
pre-detach pass and cpumask allocation in the ACPI scan core. Clear the
mailbox on detach only when _STA succeeds and reports the device both
absent and disabled.

Gate the detach work on CONFIG_HOTPLUG_CPU rather than
CONFIG_ACPI_HOTPLUG_CPU, and provide a matching post-eject clear when
CONFIG_ACPI_HOTPLUG_CPU is disabled, so eject still flushes before _EJ0
and clears the mailbox afterward when ACPI processor driver support is
disabled while intel_idle is enabled. Because deferred WBINVD stays
behind a disabled static key until a later patch, this causes no
behavior change on its own or on platforms without deferred WBINVD.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/cpu/topology.c |  1 +
 arch/x86/kernel/smpboot.c      | 41 +++++++++++++++++++++++++++
 drivers/acpi/acpi_processor.c  | 52 ++++++++++++++++++++++++++++++++--
 include/linux/cpuhotplug.h     | 21 ++++++++++++++
 kernel/cpu.c                   |  3 ++
 5 files changed, 116 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/topology.c b/arch/x86/kernel/cpu/topology.c
index 68337da5aa09..ab7d4bc5d8b8 100644
--- a/arch/x86/kernel/cpu/topology.c
+++ b/arch/x86/kernel/cpu/topology.c
@@ -401,6 +401,7 @@ void topology_hotunplug_apic(unsigned int cpu)
 	if (apic_id == BAD_APICID)
 		return;
 
+	arch_cpuhp_offline_clear(cpu);
 	per_cpu(x86_cpu_to_apicid, cpu) = BAD_APICID;
 	clear_bit(apic_id, phys_cpu_present_map);
 	set_cpu_present(cpu, false);
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index e93a967f42c7..6a935186c6a5 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -1536,6 +1536,47 @@ static int __smp_wbinvd_mwait_play_dead(const struct cpumask *mask)
 	return mwait_dead_wait_wbinvd(mask);
 }
 
+bool arch_cpuhp_offline_deferred(void)
+{
+	return static_branch_unlikely(&mwait_wbinvd_supported);
+}
+
+void arch_cpuhp_offline_flush(unsigned int cpu)
+{
+	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+
+	if (!static_branch_unlikely(&mwait_wbinvd_supported))
+		return;
+	down_read(&mwait_dead_rwsem);
+	if (cpu_present(cpu) && !cpu_online(cpu)) {
+		/*
+		 * Pairs with smp_store_release() in mwait_play_dead() so
+		 * WBINVD completes before _EJ0 when already WAIT. Flush all
+		 * deferred CPUs under one timeout so container eject does not
+		 * serialize wakeups or multiply the timeout.
+		 */
+		if (smp_load_acquire(&md->status) == CPUDEAD_MWAIT_DEFER &&
+		    !READ_ONCE(per_cpu(mwait_dead_stuck, cpu))) {
+			__smp_wbinvd_mwait_play_dead(NULL);
+		}
+	}
+	up_read(&mwait_dead_rwsem);
+}
+
+void arch_cpuhp_offline_clear(unsigned int cpu)
+{
+	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+
+	if (!static_branch_unlikely(&mwait_wbinvd_supported))
+		return;
+	/* Exclude concurrent flushers and hotplug while zeroing the mailbox. */
+	down_write(&mwait_dead_rwsem);
+	WRITE_ONCE(md->status, 0);
+	WRITE_ONCE(md->control, 0);
+	WRITE_ONCE(per_cpu(mwait_dead_stuck, cpu), false);
+	up_write(&mwait_dead_rwsem);
+}
+
 void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 				void (*func)(void *), void *info)
 {
diff --git a/drivers/acpi/acpi_processor.c b/drivers/acpi/acpi_processor.c
index 98432e3af1ab..68411e708882 100644
--- a/drivers/acpi/acpi_processor.c
+++ b/drivers/acpi/acpi_processor.c
@@ -471,6 +471,42 @@ static int acpi_processor_add(struct acpi_device *device,
 	return result;
 }
 
+/* Flush deferred offline caches before _EJ0, or clear if already gone. */
+static void acpi_processor_detach(struct acpi_device *device)
+{
+	struct acpi_processor *pr;
+
+	if (!IS_ENABLED(CONFIG_HOTPLUG_CPU) ||
+	    !arch_cpuhp_offline_deferred() || !device ||
+	    !acpi_driver_data(device)) {
+		return;
+	}
+
+	pr = acpi_driver_data(device);
+	if (pr->id >= nr_cpu_ids)
+		return;
+
+	/*
+	 * Re-evaluate _STA unconditionally so an eject retry after a failed or
+	 * incomplete _EJ0 cannot act on stale cached status; treat AML errors
+	 * as potentially live rather than clearing the mailbox.
+	 */
+	if (acpi_bus_get_status(device) ||
+	    acpi_device_is_present(device) ||
+	    acpi_device_is_enabled(device)) {
+		/*
+		 * .detach() is void and runs mid-teardown without rollback, so
+		 * a flush timeout (already logged) cannot abort _EJ0;
+		 * leave the mailbox intact so a delayed AP cannot lose WAIT or
+		 * skip WBINVD (timed-out CPUs are marked stuck so later flushes
+		 * do not re-wait). post_eject clears the slot after _EJ0.
+		 */
+		arch_cpuhp_offline_flush(pr->id);
+	} else {
+		arch_cpuhp_offline_clear(pr->id);
+	}
+}
+
 #ifdef CONFIG_ACPI_HOTPLUG_CPU
 /* Removal */
 static void acpi_processor_post_eject(struct acpi_device *device)
@@ -515,6 +551,19 @@ static void acpi_processor_post_eject(struct acpi_device *device)
 	free_cpumask_var(pr->throttling.shared_cpu_map);
 	kfree(pr);
 }
+#else
+static void acpi_processor_post_eject(struct acpi_device *device)
+{
+	struct acpi_processor *pr;
+
+	if (!IS_ENABLED(CONFIG_HOTPLUG_CPU) || !device ||
+	    !acpi_driver_data(device))
+		return;
+
+	pr = acpi_driver_data(device);
+	if (pr->id < nr_cpu_ids)
+		arch_cpuhp_offline_clear(pr->id);
+}
 #endif /* CONFIG_ACPI_HOTPLUG_CPU */
 
 #ifdef CONFIG_ARCH_MIGHT_HAVE_ACPI_PDC
@@ -640,9 +689,8 @@ static const struct acpi_device_id processor_device_ids[] = {
 static struct acpi_scan_handler processor_handler = {
 	.ids = processor_device_ids,
 	.attach = acpi_processor_add,
-#ifdef CONFIG_ACPI_HOTPLUG_CPU
+	.detach = acpi_processor_detach,
 	.post_eject = acpi_processor_post_eject,
-#endif
 	.hotplug = {
 		.enabled = true,
 	},
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 5b77f3d21874..450f056ad4bb 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -534,4 +534,25 @@ void arch_cpuhp_offline_unlock(unsigned int cpu, bool dead);
 bool arch_cpuhp_online_lock(unsigned int cpu);
 void arch_cpuhp_online_unlock(unsigned int cpu);
 
+/*
+ * Optional architecture hooks for physical CPU hot-unplug. Both run in
+ * sleepable context under the device/firmware hotplug locks (without
+ * necessarily holding cpu_hotplug_lock), though arch_cpuhp_offline_clear()
+ * may also run under cpu_add_remove_lock and cpu_hotplug_lock (write), so
+ * any lock taken must nest below cpu_hotplug_lock.
+ *
+ * arch_cpuhp_offline_deferred() reports whether the architecture may hold
+ * deferred offline cache state, so callers can skip work such as AML _STA
+ * evaluation when inactive. arch_cpuhp_offline_flush() drains deferred
+ * offline cache state for @cpu before eject/power-off; it may flush other
+ * offline CPUs together under a single timeout (e.g., during container
+ * eject) and leaves timed-out mailboxes intact so a delayed CPU cannot
+ * lose its state. arch_cpuhp_offline_clear() discards stale deferred state
+ * for a CPU that is already gone or being unmapped without trying to wake
+ * it.
+ */
+bool arch_cpuhp_offline_deferred(void);
+void arch_cpuhp_offline_flush(unsigned int cpu);
+void arch_cpuhp_offline_clear(unsigned int cpu);
+
 #endif
diff --git a/kernel/cpu.c b/kernel/cpu.c
index 2126d3f4f9ef..7baee51a4c7d 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -465,6 +465,9 @@ bool __weak arch_cpuhp_offline_lock(unsigned int cpu) { return false; }
 void __weak arch_cpuhp_offline_unlock(unsigned int cpu, bool dead) { }
 bool __weak arch_cpuhp_online_lock(unsigned int cpu) { return false; }
 void __weak arch_cpuhp_online_unlock(unsigned int cpu) { }
+bool __weak arch_cpuhp_offline_deferred(void) { return false; }
+void __weak arch_cpuhp_offline_flush(unsigned int cpu) { }
+void __weak arch_cpuhp_offline_clear(unsigned int cpu) { }
 
 /*
  * The following two APIs (cpu_maps_update_begin/done) must be used when
-- 
2.98.0.rc2.307.g244b56dba8-goog


