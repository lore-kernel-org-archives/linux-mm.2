Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 960CF60A2625
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FcaeVwLB
Received: by kanga.kvack.org (Postfix)
	id 526C46B05BC; Wed,  9 Dec 2026 11:38:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D7A56B05BE; Wed,  9 Dec 2026 11:38:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39F556B05BF; Wed,  9 Dec 2026 11:38:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8F9C6B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:37 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BDDB6A7F7B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:35 +0000 (UTC)
X-FDA: 85525002990.01.3410388
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1A5BB2000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:33 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FcaeVwLB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3CIQZawoKCNUAK8FL78KFE7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--jthoughton.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3CIQZawoKCNUAK8FL78KFE7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834314;
	b=59/4ctvcuASaVuMj5EL7q8x/LpEU0Pa8tE3bwnJbXQ6Jh7mXOlwZ/Gt5M5WylcJ5k+0id4
	bZhGs0+drdd2NBnHVxyCgQ4v3zUgI+TkOkK1nhqmz0SOZS8bxwsxC7JFZqpgic01o6RHZn
	1NhtZbPRa2jH86mHPS3zQddpktZr8/M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=YdQXulFWtnsJbfoKg+HZUS6+JYhV5JVs3NWnDbkWoDI=;
	b=t7EDZUXdzlwNslsK4OnzbGQYER3F/8yueLudeDjWHjQYHrMaKIpwSHKmeH5IdTD0pcPOMm
	BN84aJ8xVyBp1I1IUTDWjPEHwX90gYeR5u/lvY7WYR9pUXF6mOAGzTbJK9wCvyIdaUHti0
	GHKvBhY9r4DBdVhB42uhsRYw0rvWfdo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FcaeVwLB;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3CIQZawoKCNUAK8FL78KFE7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--jthoughton.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3CIQZawoKCNUAK8FL78KFE7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b55745994eso18196a91.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834313; x=1797439113; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YdQXulFWtnsJbfoKg+HZUS6+JYhV5JVs3NWnDbkWoDI=;
        b=FcaeVwLBYT76nR3nYQWOdA8y47n9y6Wf0fX4cVlGrC4gF5lVNDXB5+SsnMzD6E0zTo
         MGFzjMbr1NNKHDpVRlK2tKVkATJe0idhdBn3TX5ILFYmp5RkjotHibh1HqOB95E8idDz
         6lR1eWBUE0J7vONm6pxB4yG2vcRr71HYzpyi39hFS/n0djCnJInDEGeHDyqNJAvh5H6Z
         pNeH1kA1EH7pzS8GV8gKsKBDVJzCT6599aUe/a9kNqMEYb1NnRzdiAp0etv7Tn09NlPV
         +as8lIokWPnc9p20E3YJjdIHbI+cIdhWW1thFxSLo0i4MXrkdnoqksn9GEvGYnmiaarA
         8yuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834313; x=1797439113;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdQXulFWtnsJbfoKg+HZUS6+JYhV5JVs3NWnDbkWoDI=;
        b=Rf909zsSmPGWOfdMYXHpIxMUcIE5sI52zIuqdWxGHQJlXFMqLt8diIPUpOjFMmvC0s
         pPXNqt8FL0MtvjcqYB/tBIO13muiv1nG1etlxc29nUMAT0R+is4GBtlHEgkb5CZ++TWe
         7X+P9d0Po2+mjJrjS+x/ZHGIOUg2PPbMWdtexGOVHVC0BrEMMlI7wss3IKwuNG8qMtqe
         v3bqVxkmriYnh1tMuYfgIyU2Y+0gPRw35gLrt+c3Rc43yue6vd1YNAh9vmx6vgMvmWYA
         zWomxl48YdGbec4ff9j46VFUqoM19zzS9hKQKvZ2xMD4dYDRGx+ykK1Z8P5n8bhRhZL0
         bKYw==
X-Forwarded-Encrypted: i=1; AL+hErHg1c+/DGnhzE06C5Yie34OMErI7VVBHtCpmahCgLzv8GAcE/7eoxOi9faPc0mWzqlg+oO+e8bbnw==@kvack.org
X-Gm-Message-State: AB4q+uFlMNZat75fj/A+rmc9+MMAjTz1WTj+WDF2YLE7vBnK38dJcfl8
	pmB73xBVwbTNNzEI8fFqBB/YZuF6MrDILmJMFPpTQANOSAVSHSsn6V17+ZRgZSkb72jP7RG2iN7
	bIC5AVQWvmE9qre/5jk2oSQ==
