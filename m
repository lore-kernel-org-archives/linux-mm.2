Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28AAC606A337
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SzhBPZWO
Received: by kanga.kvack.org (Postfix)
	id 1CAF86B0620; Tue,  1 Dec 2026 21:39:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A2B06B0621; Tue,  1 Dec 2026 21:39:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B8B76B0622; Tue,  1 Dec 2026 21:39:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CB3DE6B0620
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:44 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 556271C218B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:44 +0000 (UTC)
X-FDA: 85497487488.28.BFD6F2F
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8BD9F40006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:42 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=SzhBPZWO;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 37YQPawoKCJQ7H5CI45HCB4CC492.0CA96BIL-AA8Jy08.CF4@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=37YQPawoKCJQ7H5CI45HCB4CC492.0CA96BIL-AA8Jy08.CF4@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179182;
	b=k/+wh3AHgYOMQL+0Mpfxq1bqrL4Q9quVFXcS6rj1NLKmBVmdXiJvQIFtKQ4HooA5fVWZz7
	yOj33rFl/O68DeRhYJ3jkyytenWmxzh3KnM4zZcQfHfXw0/dzgy6o59yVB+WjnKDnJcDcz
	mCWbjX/tg53KNyBYSzLfwSLdKjVa++E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179182;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
	b=ofTGmlcAVn57dpvjgTR5DB5TEZy5lVzsS2doeGX8uRewhZz7lSspMoF2u6IZ02HxKYvifK
	N95fu01jD52+ef4l6dXNq7NFBAvEUgmoSQiz91QlUSvZFkfsnWTdruicOfN99EsMN40XwM
	0CBlBvq6m2144VmX35AFJje5FQ9wHA8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=SzhBPZWO;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 37YQPawoKCJQ7H5CI45HCB4CC492.0CA96BIL-AA8Jy08.CF4@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=37YQPawoKCJQ7H5CI45HCB4CC492.0CA96BIL-AA8Jy08.CF4@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so1442965ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179181; x=1796783981; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
        b=SzhBPZWO6Y/V8r8QrAz0MyJPglz3xRe824FogvO0jtcapSroMFbrHqg8Lll56zmDqB
         wCI4Z/VkeMkOS8GA1TxhbvG0R46jxTH8CvukPhhoCJ6SOzldrkJEEHKU/9ZShMTMeqLY
         zWXWfcuG+7BzoMOrf+nQV07cQHBFtJtP19tDq/ydru3Tw7RzjJKmLJ50O6KDmqdHlHFU
         1OdgYRfwG6OxRw0eWkaM13Rppr9ASKQETjBVH4lHuB3QONa78hCVNJkE/W6xk5M6IWwP
         1slpCLEHNo8VRAkV0UduzKyRkTl0IdtuwkyPo+aZETrt0Ku55/BhLVAUhUtFo191MXoA
         IqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179181; x=1796783981;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
        b=0GRaDMZbk/0NAAEUpR2Z/Ajl5dEbanMtAY1Je2yOOpfH7Hz2i/Xe7X1eeulrbP3j1g
         SCylClegixPGt2g/fm2hYQTIyhZRFR6gNbi3XXVM4oQRIeMBFHTprXnPobZL6yCrI1Ud
         zQaRCJ8Rp5Cnx0wfAtqD7+Cc6f1OUpvlZLSU4nKJUOoPNacFRPhXDOQTZsviIW4mSGdH
         MJfgqDSwhwb4BIiJnBULQpkFkgoPVoFAtZgUmFuF9mcsSsS5GTjgXGohoXWNDj+YfUvt
         3G8B6nGfWC5FC5VL3zAqxUq1JcZe8TDhOg9eiSN8ficM/CJ1tXTAor4O+X+CACUR2zu+
         M4cw==
