Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F105606A338
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JlhG5d5y
Received: by kanga.kvack.org (Postfix)
	id 638216B0619; Tue,  1 Dec 2026 21:39:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 54B966B061A; Tue,  1 Dec 2026 21:39:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C6566B061C; Tue,  1 Dec 2026 21:39:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 048A66B0619
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:33 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4567BC0194
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:33 +0000 (UTC)
X-FDA: 85497487026.28.220D1AB
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by imf21.hostedemail.com (Postfix) with ESMTP id 875021C0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:31 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JlhG5d5y;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 34oQPawoKCIkw6u17tu610t11tyr.p1zyv07A-zzx8npx.14t@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=34oQPawoKCIkw6u17tu610t11tyr.p1zyv07A-zzx8npx.14t@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179171;
	b=I/NWYwJBlwGb3NmbgO/iPdlqjDUI1Z9FbuCbADKx9elIe318zrGxu6jym2iHGcAfI5Chdq
	6mLg/853HNjY1/4bicM22sgkcuFtxRmbXP03srDvDS5A3hvDe2QyXNa4PbKH6x2jH3Z1yJ
	Kmrllwwy2wK08mPvUOs1o5/+UwBMwc4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XOfc+B9w1wztxJFjul51djZXA4GFrYS5waC3jbFTvSo=;
	b=1P1KW4rBQ8tLpm6PJhai6VKdiUtbe7vy/0eweq4wt1l6e3tCW2Cj82x/Bl6BDH+ZaeM1d+
	oSf0b89b4Jsm9DfnufWcK8xkbgn4UaPJBg5aHDNX8oTj5n7AoPXBpFgY4TBRihWo5/QXxU
	agwodSkcg38M2hX1vt8OQJ2MyR688rI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JlhG5d5y;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 34oQPawoKCIkw6u17tu610t11tyr.p1zyv07A-zzx8npx.14t@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=34oQPawoKCIkw6u17tu610t11tyr.p1zyv07A-zzx8npx.14t@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1940508a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179170; x=1796783970; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XOfc+B9w1wztxJFjul51djZXA4GFrYS5waC3jbFTvSo=;
        b=JlhG5d5yqYWztB/uY/8ilasOiPQzC2gDQhu1WmqD7mWmpfjr2Y2EpqqCmVIReurbFn
         S5zXF4X/8Sx51bGIwPtE3hxe2sYaqdXzuQzXXwZV6VXzAD0e9jlJy9ks+TmbfOSswJlk
         wQzUfFXpXEBNguEU8HHGOL3oEKdAUzha4ow4Igf/AH6/RuSsBTwvjqpCS69i7ujMP5tJ
         KK6RdVmZA4XAWGXs8e+RAbFE+qeKp5mCQfGAGqdJlGpAPHc19lFP1qyClFAzci4/FL1J
         Y27W9nRuBZ6XfwKQ34ztFQztmKU+hq/uD3G6OPebj1bZholz70u68oo0xPZL1tkMc3K0
         vCPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179170; x=1796783970;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOfc+B9w1wztxJFjul51djZXA4GFrYS5waC3jbFTvSo=;
        b=2HZABraDVL9ygoWtv9tWs+6ryTE3plnGxhHJB4ikiV67IZxmll/9gecNW+cAuDtLkV
         5DzvY/pYcxl0Kk908+k393PsF2hspzzfAiEkeQNkLtMZSbitsIKEttkydKaEXufRnxuQ
         j1el+lNBv/rhi3YLDIURmFeFbvVyxLzHNnID/0xA7SoD56vCeuo49CB3A4x20hMaPtsB
         nbCHvhlUdHNZTtbDBd8Nagj7N4bbXobTJYKUvO0sGmwYW48dGAiKPvl1QNH6/fGpr2IG
         +sgP61PqLwyPTV+dt3C9UcJpmSKZGEgwJeW89kIasP00IufLyUTQjlx/p2/pIbRlbLoC
         Oicg==
X-Forwarded-Encrypted: i=1; AL+hErGRJZrN8e0z1PpFi3+EI+28QqtTfqpB5cSNxobeeQSIChjg7Dl9ZcsRSbeUmg14FEXtsiCDJBM6SA==@kvack.org
X-Gm-Message-State: APuU4Z8SYVgydNQaG7fcs8j6U8APgr3PmgWpd0ARTdjgEpuFW6dn7EWO
	hplHGOmRZVfIsJRBaFDMt3gfC4I3cXgaGiYE2vJa0mzp3ol3pmckKgV/gFz17a/2qMrVXtITEXZ
	h/VFrLr5ozIa0mdlbVwseag==