X-Received: from pjeq23.prod.google.com ([2002:a17:90a:657:b0:3b8:4a7b:e778])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3a4f:b0:3a8:786a:cfed with SMTP id 98e67ed59e1d1-3b89d046060mr7854a91.37.1796834312451;
 Wed, 09 Dec 2026 08:38:32 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:20 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-1-jthoughton@google.com>
Subject: [PATCH v3 0/9] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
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
X-Stat-Signature: ywnxzxcwaeqqsxsyminanti5m63ne3qm
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1A5BB2000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796834313-507050
X-HE-Meta: U2FsdGVkX18MNPcDzavUFQh87zjNhQ5Aji+Ujo2HtAW5p2WQvkFyQa8eoNDUVPYTn6LAwg3xBDo8KBHaiVnVPsJqmEKWnRHxO4tmC3zBgb+kr3Hv9lfwztDwSomtCDespDRlX7oEZrowLAMUOIYwbwwzGJMxGxDn9QmKHr1qv6P8En0TtfjPKgZpPVHOpcBgEj+4J+tF8rcUtCxQYH3FMJcMwqQBzwuOjmTFHHldHkXMrGUwT5LVXP+6fEc9HrSzd2NIMFPZDSVbfSkq3e97w8/I92tx8mwlW08Wt2B0a2fDMjbsLwz8LA08b9Q9uUz0q7E7ta2gmqHNe5vZmT9x3HuoAaLxRwRDaSbj1eisIhMUtky5l+BNo6Xe99rLNnnYIPcy7YE2U1KNO3NcPsYf6vXc5g9y753cVevXsEBff2WgSEmhwD1DWcw0oQ8VDCgJOjMqyFkupckdbuDL4Y1y5nn5q7+kSbKoGFSkuwe3YRkhefWlH9YzI1nlYg6tiZazj/YBtC6aHNG0FtP+YNf3ZkoilJ7Y3GxAlS8oZNIPynmOwrfIUcRZyGzPfUPngjDpwJk7GTTdMJeTGrL2L+djdxeii/IlURiXddkHWybHhMkQe+3kDALnYQR62ekQLxJdSoYtEfNPpv8hPJz2feBxXbQaRiV1nyjoCyuVZHrXnwBNGGuAMN6m/9LQobVQrBBKZsrY11ub+JhH9MKPLJymRZYhTosWcANyvmvpRRudTpnrAnwExykfcWct83APu5+5rC57CobCw658agNtO1dL4xZh4yM/PuIqkS0YZdgdo/q8aVcv77360HdUfCD3p7KCjdnZ/BRcfltMvHWennIIsE6QUvs7q8arTkNCLaa94RWwSilWj4uDy62huQ8nUvCaiWOnZqQoKFeQNo2hMcKo7yojHOCVIS9EVq1H5uqudZuIljVqpc67dthQuJpRRCKLcO0pJKzR4K/Kt1iSqEW
 qniEVUjb
 xUBD9Hm4EjLDUCUMb2Jry2LFrTe09CxyVAYfQFcTzOFz43UY+jhUK83PU7Vd705IISqUG8t8pCnm23LqYkszUPJCwduSxSYYLf034vF8AEd87sQcvrgBKwA+/70b+Y0u6igxGRe+GWU4ogvNqf+Jwrrh8l4O7kraD5jKyr2yDs9/mt7az1SI7uvIGnSeDF5st30zC/9O8L4g5MEbLTAXZckkEGtQIFtl7lEu5fcyW++YXco7sRuDjE322NdsHvZVwL2gzSWUL6lbqZmHxqoRmDo7x3qtnfYEoRa6e7RShOvmkWi0uh+2irDDpwi70aLOePgKpjAJX2ihS7ZzkeInQV/QX7PSRAEG4vGYmxEmnRTaQuQ2TA4l2CjmnprqhSOUK08PIAXNrRwHTCG6KL5vMl8Q5hqz+wQ007dkP1qidxNS1VnsoBMkDHhn1bLOxTDPWw1gyoPHYDjZO8RKn7osJXTE3/zLq6XJfA1LxCNje77jzMKAOQnDy2FBSkTvDUixZ9IYZ2/I8dzChU5irBOj+hLg5BvEliHMByftocheMFdaCezl0m2NZVpVYQSwGN3Rxt04tL0Lp0d/D7CBfdK/aKhAjYOZiWPm0IwWwr0UUCSCZ7hxNGswicrapmTI7XJOPlArxNZVh4De3sivh9a7gkfh8fvrj+soUfmZlA/YSbSAteI5UjWjNxI07Fbww1RWxkqSHwXuAAx0NpGu4RWMGGs/40YmO8O7g9V3fO7pjgs5/T6/f2kPuYfTaIOGMeNDqwGFmRStjCp8LMbTHoJ8trCY9swwhsJVEUvXQpRMPFZVusydDQ3tOT4h0opdTG9SFfmCPnSbUN2EPa8d5K0k0BH9nlkBm1VJLqslY5Mntl2ZKvhsZJB8au2SnBwxEKYiVHZl6eIOhV5EO3D6kxi5hoZqqEwtv0LCHnERft/eoMHRfdG4FZ9RsJqyDztMkJdcjtrjLBRu0Vd2SiMyP2v1RLupB7j3b
 KkinC/ga
 SCDY9JUdKxS0agFHrZHd1ktkmA76DBM9VZ51/Uem5LEkU0mr2G4z7A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This series comes out of a set of bugs that were found in KVM where the
