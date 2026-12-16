Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 932F6606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 03:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hepkr9UX
Received: by kanga.kvack.org (Postfix)
	id A792C6B05B7; Tue, 15 Dec 2026 22:42:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A296C6B05B8; Tue, 15 Dec 2026 22:42:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9668F6B05B9; Tue, 15 Dec 2026 22:42:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7450B6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:42:02 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A54781C41CF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:42:01 +0000 (UTC)
X-FDA: 85548447642.30.3D34BA9
Received: from mta0.migadu.com (out-148.mta0.migadu.com [91.218.175.148])
	by imf31.hostedemail.com (Postfix) with ESMTP id 912D920005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:41:59 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hepkr9UX;
	spf=pass (imf31.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.148 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797392520;
	b=oIsdDcIp9FtGGyy46UpAhP2NXlmAnoEeD5c5+kmjhUiqqu7aH2m0O3DaO1uVw6huJigFnj
	D8fcI2+0dvZOmzsV3oXzGC/oSoE+pLhuqLn4QHA790p4DPgIXZdPt5BU2aV6dP5gJzs2Tq
	RaaO4yUnNkWQa5MQ5bMDbilWLal3M4I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797392520;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I77/5d/QE9AoR0rREs9O5BgiMYsQfZO9JKNDczTcV7Y=;
	b=O8JZ+PZtXqDJJC1lTSNpGJZceBsaYtr2UKPuVRClEMFeRZ2KcAfskyo3LotMT558ZAtXv/
	j+9RzNe9KZsNExftOFARevRglzae4fw2vaX987km9qPYhjjFZu6I+YIPRnnPUUVu3EQtZe
	9n6ZrrGOJginLVcghSCtnLgdrm3jkn8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hepkr9UX;
	spf=pass (imf31.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.148 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7sBkn1NnP4wkxN8kG4oDI44kAxF1TI02t7FqRkV7pnU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797392518; v=1; x=1797997318;
 b=hepkr9UXKyw+2mle71xAwSC0KpkQP9uaXSWRX4GYiMKlbCRUVFR+BUwaY9w6vz8ERaIuNqi+
 I2eeKKsbi3WWmTdKFbMhs/IEm75jMxGDU8cN6eGtbDzFa/4UvQb+DPvk17mjaXEzGcr8wixezmW
 lnswfmPwymkVJs8ShWKvhIgc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 313fc7b24a0a0103;
	Wed, 16 Dec 2026 03:41:57 +0000
X-Mizu-Trace-ID: 313fc7b24a0a0103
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
Subject: [PATCH bpf-next v2 2/4] uprobes/x86: Don't WARN if an optimized probe can't be written
Date: Tue, 15 Dec 2026 19:41:24 -0800
Message-ID: <20261216034126.786115-3-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 912D920005
X-Rspam-User:
X-Stat-Signature: erad5noxehn9kkeph64mccak47thymdh
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797392519-689346
X-HE-Meta: U2FsdGVkX19SdbC3USCMBZcAPQFJMQ/gGQdd3fqUrC7jYDlOfNGtcHBNgrBajAtWfwuPKLq2ar+b4AfVks2M9Kkb1+EZ6bsA2C0ZX5qYG19scLO70bBomqFJfNAODRnOwghHX+mrfJ52EOZIwMyBFp0PewH1qMhWWJ6bNiC5whIRPVNKRCPK/RjmtieI1Gp1TS3NpHKECM30/r2Q9apSYH3EgP6okcC1G5ssvwE3zTuhLMvoZsfbAqfNc9cP/J9Vdx19ADV2zrlgiC7IaiUCdGxzmMQYHHrwfGBUjoLnHrSRQyw2C/v/8ZRtaUJcmGm0LBSbT35GXWU4aW80LvwAM4u32G6bXUC/T80iv4+j6FzvX3j+6H854ZM9OieQcBIIgNa6pqzG8GbjEnW+AAhEDSeiU68al4+2biJQ+WMsGGgjuQJnOAXjdN6fNR9pw2zXCae5DX5eLQRQKUYYXzFnPzHh136Or5PpEkmpGAcnPKyF++FMDVn+O8PbG+jjUX2NN06tP5Mzc3WJHHt6/sIaGAuvZ8eDeV78ocWSTr1/U1DaqNYRAwqOChc7jUshguhq41+IjvitgWHQy4ntN3xYXPx4y9dmwkeFXZLNyBggL1KZ+Jkq00+KdeFVYkva+dPU53F7Xnsd3eEC+aqYv4s2dTBS2r/+NyJudni48xI9v1G0D9p2jJKTSVhGIFIUWCi1tSBHPIyGVKm6Qe9krMkUWnEkHaNLIZISex5MEMqHw0HE9/o/cx8kEO3zgXVwYzytpYZQp2drg2BwPRmhYEbmLi8v+49FziRjXaz021odzNv2etsce1BEYdm7dyOfHJuZNZlUlU1ch6914ICLT/dveHAA+7qqQfYKeSfa2efST/dVKv5dXEC1t6VdUvUCJIjIox82dDdQDZxogS4rhnRrdGWbLt77gEbhcG/9PHantple5aIwmjeCNB7NqEaC7U+DIvEFZSNVUmP1m29kbm/
 Ojd2uaZw
 rNR8b6UknhOc12XjrvKoPy179s0fuz6uuWfjMjeiSMDXC8+GuOUrSOmKaD/86xqehYSyqkrnzqGQivCYq4uA53ILZr3O6pQW7YvIQazGP1oRuCJQ2/558PspiFl135EISDcnUhhlIs/CnnAs7ycgcVgZlDrF0BMExyfuMkZFIsY/9R0FZD6t7bsNtpJxdb7GwlN8rJJe/SACuuYlmSI03zb+hawnoGIo7k40r9l46uED3wHrvTi7GMcR9sjltXen+X5JrHw7B9aZJm9wx2YGWCLUBHvA+jUyMwCVps7Tef63qAOX/7ldynOXVOafiJAHHVGJ59v9iQeRMhkxvlgxwInXNe8vxOcK5OyppO92wV9wrgzRDG3cvdp0dXCO5S9tQkxpsRfBICTuqiyTJ5/3rXhe5e8BfG4T3M44JHtez1TBOAGjn8tnsdRw7pffwoMsgBOX8yCl1gHIO4lvJIQJe97ueUaYj4Lw4xT9r1z1kgBIe7b1nzdAuKXW7gqd/ViUjgRToD0mPDpOm1SjHfOWUeNGdEdN3fizYi49x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexei Starovoitov <ast@kernel.org>

__arch_uprobe_optimize() and set_orig_insn() do WARN_ON_ONCE() when
uprobe_write() fails, and user space can make it fail:
- -EINTR from get_user_pages_remote() when current is being killed.
- -ENOMEM when COW can't be broken, since memcg is at its limit.
- -EINVAL from __update_ref_ctr() when the process cleared the semaphore
  of SDT probe.

Kill the processes that call probed nop10. It warns in 8 of 8 runs:

  WARNING: arch/x86/kernel/uprobes.c:1186 at arch_uprobe_optimize+0x291/0x3a0
   uprobe_notify_resume+0x1c3/0x4c0
   exit_to_user_mode_loop+0x63/0x4e0
   exc_int3+0x1f3/0x250

The next patch calls set_orig_insn() from fork(). Kill the processes that
fork while disabling a trace event on nop10 waits for mmap_lock of another
process. The kernel with the next patch and without this one warns in 3 of
3 runs. The whole series in 0 of 3, while uprobe_write() still fails with
-EINTR in set_orig_insn() 82 to 122 times per run:

  WARNING: arch/x86/kernel/uprobes.c:1175 at set_orig_insn+0x12d/0x160
   uprobe_flush_pending_mm+0x199/0x260
   copy_process+0xd0e/0x1550
   kernel_clone+0x116/0x3a0
   __x64_sys_clone+0xcc/0x100

Treat the breakpoint removal as best effort. arch_uprobe_optimize() marks
uprobe as not optimizable and byte 0 stays a breakpoint. set_orig_insn()
returns the error. Drop both WARNs.

This depends on the previous patch. Without it WARN was the only sign of
the bytes that set_orig_insn() cannot restore. Hence no Fixes tag.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Jiri Olsa <jolsa@kernel.org>
[ jp: retested the fork() case and updated its description ]
Signed-off-by: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>
---
 arch/x86/kernel/uprobes.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index b219e48734e5..5946e49b87c0 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1170,11 +1170,8 @@ int set_orig_insn(struct arch_uprobe *auprobe, struct vm_area_struct *vma,
 		int ret = is_optimized(vma->vm_mm, vaddr);
 		if (ret < 0)
 			return ret;
-		if (ret) {
-			ret = swbp_unoptimize(auprobe, vma, vaddr);
-			WARN_ON_ONCE(ret);
-			return ret;
-		}
+		if (ret)
+			return swbp_unoptimize(auprobe, vma, vaddr);
 	}
 	return uprobe_write_opcode(auprobe, vma, vaddr, *(uprobe_opcode_t *)&auprobe->insn,
 				   false /* is_register */);
@@ -1197,7 +1194,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (ret && new_mapping)
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1