X-Received: from pjbca9.prod.google.com ([2002:a17:90a:f309:b0:3b4:feb5:db45])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2688:b0:3b3:b71e:b2e7 with SMTP id 98e67ed59e1d1-3b41c92a209mr37446892a91.36.1796179170114;
 Tue, 01 Dec 2026 18:39:30 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:10 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-4-jthoughton@google.com>
Subject: [PATCH v2 03/12] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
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
X-Stat-Signature: ypeob5p9peir98s5crbqyqbbr9sgixps
X-Rspamd-Queue-Id: 875021C0009
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796179171-540776
X-HE-Meta: U2FsdGVkX18NvjA2waTciINW+iDmt9/z4XkUxV4JbULvhM0bZUrhAEQJxA/TSnWn26ZErfTS2ni5VFPjRuD6ohSA0HzqfDRu+vfI0an8Md4Fw83WgY9Lrq0kX24Y2vG+Q+MEXqTf3mLvfv2KdJeq3D6nGxsBgsNbqFmyTzTynzNGWR22WrSbZMX/oMt8HmXsj4IG9893U4Q6CzsXbCyLuW5qpgU40CWUXMkujWTBu8388Wt/4yKpJWxM/jg/hEOfM1/cJpHSY0bviX4kP+11kAF1OAW9H2Q0o/Rp1ZKu4T78VslrPNn1evCKzcqz54U5em1/MEtDdp6arn6DFFdUkRcDWhDTaNjw8eD+SWhpRMTDFy24jRc2mM93uT+RiYD9RaRNd7+ggX2TG6KYufZLOKomrEGITMSSrTihulzw3pY/kAGqOQEFZ4dGNPa5m+9PjpjKKC7MzM61InDO2aufWWhGiupOKenVcK4RO2Wknbxrm5GYDtADigFQov7/ojiMo8Cowt6u5icPLfMxjUVmyY1yccF12gVp0QJ44f6ek5OWA50ko3dhX6HwbcvbpgZLXdI4WPkg7uSFEO7Z54DaYbQaMrNVwJ+/ene8KBVpNMR3NV9uGwwECj5+7MmzwIeY5+dtrLa3zWEjrH6hD9tnzsFf7foVtTo2cl4ncozESbN+kq9fRsI+9cWFjkTi57gEWQJ6H3hTpr4Z1AbutSYLnHe4PimM2JknmNx/y9GJ9lUUGiOTreig9iWYucJ5c2ED7uZlulaAM0KSFYo8M6Scyq4pntiR2jXZEp6iSQgauH6RDiwbzZN6ovtHwbfqImOfMYOEvkKwzqj2Xjf7YU/9QoQk6tWC2Zda875kZog2Bf6b3249hHUuKATHK/0MdqjpzTVQKxv+wthu1TgXR75Y/9zIP9nJK+7TVPX/HMG19qfqtCBeaq8STa4SMHJerirXS/dImflG3CPJiUQtJEw
 KIebDrxi
 4ySjx9l81MGz12zZs/d3fJs7/bYO4uTqsarFhuNieisPfBkCiU5aPDVKkRysOm+kCm+mfZy7GcRt2SuMWj4RjkeQueinqL10wXaGvp3GMwueGdK0UDHxKWP1keFklzia3pKZy408CcjNy9D9hT90TTtEoNfnQ6OXQhOwUFDIQMcVhYVuEwneo5M4Qv3LPYCBZuRBFJ9dUDRZ1D1ar+daNpzLiX5zb0F/0pM2syhVkyQPpDrwdE7H4lSukI3LK66Aa7Ijh1ZUXAuLD+M+/z4M3N0gEI7uozshAE0397xqbOztaJvmt0EHJ1BbJV8UcL0gHOvHp6Q6MlhZU+vPbvP2C1Ga/sV7AU2cxVaj4eAVnVazFB2QMm0rPrDkmpXr418lj6/H141I+1AvavmsuiVtkxaRDI1B+VbENZORiHoLNMTNsn0jYxpB0/7i8rXJQgdoW5w4uFP8xuseQoDGGDWsArAYEZ1S5b7QC1EX3XW1aVIW7MLuzKeK0m7dW5aUAUYkraWVj9wFubLSBsd2LYsqN5eD8/C6xdhg/5vtFgN5Km1MQSMsEAG7Qwjh0ZbZXoo66L+XBBUfU0cNNzej1tJPinr8xHLEydduuMXGTq3kq+XdcNS9OplatkZ+ydqS9BSOSav+GViS8Capr2Dpz9S/zSPbhVsc9G64gXXZf3YX4Q/wsAmfUhstNkHUldwSV5xzgCzgktYdbmwss3VpV+dZdbC5Txu2ym/nX3uOlAAfNuT12J5p+EXpvKFCmbxoVXyurmh15tQmIZgbHOHL2aamOog3j5Hd35KWDoh9h0jRTtwZM1TM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sleepable BPF programs can run on behalf of a kernel thread, or of a
