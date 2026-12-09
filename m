Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91337606A696
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AKih/+Gd
Received: by kanga.kvack.org (Postfix)
	id 379236B05C1; Wed,  9 Dec 2026 11:38:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 302DF6B05C2; Wed,  9 Dec 2026 11:38:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17C236B05C3; Wed,  9 Dec 2026 11:38:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3D2446B05C1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:43 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C26C716043F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:42 +0000 (UTC)
X-FDA: 85525003284.09.6C89BC9
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by imf23.hostedemail.com (Postfix) with ESMTP id 1173814000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:40 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="AKih/+Gd";
	spf=pass (imf23.hostedemail.com: domain of 3D4QZawoKCNwHRFMSEFRMLEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--jthoughton.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3D4QZawoKCNwHRFMSEFRMLEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834321;
	b=5fQSFVNnMIhzoOWIrQ11guxVPFpwaZ5/Z/na8OZUS4wAWr/2i+9we/ytzHYBfKnpeisC2o
	KM13rsPztEP82xgOThcg3C3WAiFy8MkLUeoUhibtIXnfMRW5aNaKgKEx6wmo3ufJg5ItTT
	5fTV3bTHGghZ/vgP6sz62tx4689p0V4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834321;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
	b=2kwhQRFRyyWS4tNWUlCLOVS0B4AZJS15J87oNf97HcNXWOIjuLBD0hfrVTqN3Wr0fZAulb
	z2jM4ea3Zql8TNX9j/SUJdCDvM4sRE0Em9I7UQ3bIg+K51Y9MljO59yalmoYBnrOPmPHrw
	U6WpbGJP+KuCEpQs1n/8IdujL/mapCg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="AKih/+Gd";
	spf=pass (imf23.hostedemail.com: domain of 3D4QZawoKCNwHRFMSEFRMLEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--jthoughton.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3D4QZawoKCNwHRFMSEFRMLEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so1228012a12.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834320; x=1797439120; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
        b=AKih/+Gd3hxzzfz2S7Rz2y8vfRmgYOczyN+P33ehFIxZN0RBK9jXa4W2nHQaffJmO/
         dVvk5KclliD1vVQXoes3bZ2hPn+9fm1z+mLhLhMBRlQ47uQcoJMMRsw0qWfINlDcn0dN
         uPMRVEG2qiCoGbz9tkqQZmDeKLRaYqMH0xQNFWFkXH1Bbl74T/1Xh+JgKZm0TPcW9MQ0
         5Ym/M0RPueANgjwJlWR4TRMcmelcw9npBpGqKyDHUU3+KmBQIQaTrgBYXBnPJRHMZK0t
         EMJd70S0jMH5reK9Bzd3uElvUJpFcUcJ1UeOIIfjdT2pU+d0jFXolFO6yeAMLhlcxcEA
         +NrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834320; x=1797439120;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
        b=Qbs+pfQdCd+B+7MfrkOAi/YNfzfm4CV96VOocJPUOEGSuzujX+Z+c1NDvy/0s0pIXn
         XmhTts0U+6bdMPYdOs37c/NmjIVFGWIbtxS1OhLU3HRQive2QV9e3FcEVh/bLl1BPpb3
         wTuVwG4gYDMX9hekZl6+KW+LpxTcORxnatLveF70/pvnCE1Pbv3+hqxKe6qRR0I88y2z
         Vg1czfRlBF2ZUa91ZKhZnvOjJxV1uvt7ddo+qlh7k9oa1lwP+vr+/SuVD/bK4wMJY4iX
         WrAt1bw0f+PMeWyVx4Li2tQrEJX6Jk6VUgHDAZbhJO11RDCpxBDZyHe4/9PnHk82nYlk
         NyWA==
X-Forwarded-Encrypted: i=1; AL+hErG00LvaFeQZePftw9bsPlYwLsgvyxWdcYDv+bYbD2gXZb7/Kohc+bw/vmGfoD0Ir8RAdBkpu3nmtg==@kvack.org
X-Gm-Message-State: APuU4Z/psfAP4SSiarwDCbFKY7QhDAzd5fyairk5rACODoLlnfv31Gwq
	rI2ySIazvtjd+K8Q2ZtYW/MbWcvkw9oUqqiCfnwyN2sDa8+JB7cNylOxatuk22SnrtxPay3cSxQ
	Vm7SKzbPyXv3Ipdqm2+nCHQ==
X-Received: from pgak4.prod.google.com ([2002:a05:6a02:6744:b0:ce1:6561:f5ea])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:a98:b0:3e2:6f6b:467f with SMTP id adf61e73a8af0-41c5b2dfc4fmr3776776637.33.1796834319551;
 Wed, 09 Dec 2026 08:38:39 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:24 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-5-jthoughton@google.com>
Subject: [PATCH v3 4/9] stacktrace: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: bnyo7dndksio4n16pz46f5kryp3bxmod
X-Rspam-User:
X-Rspamd-Queue-Id: 1173814000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796834320-373686
X-HE-Meta: U2FsdGVkX19G9WkDYiOiipjOAaPpZbR553ZdTkBPap9CqudjS47YZIwT2Su4psJ8UliJ3F2s5uv3h5s+w/GMyGJmFL8g/r84ySt2n4JmK/FyA+3G7HRI6R/Z7GJ8kXJAMbK84fY1MPksz5DCEwDJOqvMzpBhkd5iRzoqOVLrhsfYnBkXXAeZ/BAim1oZrZVOF/d2D+p0ollSxfhNN/753UC0IqEQnCvUphYBNMvUqQculSrrkplGErSsjyf3PjSF0m4z9YPOBf0njfjwYzGxU4iQ7jm4ftlvpzgcUGJN+9DB2DlrhIyCIGvRfdi4yXGTMPf5EKtBeo7uuDf82LeE9SPykC5HLmenTPRPwYmkaGDSWL/Pgr3U6AI5/BRSjYL7SRFxov7kbz70jqyfzT2HQBTEq0G82Xk+5r4mFMBYSlPAywo6y/kB4xiap7DoB3sOIkKFVYt0rmwejbQqIFQkRis3MM+ywPDZP6q6EAMzGgRVG30i/5C/BMuwXDXCrWoFqoCGYoQD2/ZAhnEk8mJi+4RywlEVEEPQs7RCV5hXdXiaoqJDi1uXd/GBhZ1cUSEWoD9E0JuD2STY6zQJrtDOjyciWLWQeI+P5jUxVDyhQod/zGX7z4RQt3DcOM51hRUgmxlx14oEja2bGAObixfS53r+ZeWUEV0tlEQ2uEU6fidfioac/pVmn0tcAoNCYThphkvfmVufgpoFIgts22owjpccbIUAPBmRZfFZx8dSeVOvs1XsaR/rjnEryxs5qO8rOoB7F8Latr7E9PglC8FG9Bbf1mcVXe8CVzRFZLyhLeZNvE4GUryt8xpbVoi+pPW5lPm1e7/IXTOv1jUCMUTaxATP0Q0HrV6dAkyqteiscXuwUuLVBd/DmYRokDCWZRy1ejooV7j2/EhcGY4eN1vLz80P2wKnWgCBYsV6cbPh3op46O/C2Q5DFXd0zP5EsZHUFR5yljGtLRzg+xy/Erb
 ZhAbg7VG
 ni9mv8pP+KYx5a83dJ+PTG4ih//HVW19G98wzuLfn+GPmuYCOx8i15LPMVevgUGr+Ft0p6XFPrsePPPdrtzqL86oOgXWw4zX1qgXIuQBUkGod3si3om7OMKbudX+r4OoN+pmR40nSkCsJg8hfv9Ph37DlecTdzidtJlvBKrbMxJ53FEb0FugaJJ8Jk6tOHyea0q6Cmg2u+Qr4/lKQkq3t2cmFqIXZeDMDZGswTNLdoUvftEWttiBU8b6IVZUqvR2QZF+AfOja7RYsK3e6zpa6H90wNGrAeGNI29GcsUY/yJZUGgvalj4g0u6WSzwucR704V/g3sthcu9VeXVByZkLfzjN88lSimFX0c4Y2l8+KEoNBKlLrTat9YQFP6eLCuuxf0OgL2lPVfNH29KnpFpuXr4200jVIEa+BozFj0d0U7tfN57H3V7Pjohsrp1xOQz8zpQt7S60ztEGVLOiRwe8Yt5BibaA+7PGkv9gh22N1B19+RIEz+3r9WgK6eSgEDk1havlaMBEGlps4ZCLHzTScdlPclSSUx+C3N3i1U2lKWlesMdSdr8kiDo9+9B2WimedAei35iA+OrEMHolme7Wmuenaz6Cl866C6n5u+BcTtil9zEo7uuHDRDQPZPd3mqE8MEP8Ali3WIe+9dlWxHl1iB5Gyk94fvtEZtBB4pox/fUL9A3pwdmigXQ3XXwLOrLlco6YRIZoPnBinVA1AQD1Xcuc86U7ytyQVep4NN8GFbHUy51hXruAyhbGxIzHWhFp6QREsfis5Ve66zBybwXHM7vY0Lr5+WZWZd1d0Li7uyshGXApoTKym8VUlavj4Ok7OJi9Iba2ba0zoGfhwceE20RN41Mg3Uu6p35fIWfwQxhESsWQ+o7dDPVmg==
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
2.56.1.987.g2ec0ab4260-goog


