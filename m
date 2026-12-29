Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62337606A689
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZhwR6cA
Received: by kanga.kvack.org (Postfix)
	id 083156B05BF; Mon, 28 Dec 2026 20:31:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02FEC6B05C0; Mon, 28 Dec 2026 20:31:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3DDA6B05C1; Mon, 28 Dec 2026 20:31:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B00DF6B05BF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:31:00 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 13D52120793
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:00 +0000 (UTC)
X-FDA: 85595291880.02.E35E83C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6A8DFA0004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:58 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZZhwR6cA;
	spf=pass (imf15.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507858;
	b=pHGXbxlNOi2DITXe1mv+6fyjjzrc+omY3aH/Y0im0TN+dbmhpoETnIMkmS3fcRFhHMjuLA
	dF+ccqLf6LSZT5DnlyhgO4qHT6noJFkQGkxkkSx5PF7086xAXXekAuTG+LlvRYq/nSLSJ+
	qIkf/n2i4c6jbBsdcQZBWxE8fP+eewI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dz4Vo0Dpr1mAVGfv1ScH1CP6s3CRH4Ol3eEGdQedwAg=;
	b=v0FkCHjZHHze33z/n4cH+Mb8LyxXFFc0Jae2c7kSi3lFIZBnlJOYQVbnO2VK00h/C0jAsd
	pT62e93rHY1ZkmcLoUQMBkhbZN+0sX3+VLCw3GMzWn99ER3JvBMT7fVcu9qYXcocrTV5zB
	AMbLWA1Sc7oV6ZMZslvLnG/VFuqmFvo=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZZhwR6cA;
	spf=pass (imf15.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C01ED41486;
	Tue, 29 Dec 2026 01:30:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C331F00AEE;
	Tue, 29 Dec 2026 01:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507857;
	bh=dz4Vo0Dpr1mAVGfv1ScH1CP6s3CRH4Ol3eEGdQedwAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZZhwR6cAE4gQ86fKJfgK9xwCSclrBtaHVURRJAm/QhkJ/Ou/b4bnFNpPQ/A5NX+NS
	 q/Vu4cGl/G4l2PwlIsEKUbX+Ywf+Hhl6OuiFsjKrXkTmlN3rT9eomdfOk6Ic8cOw3E
	 cHKTXtabQKG0LPns4jo5m4vm3qaDSzUpEiZRVC8W6lvsSaPL4YvlxeesUwD6Wru76V
	 W5XBmV+EBVFAurZ5r5RfDlx5B3ZFHPnRzS55GUEnvqIvtqlP7eE9FiVbSH7KOcdAX6
	 vXKNffO3duNjNgkYWHc9+MaZoGB669J891VokcLR5UZ3Up6B1abGHgGgaFQlSYHCmb
	 /fvHM/AKZUqlw==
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
Subject: [PATCH v3 10/19] KVM: x86: Flush wbinvd_dirty_mask with preemption enabled
Date: Mon, 28 Dec 2026 20:30:10 -0500
Message-ID: <20261229013019.4014719-11-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 6A8DFA0004
X-Rspamd-Server: rspam03
X-Stat-Signature: nn69gdefh67pq961p1dzphy16stewzyz
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507858-937717
X-HE-Meta: U2FsdGVkX19tqhj2vjwb1lLAssXLn2v/TCdh9Z2AO8S+ne/NsvUeiZIJf0ucYdyw9Z28NsSvhHuAdR2XCl8EdY9rw3snrd6EZqWjJ/RLTHOOHpE07/w1wPGTIbrgI8So6pMMzU+tP+8MtLR80sqA2V2cBVCL6lNTbz7M1tfd7mTeQNwZP372iFrWf5MNZeMszg3udCoKFH3S+6+tVnMJu308pP0XSXT5fZFMjORea6xqkp7WTo0hLnEmQDJBw8xSNQxFVfGJ4xVi+oz3FEYtR3oOrAqM4zjqFcjkdrXHghaBdiIWsj7ZLEn8gYHtE4Mj5jQLHkL9Ss/0W3cFe+vfmlHdVrwiIQuVW78yKM5CQuHAlgS3KNy3OgAZCjQYV7xDesXMhFildvLzw0GFyrTvmu/ZdIcNFzYIpMyQpUmgRdIOa46+XcvTdrzVrDO8ID4Fa1zkU6mEjpHVvmbDQ5HeeVxBCbOcalmgAMYw0UabQMn4Tm2JJvaoKSNIy5jEPEOBnH56A+RUENUMhfNcpdRS33xFveJSD/I0FsWXIoxvMGMz1gjy3Efltc802mmtsbYzk7RTfYopQoUc3KLGpQpb5wVZQEyqr1ICwGWV2up1DQzco123mZL/tXoEkYYRkzcBb4Jsw85B0iDi6+LOgQ4kAi6206Cy6MEnh0NSOA9eI0hgdXTDIN9V+OogB3I6QNJjeEh6y0IJg1GZrrlW4DSGVtpdDT3lRjN9YOZN66Ijj0S1baC46qxklJIdGIDHw1tUosRLs9otYm4tXguKcIMwQje4TPNJ+o1bqaOJ0sGP3RRpeu3vJvvPPr1ZqnBRQqG4hzfwFNCzfKmEpvheHOFMWHMNbH2HsZCOBk/oB4VzPCY6oQ9CsGnbZpZNqpAQ/u2e4ORlyrQOqTJYISGQ5xTmZgQ4Hqwv5lAKrt49HeL4/7l4/RWU2u46x/Zz+4S5qFeS2OR35GkLUptEztWvn7p
 3GirPjl+
 bSWUWjCt1v5GN7kehePDTRGJs4WLg5IqUB3C4dQQQm6rJWfVRiua758GfAzjLO2f4K4G/FzIjhyWMy729uH4/MLdyxneNKgsVH+NqWj8DV57ObkobdOsrBD8UuVnNrB/CJZDLnQ9XBdJ7M4kuryKhB3vUFUTXDF+YqkLASIIlWfYMeoIY2qSAiPS1o8PzXNZzRpSC5kz4Mw9UqCDnXpIBdWQO2U9IFhiOlQhZRFjdKMQ06/EqfDJInSYfgPUhXvH3Y/7M9WPoT8IBQTW1jDb0bg2DtUsz1Bdqm0kY261ybhkKtkuEis4USBH0eweL0ODwPjJEu9nwebkOepkqnjUdar8BWXn0wbrFZQSv5YarIEjD501qBmN4XyVRKafen/2xrNawF9m/yF/u1o3lieR3UYl/fl3Ffp+Fd8kdMosnEggviFq4XkhercGejF04UJQplPAbSv/rSGXz1xrJsZWXXVG8BFSDfJHJcPlgXdAKxERqMy2T8tUSCjrJKf6Ex1NSn+j2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When WBINVD exiting is available, KVM tracks which physical CPUs a vCPU
has run on in wbinvd_dirty_mask and flushes them on an emulated WBINVD
while holding preemption disabled around wbinvd_on_cpus_mask(). Although
the underlying online IPI helper still disables preemption while waiting
for online CPUs, holding preemption off across the outer call prevents
it from sleeping around the IPI to synchronize with and wait for
deferred offline WBINVD.

Both callers of WBINVD emulation (the VM-exit handler and the
instruction emulator) run in preemptible context under vcpu->mutex.
Preemption only needs to stay disabled long enough to guard the per-vCPU
dirty mask against a concurrent preempt-notifier migration in
kvm_arch_vcpu_load().

Add a per-vCPU wbinvd_flush_mask scratch cpumask allocated alongside
wbinvd_dirty_mask at vCPU creation (with GFP_KERNEL_ACCOUNT), avoiding
per-exit allocation under vcpu->mutex and kvm->srcu as well as any
all-CPU fallback. Snapshot wbinvd_dirty_mask into it before resetting
the dirty mask to the current CPU and releasing preemption, then run
the flush with preemption enabled.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/kvm_host.h |  2 ++
 arch/x86/kvm/x86.c              | 14 ++++++++++++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index db6dac384ae3..313d49547750 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -935,6 +935,8 @@ struct kvm_vcpu_arch {
 	struct kvm_vcpu_xen xen;
 #endif
 	cpumask_var_t wbinvd_dirty_mask;
+	/* Scratch snapshot of wbinvd_dirty_mask; serialized by vcpu->mutex. */
+	cpumask_var_t wbinvd_flush_mask;
 
 	unsigned long last_retry_eip;
 	unsigned long last_retry_addr;
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 3102d248c871..8b07d582e7dc 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -5503,10 +5503,13 @@ static int kvm_emulate_wbinvd_noskip(struct kvm_vcpu *vcpu)
 	if (kvm_x86_call(has_wbinvd_exit)()) {
 		int cpu = get_cpu();
 
+		lockdep_assert_held(&vcpu->mutex);
 		cpumask_set_cpu(cpu, vcpu->arch.wbinvd_dirty_mask);
-		wbinvd_on_cpus_mask(vcpu->arch.wbinvd_dirty_mask);
+		cpumask_copy(vcpu->arch.wbinvd_flush_mask,
+			     vcpu->arch.wbinvd_dirty_mask);
 		cpumask_copy(vcpu->arch.wbinvd_dirty_mask, cpumask_of(cpu));
 		put_cpu();
+		wbinvd_on_cpus_mask(vcpu->arch.wbinvd_flush_mask);
 	} else
 		wbinvd();
 	return X86EMUL_CONTINUE;
@@ -9476,9 +9479,13 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 				GFP_KERNEL_ACCOUNT))
 		goto fail_free_mce_banks;
 
-	if (!alloc_emulate_ctxt(vcpu))
+	if (!alloc_cpumask_var(&vcpu->arch.wbinvd_flush_mask,
+			       GFP_KERNEL_ACCOUNT))
 		goto free_wbinvd_dirty_mask;
 
+	if (!alloc_emulate_ctxt(vcpu))
+		goto free_wbinvd_flush_mask;
+
 	if (!fpu_alloc_guest_fpstate(&vcpu->arch.guest_fpu)) {
 		pr_err("failed to allocate vcpu's fpu\n");
 		goto free_emulate_ctxt;
@@ -9517,6 +9524,8 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	fpu_free_guest_fpstate(&vcpu->arch.guest_fpu);
 free_emulate_ctxt:
 	kmem_cache_free(x86_emulator_cache, vcpu->arch.emulate_ctxt);
+free_wbinvd_flush_mask:
+	free_cpumask_var(vcpu->arch.wbinvd_flush_mask);
 free_wbinvd_dirty_mask:
 	free_cpumask_var(vcpu->arch.wbinvd_dirty_mask);
 fail_free_mce_banks:
@@ -9561,6 +9570,7 @@ void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
 	kvm_x86_call(vcpu_free)(vcpu);
 
 	kmem_cache_free(x86_emulator_cache, vcpu->arch.emulate_ctxt);
+	free_cpumask_var(vcpu->arch.wbinvd_flush_mask);
 	free_cpumask_var(vcpu->arch.wbinvd_dirty_mask);
 	fpu_free_guest_fpstate(&vcpu->arch.guest_fpu);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


