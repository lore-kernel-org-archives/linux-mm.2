Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D93D606A336
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LC6ejgcV
Received: by kanga.kvack.org (Postfix)
	id 797D36B05B4; Tue,  1 Dec 2026 21:39:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76EF96B05BA; Tue,  1 Dec 2026 21:39:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65D996B0601; Tue,  1 Dec 2026 21:39:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 30F076B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:43 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AB1131C1F11
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:37 +0000 (UTC)
X-FDA: 85497487194.21.4B91F4A
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by imf05.hostedemail.com (Postfix) with ESMTP id E4D2C100004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:35 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LC6ejgcV;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 35oQPawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com designates 209.85.215.200 as permitted sender) smtp.mailfrom=35oQPawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179176;
	b=PO+gMPS9gL50CpuhC7Ez2JIfcebFslHVX3WOTWO/RJA3shw1D53L2DTuhUnhR1Fz1mXwhb
	CeHPzDMmjY1C3kCn/r6a6bL/F3ikregKw32oFNVojySzfXYoVVcE7VUzC210sMZhZf0evs
	uYcDt1aXCdOPFceCjdZ4Ipsk22s4S3E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179176;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=;
	b=GZuxBk/mTCgsxpJmPk+6gRinCjXOCobyqWFATIrCc16craWiVLzep3ShoSZfOLZ/U/0UYd
	C6xcf8hrfnOrl9I1iXrN9esusL00sphaxd+M75lm8eXjTnXZfkKPh1p2vdPOhQGAeJVfjC
	t+pDrmhpjDszEiXC8xQixw5YoHOQTJI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LC6ejgcV;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 35oQPawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com designates 209.85.215.200 as permitted sender) smtp.mailfrom=35oQPawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso4125429a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179175; x=1796783975; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=;
        b=LC6ejgcVvKo/s1NB7uNNrfwcwiK/Mi433RjZ/tWTwfX1W4hFIymIbl9O4irHGkVw83
         OHSQMkSMGpWzYzvSt9/spVqVayB9o8OWbGGySN9mcwo9w+ePFB5DVCHB9R1d13aftR2i
         xkOh04dQEVUMntnO0uWKswO9FEOenSMeZXq0p3chY7o9XSKak4NEuYJULCYQwQY23KtU
         8RWV2/yumWQefcEKs4G9lp5U5NKA6IRl0tbUnBBa1sFvFpU0cIWsHOdlodWQGe5qG2iu
         7RXtS5BsvjnZSL2bQ6CEX+sMCYqLZ/fwFnpxNyP06disp1W1+59es6Czp8zHcmEcDZ5u
         CUJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179175; x=1796783975;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3uXIVrX8BEny3n8isWbyFCZpXQoSk0AEcS3T7yrtU/0=;
        b=QxYMIuicBZD6Z8UH7wHNKpiUVgXZpuEvEFucaotxzT6NTrDditFIJ0c4O83mengkBf
         yWZi/DfLLDS9d1JWs0axWzusegVFo58FloWspmI+wtQ05pBZzXnR69ENJn/KkO654xsm
         y4iOx+4usb0LMy0jkjJwMkbCm2wtu0ffS0uihpBly72ejLwO8VpzH1g3BABZezvmPmLF
         T26Uyxawx6y8rn6TFwjDTQQtCz+lxhWkhYmvbI0fOUPulykNCrFrlmNrAVG6PHFTRlI6
         cZXzQcpjuB/ihaTicu5qnnRuy2rjWCqjEKLgToBGeF2NF9iePeXUU7TiovU8fMkTyFV7
         tPAA==
X-Forwarded-Encrypted: i=1; AL+hErGUW9QQK5Trg5e/sd4QqqpfyJtcSY4YwjMoQESKQLaPtRC84q5cm5DQVCAEIDhZyU+AaLqBFdwyXg==@kvack.org
X-Gm-Message-State: APuU4Z8ArAn7MGwGGmwWCcTFogwMUQR0ZGFBLHhIXtYvvsuP/RMmkzXx
	81mOrfw5FojqMorNqmsk5kSbqR+VGBmJIgy/BTsWOc2NtZgV7accQCFkNm4RcowYmVrkkEePfuP
	za3IwkGuG4XKDog12z3Ee0A==
