Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35CAE606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O+DP/LK3
Received: by kanga.kvack.org (Postfix)
	id DFFC06B05BA; Tue,  1 Dec 2026 21:39:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB0366B0601; Tue,  1 Dec 2026 21:39:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C29E76B0620; Tue,  1 Dec 2026 21:39:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8CCB46B05BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:43 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0DCE6160159
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:43 +0000 (UTC)
X-FDA: 85497487446.05.007F6A7
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by imf07.hostedemail.com (Postfix) with ESMTP id 443FD4000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="O+DP/LK3";
	spf=pass (imf07.hostedemail.com: domain of 364QPawoKCJI5F3AG23FA92AA270.yA8749GJ-886Hwy6.AD2@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=364QPawoKCJI5F3AG23FA92AA270.yA8749GJ-886Hwy6.AD2@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179181;
	b=rlB0C7pv09jCjLDHtrCvb9gYul7rDGc7/mwEPYzy9l0RJdD7kFbpNypmqdWF4el4tuG3t+
	9lJC29zJ3WiSiCLbrJjnwQTbJgqPg3cd+g5yKXzflVakbZ1GBs9DT+eBFMIJeQzyNUG5e1
	2OCa4bwjaZi4arzK5q+iseS3nOc1cAI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179181;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
	b=VSMH51rNbl00d3Qi6wcL6BmqmM1GkhP9YDysEMT80eM58p+ZDX0eQf2fQn3HqprmVeeDVL
	9Bm3lqVmxRclZ851cao0nifn27Mup4CZCq0mGSxAnzFfMWC9j8cnapsg1LTPt7ub2gqJam
	+zaRRpCI/rscP/J0uGwuNxHv08+MpJs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="O+DP/LK3";
	spf=pass (imf07.hostedemail.com: domain of 364QPawoKCJI5F3AG23FA92AA270.yA8749GJ-886Hwy6.AD2@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=364QPawoKCJI5F3AG23FA92AA270.yA8749GJ-886Hwy6.AD2@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso162501045ad.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179180; x=1796783980; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
        b=O+DP/LK39eDV0rVM/Dms/1QAgGWr2TaE5Xip5SAtMkH2KUw2Ezx98pzEQofH2syb85
         w3Jczs0lCoy/5UTQXtKe23S0hVjjmMRZPFdIPzK5I9RfbKtHT9D1FcxwJAKzekb5t4Zb
         i4lqZZ1RZaM5njRvBOV3fMRGO+Ktx/hpQ/TazmGKkGqfAD3rw7pRikoKjCj8J937ckI2
         Xvxb1n+B66Nronb/H5nMnpiPA9T/qc3R13jtycz2Bi85dNginGjSPfL6xdy3NetpFTdb
         ynqLmwV7kMRM7sMJcIT3G/8ktzeTbo+IlDh6KbJGG6J9Q856GuBwArG/qrBeVWEW9PSi
         6cVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179180; x=1796783980;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
        b=NmEZKBbBpZETh1jP7wmstHAO5UQdh7JK6uI2HKfvvpbjaj/UoqdC3j418griqZT/xi
         VTb6gIv0BMNsGuy7OQNLdAOCVAO9d9G+a+JfcgDmJlZpcGgpT9NgdLE0s+SUUp0EHapo
         QwZ488wN9kc6Mdmpk6O44ZGPPMWpPIXM2Zt330HY7Hz26g0CpwrOQIzPOFWMhkYeGOB0
         Ryfp17ZsgYGdnOzc84Oj4gvdgTcplF8PGG6MZ+lnR+TQEQ0yG40YZ1KzV94Tl9G/kHZ8
         jUqAcZvu2Smud8m5q/WQLWZzy0l7U4YaOE+Xp3QHChIFbdGzaiC3j1nlbap6eDaQsPYr
         2Jbg==
X-Forwarded-Encrypted: i=1; AL+hErFL1YRvvSduhN84MSW6Kns/4Z1i0R9X7UQ4/Ygn1RoFSDeDsPaRr0OtM7uqwruNWXMkIMbZ6e89nw==@kvack.org
X-Gm-Message-State: APuU4Z/TvD8myUcXYoVL15iUpGgL79wHJmw81WNap6m29XPOJIC6S9DF
	hZ4gVaaI60tBmpT8nbiHB2zyKl0VIBMp8vthdfFqId8wHNPBV+bmBKlkPNWqidwdJQuB2lzfSS+
	zJ7rRXvwohvve7pU9mJ5jIg==
X-Received: from plie7.prod.google.com ([2002:a17:903:3787:b0:2f0:c7c6:ae63])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr371944505ad.55.1796179179748;
 Tue, 01 Dec 2026 18:39:39 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:17 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-11-jthoughton@google.com>
Subject: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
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
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 443FD4000D
X-Rspam-User:
X-Stat-Signature: n4r3iohtkinidw88cerjfaq1bhigjs9n
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796179181-984288
X-HE-Meta: U2FsdGVkX19751CguTgRwrYp6ZRqGktIM/MzWNOUEScy3TJ81gL9ggRMInrT0LCOEhyiesfyr2LwdmSwX7rnSTx5OjnptSbw0uVrj9b3l1CmcnxsX8/RFJXHtsNjj4oqbslUWvkEHfAqLfsUwA/Y3JDukgvkLDC9Joglf7Rsv3VeU6WvihOMlMh/uJJdS+JFIKjSGGAWrePEvWwn5SGg1Sofdrq24PfIZ8mv1Xz/bNwj1cbAxDHB9Rdd75TIFkvdEeQxzNDrT0voN8vQtzwb2JtjPbqBdRDUlLTzYtk1S48pkraM0KElOf/vj3itxTNbZaSQHD93+hQ9Oq2Ct96AOjyG+r0LstVyf6s/w/aLuVaAzfUsHD/l0VpOgQjFlTBbMbC/ybONpgwvoyRBM6bieOBIzS8TH91YEbomZu0oVF8E9NjYnt/fUyGlcz49Wb+/tLeX27M8NvG1910iuONfa81fJxyPDTU35XEfWAsPV2MgRwJsQGumFi+bBAL0wixpPOtEeuc/lO2iFjuHlmcP1uJqz5i+TzPATKN73jFtlCD+rPbZKNhLfCKXsciWusLiRQ9B+mNL/sCtvpEqDWFLZX/2+9fSiXxgejI5WpB2hR3DBGrrvCam7L9sjI+rEg/VIRPzv+yxPuxHXzSQkj/frNJNeLl1a0yoiwN2So6mkilFvW5AcJzORX7BdtmSaBuwpBAiUo3mVrTSy1LrLEiDJ8Af06C4uzR9BA1+baZYmZHBQi+CV8ueqspr4GKtcGyAtM2+b4VvwbskC5XXn2TWrkG8dZR7M25oFVdzl+n8mim7XpyRI3RmekPiBzI53y6po1zU4GMfS+h+oow5Le2wz4nRafzwOrlWjJdLlSGuODB0u2cs2Z3dpP/GjUajaBzez5JnHucWtR+8YcR7s5hNR/+CovYxbJohTT3rQhbEJjEKi50fP1+saDCYdotpcmkIQwO09Nq6WMfcuG7zEGM
 xldEad45
 wXhqSRbxbbOxJOSxRS9s6KdzEBUQ1Qvx6LXFdA6him9c2WMTJrTs42T289Y9HkONz54kraMBKy74FjgL46S2ax1h+HbPFI1U4SjAjSnTx4EYnzWP+byyCxS5c8WYSQua+P0fp11NTdwiq36aDD8RfhCxne4fNyRrW4IZpKcEBYFbTeq3XbcVEfl+Kk0VbmntwxciQ/xWuGZZTnX6dUhnZSE+vCIXoKmMLoaw+yCqR0EcXgypVD6fQFhRDlS6I9NbGnUwKpgIej/eYslnf0+GOLQgHCT3nEyldoufaDn+zdlIxx9LipBARVtJQceeWKvxVAbx5otosM6z010zL9e8EPnq9BHOOLCjK8++t1kPgNaal4ybOqITuCMQfvjqMaxfturAZMUmDPFXJw69ZdSkgB0Av19KPx6IgJLN9+/o5vYX/bxz2NZrm2GvPYs8KiQqeSyoucXG7bmECl+c/L4X+D96qr6ZzqNY9nVFjchS2rsE+zrcsi/dz71hbd7IQfr1g0rru+p710Nb9BVTd/0pWmJmDOBo6enPRj1AXaBM5V9CfpBxAwn5VcXm8FCw5P55WNgBQ/GwWY8CPdEbIDOvQFDEMU8ldGbLvc+b6wcJfz5asuTL7XGefC3wYjJfliqJcR+Lga1SC5A1NSpZIpHkP4e+lQIcX83RGxSXoLQDFe75nqwpRPhXX1f10m1vJdNOdcGpiRyMaj9CJJoGMvVcLOJ4tU9EGhRgity5qKiq+kiPgWfjsqRU1ev94zOyaSA4ZtwvxQwOjlQ6bF2LHNf/LpznirFae28juUftHgl6yvPgLfqg7Q+Cbtq8+j6kXZ8GGD4i/BZlEI57PrGr21I95gf3dZJ3Wnmm5T7CJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Accessing user memory from a task that has no mm is always a bug. This
can happen from a kernel thread that is not using kthread_use_mm(), or
from a task that has already gone through exit_mm() (e.g. when the last
reference to a file is dropped from task_work at exit). KVM has had
bugs of exactly this kind, and other drivers may have them too.

Such an access does not reliably fail. The user portion of the address
space belongs to whatever mm happens to be lazily loaded, if any. If
the access faults, the fault handler refuses to handle it and the copy
fails, but if the page is already mapped, the access silently reads or
writes another task's memory.

Almost every user access calls access_ok() first, so make access_ok()
refuse the access, and warn, when current->mm is NULL. Callers already
handle access_ok() failing as an inaccessible user range, so no access
to user memory takes place. Add uaccess_without_mm() for this, in a new
<linux/uaccess_mm.h> that <asm-generic/access_ok.h> and the x86 and
arm64 <asm/uaccess.h> headers include. That way, the generic
access_ok(), the arm64 and riscv versions and the other inline functions
in <asm/uaccess.h> can use it, even in files that include
<asm/uaccess.h> without, or before, <linux/uaccess.h>.

This covers copy_{to,from}_user() where masked user access isn't used,
user_access_begin() and everything built on it (unsafe_*() accesses,
check_zeroed_user(), strncpy_from_user(), strnlen_user() and scoped
user accesses without masking), and get_user(), put_user() and
clear_user() on the architectures that use access_ok() for them.
x86's clear_user() calls __access_ok() directly, as access_ok() isn't
defined yet where it is, so add the check to it explicitly.

__access_ok() stays a pure range check, as it is used by callers that
may legitimately run without an mm and handle that themselves, e.g.
copy_from_user_nofault() and x86's copy_from_user_nmi(), which both
fail when nmi_uaccess_okay() is false.

The callers of the user nofault helpers that may legitimately run
without an mm check for it first (see the previous patches), so they
don't trigger the warning, e.g. through copy_to_user_nofault().

Not covered yet are the masked user access paths, which don't call
access_ok(), and the unchecked accessors such as __copy_from_user(),
which expect the caller to have called access_ok() earlier, possibly
from a different context. The next patches add the check to those.
Also not covered are x86's get_user() and put_user(), which do their
own range check in assembly, and the few other architecture-specific
paths that call __access_ok() directly, e.g. on alpha and sparc32.

These checks are only meant for user addresses, so they don't affect
kernel addresses: e.g. the generic kernel nofault accessors don't use
access_ok(), so copy_from_kernel_nofault() keeps working from tasks
without an mm.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/uaccess.h  |  4 ++++
 arch/riscv/include/asm/uaccess.h  |  3 ++-
 arch/x86/include/asm/uaccess_64.h |  4 ++++
 include/asm-generic/access_ok.h   | 10 +++++++++-
 include/linux/uaccess.h           |  1 +
 include/linux/uaccess_mm.h        | 33 +++++++++++++++++++++++++++++++
 6 files changed, 53 insertions(+), 2 deletions(-)
 create mode 100644 include/linux/uaccess_mm.h

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 9f5bd9c69c24..6ce7d0fe3bf9 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -17,6 +17,7 @@
 #include <linux/bitops.h>
 #include <linux/kasan-checks.h>
 #include <linux/string.h>
+#include <linux/uaccess_mm.h>
 
 #include <asm/asm-extable.h>
 #include <asm/cpufeature.h>
@@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr, unsigned long size);
  */
 static inline int access_ok(const void __user *addr, unsigned long size)
 {
+	if (uaccess_without_mm())
+		return 0;
+
 	/*
 	 * Asynchronous I/O running in a kernel thread does not have the
 	 * TIF_TAGGED_ADDR flag of the process owning the mm, so always untag
diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..efe4638c7eed 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -39,7 +39,8 @@ static inline unsigned long __untagged_addr_remote(struct mm_struct *mm, unsigne
 	(__force __typeof__(addr))__untagged_addr_remote(mm, __addr);		\
 })
 
-#define access_ok(addr, size) likely(__access_ok(untagged_addr(addr), size))
+#define access_ok(addr, size) \
+	(!uaccess_without_mm() && likely(__access_ok(untagged_addr(addr), size)))
 #else
 #define untagged_addr(addr) (addr)
 #endif
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 20de34cc9aa6..5ef55e67f112 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -8,6 +8,7 @@
 #include <linux/compiler.h>
 #include <linux/lockdep.h>
 #include <linux/kasan-checks.h>
+#include <linux/uaccess_mm.h>
 #include <asm/alternative.h>
 #include <asm/cpufeatures.h>
 #include <asm/page.h>
@@ -203,6 +204,9 @@ static __always_inline __must_check unsigned long __clear_user(void __user *addr
 
 static __always_inline unsigned long clear_user(void __user *to, unsigned long n)
 {
+	/* access_ok() isn't defined yet here, so check for an mm explicitly. */
+	if (uaccess_without_mm())
+		return n;
 	if (__access_ok(to, n))
 		return __clear_user(to, n);
 	return n;
diff --git a/include/asm-generic/access_ok.h b/include/asm-generic/access_ok.h
index 2866ae61b1cd..d8fdd0691b88 100644
--- a/include/asm-generic/access_ok.h
+++ b/include/asm-generic/access_ok.h
@@ -2,6 +2,8 @@
 #ifndef __ASM_GENERIC_ACCESS_OK_H__
 #define __ASM_GENERIC_ACCESS_OK_H__
 
+#include <linux/uaccess_mm.h>
+
 /*
  * Checking whether a pointer is valid for user space access.
  * These definitions work on most architectures, but overrides can
@@ -41,8 +43,14 @@ static inline int __access_ok(const void __user *ptr, unsigned long size)
 }
 #endif
 
+/*
+ * access_ok() also refuses, and warns about, any user access from a task
+ * without an mm, see uaccess_without_mm() in <linux/uaccess_mm.h>.
+ * __access_ok() is only a range check.
+ */
 #ifndef access_ok
-#define access_ok(addr, size) likely(__access_ok(addr, size))
+#define access_ok(addr, size) \
+	(!uaccess_without_mm() && likely(__access_ok(addr, size)))
 #endif
 
 #endif
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..6801afaabbc7 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -9,6 +9,7 @@
 #include <linux/nospec.h>
 #include <linux/sched.h>
 #include <linux/ucopysize.h>
+#include <linux/uaccess_mm.h>
 
 #include <asm/uaccess.h>
 
diff --git a/include/linux/uaccess_mm.h b/include/linux/uaccess_mm.h
new file mode 100644
index 000000000000..dd22d9e3e587
--- /dev/null
+++ b/include/linux/uaccess_mm.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __LINUX_UACCESS_MM_H__
+#define __LINUX_UACCESS_MM_H__
+
+#include <linux/bug.h>
+#include <linux/sched.h>
+
+/*
+ * Return true, and warn, if the current task has no mm, in which case user
+ * memory must not be accessed.
+ *
+ * Accessing user memory without an mm (e.g. from a kernel thread that is not
+ * using kthread_use_mm(), or from a task that has already gone through
+ * exit_mm()) is always a bug: the user portion of the address space belongs to
+ * whatever mm happens to be lazily loaded, if any, so the access could
+ * silently hit another task's memory.
+ *
+ * Note that this only catches a missing mm. It cannot catch a valid mm that
+ * isn't the one the caller expects, e.g. when a file's release or ioctl
+ * handlers run in a different process than the one that created it. Code
+ * that keeps user addresses belonging to a specific mm must check
+ * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
+ *
+ * This is in its own header, rather than in <linux/uaccess.h>, so that
+ * <asm/uaccess.h> can use it in inline functions (e.g. through access_ok())
+ * even when it is included before <linux/uaccess.h>.
+ */
+static __always_inline bool uaccess_without_mm(void)
+{
+	return WARN_ON_ONCE(!current->mm);
+}
+
+#endif /* __LINUX_UACCESS_MM_H__ */
-- 
2.56.1.911.g883d8bcb20-goog