task that has already gone through exit_mm(). For example, bpf_wq
callbacks always run from a kworker, bpf_task_work callbacks queued late
enough run from exit_task_work(), lsm.s programs may be attached to
hooks reached from kernel threads or from exit_task_work() (e.g.
bpf_lsm_inode_free_security() when the final __fput() of an unlinked
file runs from delayed_fput() or from exit_task_work(), or
bpf_lsm_bprm_check_security() during a usermode helper's
kernel_execve()), and fentry.s programs may be attached to
error-injectable functions called from kernel threads (e.g.
btrfs_should_cancel_balance() from the btrfs-balance kthread).

In such contexts, bpf_copy_from_user(), bpf_copy_from_user_str() and
bpf_copy_from_user{,_str}_dynptr() (when reading from the current task)
call copy_from_user() or strncpy_from_user() without an mm. That access
does not reliably fail: the user half of the address space belongs to
whatever mm happens to be lazily loaded, if any, so the program may read
another task's memory.

As there is no user memory to read from in this case, fail with -EFAULT
without attempting the access.

Fixes: 07be4c4a3e7a ("bpf: Add bpf_copy_from_user() helper.")
Fixes: 65ab5ac4df01 ("bpf: Add bpf_copy_from_user_str kfunc")
Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
Signed-off-by: James Houghton <jthoughton@google.com>
---
Tested with a small bpf_wq reproducer: a SEC("syscall") program arms a
bpf_wq whose callback (which runs in a kworker) calls
bpf_copy_from_user() on an address in the loader. With the uaccess check
from later in this series but without this patch, that triggers the new
WARN from bpf_copy_from_user(); with this patch, the helper returns
-EFAULT without warning. I can turn this into a selftest under
tools/testing/selftests/bpf if that's useful.
---
 kernel/bpf/helpers.c     | 11 +++++++++--
 kernel/trace/bpf_trace.c |  4 ++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index cebf9d8dfe36..35f59fe203d8 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -660,7 +660,11 @@ const struct bpf_func_proto bpf_event_output_data_proto =  {
 BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
 	   const void __user *, user_ptr)
 {
-	int ret = copy_from_user(dst, user_ptr, size);
+	int ret = -EFAULT;
+
+	/* Sleepable programs may run without an mm, e.g. on kernel threads. */
+	if (likely(current->mm))
+		ret = copy_from_user(dst, user_ptr, size);
 
 	if (unlikely(ret)) {
 		memset(dst, 0, size);
@@ -3726,7 +3730,10 @@ __bpf_kfunc int bpf_copy_from_user_str(void *dst, u32 dst__sz, const void __user
 	if (unlikely(!dst__sz))
 		return 0;
 
-	ret = strncpy_from_user(dst, unsafe_ptr__ign, dst__sz - 1);
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = strncpy_from_user(dst, unsafe_ptr__ign, dst__sz - 1);
 	if (ret < 0) {
 		if (flags & BPF_F_PAD_ZEROS)
 			memset((char *)dst, 0, dst__sz);
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 19e6b51bb2f0..0279169a37af 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3594,6 +3594,8 @@ static __always_inline int copy_user_data_sleepable(void *dst, const void *unsaf
 	int ret;
 
 	if (!tsk) { /* Read from the current task */
+		if (unlikely(!current->mm))
+			return -EFAULT;
 		ret = copy_from_user(dst, (const void __user *)unsafe_src, size);
 		if (ret)
 			return -EFAULT;
@@ -3628,6 +3630,8 @@ static __always_inline int copy_user_str_sleepable(void *dst, const void *unsafe
 
 	if (tsk) {
 		ret = copy_remote_vm_str(tsk, (unsigned long)unsafe_src, dst, size, 0);
+	} else if (unlikely(!current->mm)) {
+		ret = -EFAULT;
 	} else {
 		ret = strncpy_from_user(dst, (const void __user *)unsafe_src, size - 1);
 		/* strncpy_from_user does not guarantee NUL termination */
-- 
2.56.1.911.g883d8bcb20-goog