kernel can sometimes write to a random process's user memory[1]. Sean's
KVM fixes for those have since been merged, e.g. commit 2520694e6048
("KVM: Reject user accesses to guest memory if current->mm != kvm->mm").
They are still required with this series, as they also handle the case
where the VM is destroyed from another process, which this series can't
detect.

We hit one of the KVM bugs in production, and it was challenging to
debug. This series makes such bugs, where the kernel is doing uaccess
without an mm, much more obvious.

The beginning of this series includes fixes for similar bugs found
through static analysis with Claude Opus 5.5.

v3 changes where the check lives back to how v1 had it.

 - The check is back in the user copy helpers (copy_{to,from}_user(),
   the unchecked __copy_*_user*() accessors, the iov_iter copies,
   strncpy_from_user() and so on), which do a whole copy anyway. That's
   where the KVM bugs were.

 - The user nofault helpers (copy_{from,to}_user_nofault(),
   strncpy_from_user_nofault() and strnlen_user_nofault()) will fail
   without an mm, but they won't WARN.

The access_ok() and masked user access checks from v2 (originally
suggested by Arnd[2]) have been dropped: they add overhead to hot paths
like get_user() and break branchless masked access (Christophe, David
Laight), and some callers (e.g. drivers/perf/arm_brbe.c) legitimately
use access_ok() purely as an address-range check without an mm.

== Introduction ==

Accessing user memory from a task that has no mm is always a bug. This
can happen from a kernel thread that is not using kthread_use_mm(), or
from a task that has already gone through exit_mm(), e.g. when the last
reference to a file is dropped at exit and its release handler runs
from exit_task_work(). For example, KVM's nVMX code could write to guest
memory while a vCPU was being freed during VM destruction[1], and other
drivers may have similar bugs.

Such an access does not reliably fail. The user portion of the address
space belongs to whatever mm happens to be lazily loaded, if any. If
the access faults, the fault handler refuses to handle it and the copy
fails, but if the page is already mapped, the access silently reads or
writes another task's memory.

== Fixes ==

Patches 1-5 fix or prepare places that would access user memory without
an mm, or that would otherwise trigger the new warning:

 - Patch 1 makes xtensa and nios2 implement 8-byte __get_user() and
   __put_user() with raw_copy_{from,to}_user(), so that the generic
   kernel nofault accessors, which use them on kernel addresses, don't
   hit the new check.

 - Patch 2 fixes btrfs's io_uring encoded read completion, which copies
   to the submitter's user memory even when io_uring runs it canceled
   from a kworker, e.g. after the submitter exited. (The equivalent
   scsi_bsg fix from v1 has been merged.)

 - Patch 3 makes the sleepable BPF user copy helpers fail when
   current->mm is NULL, e.g. for bpf_wq callbacks or lsm.s programs
   running from kernel threads or exiting tasks.

 - Patches 4 and 5 make stack_trace_save_user() (ftrace's
   userstacktrace option) and get_perf_callchain() (bpf_get_task_stack()
   on the current task) use is_user_task(), so that they don't unwind
   the user stack of PID 1 before exec, usermode helpers before exec,
   or tasks that have gone through exit_mm().

== The New WARN ==

