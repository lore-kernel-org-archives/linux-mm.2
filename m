Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 546FC606A69D
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGFT9Oc8
Received: by kanga.kvack.org (Postfix)
	id 6EAE46B05C0; Mon, 28 Dec 2026 20:31:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A06E6B05C1; Mon, 28 Dec 2026 20:31:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53B496B05C2; Mon, 28 Dec 2026 20:31:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 227456B05C0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:31:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 85BCBA073C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:03 +0000 (UTC)
X-FDA: 85595292006.25.35E7FCD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id C914FC0017
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SGFT9Oc8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507862;
	b=HBZGrBcH0WPwwnFu1BHsb1V1jQkJ5bvt/iRiRcEOeKpVwGddooNHhdPpFEQbWMOB7iHhpq
	qQWUXL9W4M+cT2ltyZr9m+MC1ZsLLm0RVWr8xcMdsPdbqMLLpo5v39AWI5nUzaV2gKJwal
	9dRyR6cFqIpzez+oREYHb8vtQcyiT9M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YfK3aCHqPMzAFMNFkTiF3+0Cz/mn144PgsKCvGTWgvI=;
	b=WOt8g9Kq4HCBHa+Wmkv0o0Ggf8oAM4wvnhf2YD+6DHR6M9c2w8gpXEX0Sgonx+acpNVBBF
	S2ZpN4+8Tr8LaIFW9iXFqhEQoUaF20wjX+vokD5NYvy6/TLeSnmW/v5NpezuI+4PKZQ3uj
	2pw2dx/Nf95t+IX6Y0BLnzbCL4vKD7g=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SGFT9Oc8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CAE6418CB;
	Tue, 29 Dec 2026 01:31:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD641F008B4;
	Tue, 29 Dec 2026 01:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507861;
	bh=YfK3aCHqPMzAFMNFkTiF3+0Cz/mn144PgsKCvGTWgvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGFT9Oc8cUl9dA/21giJEfe5ifrKu3I+gvxgQvyp883FCeSuA6cxuxPhpLdez849x
	 6Rox3QsULUDIRwj8elYZixD6R3JaXnJYLF+6G1814ZJ4URQak5S/MEOAYzUZU0clZ6
	 cNTCNWWk3R1AW7oDMCEdIN3lDkASTdYLRqTaAJww0p36RzJy4kdmXZqG2iInOTFCJx
	 EXN1lCEtaBXy702XKpGb8wlSkT86p8i0c5P7+YO2HLiGDsSpSSi3+T5Q9V+SeYLcSL
	 2uEPztPnbMurFiaqDJYTwxgSwf/Xp2ctgKt2FWsi4BBIoVp2P41braobwtrf75mRYM
	 k0aKvg3YDW8IQ==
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
Subject: [PATCH v3 11/19] KVM: x86: Inhibit deferred mwait_play_dead() WBINVD without WBINVD exit
Date: Mon, 28 Dec 2026 20:30:11 -0500
Message-ID: <20261229013019.4014719-12-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C914FC0017
X-Stat-Signature: okb4d4zxwa1gw5qcwzjr9okb5jwoq4xf
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507861-358102
X-HE-Meta: U2FsdGVkX1+D8wjF9V+ckp/dSuZ9Oxzy+J5jIGXZzIY0Fh7pODToS/iJ6C3mXJxLivj4NGnbBD7hfQoePMndEWa9hy4B/7AfsoQKrTw1YJFOIi4qGfNcY3emUpC/6kPziO5nxfEXZ7pmKM2iYMPjYxI+trjwvxi4G4c/bw+yFmLgYJrtyruAJHx1Yt0Hb67rqrbmj0tfhS6E3z9G7vOE6x32MNWfWl5+2dOLQ2x6aBJi65TFTTThJEBQEuX2zDg65wwBUyHXp4lcjdsS/zC40xrZ/wQiNdOKNc07Tmuv2iH3PDmKcKC0xV896mqWUYnL/4jAylyMx/dJtLdufZkHnujQKaA0jU6n/QFNifRUtAa6ATuaTrlS/HaA0XDu7jDoEuI+uBoHhNEqw9tZpTt+ChQ9X/2DkSvVqWPHuPItBn30n8DxyfHxZfK6cV+Jspp6E+rUaSUKcG4AtS6W4W7Ipw6Xo4OvhGvbf/4KUTW3+E27FueSuN5yF9bk3eLzsYpjT/cCn5HH6m7Uzu1UPBm/bhH1h38wzUHk03rBevvbu9jctf65cb0N5SOLhi63TIuxtjCITNwvxNOVVfY/iJGBhQlAikMWyrrTG8u6Ftdo1dkcQolgdWRuYTUMktan6wtEsYt8dCO+5XDZyKUg7eZLuAaGqoaLqR2DKvAatU5uKOpm5/qVlRG6GUjelpP13SJCKTK1MbwQNdv0JEPW/lyeMcPhufT0L+HvyTLfcFeIIdB47fimnHZrFBdR59nLCIfO+fzmV/r17dnzo93gL5Fnl8cJhok0CB+Z9H02fcsoj1QIAezZ9MG2Jxubaeeey4byGmWxslhSth8PBxroSMJw/UKyMlKXWDt95OMkl/Qh4yxRId2Y2fOXcy3cuMesm0KdGeznft+Q1maRGHVdD9n/0S2FhqOf0mSjaKXGpdTi2+DEcy0/JUnqGwmz9cSRcU5+su594C5sDLuXa+I/xc9
 lBIz0Nly
 s+vEdjxSaBD6JCjUY2sX1BOmrKv12JNApFOsajXCs075hyZFYxIqu8hUl8Ctw2ihfp2rkZ+Ba3RWps4X1kRD/ss2KNeNVp+l2C4euq79KsuFKMC4gpIPzBIRQxRpwvLOR5F8FI3E3tSHYXjZxOteLJXWudmpDHDRCc7ALaTQp6WJMNJSe11Gqod97whuShwED4IrLF7F0prQS83Mgiht2ZGq37rIT8nH1Z+tHD+hO3czvmv+NfXCYP+67otGHTr1jXbFh4dJzZvZPvmT2QU9brqHypTP+mb5f323pIpA7biONH9IRbhUE+WVZLwdSi0QXjkVQ3kWFNkLh17v757M10VuK2ABrT9AX6fdc2X+ppIAJ34QcjUW3Hv0RjQCtaNzRQYU1JLJioX5zevkxdhKaRg/0U1muZ0cw2Zx+4PhdF6ntpaj+wm9paDiyE3TXmWzdmgBINavWUqfytk9EW4QZOYtctSWdzQsiydep/EC30nH48lCQSQmF190kV0oJMEZTom0Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without WBINVD exiting, KVM must flush the previous physical CPU when