X-Forwarded-Encrypted: i=1; AL+hErF56X+3gBsqNus06LNM1vgnPuy+Piuf0vz7Bi79uD2itVDWL29mSY4YxzSBAfp53M8EOviWyr95ig==@kvack.org
X-Gm-Message-State: APuU4Z8Xfi+K6fTUKwyaF6wfB7LzW4fYk+OabNvTB4vWZsUi4vXBHqyD
	dSgTywb2zcbnLQW9ZIzfY4ANn2yIE2PnIsEUksYS8CEiItuEPl3X48bpdPDt9ti0QcvT6+XQL+V
	fzbyFiHC/AxaU54kDTsDnCA==
X-Received: from plbkb11.prod.google.com ([2002:a17:903:338b:b0:2ef:d980:1df7])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f708:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f03f24bf61mr385032495ad.41.1796179181112;
 Tue, 01 Dec 2026 18:39:41 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:18 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-12-jthoughton@google.com>
Subject: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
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
X-Stat-Signature: akc6x8cnujbyci7gj5a7mwpg413kwbth
X-Rspam-User:
X-Rspamd-Queue-Id: 8BD9F40006
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796179182-189123
X-HE-Meta: U2FsdGVkX1+aA6A1bLEqfH8ttzL/SAUt+sDn4tZq4d5MnUuDTWjErb+o3oYh2dt1OK3p0q53hhX0IPgJM1oOsBJKCpwEnIBVnp2gxdBHs4MXia6Z21UQnaRLxCCdAsXo99MSfxzERxs0PP6pXPVjB7rHnCcJyQbH54u9tIPOlLZcJPX4WXhkPZd1oiCB5qTkPwaDP97F0TXnitK3+vbslv7pDWu1F55xUPc90QG2FNsHwGjvwpLAQ37fmeTdHD9Azy+lwZo0xJm4I/MZL0byRIABw8MPb2W1afI7CE43yoNy0OwzPWxSZ2dKYrm87jVJ6JdfSTj5DrpGh5zuasSN6iUKGO4CX52Pa3m16fUdKmcBe95PO98xUjO7C3M6LiltlpCjEft8ngiefDpSLNioxYqUrvthKyX60UAyt0F/6v6M1/Zg3tqvZ4BfOxUtRsrpQdV5p9roZHBzZG0At/zgxMRmFfL9M+JyEz18x7eL3DD+5iTvvLcaO9/H9jPqY7s3BGELNjvu5lBIwnJ8pm2Wt7Hi3I+mPOtQMFfgDF8fCUgQanl+91skFEFuBdVZfMi2sJHqr0deADO49l6otT1+6UAb+xNL/iByHlFx1pE7AkHUffkDyRLsjWMaD59Pii7uV5gi0PX3IKgab4L8FqVrcGVLRhWyejEJ5qrsQOKX2S85lzPG9FRMzFCit5l1VPVzbzC2dx/6U0kmMehnggV3cMF62TlKNe9YopBgHasUf+FRAZzhQm8p5mcTtMUFlRgU/7qbaIi8m/RLdYjbwbfU58wzNgaLBWzhA8fRFaX6b06OaQM3RF0VsYebetQ7d5e/5KfDmPuarTtBS0BHJACeOWBpieKLSosUDZKTYl+ItBupjutJxI3cAU/GZDP4qeeUwcy8s6uYzotBAaTNPsJjZ41hJvesC2Lcef6m9qM6pYCnGAjcXkFnjCPYk65qtBLKOcZ6XKq9ZOlEvBXNDLc
 QtGEiWXH
 +7rbfFq4uPgcW2yjRKcrp1IVCnG+k/3ZjRlJRlciRTmIp4UbLD3PX8AU9zo04LMVHdqIN/fR1sffNgdieSiuK0On4vS26FKpmi8XGudxZl5FSmDwEapKGkGDfXCotAi6HAKy33CPjAd2uCAA/Lx9dnapYLIWj4/WZQraUUeggQDtm4ANxDQpTQAofDQDbr+Yo7Bah4BWav/pBtdw8r7coi8/jXppqg1Tn5g9Lw9vPS2O1oVISa/hBp2h3l6qBFH9lo8rt1N38i0NX8DAnAHEyTbITH5bgUoVjhUuqGOlHMg9L9bdpB8fFIlIdYBdNEJQWIvIzWAnIzxNsZSUp3Lk18+glqc/i00xBqYWIHi1mb3fJpxH4fp1iQFlhSmDqoAU8m3yXY6hSu4EEJs4RtaJv4jwExwYLyQbpfTyQc+BQIsB52vH1EVFLrGPkVzyQz96MhNiw3gthyAcnQaM6hZAkF5EWZ0P6+8iXeKJIpoOsZx/MiDpis+5zgvlwT3kDVUiXsukeGx0E3Rtke4Q+g/ZB+Ns4LoBm0YEVKf65si4zSLEs45mgf7s/fGaHmppV/gP43lfrBn3AqDa9327RLuGqVGIzwHf31jFNwd5uWxGqqDJucfTXqGYmsShpscgYJUuxFkc0bKp1F/pxNFbiqRhbeixOBrcacDNWEOegHPIchrc4QP2oFP6PH9g7YFfFHQD0XzFJx1l4saysFGgQXSJn9hRUy5ez2l7jn/j7KZdha5lSOTahnKlvUychlthD+g6Syi96VyjmHVeD5gnN1QEuWrmyg3sWn2qTmner81AeE/7qXkU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With masked user access (x86-64 and powerpc), mask_user_address() and
