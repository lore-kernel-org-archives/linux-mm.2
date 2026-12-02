Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B166D606CCFF
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o/2RZghh
Received: by kanga.kvack.org (Postfix)
	id DB1CC6B0616; Tue,  1 Dec 2026 21:39:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3BFD6B061B; Tue,  1 Dec 2026 21:39:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C29B86B061C; Tue,  1 Dec 2026 21:39:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 92F576B0616
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:39 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 10CD016018A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:39 +0000 (UTC)
X-FDA: 85497487278.25.27CAA40
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf06.hostedemail.com (Postfix) with ESMTP id 3B164180009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:37 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="o/2RZghh";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 354QPawoKCI41Bz6CyzB65y66y3w.u64305CF-442Dsu2.69y@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=354QPawoKCI41Bz6CyzB65y66y3w.u64305CF-442Dsu2.69y@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179177;
	b=GdXRccPyuF1N2I2Is0bJ7ojqAFa3cEKcwvQHA/KiTEbFmDhBMXLf5L4gP/GkSmYqKDrPPh
	F8o7gbg9yjjEE3n0t1RAYG1gEM6JNk6Daqmzuo2J2kt3JfATXt1dLZnlQz3Vt7sI0NRp5W
	qizk5ROOtuGn3Iv4XezvHT2ktBmSlQU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vGR2T8bmQigorWaWi0H/3t/L8Ok3QHm5tkAKSaLx8/0=;
	b=Y1aYb1zPseVyh96PDHXWBNH8pJJe+cvWtkKmn5ok1Wd9Qe/YNAFGEHeFP3d3Kl4ZvrztSd
	hF+BLiyYqYbR9t8ChFrMIhcdLcKXToQjkUAwHB0m3+O2RVGlULUE859XpYjwmDefXYbbvA
	XYyTXhO1G/QFPdmq17FDz/PxCU5FWaw=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="o/2RZghh";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 354QPawoKCI41Bz6CyzB65y66y3w.u64305CF-442Dsu2.69y@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=354QPawoKCI41Bz6CyzB65y66y3w.u64305CF-442Dsu2.69y@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03a137f6aso106875085ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179176; x=1796783976; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGR2T8bmQigorWaWi0H/3t/L8Ok3QHm5tkAKSaLx8/0=;
        b=o/2RZghhbG+gzP91nWqqwFeSASw4kXQaAc5aASQZN/IUgZqu5TWMnRcOLWVfPQjVXf
         ABqJhr54cw+8bcsJQeKc1SJiO8vtJ85n9LAwfuoW8nQsnmVvlyhxp1YfjlCLCAGrQM7q
         TicpcFNCT/uAyOfPZwrhgLWFOGVceRJnHB3v7/7HiIw19RinwAAUyqZ3ckfhSbeaoWao
         KjckT2HD+zcObZpC3y1OAO5eCy0fEuaNdT1ufxPpdtgtzOaA3eVNL47Ovh9Ov4vEgGNr
         zVo7VR+lPqikndmiL9DEJ96ttkjhMDyT7GXq+LSAqYG7lwhmLeCah3XFkaauN1Zm1buC
         yuMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179176; x=1796783976;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGR2T8bmQigorWaWi0H/3t/L8Ok3QHm5tkAKSaLx8/0=;
        b=eYVKI+GvEmYTYlc/6lCZ0nVlkQipRpDlmrJKOJPOdZbhnL250rZZq1HtvOu42dfbx2
         viBxdxl6BYgVSqSGWuKazn4rYARWKhBS6uKkvla6Z42IwgSwxnPbhujUgupjg1kCkTMe
         x/lnw/cht+8EujQqSY0scqEAPWDP85a1fAtPHlxgrORQ8QNYpWL3dsjG/HEWHO4JkmGX
         aIWtHKS1SpucULm6D3pJEI0rJGsOS5AvPHQjfk+CAgiFqtb/T5PxU3oZfJC98+XkFf+7
         m7ncH9aUG/A+KgcWNnOO2kJ5l699w68qIqLl1cFLQ/xRXzxJflnzPRSv7OROhbNxRr3b
         vbQA==
X-Forwarded-Encrypted: i=1; AL+hErE9n2neA3cn07qBboCxW1SstOYFiAdE4EIirZDpRWdEEc7bV3lNmaQNSBPTqgs7Tyf50K9HXXE9iQ==@kvack.org
X-Gm-Message-State: APuU4Z9Z6EHrWfKd1EJeMuZJ1iDiIG8d+d5FZkvIyNWQ+vU1D9Pzm3rx
	sYdzJXe74Fqak2US4EHMAN3Eaaapkm4MzUWXZ0WJ926xTHghFaCbesbDphO0uGnLnSi05Qr3+gA
	l0d5Wg37tQsn7WgCGWoo7Xw==