X-Received: from pfgs41.prod.google.com ([2002:a05:6a00:17a9:b0:888:e7c7:5580])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:32a0:b0:3e2:90da:9594 with SMTP id adf61e73a8af0-4014a37929emr39892245637.9.1796179174354;
 Tue, 01 Dec 2026 18:39:34 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:13 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-7-jthoughton@google.com>
Subject: [PATCH v2 06/12] bpf: Don't read user memory without an mm in tracing helpers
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
X-Stat-Signature: giyzskibwjxg4x1zci4qyzkugtnn6bkt
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E4D2C100004
X-HE-Tag: 1796179175-83074
X-HE-Meta: U2FsdGVkX18HsK96r0CTu7v1aCWz9iox/CKU6IEjxlxEuDaUzaQjWDDSaSv2NY5CcFKng1rS3VBzYHjUbcQVrd0tkBiBffP7J781tUtw6ac3jfLigIxXQp2s134POk/2ReyObI/r7MplL206IzKntp6aSMERABoCb3cCGbV8ekG+1k5S5ds7jpSuk4hoLUcpG3oN+v6Zu+6d8LoSIHHxhLBWs27uiPKIpWDeL8z+fmfQCj1zc4/u4OXt+TojLbwbaenwL57VuQfGhaKaw3Sh7LeOFJx6lKQLuI2QDapm9GEc+sdyrbaiAyZyPoIU3b2/TVaGuLnKDgzvfDA+chpclKSfEqc3xIsFSezgBJhkg+5adzU9qFKSe0bdX8Tw+Fz/Mr9DEYA4W3Jk1CXCKOSQ29NL/A6X5ttjpZ6/L6LeerCl27SWtvkvCraD7ZvTby04MpSMDepBnbecn4IlRpeh/bjWLAt3BX9qx5K8Gw7moGZoVjQVYuFTwKttCx5Q3EqyJZRYRHE1vq6QrSJ2eCjKOz4LFU/ZqMQ9EloXvomjAbU8pSiDe/l15vEGlh3ZXcDP0gvMD4FFsgi/29N6DXXrn1+GaRhx9++fM1QV5kUT0oyN7KPBGiIJ/LbceCoGwfMGjwUpBCo5uwV+9AqHbGsWZ16xVb9gboanancO8eTvHX1uNUF789JFjSUiEL7mIllrXqRowdff3jwH2RjYU38o77XeDY1BrLaJUbyA6RpwxSrx58nheqjDknXGiXhrt8z64ZX2ebiCPo49/u+cGRqFLObXEDMMY9QP5Y5n/LOzecy0gQKB4nI+LL9FTZQQXjglvVl0QFFYvK/vlM0qtxU7jJrFNzsIVDTAODvvAb9PbRX6xhC2p+pvDqVM18IcRFVAEj4HyVluZ2NsFzYy+VngREwF6XzEOqWUimqoR4glIegG/2OXm/+TnpwED8ZW02buWlmKfMF67lx42Rqez4C
 U0ceMeD/
 pVgbokf8YCOIDIKccqLX1p0DOwxjfGRExA0YAJaSrHP92bLvCdM3b6zmvTVBm03tGPCkmhMDfdQ7gaU9wOqYzwMtoGKn5/IfCU6XQunCD8QZmAbPZB9FObE5GgglsfoVoVSjXW18le2+XNZUcCg3hEt4Lcoa/EQG1mmp3fQJjo8jmDA3UUFWAS0c8F6Ipk0blTy79OPxQtbPdrTNyhQVbAvxanu6A42JPcqJAS9YT7ASRyb9d4eCtqLXr3B2Swup616VsqTOEbed5sqH/NYLDWx63Njti54EBLyjR0pm1y1cziZKdbGMAjFkjYNBqwn7zmz3FZlWz68i2Klz+1PQvCA/xTei5gl6qmuPjeeiz5bpF94tszFhHVH9apHwRn0mWnPg+HZStCYhP+x8Wvw2LjZSnJByJW3ZEAiGuOhGGNfBfCvbhCUCagVp86CshnLmqk2tfwMxRYEU/PdC2bGdFGO64s2futpJQehUWAeYddwczSnIoS4veC3OJ+l3c+6l32yKavpC1JVyMEVmo1xXQ9d4v7lGaaTdnM1QFv6m0y+AdfP/26bAHI9t5N+SIubLI7Q0BYuWHfW4EJ1nPCETqxdyi63pZ6KfmKSL2ZDbpuWmUCznxEHmWX2YiRH1BCe501SdUASc9xTDzGNJK6TlaFfROEJQv+HXwbFjBnplgJCgANAaxgHrW28Xga27rL0h1UPC6NwZVllCAdPdBsD+Q6X2jXt8J+DxkLoV6YFachFfCsWHbuFwa295//8DgHT1OwR809cwU/FQLRcBGzo+1/p3qk6kTCHD1FN8KieZbvOtV1WU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF tracing programs run in whatever context the function, tracepoint
