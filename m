Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDF28606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 03:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eMZmR4Lw
Received: by kanga.kvack.org (Postfix)
	id F33D46B05B6; Tue, 15 Dec 2026 22:41:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0B5D6B05B7; Tue, 15 Dec 2026 22:41:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E21646B05B8; Tue, 15 Dec 2026 22:41:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 618516B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:41:54 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 461371A08A6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:41:53 +0000 (UTC)
X-FDA: 85548447306.11.F98A2D0
Received: from mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	by imf15.hostedemail.com (Postfix) with ESMTP id 4D999A0003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:41:51 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eMZmR4Lw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.14 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797392511;
	b=8VL4DSHyLCYDiXl9t03eLy+l9steYMyAdQT/SXFzZfLH4Xig29V2UwU49XwEnIFu7g5Ink
	H+jnnlN3CnBxvfc/1QzSIjU7UMXzNremsTJFe+PPtChxcgaelWGd7hjRvMXRxzGFjHRgIN
	3lozPoKU5qE3nrmZGR1ck5G3W5gppoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797392511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bC5gwpwNvQg9ViWqDkvRY1XDroADrhRgw7nrB/pJFCk=;
	b=yfbWXwgycBjKxQdVEI2Q4+Va5R/Vb3o1kjXY63yrxUT6edR1LoEt++4z3+q3Uf++3x2ebI
	QLqGKHJRvaEBzlDqMhBMcqjDKyv8kgaiZz1bUonlwV7piLVpgLSYAymdKoHTEY0c3mauyS
	ftp1VbMp0QaH1J+95UwDyXRiRpyMwJs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=eMZmR4Lw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.14 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=aeADke9e9CTZJ2a8SuvdeLU1DoL/gntgutilW27SQFc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797392510; v=1; x=1797997310;
 b=eMZmR4LwsjP3qvZEw3P8wz+TZT9W78+AgkPewZbp69MC75slb/r/6E9EJ2hJ2AINGSTX2kWY
 Nv2pH9M9/hKIJ6Z3My+GHF0kZ4PrUAAVb/nRZtv4MfLPeJggcC+C6NDAnVw/vF7K+nj06s/jyD6
 Dsc0p01nvDoVQls96QB3FeJQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5268f1babe4e1515;
	Wed, 16 Dec 2026 03:41:49 +0000
X-Mizu-Trace-ID: 5268f1babe4e1515
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	ljs@kernel.org,
	jannh@google.com
Cc: alexei.starovoitov@gmail.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	mhiramat@kernel.org,
	jolsa@kernel.org,
	akpm@linux-foundation.org,
	liam@infradead.org,
	surenb@google.com,
	david@kernel.org,
	vbabka@kernel.org,
	hughd@google.com,
	kees@kernel.org,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org,
	gourry@gourry.net,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v2 1/4] uprobes/x86: Finish an unoptimization which failed half-way
Date: Tue, 15 Dec 2026 19:41:23 -0800
Message-ID: <20261216034126.786115-2-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: mpxxdzgkc8j1km9dcfwumqxgwx753ehy
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4D999A0003
X-HE-Tag: 1797392511-800425
X-HE-Meta: U2FsdGVkX19nruQD5ucGP0saRyq0CQT55GWozd0dk38QJoyiSIVJ0Bf2/43hAvekFULgY7dRaivEVeM21XsHpESxNBwRgs9Q/dl9LK+XvgUGAx6/+gsjfEWt+vekuDoPMh+9Gf6cBTdhctRuhwLJQEjeaLDSWjEZDRKQoTpGwXRMeyLDTUw7kHfqbE7zzRErJWhr0C0e9HQ1bi76PhjsTaJOIjcjk05cZdnnpatKZfaSOpyKzdqTWnnlnjb61/upOoDvwBuBd2E1bXV35luRZnTjpQhz5vbda606We5bdV7WEpLZVBxhgymiRgGrFID/nRthC5/MXJIuztun5AzDGFRIziW3JLRef2m07ideQzJ0W9GQTG0YQ64IdcNPi8hdrPbtJNAP2WYgdxsv6sbRaSVgWI56WzN29VIAXIqbZ5O+L9GQ3QjjSzK3DsSG9KBP6rVtfwpFWS9n31ZtnL6gBrTHeYT6iHQscqnXRm0m0JXaO7/weVAepIjO/KZRkcxC7JCZKifn73bnVyhko127Zph+0snBuaZlxaTlGtVOMzCRcKZCmIpG6epso6hCqd2NmV9KQF9gOKnICiRAAIkY7IQeaYsH0dkA9e3Vd0Lbo7a3jZeQ4yV7lYYccvG1/MVq2GZrvUjbHbAFTaEnJkzNhDotlCFolCjPp/p4yPFr+GPPStiBXteUXq+OQOfyEDIjjRawh4r00Tsuza2ge2vG27MtRFt/p08ZcQqZi8j6Dz2N4dhod2NE+n024MgKkhS4CQlnhgetFKpTWNGq0TyD+ec9ih9sMtUahGs21eqDefkd3qJe0tWgabBdyxxsDm4Vc2GyxEeNqDrrCOGjeCPCtgkPpvwchUcQmAUdUTBInnRIorJWPh3kUvvxJNX2az9ZCyUyPkrjI4lgqOyt4LZbwgLKQkt4HPru2+Qxn/g4qfq3MFJa2V69fmfoJdFe7Nmwlh2PGfn//Fkz1BoQFYX
 RKVGklIF
 dW9fdfIAMndF+bfQJqWz3nGQR3rkif2hnK98Zi7HpGga+83A37IxS28mv9rRTXSI/5P1Zv5vFZg4JGuFTJoM2bnIKVlB6OsRJu8Y0B8N0N22Xt0+RlOWchHm6y7tYqkgrWo1rLQKROlTjPjWaagVdxmR45vmMf4Khq/vJdeUgEp//uPHLLmV0Tr1jaSqIMfGsVD31Rk9FN0dwgp5dp3Oz4gMQgyma78TsppSjrArhS/BKRR/9T4BKpnYqdvLYzunRX8rYhN4a2SImEPHhP4fHjwZ9zjtGYubP3MJb4EK8W2Bf42L5Q9WpOz2VK8g77Ayr/3OrMc1O+gUKEqyck/p/y1pmuA3MV2DWX3Cd0L7joRl2y0Ry1wY/zp5VXA9sfcSyG8XvlS3C6MuhGNkRY/8qeroReHnuFIpNiZ4WvymtW66XJjoBrgSZXY5ooaT2PxiMk2Rpjg7EJhIKbK2Kq3dZOEsZHmQFmXW9jnFQy6T28/j9P+yE9FilU6m0IE/XPbTU9B8IPmjAMzSVngGiaCCnZxPHvUqK73RBWTvyNh5/fVmB5zg4w5whQaWqErKMnOUurja3WIeE1sGJRlIPdQE3Y1IW4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexei Starovoitov <ast@kernel.org>

int3_update_unoptimize() restores optimized nop10 in three writes:

  48 8d 64 24 80 e8 d0 d1 d2 d3    lea -0x80(%rsp),%rsp; call tramp
  cc 8d 64 24 80 e8 d0 d1 d2 d3    1. trap new entries
  cc 2e 0f 1f 84 e8 d0 d1 d2 d3    2. restore bytes 1..4
  66 2e 0f 1f 84 e8 d0 d1 d2 d3    3. restore byte 0

uprobe_write() can fail with -ENOMEM, or with -EINTR when the task is being
killed. When the 2nd write fails the result of the 1st one stays. Byte 0 is
a breakpoint and it works. But the next set_orig_insn() doesn't find lea in
byte 0, takes it for a plain breakpoint and restores one byte:

  66 8d 64 24 80 e8 d0 d1 d2 d3    lea -0x80(%rsp),%sp; call tramp

Nothing recognizes these bytes anymore. The process keeps the call into
uprobe trampoline, which can be unmapped already.

Teach is_optimized() to recognize the half-way state, and let the 1st write
of int3_update_unoptimize() skip what is already done.

The failure wasn't reproduced, but the state can be made by hand. Attach to
nop10, call it to get it optimized, write 0xcc over byte 0, detach.

"uprobes: Replace dup_mmap_sem with per-file synchronization" needs this.
There fork() removes the breakpoint from the child's mm. When fork() is
killed in the middle register_for_each_vma() removes it for the second
time.

Fixes: 554ba38456da ("uprobes/x86: Move optimized uprobe from nop5 to nop10")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Jiri Olsa <jolsa@kernel.org>
[ jp: updated the last paragraph for the new fork() path ]
Signed-off-by: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>
---
 arch/x86/kernel/uprobes.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..b219e48734e5 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -896,6 +896,9 @@ static int verify_insn(struct page *page, unsigned long vaddr, uprobe_opcode_t *
 	case EXPECT_OPTIMIZED:
 		if (is_opt_insns(&old_opcode[0]))
 			return 1;
+		/* An earlier attempt got this far and failed, nothing to write. */
+		if (is_swbp_opt_insns(&old_opcode[0]))
+			return 0;
 		break;
 	case EXPECT_SWBP_OPTIMIZED:
 		if (is_swbp_opt_insns(&old_opcode[0]))
@@ -1109,6 +1112,17 @@ static bool __is_optimized(struct mm_struct *mm, uprobe_opcode_t *insn, unsigned
 		s32 raddr;
 	} *call = (struct __arch_relative_insn *)(insn + LEA_INSN_SIZE);
 
+	/*
+	 * INT3 followed by the rest of the optimized instructions is what is
+	 * left if int3_update_optimize() or int3_update_unoptimize() failed
+	 * half-way. It works as a breakpoint, but to restore the original
+	 * instruction it has to be unoptimized like a completely optimized one.
+	 * The same has to be done if a debugger has put its INT3 on top of an
+	 * optimized uprobe. The trampoline can be gone already, so do not look
+	 * at the target of the call.
+	 */
+	if (is_swbp_opt_insns(insn))
+		return true;
 	if (!is_opt_insns(insn))
 		return false;
 	return __in_uprobe_trampoline(mm, vaddr + OPT_INSN_SIZE + call->raddr);
-- 
2.56.1