X-Received: from plpw13.prod.google.com ([2002:a17:902:9a8d:b0:2f1:6dde:ca73])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2b0f:b0:2ef:d9b8:463 with SMTP id d9443c01a7336-2f03f186250mr409981955ad.35.1796179175681;
 Tue, 01 Dec 2026 18:39:35 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:14 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-8-jthoughton@google.com>
Subject: [PATCH v2 07/12] tracing: Don't read user memory without an mm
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
X-Rspamd-Queue-Id: 3B164180009
X-Stat-Signature: g19tp9it36c9pjrcnkzin6nk6pms6w8a
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796179177-377066
X-HE-Meta: U2FsdGVkX18nxXT0rWPDxHjeY474gcMqXm/iBmLWuTJXT0hI3xfM6phVsMU+kDv/vW8OP4UcRhP9spT50VjjTkhaALDBJjmP4YPtrcRbXUc1gcWsyn6vVOGIxs3AQz/30bcCUPkqT7YpDkyZfJS2MzBBk3KAfUUlVd0KL4oYEt8HQc8ut/QL4/xShEDz5A0I/GcYMhFttADzh4yzzx4KSXJIGGaLgzqgpCKGHZAo1Vhto3oAtvPaNyRYxkObIO3okkdp6oWTv9TyRA2W9x54l4XYzwx9JgzHgsODc1++ZoiHpKoRlcNCTQnlNxyCrfXoLQNliJtAsolR8SggJ9D84Tk+5rjVAWISyMIJo5ZmYVtxu1r15980m+Q71VkcgrxbzywMFGdpHoqYki6R8MpBlJ9CSvqmaxd4aENnZtoVz5JtOGM8uGpotG9nO8XwlZtYDm9UAgXJA2ZpkL/eHlejKim3MY1OVxDTdRfDwkUkoS627WyFIjKZ7Qb07iXLp6QH3eSdwHEDy9IlBEe21o4O0uBit/Sp0+tP2anaoWtUue1QZguPzz/4nQXjGUufKJ0KUP//VpS428rs59ODMzwS26taFaFDDhWuUMOx3cdvZYY7UNZz0nyzoyVer8JFr68UCOd7Roxu/8cA7aNG7biru6KAAkXG6Rhj27bs65/o3mUYp97z4MCZq8VaiN9goy4KeboECCyAhYypN6XOgUqftWWmjg/o6+1M0+djC3bPtFhuVbHPlmVIkhDUvhI8F5uCl1kLgGCq4kMf9Yp9jnPq0Dt88AHC8sWBc9RJoH+nlOuwDzdNuiYdUqY0j8V5qFeLybpzklrSUxagAsyFHltMGmvzjPKAbXPukMK2W0Y+8TVB12SiBYhn7cernPd8iQFpXkIjuqTE9XvMti0Z9pV6ziz+PkiIvqU7uLQQOSd6fUhqNMlwjtDmdw3HMdpTWHqVeu6nWd1KPW8jzNWzezi
 ZdN3rVcV
 qi5+Mfr2kNZCVnTA3c+jUcw2MaJ0a8kbF8O/UuhAs4M2Epl/m+vL6g2+QPafTeQDGVUlmQaavpwWASFqiEXnM8lMDj6yTceY3MKhXxn76jLID5hFSe5bTNSZnXJ1HT4U7GasyFCioHwe37gRPYacc9H2Rmv5AxUsrprmvKfznQbUL8bgsIXust2FeH9jNF6ccLACvYbpf9WT0hGRIX6MeTD3jx6/8xtZ4LpAlU0HPYJH+m8lXAFMZ2BpSPqU84HB+BxPNJGOyejDkmoZQWyhPhFE4VKmep6v4XvrBVVgdX4BTgyX0SokVdN02ei06YFKTEaFXIC9GR0GrLyNWJTpljrd1tSQzhCvDPVHm/S0gUd/WAi/OzdGgEjJMv4hXVLRpeMgEcKq8cw9kaz8I1OnLhydku4+cyCbqVQy8oHlCHQ35hoZ6SgY8++NkvLEMLBmwU9QZY0SOjM13XMwCPcu4VlLrGXdMGjmt/OhxXpKgMNKm9E04rfqDq7wM8N0UwmdwYNcWe+qlKrtEu62aZVrpJpKC4cr7O4QjF7Qd0Iivf00AF53bpelBGPM4lNUw2JLdxMhqPfPUdqIjVroYHnDasXugQvJTS5MPeyzy0DyKlFsJOfleVGrlOkpGQSG823tFuo1sicczM6jbBWi0BvJH30XC5UGvjRk35UR5Qe2wxNyusysbDq6oMoWH3Zs9WK+Nx6SBoB8/JjboBI18F5mFOSVfMwF71qTiPG1wDCiJdJ/Ojr87muR757U1mHs7XKHXJT8Dck8ROlRIWT9recqLhxXk96cCtQ7tkIS/YFTAcK1dEh4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Probe events (kprobe, eprobe and fprobe events) fetching user memory,
