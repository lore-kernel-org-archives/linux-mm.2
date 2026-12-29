Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B724606A691
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OA2srC0Q
Received: by kanga.kvack.org (Postfix)
	id EB2D06B05BD; Mon, 28 Dec 2026 20:30:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8A096B05BE; Mon, 28 Dec 2026 20:30:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D522D6B05BF; Mon, 28 Dec 2026 20:30:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9C8436B05BD
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:57 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E3868A0772
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:56 +0000 (UTC)
X-FDA: 85595291712.17.84C9325
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 408551C0009
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:55 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OA2srC0Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507855;
	b=0laIJZOOn3RostKmzTQDPbL4bKLza0AVF1WGu5eEMSaLMBWAMctDAUVAcu3BzrIfigulYf
	GVChs017RPfeK9HYzjq4C9OLttEAi5YfvTb4nrk1XMC1HzR/jkiXva6zmGRtqHbpMOP+sI
	FLkOqbMUbB9v7sEVTADlhnKdul9wfu0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507855;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1wnE/esfs5lwhF5PbBIoMtIUXnfyQTdxgs3dHHQfIWo=;
	b=ngIMD0zhi2rJLSvnrwGzjZRVZDazooal6QxpcGKwVeSOpPP0cZSrpFcNphKdIv45mLdlqK
	KmFxdhZRVf6OPFjv8XTBZ8+kKH1m4hbMZLvIyeNJ9bNopzbgC3nOC9dVrtAl79I6iJHmTz
	3lAXoMYDsIZxRmqJbsnMG0RHTIOqh6s=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OA2srC0Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7EA0143230;
	Tue, 29 Dec 2026 01:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566731F000D9;
	Tue, 29 Dec 2026 01:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507854;
	bh=1wnE/esfs5lwhF5PbBIoMtIUXnfyQTdxgs3dHHQfIWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OA2srC0QwNhOOCe7H+E5nU/YwEQJZhOPvJ8lh38yhce1XfWyqqAC9y3Pc3yg7RS/J
	 H5wNcjJV4HCPrwnxiq35mbRZ48mnVgypQvlAb9Y5GF1Wo0jhlFs0Jo7jKx2nxASQBl
	 FwuKzBkgXCeO39P8zKxXNWYw8+AbwKDpxL/45pjI7rt5oWH0wtEsi4rvlmI4cGyjuF
	 adSGsZX55wUo6SHrSNDYs837jEP27Efwt3L5ud35zXjO9H7q8nDQpEmyU40NOcFLyf
	 ZMXmUroLm+gtuR8pGCG8logryAg8sqZAS7UhkKa+cmU7qPrmxcIy1yEzh9z1CCKPSk
	 w3Tl4ko14OGGw==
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
Subject: [PATCH v3 09/19] KVM: x86: Keep wbinvd_dirty_mask accurate across loads and flushes
Date: Mon, 28 Dec 2026 20:30:09 -0500
Message-ID: <20261229013019.4014719-10-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: s8e9b5dciz49guicbj3ucziqfojnf7u1
X-Rspamd-Queue-Id: 408551C0009
X-HE-Tag: 1798507855-298682
X-HE-Meta: U2FsdGVkX18hAs55JMwAC93vfR9w4XVz+SceG6MXpHg8AzRr4p0EBAwfUK6yk0/r35PVPaImJ86BR0HeMgLFa43MHH1xhfPihDj4BPALgQJ3NAM/pXXaGFoRd8RDJBED76bhXMtFXf0pEFyyKYOggmnINBo3Nzkdjqe7MGL4X97nCy9db20OK1P4m8lq+IJC6qbjVGXV2Fi75p0/PLlnIZHnhd6kE/C3T+vb/MQ7TYVr6K+0/iUBiSR3HXV+cfSy0GKBapeR2O1UIb6PG54PeHV16Vejm8XR987hLpOi4iIHZ39HDQhFWzcSuGXrNj8r3lmGKuZ8nazx45C6SlqbcWVZtiK1QH2/Enr6/3GLIaaRmmLphjvp8XozqZDObvsDgUe11jiMOpm/fRT51RsO4wS354ijOF4eDn5WuORTIpdhXucrJvLppH+FHP/M/t9cpYfAnytYXlYDvUU9PFOYH7EroKyFj4PnuBcP3ycCK5/UAvE7q1VCpbRV/UM33kgOdohP+SJgId50L/m6BCP+J+QLaEGyKwH2sCQ2DnD2FBXZygUe6ohxeLlaFO/HzMMfoBjCT+6vNXOvVRpLy6IFHDbqp/VYL4SvfQfOw2+EmnsqdVJyoJ4Ijpwlqownib08gvtaPeSy7zC8rITCjAYc9tfEFXeVxKq0vpOtpWjAMSetUSJFPGHCdt9iWIHKeAlbfVbFceVNVJPige3+uVCEgOuqT0ZEXNld1GRHd2j15LRlQKcfmw0BHmAlEcXwOmPVKJhTdWGYqJo6aMX4a4q52Qfyip+2f52ZekBahGCAUN6rt1LVtBekk5c2SUt8t/CH+cB3/TCcKGLsoXM6y6LhkGhG9xPKzrMwdNuhpkrU7SuMjLneymNoAGBKUWnLJzYdlO3Kez50h3u2NDW4CcnxmweJawIzkwtc7uAIBj/u6dFckUxWCbb7+CAQQYPkTaSLxISKM6r378Swtq1VUo3
 UVVzDkbw
 9LzKUiOH5vqUrSAVIlXBbAMDEUQcXieIasCDirRUYbj6mYUgloQbcDVOvN8z6pc/lnFQ3C9LDPFOC4GhOzXaWMeASx/c+XqKb+cMv6cXqMhPcD4DYPWdzWFT2hPkGW1oR4uqAKHj1eI3h46mZZwpAgH0/C8arLO8dJDWhydIqi3Suw/Qt51pcDXLYXVj9zp+KXs/J1TOJAxKiyPDmmfC7hDkfdmFELMO5Y/dmhEs3ru8ZMNCuuLeyfPSXyS97RujM/209NW8v2W+/oky6DSSnlNqPkV0A6+iqvSzjOGAkfo7ZIFwMr5B60sixGpuGBI+r8QXlEAFR0CfKVjKF8I9vTbfc8WlJExde8SNbEdZP6dmxRdG/i+iBbCiCJTyHgdpJcoXAzzens3+xEpL+NwMxtK6yyNXNLS1DP53dQHQ6Yx5N+IfN1uhJjFnFA9N8NNBbB9iJOTb/t6sNtpcyGjFOJVmue8jRBgCEwiZpDMvDTEUkFE41L4yQkvVUeS83XB7c1BBH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When WBINVD exiting is available, KVM tracks the physical CPUs a vCPU
