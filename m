Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C76B606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fb8pz4xc
Received: by kanga.kvack.org (Postfix)
	id A56706B0623; Tue,  1 Dec 2026 21:39:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DFEF6B0624; Tue,  1 Dec 2026 21:39:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F5816B0625; Tue,  1 Dec 2026 21:39:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4D4FB6B0623
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:46 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B8B5E4016C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:45 +0000 (UTC)
X-FDA: 85497487530.27.004DEB1
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by imf23.hostedemail.com (Postfix) with ESMTP id EF65B140007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:43 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fb8pz4xc;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 37oQPawoKCJU8I6DJ56IDC5DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--jthoughton.bounces.google.com designates 209.85.215.197 as permitted sender) smtp.mailfrom=37oQPawoKCJU8I6DJ56IDC5DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179184;
	b=lOHKfbIP2tlBZk9a/IV+eUVeXqrgmwTED6w3uS3X7lANTuBvE+NuBLq95kyFwAL0J7pbHG
	OhxTxnwYkEY3hWeY44do3stkQP4+iG+XPRj45hYt5h73Tq1UWzZEznKNSdNn0ImQ8a6eRz
	GVPBjaKtKiv9NXpx0bE0bAxKgdpcs6o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YzwDy+tWxS+4zgdZfjchBFrZz6WSRxFROtgSmfrulws=;
	b=nnnCR4JkSeP3vNpkhoWvWFiYRpse+sZhu//t+f/zCihtheHuKjVYNEpiob9syDWU6H7LMd
	h/GsyDKSrzYdh8IU9kyYzxZp4s5yO9ecA8jYMg4t8O/nwTCvqN6sSlrSDfzosS4CxG+jPO
	gnQ0TuVDf+aO7bT3+MqJrJo2vQorVqc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fb8pz4xc;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 37oQPawoKCJU8I6DJ56IDC5DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--jthoughton.bounces.google.com designates 209.85.215.197 as permitted sender) smtp.mailfrom=37oQPawoKCJU8I6DJ56IDC5DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--jthoughton.bounces.google.com
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so8104144a12.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179183; x=1796783983; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzwDy+tWxS+4zgdZfjchBFrZz6WSRxFROtgSmfrulws=;
        b=fb8pz4xc+3vdLwCX18eB1W/GZgeUc5XkoTyGB5JdPLH5UtaWdu2RaNOeEJInNW/lWk
         H1mzwAfWVq430SdVdInChJRWVFhD95gkk0HP/IqtO+JYa2V0aSc41HdUSfTMzOkpao24
         PQq5YmLdbedD8F9fQNb3NqwS5d3wLik0+rkYi8oRBzwPXdqNqx+xlstKjdL69Fl/gybO
         5RvqVcf4sr004lHryuOQrJmC6XRjd/ocLbbR0Z9VJimiouqJ38UkKSeRbUDGt1J8TWPD
         fJbxqKtnMwMY9lsCfg3RFbbzCsw2mQo/KoYWKSE7RLtkS8dgOwSk3VQBfS+qqTiLGT84
         Wyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179183; x=1796783983;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YzwDy+tWxS+4zgdZfjchBFrZz6WSRxFROtgSmfrulws=;
        b=nxpazoIkcAJlqIbdBKl3URjGxB2aYel36Z5VB0qW2KEbS1PBm5X66fAXcUHFG5CmK7
         ZXvQtGxx0e+UZ7xGA//3Txd58Rm+i4prwLXO1z13ORwXQYfKTb5aXmkn9eNUdgLVhsw5
         0MoO0iWtWUwKQMo2FKsKQnIisK9ywzwUv7XiMb+gQ2AOhlu4aAHpFSOBbYNrL2eKq6Sn
         WHQYSHgOjBSzVF9H/H5b27slrK82D5IP1+RMPazmQkkEYw4VTPK0dznWFdoGZW4uqevF
         04SEjjiNMzjAjpsbotNwcJjDmjb/Y499suGvscWJSz/cjQfU5Au2NlqP/T37NIh+VbIR
         RPng==
X-Forwarded-Encrypted: i=1; AL+hErGofdwURqn3BPCLumD/3+pmAda4gRt+QIaOT5o04izSCVTVUBU0sECTxqgM67YnfD6baojXkzxLWA==@kvack.org
X-Gm-Message-State: APuU4Z8Rqh5Jzk3v4fjavIjuGWdQ9hYQoAD7+4z23c6Zc2ZaLazGxFMZ
	kOUk7h1hOB0OjsBGNRs7zmiNSA2PDU3E/OCgUKG9gKCy8PL3/lC/XJr6W9TDiNYqOnQnKsd+9rb
	2kRFeJLBp2gq/7kLDSKeHrA==
X-Received: from pjbgj2.prod.google.com ([2002:a17:90b:1082:b0:3b4:119b:5835])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b532db0508mr18734575a91.53.1796179182548;
 Tue, 01 Dec 2026 18:39:42 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:19 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-13-jthoughton@google.com>
Subject: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user accesses
 without an mm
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
X-Stat-Signature: zzm5ijn34865mqhjf1gr7how93z85j4f
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: EF65B140007
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796179183-886317
X-HE-Meta: U2FsdGVkX1+Fk7RkZ5IftqB1TnecchLngAedPNniSbBH3IMyW+jnkUtUdhEBQjN/sjWtevQqFgZ1ZOBC4TZ+CeDxxNhP8UPHbi2x9xdXlsTRAmYUDE2fOCubdloxiT7LzDEiiyD4LPP0y6CHWuh9ixGj+ac4tT2W/BHchQXsbPyvPeuZp3EqqrnCMi5TwkJa9hjWcy3n+FCPtpBbQY3v/pOKsFJAmIzSxs0tUNe6adwS5WpPflR4iuTYymcko2bm2hNw1ErTnrjcNS+FL+VNq7xaYqJOUlgAqqdy68f24m2QTkTzkK8lXihpDxxbiI/3GzVl1iQ5TxR0Hs+OJdLWyOC78m+a7P0SYKD5kO/JLnMiuBAqNumETUKoe4jU9sUoSof3r8TjJyUWwjbb/YdTzu5cx34aCGJIZlNvSgxOPSiQT2pScIe9QHyaRMbbIscC7fgQZqTeYCCD1untCCfqHJRDfMBdKuwqeAPBLEKRUVvUZ32YLjaly7XrFF2Qj+4SDolC6jjQyOLVQVe+JYWTJ2Oa/6xZJO0XGNkmJBzzSZ6W/fqugrGmb7hbbbl8BgpFn6snAWxEB1k5NJzgfZw7XgjsyqG61yxPkhqeWvfHMt0rJ/xPZtOkog5Op6Xt8PLmunf9mDCgpR8zm5xMkOXN74q4FUBmIfME9bACR0vH7rIlMUHhqQLLjEbfQRam9TINQkGeEbN2/0J0HCzVwyBREFKWnRQOylQmwOJFjEf374ICIQGBVJ/a9/YCb0ypFnHaf5Fq1k8uqp+oipShEVWdMEchahAGpIY5jhtu4CfK0Ql5WTsSAHOOok61foUGaUvFXo2//nd2C4E9GIXkRsmHoNuzEpoAC5gX9ku92OFGxABjTZvr5MRbi0pdezIrAYxbD53jnsXYuAY5w+Cd7dMCOFddh++60tYLgm431oL6ttoc9TYKG35Vm4XEvh9sOX9HuLv9XYg7ipwUAERnQaW
 N0oBymq4
 MSt6R9ueVptsZ9gN0/l3nXK7k9MD7BVmfTN5kQmInz0F6EPju6ieml5APrKaxTYhBIo9RUGqInATJ1df3HKi4znlVl/ZAWc7cDQs97wf1i10ZKYJiywjcJi1I4/8S1INxi/rlvuutxWX6U/eMOKDZpZttDzVHxr36HGXscgMFnZgKhYZPi9o4YaDk3vYV3mpF/b9PEcqcwzllctBdBj7CJiz5jZtXd9v13JwSJD04Lt5YLG7T624/OIlRe/heXOBwo+blde4db62c0CVGPIBUDVtUQS1cA4Cw9EmjleMq4vHvMcBrRmPba+vXzFSP/ytIAWN9raok2AQEbLt27r5C7ckuh5IjU31UfI7eYabRGGuSd0QmZz11xsx32vzOQvI6Ty12+E/JSTYf8Hp6OHLdUzctrU/Z2pn+waeM9+1TIkRKe6hAMWiVGApNUwug1ksUYQyrf+tKby2jugLGt4hMfFl4klBD4osmkZLseV/kD4G82ZoC0V1z08OsvguEFdnexjPI4fRGyFbyN8D7uoX+xBADcEuUj4VkiLV/gx11EokR7CTtEJXXWMvQj/oh4H9OAtsuT7lQbTKAik1OOPWyYIoDPA0LEKX/RszzeeNlEfNCoJvmKAZBE35MxxBDEkpF1CR1cpH8M48WE7FJJuxzcA25sK/4rdma4w/enpB0SN8ebDcbunx7kxrA1Xu8eeWi2H/irRyuF/V+M0mOb/ZMfqmbGcKb6/e0tLfv3zJ6Fqd+s+RlB4LjsMUYohupDHnBT9ZxQad1Y0zmHlq+j+7uzkHY/yVDtceX6qdSGetQLMhaZQR5ER27s2DntOArOCmuEuxfsSPj77BGz8Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