masked_user_*_access_begin() take the place of access_ok(), so the
NULL current->mm check that the previous patch added to access_ok()
doesn't cover these paths.

Check for a NULL current->mm explicitly in their callers, and fail
without attempting the access if there is none:

 - _inline_copy_from_user(), i.e. copy_from_user().
 - The generic copy_from_user_inatomic_nontemporal().
 - copy_from_user_iter(), used by the user-backed iov_iters.
 - strncpy_from_user() and strnlen_user().
 - __scoped_user_access_begin(), i.e. scoped_user_*_access() and
   get_user_inline()/put_user_inline().
 - x86's copy_from_user_inatomic_nontemporal() and
   copy_user_flushcache().
 - powerpc's futex operations and copy_from_user_flushcache().

These are all the callers of the masking helpers. In the generic
paths, the check is only needed when masking is used, as the other
branch calls access_ok().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/powerpc/include/asm/futex.h  |  4 ++++
 arch/powerpc/lib/pmem.c           |  2 ++
 arch/x86/include/asm/uaccess_64.h |  2 ++
 arch/x86/lib/usercopy_64.c        |  2 ++
 include/linux/uaccess.h           | 16 ++++++++++++----
 lib/iov_iter.c                    |  3 +++
 lib/strncpy_from_user.c           |  3 +++
 lib/strnlen_user.c                |  3 +++
 8 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/include/asm/futex.h b/arch/powerpc/include/asm/futex.h
