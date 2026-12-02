Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FB03606A32E
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=arybIDR5
Received: by kanga.kvack.org (Postfix)
	id 240AB6B05D8; Tue,  1 Dec 2026 21:39:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C8ED6B0616; Tue,  1 Dec 2026 21:39:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B9B46B05E7; Tue,  1 Dec 2026 21:39:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D601F6B061B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:35 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 06E3440184
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:35 +0000 (UTC)
X-FDA: 85497487110.24.EFBF522
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3899A180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:33 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=arybIDR5;
	spf=pass (imf24.hostedemail.com: domain of 344QPawoKCIox7v28uv721u22uzs.q20zw18B-00y9oqy.25u@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=344QPawoKCIox7v28uv721u22uzs.q20zw18B-00y9oqy.25u@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179173;
	b=GI8OxWKzqntNY7N0lRteedHUaj7PhPUXMJe2aZhMqYwmZdx9d0yjXMnQS5EHISSqp6kysT
	ouf2WCFdgTaP2CFCoTZk3t/u6itqqkRLZytiXrEsZD6DAyZoA5ErrvsJSaAJGwcpYgClQ4
	WrQA23IlRBL15QfyiSNrnd0j6yAb2Qs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179173;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
	b=zQftUkK3P2rb+BoER1zalkKpw3IPFhFVFbik3lldaes+trp3qYoGSby1X9OYjoGTJkuHuP
	wUsx330m2dcEq81PpWFm1DK39DPiYTGuKFsoOPSGxL/6xhK4ZwND9AiJ9V18y0E/hibJs6
	E2IQ0wCCu8GvOAB++zrXELJ4sYs5ACA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=arybIDR5;
	spf=pass (imf24.hostedemail.com: domain of 344QPawoKCIox7v28uv721u22uzs.q20zw18B-00y9oqy.25u@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=344QPawoKCIox7v28uv721u22uzs.q20zw18B-00y9oqy.25u@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2edd25534afso108353315ad.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179172; x=1796783972; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
        b=arybIDR5/PKz5jDXX+vc9nlkH+5s8W2Kze+bjBHEo6m67SlaDMeSbe03osBp8efvSr
         /TqXCxpT7TSSIW753PoYhHZcp0kwSPQucklhiZzSkCU8xBOggQ3r1IxB9rSw4a3e7JWi
         O6m8VZQ6A8FUKztJmA3oQtr0t1kd20Wvma1pHQGBVLvug0Bczvoz41+O+eC9G99omGhp
         5vLO8vXMXZVVSOfZRm/+/T1xFa+2/ZYkehU9M1Zg0sIdWowUPWL2kmUZim4oM+Bm06Ha
         Zo2YVGKdb96Vli/n8jELOZBjNwFVuXEozpVTdPCAa2cYIMtc3qmXscVs+7bvqXzQ0uVJ
         SRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179172; x=1796783972;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
        b=Xps7zqFB1xL/T9ZpO1CufCq1UVlL1gIhqupD0EQuBFR+pfM3umoP274jTlNYZ9wOh/
         WckJ9cPh6kNbeCrueF6tzSYM39Wd11v1clkReBvLHTS3XIdmgWeq30eEmxUsMp0moTwo
         DaVqjtVzm9tcj3LNevoJpu14bfl3MqUZOJRnDOE3I5eqxXQoK+ZF7G7BujUOwQ8jZo7v
         PlUq3zYZfbil8Cbs9ZMHzMO+n82Bg/IAiUHRrz+pvlweubFuy8JIf01jCCkw3q6xyW2K
         3XMTJQ6ErUIFlGy6kxwwTDT+nIIJw6x6sO9GsBaKbGa6mj2iDfmOqfg8d6UVmKaHRsQd
         k+8A==
X-Forwarded-Encrypted: i=1; AL+hErENZxai0mTEEPbG4GZ/EUzR838ZfftQv9xnp8IhquO1ikx+/ar9o82lsG3vpETfSsTS0eX9/yWJow==@kvack.org
X-Gm-Message-State: APuU4Z8E+t7KkVgbeav/28mAQ3IZlvgGAJ9kMdH3eU76pQuR438LFKeC
	AuNEQKTqnpWQVQdSRzMQN6m7afvW/rVfWTBgqsPskevUk6oe8bRmG91aLfGdRSmx0yblXTaocnl
	YWqHU5+xZTLz8nBt4WKGNQA==
X-Received: from plbaz1.prod.google.com ([2002:a17:902:a581:b0:2ef:d0d7:afa3])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c942:b0:2ed:4456:fb2a with SMTP id d9443c01a7336-2f03f1bfa64mr384086535ad.36.1796179171595;
 Tue, 01 Dec 2026 18:39:31 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:11 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-5-jthoughton@google.com>
Subject: [PATCH v2 04/12] stacktrace: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 3899A180005
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Stat-Signature: oy59783omwi5pnc48pfkygjb5dwmumpy
X-HE-Tag: 1796179173-176120
X-HE-Meta: U2FsdGVkX19UJ2BY1sWvJq9AV78h6hdMKxHMiJlBDqi2FrtSan9oLeisNNnw3vf+FK3x19N9OMAAfDEtSQ00nUoe/vbJOeMEg/C0DR9dJXgCaRJtJ9JEud8Vmxt8zVh5FJPueu767Z84til4AANG9TklHfxi6ZeTKSPn8OAwtMASj5xAf/IFMu3TybBh4mxiFpwUmo1sP+CQB/JFrQtYs61tP/b5LLjdBBUNqI6Ax5yUfnbqn+L/eI7rUH/BJMnpk/wLTUb148w7EfpqnAy+B8Ts1BBe65AjiGYuGy31u+KmeJP008Io1DTLDbo3IEg//0+LlkpdZLJ4IFOHKHpEhX7/rWBHssKRANmFkbQLkMv95faHhtogxxX1DVTXq+N+r+RMW6aQjlkPMaRXLh7V2OJcLImlWl25W7Wu09mWIIYdA09IHVexC274w39pIHWpj1XSuwuP+1u098pXOVjl2ZmGoGBWBoFQSeDiSOEB+2jEPwdY6zB0bv4gonCScOrfD5cUIRMYgj/LgeEofdRVHyMM7cgaVrco+o3pBzhk9MsqoTW01lIvVBpd1B8EAOso/FZZoQH84BzNrBEzB6RSmO1d9v96z0cTyeRUG4ZUKUXakUlxdhvG3z3iODWHoMO8N3HWLddp9TrXgSpQmc497tzFkEMIl5XnS4aOumaildSFf35qsqlmCATe7ffZhnQp5IQs+9y3FhF2e4e16b7YjYs1C2tcPnjpcST/ggPokqKYkr88aNn9nUz0Zr7BnEldVHzdsERFXwBxxOCI0uMEOzdrpYCBk7YW1OrbFqctgDVRH11x9lDTlEMDjiOAPNzDeFDaqGZuid4FmOKv8Ep/4Pbbnfi53Ce5JUL+34D5wMZvZmF8QiMX8PJdg10QfOY6wKN3/MCyaQ9GZ29nDWh8t2/sQPcoi6Tqx6pQ8f53iVUnA5hf+eKKZUVY8wxfgfMsTZfYbTpkIAYU5D0cSnh
 v7PZNHaJ
 Y+7sahIFPZ55YE/16F4LrWQolQweSrkcMI1vtvrsQllvkqNzEL20kCo4QdFZ8H2Nn78E0UdydLjk/i7gHsftvA2V8qfpax4IuYm/xGi3JuVG6zO5ZgssXc53r5Hyer7WaBw8GSyl0dMuXbcOM7b7kKGADsK3r8wvSwmymO5nXPEl+D/Aof8IywupmzMihLgIswRh7LXr5H7iELPfvC/XzG+U2MJ6J2Ha1Cv/FSaIshO1DZq2slLdvNdVL1hpuWqRHbozGFoj0kZAl7e0bmYuSDX0teuQd+r08kWP68DLSt9cbfpOiB1A3LzgzfNlO317kKUAitYDR/Bo9tWqoXvtU71EQGDPBRmnp7/BJT/p8hWSCrdP2GjTNajGB6BZzDAXj0rWtT01CmWMh0smDYVu7hGqwfFvxP3xFlje4AxZJL8K9T8S85xuU9+N0fihphbOfqaRXdBH9esLd2uMijmKCv/cnwK1oXwqX2Wmv+PvD3Lcgb7ezgV23SE0g+rR1pAJ/AO/YYB5Lmqetu3C6QEHsga0glthCzYreJZaPI5sFtEZ3hJaKUxNS2wXHwWN8gUu2cIvgreR+u6VlhBsMQ48kfNi3tDaa2HRmEh/s44Isfy3c64iL2lWehgzAZLZMaTq+Dikh7DojW32knZoB3dkV0OENoyVq+YshFv6WcQ2H+POg6j399H3J9CdPMDeb+tlvWF0Q7ko8uege1P8w6TZHOpzkydJE2eQcynLqSCAEwdT0kEGK1K72Yciwf4U1lglDZscM0t2s8RlZSgZcs9OeMfic/EBOCe5hVWF+WRL/c2/5kyY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stack_trace_save_user() only refuses to unwind the user stack of tasks
with PF_KTHREAD set. It used to check for !current->mm, but commit
7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
switched to PF_KTHREAD, as kernel threads can temporarily use a user mm.
However, that doesn't cover all tasks without an mm:

 - A user task that has already gone through exit_mm(), e.g. when an
   event fires from exit_files(), exit_task_work() or the final context
   switch in do_exit().
 - PID 1 before it execs init, and usermode helper children before they
   exec, which are created with user_mode_thread() and don't have
   PF_KTHREAD set. E.g. booting with trace_options=userstacktrace and
   an event enabled with trace_event= unwinds PID 1's "user stack"
   during initcalls.

With the ftrace userstacktrace option enabled, the architecture
unwinders then read the user stack without an mm. That access does not
reliably fail: the user half of the address space belongs to whatever
mm happens to be lazily loaded, if any, so the unwinder may read
another task's memory.

Use is_user_task() instead, which also checks current->mm, as perf
already does for the same reason since commit 76ed27608f7d ("perf:
sched: Fix perf crash with new is_user_task() helper"). This also stops
unwinding the user stack of PF_USER_WORKER threads, which never run in
user space, matching perf.

Fixes: 7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/stacktrace.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/stacktrace.c b/kernel/stacktrace.c
index afb3c116da91..f96a5ec12f6c 100644
--- a/kernel/stacktrace.c
+++ b/kernel/stacktrace.c
@@ -228,8 +228,12 @@ unsigned int stack_trace_save_user(unsigned long *store, unsigned int size)
 		.size	= size,
 	};
 
-	/* Trace user stack if not a kernel thread */
-	if (current->flags & PF_KTHREAD)
+	/*
+	 * Trace user stack only if this is a user task that still has an mm,
+	 * i.e. not a kernel thread or user worker, and not a task that has
+	 * already gone through exit_mm().
+	 */
+	if (!is_user_task(current))
 		return 0;
 
 	arch_stack_walk_user(consume_entry, &c, task_pt_regs(current));
-- 
2.56.1.911.g883d8bcb20-goog