access_ok(): they rely on the caller having called it earlier. That
earlier check may have happened in a different context, e.g. KVM checks
a guest's memory slots when they are set up, and then accesses them
through __copy_{from,to}_user() from whichever task happens to run the
vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
these accesses.

Add uaccess_should_fail(), which combines the NULL current->mm check
with the existing should_fail_usercopy() fault injection, and use it in
place of should_fail_usercopy() in __copy_{from,to}_user() and
__copy_to_user_inatomic(). __copy_from_user_inatomic() never called
should_fail_usercopy(), so only add the NULL mm check there, rather than
start injecting failures that some of its callers don't expect, e.g.
__wp_page_copy_user() warns if the copy fails twice.

arm64's copy_from_user_flushcache() also relies on an earlier
access_ok(), so add the check to it as well.

Ideally, the remaining users of these unchecked accessors would be
converted to the checked ones, which would make these checks
unnecessary, but that can be done separately.

The callers of copy_from_user_nofault() that may run without an mm
check for it first (see "uaccess: Document that the user nofault
helpers need an mm"), and the generic user stack unwinding entry points
(perf_callchain(), get_perf_callchain() and stack_trace_save_user())
only unwind the user stack of a user task with an mm, so neither is
affected by the check in __copy_from_user_inatomic().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/uaccess.h |  3 +++
 include/linux/uaccess.h          | 17 ++++++++++++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 6ce7d0fe3bf9..be4d34dfe63f 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -484,6 +484,9 @@ extern unsigned long __must_check __copy_user_flushcache(void *to, const void __
 static inline size_t copy_from_user_flushcache(void *dst, const void __user *src, size_t size)
 {
 	kasan_check_write(dst, size);
+	/* Like __copy_from_user(), this relies on an earlier access_ok(). */
+	if (uaccess_without_mm())
+		return size;
 	return __copy_user_flushcache(dst, __uaccess_mask_ptr(src), size);
 }
 #endif
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index ff7132cdda65..dc60acd25617 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -11,6 +11,15 @@
 #include <linux/ucopysize.h>
 #include <linux/uaccess_mm.h>
 
+/*
+ * Return true if a user copy must not be attempted, either because the
+ * current task has no mm, or because a failure is being injected.
+ */
+static __always_inline bool uaccess_should_fail(void)
+{
+	return uaccess_without_mm() || should_fail_usercopy();
+}
+
 #include <asm/uaccess.h>
 
 /*
@@ -101,6 +110,8 @@ __copy_from_user_inatomic(void *to, const void __user *from, unsigned long n)
 {
 	unsigned long res;
 
+	if (uaccess_without_mm())
+		return n;
 	instrument_copy_from_user_before(to, from, n);
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);
@@ -115,7 +126,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 
 	might_fault();
 	instrument_copy_from_user_before(to, from, n);
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);
@@ -139,7 +150,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 static __always_inline __must_check unsigned long
 __copy_to_user_inatomic(void __user *to, const void *from, unsigned long n)
 {
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	instrument_copy_to_user(to, from, n);
 	check_object_size(from, n, true);
@@ -150,7 +161,7 @@ static __always_inline __must_check unsigned long
 __copy_to_user(void __user *to, const void *from, unsigned long n)
 {
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	instrument_copy_to_user(to, from, n);
 	check_object_size(from, n, true);
-- 
2.56.1.911.g883d8bcb20-goog


