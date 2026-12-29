Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4826B606A6A4
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIJuDtEL
Received: by kanga.kvack.org (Postfix)
	id 33FE56B05B0; Mon, 28 Dec 2026 20:30:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 316FC6B05B2; Mon, 28 Dec 2026 20:30:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B7AF6B05B3; Mon, 28 Dec 2026 20:30:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 75FB76B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:30:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CF56A1A0729
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:30 +0000 (UTC)
X-FDA: 85595290620.22.05A0E11
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2D76B20012
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:30:29 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nIJuDtEL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507829;
	b=mrpPjA2sAxl+bwMtXSes77zUm5y1cR/B3QjE64TJgf8dhr7WkUv9r0qsq3r3uplx3DLzEO
	tTf3e7uYHDKn4JE23yyW2lk4LInA39QwH6cbwE1dmOibuKXTI+/b5XeGpchH/q82P6KSV8
	0KF2oaSx+alG6MflB2G2NGIXH3gUqu4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3PKMIJ8kjowI6hS6/yMjiNOXFu8pVNJgY1zWagK96Mw=;
	b=U9SASAKkW2dexZeom+95kbRmny5dS7aqE63p1lfIF9Ek0dUOsJ2qum93wdK0KdO2vGJxqm
	QZksvBsjiTNIO8soqB4wF5aRHHkTXzX2i3DVHqqEZkiNTPTCEqqGmNTkQa8kfUt2mf7EtZ
	DtXcp8Ptv5k/vMKG1JCTMuapT56SzhQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nIJuDtEL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72A6E43C84;
	Tue, 29 Dec 2026 01:30:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6CE1F000D9;
	Tue, 29 Dec 2026 01:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507828;
	bh=3PKMIJ8kjowI6hS6/yMjiNOXFu8pVNJgY1zWagK96Mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nIJuDtELUIeO89HesyD3LKay+f8V38xrHtJ3FamWIEeGsUItgpQGV2AjpxFUGscRr
	 cfRaTVotyqyiWOr7fhHYu063w/j+wtay4TFgLJAPY74nTTHPoiy4vTf+TApVyCGZ4L
	 gBJoOxZ5QePgoV4CQV+nm/m75rpNMa2AGaYH83jAqpEwB5rTPZ+LMGsdlV5tNNDH/0
	 OtAIRH14ySSTPjGjTRE7t+CMFd2ZJXN/WQijzgWxOijS4YXHNDMkpqvaj/aWQkq2nK
	 vpOu1HC8qE07R5Q/JcQ5pDNDP14fThV07c+uxUuWbkF/nPHUETkjVFqE+JSPJgo5jl
	 qUygLod1J8xHA==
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
Subject: [PATCH v3 01/19] x86/smp: Keep mwait_play_dead() and hlt_play_dead() uninstrumented
Date: Mon, 28 Dec 2026 20:30:01 -0500
Message-ID: <20261229013019.4014719-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2D76B20012
X-Stat-Signature: xrwtazdeeynhcwditncdd5gqnipw4ujr
X-Rspam-User:
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798507829-312800
X-HE-Meta: U2FsdGVkX1++lkDNMyiOi81B9cc/J1HLhp/Fq2eyzZqgc65XG5b5qIsj02IATKsR3OWRmmVkDuF+gySdEW4aTGWTG8xc8v3rDJFR9Lk/MkTGK+/tC0D0HU63uHlJjkwr5RIjGggqAUffHQmkqSfLFhAePb8YA0kNrDP/oYuNmmQ5C+ovrMl7k1IaFD+lQnPIhxLIozD/vPEKXcKOtVGKhKxgvp6m91r93vhb9Xl2f0/ctsA9haHkluUSifW9vYfDMyg7GsYXniSOKSn5W9Q2zF0avM1SAlQklCLClG3w0eG3vThKHFfwDBxIku72APCXKOplWbN4RDsQWmFqdOUYOKko9elt71lyu5hr//k2KjXpRNgIuyeqzpB3eIwLmcXi3cAEm/DXyEz8Sa6xhbxsyLcxpKKqHaXNDQ8EpNQAvxzqH7h6/HKRTtFjVt0wGDXPL7Sdq2vs//3W86jwsqaXBVCjJONpGqDfzLha1H7xa3dvCr+3fYh+G2u8mwCFpWL9REueJb0RNAOOrj92LdqRtzDuXaeaoNVmevvuDko/SL2+RoUVwLg1GBXZorkHa61KdAkVo1RgRMGczfrj9gSAqdWn7iPoV6cNBYsIQgcQvwn72UbEqh8tMry6c38UswW0zW9eA/Dr5HKSzTTM8qOE18SqHVxB1xU0W3xYdHGOEFeKJviTHwxZRfZUVNL/i3qREmtzvNQHzqJIDUmH06SRrKcZNUR9TU1NMvMg4evc0nzI53At9T6ReLQ0KoZ0olwPUhnw2fIIAWi8xmPrOB2GhmEZDu5G9DKX/I+TcBQsWdhEdW26qsUfJ45WyExi2Hpi0OqMWEOzBCzuFbE+tdqfxxcYrBvCOgPiwgIhOjXxABp0Vi+yPwJKV3GbTIcYXDVCcl+Q5KV3USy/FCs2gv4BAw3dTKAxDeSCmtcRknIJ2yxW+cNFxeNRXx96yi0UomKeLm2Xpb1Bda+Nyxp25hn
 pDuO7V+f
 xkn7/5n6ruLvTCnb13tVvkTMm1dJ4BIGZycSn5X3rbEsb2MdoG7SUBNElK3aHVWV/LwdQrU2qrbdliEGdaLEQo+GvwlrxmM2lCXBf6dYzUujKoqGy7JIsOQaPs8t/p3qBzU8eTfCEycqUpCLaiqiAC/CUhL+ER5m3s4UrSoBsA4loxITJAyDLbVND+hcV6ImnX0Kvy82Ad6KAnvYU0wgnCMTXkShxUjC+6VMg9Pyc6aEcLqanojvC+Bh3d7QK0jdfCEWgh/Qmc5H5JO0NJhXuF3hqQoCajBGE0LDulJPs2SUzfJ838zIQ00gA2q6rTrnZhXgJKnZ6ii6Qu2jWblDVuMEebSwDWbSPeRwvO/SKnMSEpPuIeE7b1UzAQ/CM/wgS+sRmmyq1Xk+gJ9sDUJf98oFaCwxQ5evDB1SGm6uf2ygsXIJu/KaXlHozYes2HcsNYyyIHarvb2yZgOmvqZR3KoWIxMiGaybBZNAtzuZS16cSfkCarmYpEEnzZ+9/kyzTKO+SUFX7Bxv5rf0ImPBpFjARTw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After an offline CPU reports itself dead and disables interrupts,