has run on in wbinvd_dirty_mask so an emulated WBINVD can flush dirty
lines before a non-coherent DMA device reads guest memory. Two gaps in
that tracking can leave a CPU out of the mask and let the device observe
stale data.

First, vCPU loads only record a CPU once a non-coherent device is
already registered. When a device is hot-added to a running VM, any CPU
a vCPU previously dirtied (including the one it is currently loaded on)
is absent from the mask; after the vCPU migrates away, the guest's next
WBINVD misses it. Second, WBINVD emulation clears the entire mask after
re-enabling preemption, which drops the current CPU even though the vCPU
can immediately re-enter the guest there without another load, and can
also wipe out a CPU added by a concurrent migration before the clear
runs. Both gaps can fail today while the missed CPU remains online, and
will also miss offline (or offline-then-re-onlined) CPUs once offline
WBINVD is deferred.

Keep the current CPU in wbinvd_dirty_mask by resetting it to
cpumask_of(cpu) while preemption is still disabled during WBINVD
emulation, and record the destination CPU whenever a vCPU is loaded on a
different CPU on WBINVD-exiting hosts, even before non-coherent DMA is
registered. Because the current CPU stays recorded across WBINVD
emulation, same-CPU reloads do not need an update; keep the non-exiting
direct WBINVD IPI gated on non-coherent DMA as before.

Fixes: f5f48ee15c2e ("KVM: VMX: Execute WBINVD to keep data consistency with assigned devices")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kvm/x86.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 71f6c5ea50b6..3102d248c871 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -2568,11 +2568,14 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 		kvm_make_request(KVM_REQ_PMU, vcpu);
 	}
 
-	/* Address WBINVD may be executed by guest */
-	if (need_emulate_wbinvd(vcpu)) {
+	/*
+	 * Address WBINVD may be executed by guest. Track CPUs even before
+	 * non-coherent DMA is attached, as they may already hold dirty lines.
+	 */
+	if (unlikely(vcpu->cpu != cpu)) {
 		if (kvm_x86_call(has_wbinvd_exit)())
 			cpumask_set_cpu(cpu, vcpu->arch.wbinvd_dirty_mask);
-		else if (vcpu->cpu != -1 && vcpu->cpu != cpu)
+		else if (vcpu->cpu != -1 && need_emulate_wbinvd(vcpu))
 			wbinvd_on_cpu(vcpu->cpu);
 	}
 
@@ -5502,8 +5505,8 @@ static int kvm_emulate_wbinvd_noskip(struct kvm_vcpu *vcpu)
 
 		cpumask_set_cpu(cpu, vcpu->arch.wbinvd_dirty_mask);
 		wbinvd_on_cpus_mask(vcpu->arch.wbinvd_dirty_mask);
+		cpumask_copy(vcpu->arch.wbinvd_dirty_mask, cpumask_of(cpu));
 		put_cpu();
-		cpumask_clear(vcpu->arch.wbinvd_dirty_mask);
 	} else
 		wbinvd();
 	return X86EMUL_CONTINUE;
-- 
2.98.0.rc2.307.g244b56dba8-goog