or event they are attached to happens to run in, including kernel
threads and tasks that have already gone through exit_mm(). There is no
user memory to access there, so the helpers that access the current
task's user memory without faulting should simply fail:
bpf_probe_read_user{,_str}(), bpf_probe_write_user(),
bpf_probe_read_user{,_str}_dynptr(), and the user string arguments
("%s" or "%pus") of the bpf_bprintf_prepare() users, e.g.
bpf_trace_printk() and bpf_snprintf().

They currently call the user nofault helpers regardless. Without an mm,
those don't reliably fail: the user half of the address space belongs
to whatever mm happens to be lazily loaded, if any, so the program may
read another task's memory. (On x86, copy_from_user_nofault() already
refuses this, as nmi_uaccess_okay() returns false when current->mm is
not the loaded mm, but strncpy_from_user_nofault() doesn't.)

Check for a NULL current->mm in these helpers, and fail as if the access
had faulted. bpf_probe_write_user() already refuses to run in kernel
threads and exiting tasks; also refuse it without an mm, which covers
PID 1 and usermode helpers before they exec, as these don't have
PF_KTHREAD set.

A NULL mm here isn't a kernel bug, as the program doesn't choose the
context it runs in, so this also keeps these helpers from triggering the
warning that a later patch in this series adds to the uaccess helpers.