mwait_play_dead() and hlt_play_dead() execute WBINVD so no dirty cache
lines remain while the CPU is parked or powered down. Neither function
currently suppresses compiler instrumentation, leaving sanitizers and
coverage tracking active across the post-WBINVD loops. Out-of-line
checks or counter updates can write to the stack or global memory after
the flush, dirtying cache lines that the MWAIT loop's mailbox flush does
not cover. The upcoming on-demand WBINVD path depends on keeping that
same post-flush region clean whenever a parked CPU wakes to flush and
returns to sleep.

Adding noinstr to both functions is not enough by itself. First, their
per-CPU lookups use preempt-checked helpers that call into instrumented
code under CONFIG_DEBUG_PREEMPT, violating the no-instrumentation
boundary even though interrupts are already off. Second, under
CONFIG_GCOV_PROFILE_ALL, GCC still emits counter increments for inlined
helpers inside a noinstr function, dirtying global memory immediately
after WBINVD. Because those updates are inline writes rather than
function calls, objtool does not catch them.

Mark both functions noinstr, switch their per-CPU accesses to the raw
variants, and disable GCOV profiling for smpboot.o to keep the dead-CPU
wait loops free of instrumentation. Although this closes a pre-existing
gap, it only affects instrumented builds or active probing of these
functions, so there is no need to backport it to stable.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/Makefile  | 2 ++
 arch/x86/kernel/smpboot.c | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kernel/Makefile b/arch/x86/kernel/Makefile
index 702536938433..4d109e9a4de3 100644
--- a/arch/x86/kernel/Makefile
+++ b/arch/x86/kernel/Makefile
@@ -31,6 +31,8 @@ KASAN_SANITIZE_paravirt.o				:= n
 KCSAN_SANITIZE := n
 KMSAN_SANITIZE_head$(BITS).o				:= n
 KMSAN_SANITIZE_nmi.o					:= n
+# GCC still emits gcov updates for always-inline helpers inside noinstr code.
+GCOV_PROFILE_smpboot.o					:= n
 
 # If instrumentation of the following files is enabled, boot hangs during
 # first second.
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index dcbaf3f27862..e42319a1a5e1 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -1416,9 +1416,9 @@ void play_dead_common(void)
  * We need to flush the caches before going to sleep, lest we have
  * dirty data in our caches when we come back up.
  */
-void __noreturn mwait_play_dead(unsigned int eax_hint)
+noinstr void __noreturn mwait_play_dead(unsigned int eax_hint)
 {
-	struct mwait_cpu_dead *md = this_cpu_ptr(&mwait_cpu_dead);
+	struct mwait_cpu_dead *md = raw_cpu_ptr(&mwait_cpu_dead);
 
 	/* Set up state for the kexec() hack below */
 	md->status = CPUDEAD_MWAIT_WAIT;
@@ -1490,9 +1490,9 @@ void smp_kick_mwait_play_dead(void)
 	}
 }
 
-void __noreturn hlt_play_dead(void)
+noinstr void __noreturn hlt_play_dead(void)
 {
-	if (__this_cpu_read(cpu_info.x86) >= 4)
+	if (raw_cpu_read(cpu_info.x86) >= 4)
 		wbinvd();
 
 	while (1)
-- 
2.98.0.rc2.307.g244b56dba8-goog


