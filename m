Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B553A606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbq4dZDm
Received: by kanga.kvack.org (Postfix)
	id 82B546B05C1; Mon, 28 Dec 2026 20:31:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D3BB6B05C2; Mon, 28 Dec 2026 20:31:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C23A6B05C3; Mon, 28 Dec 2026 20:31:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3E9E46B05C1
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:31:07 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AD3F1160771
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:06 +0000 (UTC)
X-FDA: 85595292132.05.18B098E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 145B9A0008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kbq4dZDm;
	spf=pass (imf15.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507865;
	b=JD7N7Yw5gnlGv1zI+WcTdsDOFyJcfyy4xyJkZ7Bv6RqhMUtt723rmr4ULs4Cwp5qX/X11A
	S773+bCNtw3qqsIabQUEViyTG5osKGh1kY0oGP/FYqnTNjs54GFKgfxz6f48NZTHOTM+Fz
	uyTFVmH8BNSHM+X1NlgT12X6OEPNj6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507865;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q2rrj9ZGWqOnfUTKmHgcuCQ0wtdKOwVRb5P4m4qxVUo=;
	b=iACnx5idqqMpggC0xzkjrtFwIlryTYoYR0EuRL/j/8vztPfifT0v4u2ySfktdIqA4tajvj
	HC0QJ8/l8+5b+ZHc2yipPgLba89/HF9dqNgksqKp5TbCGWJhl9drkGMgCxgKwyNBKf6fu5
	yJiWPDWjit5YqR4I6OBFICILudLHvqI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kbq4dZDm;
	spf=pass (imf15.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A02A461472;
	Tue, 29 Dec 2026 01:31:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D421F000DD;
	Tue, 29 Dec 2026 01:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507864;
	bh=q2rrj9ZGWqOnfUTKmHgcuCQ0wtdKOwVRb5P4m4qxVUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kbq4dZDmbSyo2fcBLPClzPC+HEIqNqISibOcYmcYtYL58QsnI/ujbk3wMhpJKPls2
	 a+OUmIRoVf29Dh2L04stTxOYTXI0qXbXk19OGDaWZFBAXXHPDlW2nFdt7sInfuQ2MS
	 GtqTR6I3/tdRW4MCk8U7oGAbyOz/ow3mCf1WTp21jlheX3WmyIuKnKESQjY6bKZFGV
	 nxattk6QZT5LHEb2r45GqGs6uIgKZZp4m5r4P/2qzMLrc5aSwK+8fBf/K1NCH5F144
	 v3k6HdJNn7YRfth4tR9A1lHuANn7HM2B8MTVNJ32KRqeIC2ejvsWEg5SqankbzLSxU
	 WDIX1GK2iq/1w==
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
Subject: [PATCH v3 12/19] intel_idle, x86/smp: Defer WBINVD in mwait_play_dead() until requested
Date: Mon, 28 Dec 2026 20:30:12 -0500
Message-ID: <20261229013019.4014719-13-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 145B9A0008
X-Rspam-User:
X-Stat-Signature: 5joms7seijntofr6bieapy4kn5dro8px
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507864-21826
X-HE-Meta: U2FsdGVkX19/0kvG9oag/r9YLDSw4auQxVv15eGCi6H1cui4wIc9jtjBDEAXFnA860lkCu6THGAhKns99tVTTemjm7D3j3Op8JfuoPayQIOISmsoL4973SGazHKsp73NvNznfSi4hVnWkXkx8hEuWseRe/bHvNmpJ/ZU7E3x7sv0Ym5v7lVBi9vlC2jyshHOin6Ac+f5doES2hm2h1zrMMptD3Bs7JDfjecHpX9Y1kl6csxlZWQwd7G2FghdE2+BgbSWwOl6tz0sx4TZg42v9k8qNNSQ7LMwoSmNSM8KRZ05G6GzX2jTtxrxCZj2NRVHcNQ9KYsF4uRstvN9EMj0/q8tlNGbdnsl5+nWSCzrg6J0BeVptF3logsu8fLfgMcIp1ldTtop/q8VTUly7AbrxOxGlLdWQKvpTwkAyigO9Aq7XIZ3qwYs0RFTgLP96/b2eqNaJwiWbpPzVHrdHNZgR7tGWW68F2oju4CXi0PNeOtB1LE4TTQ7iNsBCcAMyMraiquhObbUfQ/x6pE2Z/lBacHmv4xrJZ+5Q1CuSoYAEaHqYud3CeFIKaBpTeRC07N+TNlnWWJLuP0LHVFyzD6EuQT+nuB8VjD+pcusW3EGgbB9/R+ECc99rr2qqdk76XWs8I05aH9QanSBhjkQWE1Kk01YLz8SzZ0a56dYaEeH1WP9DHvbjq1MMVa29BRJg8mQerycCzNkF2KQ144Mk/fkZVyVAr5p9geBBlP/GMwUtTiY9XUEV/AoD2FrvXj0hLG3RADEPDVni+lRSodmufODE8RRJ+MzRmpefOQu5skMePqB16CisXugHN8fBWzToB8QiFYOhxqAykkh7rwRsx7VjcAWONHVhyqemRr+pff7uYC0U4FmUk2RGff4ToOKgO0N1jfSe5uHbfSLlrwHff5zOp8l7lMA9opsMO9tN1Uol9TU0/F1rrK/U+Yea+ejjNvoCOgEXCwv67FsXP+axfu
 SBwGkPOk
 8dcPphlR610If4oHxuzQfH+TtVZe9+hy1ZnbdwAz64SVu+x8KgoIOi8Vx2vWePrTcwlGM6Wu7GwV60fz2/ZKaKBDJ+kVywD4F3yumgZ+9I4qbi1f4zQ+dwDReggYE9Gm3+uy7mj1lgYieSZrhLzT5R+7tQnhnxrMcEFjWT/SK+UydNpQK+Z1WHx5zW9p3AVL5Dda2bBw5t8OKBTF4XDy0HI/Qt1mFm7m6oShCmgl+Ypbc3ua9ewat+SiKekn4e0P0a/q0pMFvXLkPd1YiMMFDP/0I9gBJ72M6MEJ5iKAUQfCIzT3YR70duz0X12/g5YX6MVX+3QOXldQDDTGfyreTdMA1EthTHeQJXeoGOZIlZGLUF3AZF9WwGV0VCr10zJsh9JptiocAQhnm0cfIr681O5cLH7+ee443QZWblKa/29BFOFH+QsKns3Mk3pnY2UHVXfl4IIxNfH5sNqmCwm1/fP2xqIjJFTisdlDpVox42wZDpuAy8T+Cn4j0wpfQQGe7hgro
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a logical CPU goes offline via mwait_play_dead(), it executes
WBINVD before entering the MWAIT loop. On processors with large shared
last-level caches (such as Intel Xeon 6985P-C with 504 MB L3 per
socket), each WBINVD flushes and invalidates the entire socket's shared
caches and stalls the physical core (including any online SMT sibling
on that core) for tens of milliseconds.

Simply skipping WBINVD based on the MWAIT C-state hint does not
guarantee that an offline core flushed its private caches. MWAIT only
takes a model-specific hint, not a required target state: hardware can
auto-demote the request to C1 (observed on Xeon 6985P-C with default C1
auto-demotion enabled), and the offline path can also pick states
disabled by ACPI or module-scoped states that are not entered alone.

While a C1-parked core remains coherent for normal CPU accesses, any
unflushed dirty lines can break callers that rely on WBINVD to reach
DRAM or drop aliases (such as non-coherent DMA, KeyID transitions, or
memory-type changes). On CPUs where CPUID.04H:EDX[0] is set, a WBINVD on
another core sharing the LLC is not guaranteed to flush another core's
private caches. Even when a core does reach C6 or shares an LLC that
propagates WBINVD, its dirty lines only drain to the local LLC, so a
targeted cross-socket flush (such as KVM's WBINVD emulation) can still
miss them, as can physical unplug or suspend.

Now that the MWAIT mailbox can flush offline CPUs on demand and KVM's
non-coherent DMA paths are handled, enable deferral once intel_idle
finishes registering on known Sandy Bridge / Silvermont and newer CPUs
in intel_idle_ids[] (skipping the generic intel_mwait_ids[] fallback and
opting out the four pre-Sandy-Bridge idle_cpu tables: nehalem, nhx,
atom, and lincroft). Combined with the CONFIG_X86_64 check in
smp_mwait_wbinvd_init(), this keeps deferral off legacy AGP and
intel-gtt chipsets (which end at Ironlake and Pineview) as well as VMs,
AMD, acpi_idle, and 32-bit x86, without touching drivers/char/agp/ or
string-matching driver names in SMP code. Do this right before
rescanning dead SMT siblings so nosmt boots also avoid flushing every
re-offlined sibling.

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:  39.73 s -> 10.62 s (-73.3%)
  Online:   66.06 s -> 66.16 s
  Total:   105.78 s -> 76.78 s (-27.4%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 drivers/idle/intel_idle.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index c23706f0a02e..e72bfe69583c 100644
--- a/drivers/idle/intel_idle.c
+++ b/drivers/idle/intel_idle.c
@@ -110,6 +110,8 @@ struct idle_cpu {
 	bool disable_promotion_to_c1e;
 	bool c1_demotion_supported;
 	bool use_acpi;
+	/* Keep pre-SNB/SLM flushing eagerly for legacy AGP/intel-gtt. */
+	bool no_defer_mwait_wbinvd;
 };
 
 static bool c1_demotion_supported;
@@ -1499,6 +1501,7 @@ static const struct idle_cpu idle_cpu_nehalem __initconst = {
 	.state_table = nehalem_cstates,
 	.auto_demotion_disable_flags = NHM_C1_AUTO_DEMOTE | NHM_C3_AUTO_DEMOTE,
 	.disable_promotion_to_c1e = true,
+	.no_defer_mwait_wbinvd = true,
 };
 
 static const struct idle_cpu idle_cpu_nhx __initconst = {
@@ -1506,10 +1509,12 @@ static const struct idle_cpu idle_cpu_nhx __initconst = {
 	.auto_demotion_disable_flags = NHM_C1_AUTO_DEMOTE | NHM_C3_AUTO_DEMOTE,
 	.disable_promotion_to_c1e = true,
 	.use_acpi = true,
+	.no_defer_mwait_wbinvd = true,
 };
 
 static const struct idle_cpu idle_cpu_atom __initconst = {
 	.state_table = atom_cstates,
+	.no_defer_mwait_wbinvd = true,
 };
 
 static const struct idle_cpu idle_cpu_tangier __initconst = {
@@ -1519,6 +1524,7 @@ static const struct idle_cpu idle_cpu_tangier __initconst = {
 static const struct idle_cpu idle_cpu_lincroft __initconst = {
 	.state_table = atom_cstates,
 	.auto_demotion_disable_flags = ATM_LNC_C6_AUTO_DEMOTE,
+	.no_defer_mwait_wbinvd = true,
 };
 
 static const struct idle_cpu idle_cpu_snb __initconst = {
@@ -2837,6 +2843,7 @@ static int __init intel_idle_init(void)
 {
 	const struct x86_cpu_id *id;
 	unsigned int eax, ebx, ecx;
+	bool defer_wbinvd;
 	int retval;
 
 	/* Do not load intel_idle at all for now if idle= is passed */
@@ -2870,6 +2877,7 @@ static int __init intel_idle_init(void)
 	pr_debug("MWAIT substates: 0x%x\n", mwait_substates);
 
 	icpu = (const struct idle_cpu *)id->driver_data;
+	defer_wbinvd = icpu && !icpu->no_defer_mwait_wbinvd;
 	if (icpu && ignore_native()) {
 		pr_debug("ignoring native CPU idle states\n");
 		icpu = NULL;
@@ -2925,6 +2933,8 @@ static int __init intel_idle_init(void)
 	pr_debug("Local APIC timer is reliable in %s\n",
 		 boot_cpu_has(X86_FEATURE_ARAT) ? "all C-states" : "C1");
 
+	if (defer_wbinvd)
+		smp_mwait_wbinvd_init();
 	arch_cpu_rescan_dead_smt_siblings();
 
 	return 0;
-- 
2.98.0.rc2.307.g244b56dba8-goog