event filters on user space strings (filter_pred_pchar_user()) and
synthetic events with user space string fields can fire in any context,
including kernel threads and tasks that have already gone through
exit_mm(). There is no user memory to access there, so these accesses
should simply fail.

They currently call the user nofault helpers regardless. Without an mm,
those don't reliably fail: the user half of the address space belongs
to whatever mm happens to be lazily loaded, if any, so the event may
record another task's memory.

Check for a NULL current->mm before these accesses, and fail as if the
access had faulted.

A NULL mm here isn't a kernel bug, as these events don't choose the
context they fire in, so this also keeps them from triggering the
warning that a later patch in this series adds to the uaccess helpers.

Each of these has read user memory without checking for an mm since it
was added: user memory fetches in probe events in commit e65f7ae7f4da
("tracing/probe: Support user-space dereference") and commit
88903c464321 ("tracing/probe: Add ustring type for user-space string"),
user space strings in event filters in commit 77360f9bbc7e ("tracing:
Add test for user space strings when filtering on string pointers"),
and user space strings in synthetic events in commit 0934ae9977c2
("tracing: Fix reading strings from synthetic events").

Fixes: e65f7ae7f4da ("tracing/probe: Support user-space dereference")
Fixes: 88903c464321 ("tracing/probe: Add ustring type for user-space string")
Fixes: 77360f9bbc7e ("tracing: Add test for user space strings when filtering on string pointers")
Fixes: 0934ae9977c2 ("tracing: Fix reading strings from synthetic events")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/trace/trace_events_filter.c |  8 ++++++++
 kernel/trace/trace_events_synth.c  | 15 ++++++++++++---
 kernel/trace/trace_probe_kernel.h  | 16 +++++++++++++++-
 3 files changed, 35 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index b3ac2519a62d..2161c78e0223 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -832,6 +832,14 @@ static __always_inline char *test_ustring(char *str)
 	ubuf = this_cpu_ptr(ustring_per_cpu);
 	kstr = ubuf->buffer;
 
+	/*
+	 * Events may fire in any context, including kernel threads and exiting
+	 * tasks, which have no user memory to read. That's not a kernel bug,
+	 * so fail before the user copy helpers warn about it.
+	 */
+	if (unlikely(!current->mm))
+		return NULL;
+
 	/* user space address? */
 	ustr = (char __user *)str;
 	if (strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE) < 0)
diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_events_synth.c
index e2870212e58d..d40d0c30db54 100644
--- a/kernel/trace/trace_events_synth.c
+++ b/kernel/trace/trace_events_synth.c
@@ -449,9 +449,18 @@ static unsigned int trace_string(struct synth_trace_event *entry,
 		str_field = (char *)&entry->fields[*n_u64].as_u64;
 
 #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
-		if ((unsigned long)str_val < TASK_SIZE)
-			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
-		else
+		if ((unsigned long)str_val < TASK_SIZE) {
+			/*
+			 * Synthetic events may fire in any context, including
+			 * kernel threads, which have no user memory to read.
+			 */
+			if (unlikely(!current->mm))
+				ret = -EFAULT;
+			else
+				ret = strncpy_from_user_nofault(str_field,
+						(const void __user *)str_val,
+						STR_VAR_LEN_MAX);
+		} else
 #endif
 			ret = strncpy_from_kernel_nofault(str_field, str_val, STR_VAR_LEN_MAX);
 
diff --git a/kernel/trace/trace_probe_kernel.h b/kernel/trace/trace_probe_kernel.h
index 4eb4acfa09ba..b8ff2a275f92 100644
--- a/kernel/trace/trace_probe_kernel.h
+++ b/kernel/trace/trace_probe_kernel.h
@@ -14,6 +14,13 @@ fetch_store_strlen_user(unsigned long addr)
 {
 	const void __user *uaddr = (__force const void __user *)addr;
 
+	/*
+	 * Probes may fire in any context, including kernel threads and exiting
+	 * tasks, which have no user memory to read. That's not a kernel bug,
+	 * so fail (like a fault would) before the user copy helpers warn.
+	 */
+	if (unlikely(!current->mm))
+		return 0;
 	return strnlen_user_nofault(uaddr, MAX_STRING_SIZE);
 }
 
@@ -61,7 +68,11 @@ fetch_store_string_user(unsigned long addr, void *dest, void *base)
 
 	__dest = get_loc_data(dest, base);
 
-	ret = strncpy_from_user_nofault(__dest, uaddr, maxlen);
+	/* No user memory without an mm, see fetch_store_strlen_user(). */
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = strncpy_from_user_nofault(__dest, uaddr, maxlen);
 	set_data_loc(ret, dest, __dest, base);
 
 	return ret;
@@ -103,6 +114,9 @@ probe_mem_read_user(void *dest, void *src, size_t size)
 {
 	const void __user *uaddr =  (__force const void __user *)src;
 
+	/* No user memory without an mm, see fetch_store_strlen_user(). */
+	if (unlikely(!current->mm))
+		return -EFAULT;
 	return copy_from_user_nofault(dest, uaddr, size);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog


