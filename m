Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A423260A5BE6
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i18dZghZ
Received: by kanga.kvack.org (Postfix)
	id 2B6426B05BE; Wed,  9 Dec 2026 11:38:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 264406B05BF; Wed,  9 Dec 2026 11:38:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 091766B05C0; Wed,  9 Dec 2026 11:38:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 785876B05BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:38 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E7CD7A0359
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:37 +0000 (UTC)
X-FDA: 85525003074.15.86207F3
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by imf28.hostedemail.com (Postfix) with ESMTP id 28AA5C000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:36 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=i18dZghZ;
	spf=pass (imf28.hostedemail.com: domain of 3CoQZawoKCNcCMAHN9AMHG9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--jthoughton.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3CoQZawoKCNcCMAHN9AMHG9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834316;
	b=RonobKYSfnwRSN8iMmXs6oQllrFwpnxEDyeiw4b73HlwpK6mXcv9jJ4gDaf7T3htv1NjnZ
	+L8ZkjCsytqkeWea0wKXJ1zJMq1Yo3kLDEVAF9LSuGw4JldwOS4Wt9KrXLB03JEIcn9cVS
	PWe3I5aLFEan0WKndAGUG0wggupKcu4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x8sfVaCiLV6zQguCEYQGRQaTsd3KVMz7c2+aAl2Tsrk=;
	b=a0xk5JLvPbCglElGPz3MkwuI4G4V4PFEQhrVd8+nlxg1aWK0opmVq67ZVHJ28hJFX3WtSW
	UQIbXKG/fyGnyHW0biwgHFV5E/DASZ8F4k8YlSnNvgo4KbR18BQduwr+t5387OsDp+ua5j
	sKnnUG+l4wt+W9gXYSor9NcTJ7I9hF0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=i18dZghZ;
	spf=pass (imf28.hostedemail.com: domain of 3CoQZawoKCNcCMAHN9AMHG9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--jthoughton.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3CoQZawoKCNcCMAHN9AMHG9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1078001a91.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834315; x=1797439115; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8sfVaCiLV6zQguCEYQGRQaTsd3KVMz7c2+aAl2Tsrk=;
        b=i18dZghZVy/5kxszqnFZWICcyoUGrvYSKDqzD+RA4ABg0hDpghJYZfMV4gZt0p/An8
         cLYqExrJBBhbUDrwfPpkxWgUGjuYwOkwjB0Zva7UNPKql23cawwN4f0T22uUQlZupBri
         J092iUrZfJik6pYuF+p4ALUsSHWND/qcN2/kBcuB2fsIq2UzMknyyrsWaCGBqnj195Ke
         tQfRDE1vdEAbIuDNXXdkguKnnFmP2MACQ+aKaFuAa4IErGThl6Bo6aEaEeEJ5JpbWTL9
         pRa+5oR06SgrhNb1q8FMdnpIYEQ/P3bqMS85pi8IYx/hGiXOoQE2aooyB0QkGLLqrZNX
         Ad+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834315; x=1797439115;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8sfVaCiLV6zQguCEYQGRQaTsd3KVMz7c2+aAl2Tsrk=;
        b=X458AJBl5ScqCWFIhNe7tLnYMOT0+5D+7s/0AIUxeb1WHaA1VfRIns2hllCgpMjinf
         3U3Pnbtl+d/r6wfbCqVWqzKMHdXF98kHTObArxUtA0KOVTDdoezlCG/v/IV343bsR/BD
         oGyeivgaiMrryBDzzgLGAxtupO73UElXG335EvZlDvStIIsJBPcplnauMrnyJtlCVaxH
         7oV4w9FX+NrdqA5CcbMO4Koo5+clsU1GFQBcC50PYB5Teb96z151yEhaenU4qqv8NcGz
         nfIin8eCRnWQyB9YSqBKSbrCqaCMj0VEIlVUarMmAuFNXw6b0r0QiMaqYrRHR5EHXhhW
         Wrbg==
X-Forwarded-Encrypted: i=1; AL+hErEoX97Tr37egqZusgCi+FoQnThSHdel+lWIao9auwYGVojT5qIKkY8kP7jhFMZgPzHfznwG0/N4tA==@kvack.org
X-Gm-Message-State: AB4q+uHPUNFYT7v8Z2BcvNTe3fI4T6eoHdlJtZjK+7feutsnGZT8eiNk
	Zj7varFDcdY8HypgA848tuohTJVGqKm/2U4ZvaX9bGbrWrFWX7ePkcaFEjodst0OrVK3mA5s2fi
	AIX50RyeTuEJSH3NxJzDuHA==
X-Received: from pjro16.prod.google.com ([2002:a17:90a:b890:b0:3b5:28a:10c4])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2884:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b86f4f3757mr3376019a91.58.1796834314696;
 Wed, 09 Dec 2026 08:38:34 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:21 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-2-jthoughton@google.com>
Subject: [PATCH v3 1/9] xtensa, nios2: Don't use __copy_{from,to}_user() in __{get,put}_user()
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
X-Stat-Signature: yxw3rjooefdofzkr7q1cj4tfs1zafkup
X-Rspam-User:
X-Rspamd-Queue-Id: 28AA5C000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796834316-884786
X-HE-Meta: U2FsdGVkX18u0VRvljNsInEUswm3W2lEn2LKIgqAVcXLfFYzu2JgQpwZEVmQv36X6AdgdeRzUP6GtOX87KM5iLcRiCLTWC+Eb5MkonTLY5gnQmebaKUtVA2kzRDkHhV1T2f86NQxLoKKf4FuCVoxGHe+X/uhiFRatQHURfNLZ9aakFvgMo+eel3XQI/OrJJwaZznviA769sMZT2uFOHKLgx5DwsCAEF50i1DK8RG6WuvTutgZB0W2RuL7w5l3Hn9OmfabjKEBC0QXsS00lRIJOlxM/9iHevemFNW5r+ICo3rnvG5jQZGWoD3nb2FS9EVehxg1p1NTRFyeIbu4dZQ8zwZHhNHHakIKN+RuEErN/fIUcZGIpgzYBlad/I6TMtP5fun8JHm6B9KcMiWQUZpKqrK2SQypKDkLeQShqtIyS0zIpMxsKXs72TSuKOJMXqV/lL+PG63ZdnvcbBfUSlm7NNAoEQJVIwNwGWqrFheUmpT0x/nwAzlNl0bAXRGfISYkYz9zBBGPe8E8hWseX+cRSXq9T36g0ON9q9PdYTvC/ECdGaBVuaGgqdgjxvhoiU3GN8+iQ4fEXrhTPd/eBloFI/fcosuZ/ij58/YXWDtTTR1UDvlstkCBCrymOx4jtmPnB8aPdMk7BHCrIMpgeEdVUSAgrGE93MrA3gVfwh9LLXwyxDiKYGbrEAGU1EVU7iUR1ahV6RpzBRCPncul92hL7drvsWN8puAgEsqgHrK8d9y9jo1QohgWc+8jyH02IDM8P/mixEQ2zIw1aGg7i54VNzsyKElzOPrCB50gK5Z+oYVtfulCyrUmz8YYiJ2T4vW2hL+X6+//iWGOCGxptY6Tv8K8G8hGWtlXs7bJOfixXAxIlFFYb74CegPRlWrer+TNws5c04LHcVOBVjI1PVOCWbnviaQ/Y4/xSxCktAiIICEkq18jm5HFCRd26vXe9aisirtNFBM0zyEfO92tP7
 1mRZGQN/
 3Xv1hsCVGCXOMR1uNnb8+1gxgEBnSPHjVdoa1hJ5WrLKtJKy3EALL/nt+abJmZWPadyGYV3FRGeg7pmdoY8kkgEPkhry9ObhzJUzPd7zjMrI6MYiO+ash7bpbi3SnvUF/O0dDi2K76FIne19WILn6/FopR5zlAZ1reC9ZHtTJxmAK5VSdGcc6Wx/IJWvWTSRhAcLi9HTAo6/wiNkSfY1f3GqUBVtCjGcRQMeaO6FfXatbQb9c3eCQ+rJ8/ZLaxokMkVk5xGCqo7LreIYLTjv+lz52wJQ201eoXOBOuGpqIGXZuCVKMqRI7X6PtOONqheJ86x4JrrOSaKK1q+rSOUaTN5tO5iPuVPI41SCac7+MioxfH5SghYUJRthRcyOXanlWz36caUW3/c8lMcW67/VrcKTAhBawoEWSvy3Ilq6BF7nwed9qmub18f0KzyOjX0c03iW5KjyZCHo7/dKAWbJ7G7ANU0mh4XUnnYvrE1zoZ/FHRYAymeaHQVUlqtPvpdpOO/CbotbK2KI6sKSLaIAgosJcwLmSwlr/cB9XyH801QR6LafYWSuODUnOn8Xi6/D53mgufqc/9vrAuy1/QDrgu1jzfu4M4+qurwvQo2xrzEOVgurh65dxzF7yhTQ7S0G29NFQANX/gV/aFfD4w81w/4m0FsEHhBqW7ZsGA7HCMvcWuEYoC40OYoMQTVMobXY8lGzhftPEOiUi5HjV1WpX6oNnEfEvdZODNkoD3c/5WmG7bOgZDrPig9E6PrBtCV4U5/Ix/qYYMLEgr+uQK5lQzMESLlU+ncj7EYMyCI7+xIrIjyRQeS+ZyDxbQDHLrtlapN6/43nb0PgmZkosifARBJcXPSEBdusT3C5Dajn67eKgloU6R4phf8jfn4zqT+En5I+KXxm56AFfViP0wWYwqZR8crKB/v1aif+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Architectures that don't define __get_kernel_nofault() or
arch_get_kernel_nofault() use the generic fallback in
include/linux/uaccess.h, which accesses *kernel* addresses with
__get_user() and __put_user(). That relies on __get_user() and
__put_user() being raw accessors, i.e. plain fixup-protected loads and
stores with no extra checks that only make sense for user memory.

xtensa and nios2 use this fallback, but don't quite meet that: on
xtensa, 8-byte __get_user() and __put_user() are implemented with
__copy_from_user() and __copy_to_user(), and on nios2, __put_user() of
any size other than 1, 2 or 4 bytes (i.e. 8-byte puts) uses
__copy_to_user(). __copy_{from,to}_user() do more than a plain copy: they
inject failures with CONFIG_FAULT_INJECTION_USERCOPY, check the kernel
object size with CONFIG_HARDENED_USERCOPY, and, with a later patch in
this series, refuse and warn on user accesses when current->mm is NULL.

As neither architecture selects HAVE_EFFICIENT_UNALIGNED_ACCESS,
copy_from_kernel_nofault() and copy_to_kernel_nofault() use 8-byte
accesses when both pointers are 8-byte aligned, so kernel nofault
accesses (used e.g. by d_path() and print_worker_info()) end up in
__copy_{from,to}_user() on kernel addresses. With the NULL mm check,
copy_from_kernel_nofault() would then fail on valid kernel memory when
called from kernel threads.

Use raw_copy_{from,to}_user() instead, as asm-generic's
__get_user_fn()/__put_user_fn() do, and as nios2 already does for 8-byte
gets (__get_user_8()). This only drops the extra checks and KASAN/KCSAN
instrumentation for 8-byte accesses, making them consistent with the 1,
2 and 4-byte cases, which are plain inline asm.

The fallback itself is fine and is still needed: it's used by alpha,
arc, csky, hexagon, microblaze, nios2, openrisc, sh, sparc and xtensa.
Of those, only xtensa and nios2 have __get_user()/__put_user() that
aren't raw. The others use either asm-generic's, which call
raw_copy_{from,to}_user(), or inline asm for all sizes. The remaining
architectures (arm, arm64, loongarch, m68k, mips, parisc, powerpc,
riscv, s390, um and x86) define their own __get_kernel_nofault() or
arch_get_kernel_nofault(), which don't use __get_user()/__put_user() or
__copy_{from,to}_user().

Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/nios2/include/asm/uaccess.h  | 2 +-
 arch/xtensa/include/asm/uaccess.h | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/nios2/include/asm/uaccess.h b/arch/nios2/include/asm/uaccess.h
index 5e6e05cc6efc..f20f11bd21dc 100644
--- a/arch/nios2/include/asm/uaccess.h
+++ b/arch/nios2/include/asm/uaccess.h
@@ -161,7 +161,7 @@ do {									\
 	default:							\
 		/* XXX: This looks wrong... */				\
 		__pu_err = 0;						\
-		if (__copy_to_user(__pu_ptr, &(__pu_val),		\
+		if (raw_copy_to_user(__pu_ptr, &(__pu_val),		\
 			sizeof(*__pu_ptr)))				\
 			__pu_err = -EFAULT;				\
 		break;							\
diff --git a/arch/xtensa/include/asm/uaccess.h b/arch/xtensa/include/asm/uaccess.h
index 6538a29a2bbd..30c8805d1c83 100644
--- a/arch/xtensa/include/asm/uaccess.h
+++ b/arch/xtensa/include/asm/uaccess.h
@@ -76,7 +76,7 @@ do {									\
 	case 4: __put_user_asm(x, ptr, retval, 4, "s32i", __cb); break;	\
 	case 8: {							\
 		     __typeof__(*ptr) __v64 = x;			\
-		     retval = __copy_to_user(ptr, &__v64, 8) ? -EFAULT : 0;	\
+		     retval = raw_copy_to_user(ptr, &__v64, 8) ? -EFAULT : 0;	\
 		     break;						\
 	        }							\
 	default: __put_user_bad();					\
@@ -176,7 +176,7 @@ do {									\
 	case 4: __get_user_asm(x, ptr, retval, 4, "l32i", __cb);  break;\
 	case 8: {							\
 		u64 __x;						\
-		if (unlikely(__copy_from_user(&__x, ptr, 8))) {		\
+		if (unlikely(raw_copy_from_user(&__x, ptr, 8))) {	\
 			retval = -EFAULT;				\
 			(x) = (__typeof__(*(ptr)))0;			\
 		} else {						\
-- 
2.56.1.987.g2ec0ab4260-goog