These helpers have read user memory without checking for an mm since
they were added: bpf_probe_read_user{,_str}() in
commit 6ae08ae3dea2 ("bpf: Add probe_read_{user, kernel} and
probe_read_{user, kernel}_str helpers"), the user string arguments of
bpf_trace_printk() (since moved to bpf_bprintf_prepare()) in
commit b2a5212fb634 ("bpf: Restrict bpf_trace_printk()'s %s usage and
add %pks, %pus specifier"), and the user dynptr kfuncs in
commit a498ee7576de ("bpf: Implement dynptr copy kfuncs").
bpf_probe_write_user() only became reachable without an mm with
commit 753550eb0ce1 ("fork: Explicitly set PF_KTHREAD"), which stopped
init and usermode helpers from inheriting PF_KTHREAD.

Fixes: 6ae08ae3dea2 ("bpf: Add probe_read_{user, kernel} and probe_read_{user, kernel}_str helpers")
Fixes: b2a5212fb634 ("bpf: Restrict bpf_trace_printk()'s %s usage and add %pks, %pus specifier")
Fixes: 753550eb0ce1 ("fork: Explicitly set PF_KTHREAD")
Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/bpf/helpers.c     | 17 +++++++++++++++--
 kernel/trace/bpf_trace.c | 24 +++++++++++++++++++++---
 2 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 35f59fe203d8..64973cb04736 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -784,6 +784,19 @@ const struct bpf_func_proto bpf_this_cpu_ptr_proto = {
 	.arg1_type	= ARG_PTR_TO_PERCPU_BTF_ID,
 };
 
+static int bpf_trace_copy_user_string(char *buf, void __user *user_ptr,
+				      size_t bufsz)
+{
+	/*
+	 * BPF programs may run in any context, including kernel threads and
+	 * exiting tasks, which have no user memory to read. That's not a
+	 * kernel bug, so fail before the user copy helpers warn about it.
+	 */
+	if (unlikely(!current->mm))
+		return -EFAULT;
+	return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+}
+
 static int bpf_trace_copy_string(char *buf, void *unsafe_ptr, char fmt_ptype,
 		size_t bufsz)
 {
@@ -795,13 +808,13 @@ static int bpf_trace_copy_string(char *buf, void *unsafe_ptr, char fmt_ptype,
 	case 's':
 #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
 		if ((unsigned long)unsafe_ptr < TASK_SIZE)
-			return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+			return bpf_trace_copy_user_string(buf, user_ptr, bufsz);
 		fallthrough;
 #endif
 	case 'k':
 		return strncpy_from_kernel_nofault(buf, unsafe_ptr, bufsz);
 	case 'u':
-		return strncpy_from_user_nofault(buf, user_ptr, bufsz);
+		return bpf_trace_copy_user_string(buf, user_ptr, bufsz);
 	}
 
 	return -EINVAL;
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 0279169a37af..f073d3c7e016 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -204,7 +204,15 @@ bpf_probe_read_user_common(void *dst, u32 size, const void __user *unsafe_ptr)
 {
 	int ret;
 
-	ret = copy_from_user_nofault(dst, unsafe_ptr, size);
+	/*
+	 * Tracing programs may run in any context, including kernel threads
+	 * and exiting tasks, which have no user memory to read. That's not a
+	 * kernel bug, so fail before the user copy helpers warn about it.
+	 */
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = copy_from_user_nofault(dst, unsafe_ptr, size);
 	if (unlikely(ret < 0))
 		memset(dst, 0, size);
 	return ret;
@@ -241,7 +249,11 @@ bpf_probe_read_user_str_common(void *dst, u32 size,
 	 * and keys a hash map with it, then semantically identical strings can
 	 * occupy multiple entries in the map.
 	 */
-	ret = strncpy_from_user_nofault(dst, unsafe_ptr, size);
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = strncpy_from_user_nofault(dst, unsafe_ptr, size);
 	if (unlikely(ret < 0))
 		memset(dst, 0, size);
 	return ret;
@@ -368,7 +380,7 @@ BPF_CALL_3(bpf_probe_write_user, void __user *, unsafe_ptr, const void *, src,
 	 * required to prevent the use of temporary mm.
 	 */
 
-	if (unlikely(in_interrupt() ||
+	if (unlikely(in_interrupt() || !current->mm ||
 		     current->flags & (PF_KTHREAD | PF_EXITING)))
 		return -EPERM;
 	if (unlikely(!nmi_uaccess_okay()))
@@ -3585,6 +3597,9 @@ static __always_inline int __bpf_dynptr_copy(const struct bpf_dynptr *dptr, u64
 static __always_inline int copy_user_data_nofault(void *dst, const void *unsafe_src,
 						  u32 size, struct task_struct *tsk)
 {
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		return -EFAULT;
 	return copy_from_user_nofault(dst, (const void __user *)unsafe_src, size);
 }
 
@@ -3617,6 +3632,9 @@ static __always_inline int copy_kernel_data_nofault(void *dst, const void *unsaf
 static __always_inline int copy_user_str_nofault(void *dst, const void *unsafe_src,
 						 u32 size, struct task_struct *tsk)
 {
+	/* No user memory without an mm, see bpf_probe_read_user_common(). */
+	if (unlikely(!current->mm))
+		return -EFAULT;
 	return strncpy_from_user_nofault(dst, (const void __user *)unsafe_src, size);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog


