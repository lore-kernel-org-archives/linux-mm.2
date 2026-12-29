Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79DAA606A330
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXLKwyjH
Received: by kanga.kvack.org (Postfix)
	id 738B86B05C2; Mon, 28 Dec 2026 20:31:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C3466B05C3; Mon, 28 Dec 2026 20:31:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B2006B05C4; Mon, 28 Dec 2026 20:31:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1B6626B05C2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:31:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 40F62A83E4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:10 +0000 (UTC)
X-FDA: 85595292300.17.66CC0AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8AEB6180004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:31:08 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YXLKwyjH;
	spf=pass (imf06.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798507868;
	b=og/2j3jupH3H1d9TqHyzY6dUGNB50xbb0X0+94ZAwi5rprbxqsrXDwIARzNmQ6GWuHyVVl
	ccTDUzC+IyKJlbsZxKoQBJHGpHGtQDGYjjCVhs1qVGN9YZVZY1d/HUR2GDPhjs0FsA3cjw
	msJXmzXVt4mrK8d3n8XMvTClSU8H9PY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798507868;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FJet1n1DrF2orYUO0q2kZPliiThYzO+L+N1jxymeec8=;
	b=LfpoYAyV8sTxhTrptHW+lUB/4zB0YvmlbUhqZKuq8WmmH6B2f1WdZpP2oIMoAjcDdT3If7
	NJ6c1j+j6nFvfhbD29/++w4cw8YyTLepdzkZV+KoIb0A/pXVQOmM1EnK4D1kyyFNaVmvcm
	2zPHJLvrjGJwdMx5jyq7Rd+5O/7QI1g=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YXLKwyjH;
	spf=pass (imf06.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA0C042455;
	Tue, 29 Dec 2026 01:31:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6F81F000DA;
	Tue, 29 Dec 2026 01:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507867;
	bh=FJet1n1DrF2orYUO0q2kZPliiThYzO+L+N1jxymeec8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YXLKwyjHFeFLlhRKx1NKesb01WnxG5OQi9GeXPXlnCptSq9UaJ6tZFph/vcdlPpo0
	 eEJ1S4ojlM+GTRBuYQmEi9yJ4Ovifx1w88CVcxYsSX3jVSG9t4Vx98fNgPPX+fUDFx
	 2YU3+zfHJnNMv/ItMNnIXxkFl1ImMv78Qkm7NCIVh+0cZwr9v/IAvPrxzMPG8HZ9bR
	 9vk0T4g0O646Tyb8JNl91ybYTZYF3GwrlHe3XnBzxhJjtMUH81mubJN44Nr264g1NT
	 axeV7dXMnikSRLozBi0BGu6veifnnyDuWQDlZGgpD5auxBrp4Gry3KmnG8LQVmDU+y
	 0RqBFH48rx5Hg==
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
Subject: [PATCH v3 13/19] x86/realmode: Remove unnecessary WBINVD from AP startup trampoline
Date: Mon, 28 Dec 2026 20:30:13 -0500
Message-ID: <20261229013019.4014719-14-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8AEB6180004
X-Stat-Signature: dip4w5id6qipjcpdz46oys3hp9p9z1u9
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798507868-484154
X-HE-Meta: U2FsdGVkX1/nKr5thit4VrsesEOlCRLV07DeVG+MMvNciFyXGUKDgocnwRQ6tHlZNfn/rH2CP/CiWgGoqElRKouqw64eGn16QYngqAgbqUx2lJSIMJ9kSL72f51VEDxiHaanSDkBfaS5cYvdRi38EtgwMc7m0KWc5lvNcEqyLpw9891f32eX+zkyvZ+wgbjdyU2hxyc8Ic4YMiyIY6WccLaaChwfv2fiRbyjyE/j/uMoW0q3lqBX4H6X/f6sHJSk1dCAI9qTmKDOiZn2DsnKBxuwNiq4VT2i090oKlJeOuF3wVkk1XFA0o4mjYFRkDJLrDFC5S7knkidWxRq3pRbfX4g4bitX5o62sZmvcRiPF2k7TkYU554M8MYQOAHXqJ8tgtnf7+UTD35STTMK9OONrEyuIrnIfpGBvDPxh8klkGxVXc1YdryMMYw2qIeBtDo9WHG0VHOidfdl3SrvFCLEnCl00ngJsWyIpKoZ/YHzF4E5IXkFD8bSE5zoqp8MZWhT6ipFH6chSNYkKWjNjFygvuF5bGY0jihfTS2HQi6lF87Dj5+PrSjdPcBGIzOjuiDCvshpEhCpFsWaO7inDirptsFtqBDGYBM267KxcJRlXQFjUGfacV+wffRXX1vzfBEiQKSnWvvSj1P+P0aHFBbw1pUyWQr0Xvj5u7rp1E2ypCz36X+ImQLC4KE/U7TKeo9DeDpGet0iMbjhaVYxIDqDTBfPnMoz41yZtSkBmrOJ4OfA8j1Jt4RRsJkzSl3ZtTM/mFJS555Fa7mJdbZ45hdGg/EEMQ2zp+O/GwhytcVUAB1oVrBbc9Upmynr2TOqA1Q5ln/+LLK3iMSCFIa9S+k3jYYIL6H8eoXrtOAiQ9+3txdirE/edeYskE+7c7bQoLNoG+4tlRTRMXmpEXXNKxzOiqjvpId0E9VSuwEph4h0Arq6qXuY/WjrJcosf2yVLfhUEpo0jMMnIMLZwCwnTl
 PUEudWnk
 89hGz7WxqpyfmK3Jo34aWg8wBSBWY8uOzCfz+pfT23J6einAPydazkWrfx1Hi1M4iv+SibFE4yG/dnfq3QXRI/Mcnksu2yXmoibnc3PzS+1tRjWAOg1QHSZNS8sqDyuYfxCd9JdNgJK4xk8Mwuiw4/bKKKvmAQsbG7PKMA35f56UvB6Tm1va2IHs1DC+ajs2SBiJlvxWyjCXrnXYNbe5G2N/tfidW31kzyEIXpmY0YGbk+/qL8G6CbqZDQiQ+vTTrhkyo7T3U+AmKLRjrgeJJZ0qCsraZCIHAxEN4rZG6OtqgnDDXRej6pXK7IBabrc1PFKpPOyKexW38QG+5R5uph/IPT+LqtL4q2/ARyqtChUqLTiXMQiU3Au+LRP7A1XNrH68BwL3KWd8xf8T2JZztz1rLA0/MX7v+zsojd3XvF/tDJBzMPY3R9J/62TrFmsyWJyA9epMvhDH9KwYJ7wQlViJU5g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

trampoline_start executes WBINVD in 16-bit real mode before switching to
protected mode. This WBINVD was originally added in the 1990s for
Sequent NUMA-Q hardware (as noted by the comment in trampoline_32.S:
"Needed for NUMA-Q should be harmless for others"), whose cross-quad
caches came up non-coherent prior to OS initialization. Sequent NUMA-Q
support (CONFIG_X86_NUMAQ) was removed in commit b5660ba76b41
("x86, platforms: Remove NUMAQ").

Per the Intel SDM (Vol. 3A, Table 10-1, note 2) and AMD APM, the INIT
IPI used to wake secondary CPUs preserves cache contents and leaves
CR0.CD and CR0.NW unchanged (0, as already enabled by firmware or the
kernel). Neither the SEV-ES nor the direct 64-bit startup trampoline
executes WBINVD.

On modern multi-core processors with large shared last-level caches
(such as 504 MB shared L3 per socket on Intel Xeon 6985P-C), WBINVD is
not harmless: each execution flushes and invalidates the entire
socket's shared caches and takes over 100 ms per CPU while disturbing
active workloads on online CPUs.

Remove the unconditional WBINVD from the 64-bit kernel's 16-bit startup
trampoline, keeping it only when an incoming CPU can still hold stale or
non-coherent cache lines: ACPI S3 resume (where firmware may leave
caches disabled or interrupts enabled), kdump capture kernels (where the
crashing kernel halts APs without flushing, and flushing inside the
crash NMI handler would risk its timeout), and AMD SME systems without
hardware cache coherency across encryption bits (including kexec
transitions between encrypted and unencrypted kernels). Leave
trampoline_32.S untouched, since 32-bit x86 does not carry the
trampoline header flags field and still needs the flush for kdump.

kdump and non-coherent SME request the flush through a flag in the
trampoline header checked before taking the trampoline lock, so parallel
AP bringups do not serialize on it. The S3 resume stub skips its own
flush when that flag is already set.

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:  10.62 s -> 10.52 s (-1.0%)
  Online:   66.16 s -> 10.12 s (-84.7%)
  Total:    76.78 s -> 20.64 s (-73.1%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/realmode.h      |  2 ++
 arch/x86/realmode/init.c             | 13 +++++++++++++
 arch/x86/realmode/rm/trampoline_64.S | 11 ++++++++++-
 arch/x86/realmode/rm/wakeup_asm.S    |  7 +++++++
 4 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/realmode.h b/arch/x86/include/asm/realmode.h
index e406a1e92c63..e4210f1143e8 100644
--- a/arch/x86/include/asm/realmode.h
+++ b/arch/x86/include/asm/realmode.h
@@ -8,6 +8,8 @@
  */
 #define TH_FLAGS_SME_ACTIVE_BIT		0
 #define TH_FLAGS_SME_ACTIVE		BIT(TH_FLAGS_SME_ACTIVE_BIT)
+#define TH_FLAGS_WBINVD_BIT		1
+#define TH_FLAGS_WBINVD			BIT(TH_FLAGS_WBINVD_BIT)
 
 #ifndef __ASSEMBLER__
 
diff --git a/arch/x86/realmode/init.c b/arch/x86/realmode/init.c
index d97ec1b0bf91..8f9d70eb1afc 100644
--- a/arch/x86/realmode/init.c
+++ b/arch/x86/realmode/init.c
@@ -3,7 +3,9 @@
 #include <linux/slab.h>
 #include <linux/memblock.h>
 #include <linux/cc_platform.h>
+#include <linux/crash_dump.h>
 #include <linux/pgtable.h>
+#include <linux/processor.h>
 
 #include <asm/set_memory.h>
 #include <asm/realmode.h>
@@ -171,6 +173,17 @@ static void __init setup_real_mode(void)
 	 */
 	for (i = pgd_index(__PAGE_OFFSET); i < PTRS_PER_PGD; i++)
 		trampoline_pgd[i] = init_top_pgt[i].pgd;
+
+	/*
+	 * Flush AP caches on entry when kdump halted them without flushing, or
+	 * on non-coherent SME (cache_state_incoherent also covers kexec from
+	 * SME-on into mem_encrypt=off, set from CPUID during early AMD init).
+	 */
+	if (is_kdump_kernel() ||
+	    ((cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT) ||
+	      raw_cpu_read(cache_state_incoherent)) &&
+	     !cpu_feature_enabled(X86_FEATURE_SME_COHERENT)))
+		trampoline_header->flags |= TH_FLAGS_WBINVD;
 #endif
 
 	sme_sev_setup_real_mode(trampoline_header);
diff --git a/arch/x86/realmode/rm/trampoline_64.S b/arch/x86/realmode/rm/trampoline_64.S
index 14d9c7daf90f..3f96d7bbdbea 100644
--- a/arch/x86/realmode/rm/trampoline_64.S
+++ b/arch/x86/realmode/rm/trampoline_64.S
@@ -60,7 +60,6 @@
 	.balign	PAGE_SIZE
 SYM_CODE_START(trampoline_start)
 	cli			# We should be safe anyway
-	wbinvd
 
 	LJMPW_RM(1f)
 1:
@@ -69,6 +68,16 @@ SYM_CODE_START(trampoline_start)
 	mov	%ax, %es
 	mov	%ax, %ss
 
+	/*
+	 * Flush stale incoherent cache lines when requested (kdump capture or
+	 * non-coherent AMD SME), prior to acquiring tr_lock so parallel APs do
+	 * not serialize.
+	 */
+	btl	$TH_FLAGS_WBINVD_BIT, tr_flags
+	jnc	.Lno_wbinvd
+	wbinvd
+.Lno_wbinvd:
+
 	LOCK_AND_LOAD_REALMODE_ESP
 
 	call	verify_cpu		# Verify the cpu supports long mode
diff --git a/arch/x86/realmode/rm/wakeup_asm.S b/arch/x86/realmode/rm/wakeup_asm.S
index 02d0ba16ae33..3bc908af7c5b 100644
--- a/arch/x86/realmode/rm/wakeup_asm.S
+++ b/arch/x86/realmode/rm/wakeup_asm.S
@@ -8,6 +8,7 @@
 #include <asm/page_types.h>
 #include <asm/pgtable_types.h>
 #include <asm/processor-flags.h>
+#include <asm/realmode.h>
 #include "realmode.h"
 #include "wakeup.h"
 
@@ -133,6 +134,12 @@ SYM_CODE_START(wakeup_start)
 	ljmpl	$__KERNEL_CS, $pa_startup_32
 	/* -> jmp *%eax in trampoline_32.S */
 #else
+	/* Preserve S3 resume cache flush unless trampoline_start runs it. */
+	cli
+	btl	$TH_FLAGS_WBINVD_BIT, tr_flags
+	jc	2f
+	wbinvd
+2:
 	jmp	trampoline_start
 #endif
 SYM_CODE_END(wakeup_start)
-- 
2.98.0.rc2.307.g244b56dba8-goog