a vCPU with non-coherent DMA migrates. This runs with preemption
disabled, so wbinvd_on_cpu() uses smp_call_function_single() and cannot
reach a CPU parked in MWAIT. With WBINVD exiting, KVM can instead flush
dirty offline CPUs on demand during preemptible WBINVD emulation.

On CPUs without WBINVD exiting, inhibit deferral while a VM has
non-coherent DMA registered. This flushes any already-dirty offline CPUs
and ensures that a CPU going offline flushes its caches instead of
leaving them dirty in MWAIT.

When the VM loses its last non-coherent device, wait for an RCU grace
period if deferral is active so in-flight vCPU loads finish before
deferral resumes. Keep the wait per VM so re-enabling stays lockless
without risking a global 1-to-0 ABA race.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kvm/x86.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8b07d582e7dc..411fb9c34183 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -10731,14 +10731,24 @@ static void kvm_noncoherent_dma_assignment_start_or_stop(struct kvm *kvm)
 
 void kvm_arch_register_noncoherent_dma(struct kvm *kvm)
 {
+	if (!kvm_x86_call(has_wbinvd_exit)())
+		smp_mwait_wbinvd_disable();
 	if (atomic_inc_return(&kvm->arch.noncoherent_dma_count) == 1)
 		kvm_noncoherent_dma_assignment_start_or_stop(kvm);
 }
 
 void kvm_arch_unregister_noncoherent_dma(struct kvm *kvm)
 {
-	if (!atomic_dec_return(&kvm->arch.noncoherent_dma_count))
+	bool inhibit = !kvm_x86_call(has_wbinvd_exit)();
+
+	if (!atomic_dec_return(&kvm->arch.noncoherent_dma_count)) {
 		kvm_noncoherent_dma_assignment_start_or_stop(kvm);
+		/* Drain per-VM; lockless global 1->0 grace periods race ABA. */
+		if (inhibit && smp_mwait_wbinvd_active())
+			synchronize_rcu();
+	}
+	if (inhibit)
+		smp_mwait_wbinvd_enable();
 }
 
 bool kvm_arch_has_noncoherent_dma(struct kvm *kvm)
-- 
2.98.0.rc2.307.g244b56dba8-goog