The rest of the series makes user accesses WARN_ON_ONCE() and refuse the
access when current->mm is NULL, except through the user nofault
helpers:

 - Patch 6 makes the user nofault helpers fail quietly when current->mm
   is NULL, before they call into the uaccess helpers. Many of their
   callers, e.g. BPF's probe_read_user*() and bprintf helpers, probe
   events, event filters, synthetic events and powerpc's BHRB decoding,
   can run in any context, where a missing mm isn't a kernel bug. The
   few callers that always run with an mm (e.g. btrfs's tree search
   ioctl, or reading the PC after an exception taken from user mode)
   lose the warning, but can't realistically see a NULL mm.

 - Patch 7 adds the check where the user copy helpers already call
   should_fail_usercopy(): copy_{to,from}_user() on all architectures,
   including with masked user access, the unchecked
   __copy_{to,from}_user() and __copy_to_user_inatomic(), the
   user-backed iov_iter copies and strncpy_from_user(). It also adds it
   to __copy_from_user_inatomic(). The unchecked accessors rely on an
   access_ok() done beforehand, possibly from a different context, which
   is the path KVM's guest memory accessors took. I'm preparing a
   separate series that removes these accessors, as Arnd suggested; I've
   uploaded a draft here[3].

 - Patch 8 adds the check to strnlen_user(), check_zeroed_user() and
   the iov_iter routines that call into architecture-specific copy
   helpers.

 - Patch 9 moves the WARN_ON_ONCE() out of line into a single __cold
   helper, uaccess_warn_without_mm(), while keeping the current->mm
   check inline. On architectures that inline user copies, this saves
   44 KB on arm, 19 KB on s390, 16 KB on arm64 and 7 KB on loongarch
   (and costs +25 B on x86_64). Full numbers are in patch 9; with it,
   the series grows vmlinux by +919 B (+0.002%) on x86_64 (defconfig +
   KVM) and +24,601 B (+0.057%) on arm64 (defconfig).

What's not covered: paths implemented entirely by architectures, e.g.
get_user(), put_user(), clear_user(), and direct users of
user_access_begin() or masked/scoped user access.

The check also cannot catch a valid mm that isn't the one the caller
expects, e.g. when a file's release or ioctl handlers run in a
different process than the one that created it. Code that keeps user
addresses belonging to a specific mm still has to compare current->mm
against that mm itself, as KVM now does[1].

== Performance ==

I measured the overhead of the new check with syscall microbenchmarks on
a two-socket Haswell server (Xeon E5-2696 v3, PTI enabled). I compared
v7.4-rc5 with and without v2 of this series, which checked in
access_ok() and the masked paths unconditionally. v3 checks strictly
less.
Each benchmark runs in a tight loop pinned to one CPU, 10 times. The
numbers are the median kernel-mode cycles and instructions per
operation, from perf stat -e cycles:k,instructions:k:

                                  v7.4-rc5            + v2
  benchmark                     cycles  insns    cycles    insns
  getppid() (no user access)      1293    266     -0.9%       +0
  read(/dev/zero, 1B)             1434    501     -1.0%       +5
  read(/dev/zero, 64B)            1442    509     -1.4%       +5
  pipe write + read, 8B           3165   1627     -1.2%       +8
  fstat()                         1547    705     +1.7%       +3
  uname()                         1439    484     +0.6%       +3
  getrusage()                     1928   1283     -0.5%       +3
  rt_sigaction()                  1348    492     +0.7%       +7
  poll(), 64 fds                  6816   8000     +1.1%      +11
  readv(/dev/zero), 16 x 8B       1913   1921     +1.7%     +100
  signal delivery + sigreturn     7038   4329     -0.2%      +21
  pipe ping-pong, 2 tasks/CPU    14634  12985     -0.2%      +19