index 8cf3b2e97e17..412e74006328 100644
--- a/arch/powerpc/include/asm/futex.h
+++ b/arch/powerpc/include/asm/futex.h
@@ -33,6 +33,8 @@ static inline int arch_futex_atomic_op_inuser(int op, int oparg, int *oval,
 {
 	int oldval = 0, ret;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
 	uaddr = masked_user_access_begin(uaddr);
 
 	switch (op) {
@@ -68,6 +70,8 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr,
 	int ret = 0;
 	u32 prev;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
 	uaddr = masked_user_access_begin(uaddr);
 
         __asm__ __volatile__ (
diff --git a/arch/powerpc/lib/pmem.c b/arch/powerpc/lib/pmem.c
index 0f0f2d851ac6..9a20f12629c0 100644
--- a/arch/powerpc/lib/pmem.c
+++ b/arch/powerpc/lib/pmem.c
@@ -71,6 +71,8 @@ size_t copy_from_user_flushcache(void *dest, const void __user *src,
 {
 	unsigned long not_copied, start = (unsigned long) dest;
 
+	if (uaccess_without_mm())
+		return size;
 	src = mask_user_address(src);
 	not_copied = __copy_from_user(dest, src, size);
 	clean_pmem_range(start, start + size);
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 5ef55e67f112..9be404c080a5 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -158,6 +158,8 @@ copy_from_user_inatomic_nontemporal(void *dst, const void __user *src,
 {
 	long ret;
 	kasan_check_write(dst, size);
+	if (uaccess_without_mm())
+		return size;
 	src = mask_user_address(src);
 	stac();
 	ret = copy_to_nontemporal(dst, (__force const void *)src, size);
diff --git a/arch/x86/lib/usercopy_64.c b/arch/x86/lib/usercopy_64.c
index c47d8cd0e243..df845d00d774 100644
--- a/arch/x86/lib/usercopy_64.c
+++ b/arch/x86/lib/usercopy_64.c
@@ -48,6 +48,8 @@ size_t copy_user_flushcache(void *dst, const void __user *src, size_t size)
 	unsigned long flushed, dest = (unsigned long) dst;
 	unsigned long rc;
 
+	if (uaccess_without_mm())
+		return size;
 	src = masked_user_access_begin(src);
 	rc = copy_to_nontemporal(dst, (__force const void *)src, size);
 	user_access_end();
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 6801afaabbc7..ff7132cdda65 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -170,9 +170,12 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
 	might_fault();
 	if (should_fail_usercopy())
 		goto fail;
-	if (can_do_masked_user_access())
+	if (can_do_masked_user_access()) {
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			goto fail;
 		from = mask_user_address(from);
-	else {
+	} else {
 		if (!access_ok(from, n))
 			goto fail;
 		/*
@@ -331,11 +334,14 @@ static inline __must_check unsigned long
 copy_from_user_inatomic_nontemporal(void *to, const void __user *from,
 				  unsigned long n)
 {
-	if (can_do_masked_user_access())
+	if (can_do_masked_user_access()) {
+		if (uaccess_without_mm())
+			return n;
 		from = mask_user_address(from);
-	else
+	} else {
 		if (!access_ok(from, n))
 			return n;
+	}
 	return __copy_from_user_inatomic(to, from, n);
 }
 
@@ -751,6 +757,8 @@ static __always_inline void __scoped_user_rw_access_end(const void *p)
 	typeof(uptr) __retptr;						\
 									\
 	if (can_do_masked_user_access()) {				\
+		if (uaccess_without_mm())				\
+			goto elbl;					\
 		__retptr = masked_user_##mode##_access_begin(uptr);	\
 	} else {							\
 		__retptr = uptr;					\
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index af005ef5cb82..0bce317e2961 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -50,6 +50,9 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
 	if (should_fail_usercopy())
 		return len;
 	if (can_do_masked_user_access()) {
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return res;
 		iter_from = mask_user_address(iter_from);
 	} else {
 		if (!access_ok(iter_from, len))
diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
index 5bb752ff7c61..ee8cbd21b3f5 100644
--- a/lib/strncpy_from_user.c
+++ b/lib/strncpy_from_user.c
@@ -126,6 +126,9 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
 	if (can_do_masked_user_access()) {
 		long retval;
 
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return -EFAULT;
 		src = masked_user_read_access_begin(src);
 		retval = do_strncpy_from_user(dst, src, count, count);
 		user_read_access_end();
diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
index 4a6574b67f82..7eebac5a4134 100644
--- a/lib/strnlen_user.c
+++ b/lib/strnlen_user.c
@@ -99,6 +99,9 @@ long strnlen_user(const char __user *str, long count)
 	if (can_do_masked_user_access()) {
 		long retval;
 
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return 0;
 		str = masked_user_read_access_begin(str);
 		retval = do_strnlen_user(str, count, count);
 		user_read_access_end();
-- 
2.56.1.911.g883d8bcb20-goog