The check adds about 3-5 instructions per user access (loading
current->mm, testing it and a branch that isn't taken), so the
readv() case, which makes 16+ small user accesses, adds about 100. I
couldn't measure any change in cycles: the deltas range from -1.4% to
+1.7%, with no consistent sign, and are within the run-to-run spread
(0.3-5%). Wall time didn't change measurably either.

For comparison, I also measured making the x86 lazy TLB mode eager,
i.e. making enter_lazy_tlb() switch to init_mm, so that a task without
an mm couldn't reach any user mapping at all. I tested it with and
without an exception for the idle task, and counted system-wide so
that work done in the idle task and in kernel threads is included:

                                  v7.4-rc5        eager       eager,
  benchmark                     cycles  insns                idle lazy
  pipe ping-pong, 2 CPUs         28814  18794    +5.8%/+408   0.0%/+26
  1us nanosleep() loop           13775   8616   +10.0%/+244   +3.5%/+51

Each time a CPU goes idle and wakes up, the eager switch costs about
200 instructions and 900-1400 cycles, even though with PTI the CR3
write on kernel entry is already paid. Keeping the idle task lazy
recovers almost all of that. Switching to and from a kworker costs a
similar amount per switch, but that was too small to resolve with a
schedule_on_each_cpu() benchmark (under 1% of the ~180k cycles per
operation). Without PTI, the eager switch would cost relatively more.

== Testing ==

Build-tested on x86_64 (defconfig + KVM, defconfig without
IA32_EMULATION, and allnoconfig), i386 (defconfig), arm64 (defconfig and
allnoconfig), riscv (defconfig), powerpc (ppc64_defconfig with KVM HV),
arm (multi_v7_defconfig), s390 (defconfig) and loongarch (defconfig).

As in v1, I have a reproducer only for the bug that patch 3 fixes: a
bpf_wq callback calling bpf_copy_from_user(), which triggers the new
warning without the patch, and fails with -EFAULT with it. I ran it on
v1; the code in patch 3 hasn't changed since. The other fixes are only
build-tested. Let me know if you'd like to see reproducers for them.

I fuzzed v2 with syzkaller on x86_64 (syzbot's upstream KASAN config,
nested VMX enabled) for about 11 days in total, before and after
rebasing onto v7.4-rc5 (over 80 million programs). syzkaller didn't
trigger the new warning, i.e. it didn't find any other path that
accesses user memory without an mm, despite the check being in
access_ok(). v3 checks a subset of the paths v2 checked, with the
nofault callers' mm checks moved into the nofault helpers themselves.

== Changes in v3 ==

 - Make the user nofault helpers fail quietly without an mm again, as in
   v1, instead of checking for an mm in their callers that can run in
   any context (Alexei, Arnd, Steve).
 - Move the check back to the user copy helpers (as in v1, except
   __scoped_user_access_begin() is no longer checked), rather than in
   access_ok() and the masked user access paths. Checking in access_ok()
   impacts hot paths and breaks branchless masked access (Christophe,
   David Laight), and some callers (e.g. drivers/perf/arm_brbe.c)
   legitimately use access_ok() as a pure range check without an mm.
 - Pick up some Reviewed-bys from Arnd (thank you!).
 - Add Cc: stable@vger.kernel.org to patches 2 (btrfs) and 3 (BPF).
 - Bring back the out-of-line warning patch from v1 (patch 9), which
   saves 7-44 KB on architectures that inline user copies (arm, arm64,
   s390, loongarch).

v2: https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@google.com/
v1: https://lore.kernel.org/linux-mm/20261026215226.3713941-1-jthoughton@google.com/

Please let me know what you think. Thank you!

[1] https://lore.kernel.org/kvm/20261001202234.3794060-1-seanjc@google.com
[2] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.fastmail.com/
[3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

James Houghton (9):
  xtensa, nios2: Don't use __copy_{from,to}_user() in __{get,put}_user()
  btrfs: Don't copy encoded read data to user memory when canceled
  bpf: Fail sleepable user copy helpers when current->mm is NULL
  stacktrace: Don't unwind the user stack without an mm
  perf/core: Don't unwind the user stack without an mm
  uaccess: Fail user nofault helpers quietly when current->mm is NULL
  uaccess: Refuse and warn on user copies when current->mm is NULL
  uaccess: Refuse and warn on more user accesses without an mm
  uaccess: Move the NULL mm warning out of line

 arch/nios2/include/asm/uaccess.h  |  2 +-
 arch/xtensa/include/asm/uaccess.h |  4 +--
 fs/btrfs/ioctl.c                  | 10 +++++++
 include/linux/uaccess.h           | 47 +++++++++++++++++++++++++++----
 kernel/bpf/helpers.c              | 11 ++++++--
 kernel/events/callchain.c         | 12 +++++---
 kernel/stacktrace.c               |  8 ++++--
 kernel/trace/bpf_trace.c          |  4 +++
 lib/iov_iter.c                    | 12 ++++++--
 lib/strncpy_from_user.c           |  2 +-
 lib/strnlen_user.c                |  3 ++
 lib/usercopy.c                    |  9 ++++++
 mm/maccess.c                      | 35 +++++++++++++++++++++++
 13 files changed, 140 insertions(+), 19 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.987.g2ec0ab4260-goog


