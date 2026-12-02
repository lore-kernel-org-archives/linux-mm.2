Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3472A606A334
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Uzo2lguY
Received: by kanga.kvack.org (Postfix)
	id 303166B0618; Tue,  1 Dec 2026 21:39:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DAE36B061A; Tue,  1 Dec 2026 21:39:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17BED6B061B; Tue,  1 Dec 2026 21:39:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DB3186B0618
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:33 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 51E7EC019A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:30 +0000 (UTC)
X-FDA: 85497486900.04.4D6EDCB
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by imf16.hostedemail.com (Postfix) with ESMTP id 84BD018000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:28 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Uzo2lguY;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of 33oQPawoKCIUs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=33oQPawoKCIUs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179168;
	b=fsBRY0HtTB4UZM1cKbWohxIgnaHGy9iDHrDk/Pz1HR9rOvVD0yJIzBHxdUFBFLWKwIywf3
	gn281vJOQR0Fiug+Ef7ab98X39/SMSHG4trpZydMuafAgSPY/SdEMLD3ayWpGNaVD8Op7v
	8XLs8zN+/BrBcMZZ940owTe7bOgkkVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wSTFtUE24Bc7c0zFVcvQ2gVaU1kLVtZrN9dTT4Nts9A=;
	b=ir636SrenQghIZAdW/LJ1/qvfh8/gsln9RT1Wj5N1lhs2ZPMdnBdZaEIKLqchVJUNeInkK
	m1vhOt1Be/lUdQ5A3AgXO3QPDKYYYuRI0hncO9Qg07N2Mp5B09jFeNRAcnsOHmsPJWdjC3
	gh/3g42wc4NFy8JHYueKPij5duJjQOY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Uzo2lguY;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of 33oQPawoKCIUs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=33oQPawoKCIUs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so104613585ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179167; x=1796783967; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSTFtUE24Bc7c0zFVcvQ2gVaU1kLVtZrN9dTT4Nts9A=;
        b=Uzo2lguYTYLXhD7j6yfT0SoVCprNY0A6u2kQQ5UtvDepsnbOpxJ0O/t5rqduAhboBB
         9mjDxkDgwP5iqL3HChhjKRw/h/Q5jNi9r2sz3TuLNQor16yRfxnCr0qxO9woOfJotNEq
         xQd/t85t2oyVOgSGrkqxn0K9y12VOTSctGVXEzUB47WhJZkjUYNPzS59pyUqslvo8q96
         qA3JOMlO2vKgdUjKbFye1FsmCCKEN41rO9fqPxzAECdiw3LRlMfXl87laeIhc4gO95MC
         gCX1wbgWWdL2ovKG8+p4jZE2mAQNGn+gyzoWKOfP0kafHavs2RE6/iDJtBG5EbReviqx
         M/NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179167; x=1796783967;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSTFtUE24Bc7c0zFVcvQ2gVaU1kLVtZrN9dTT4Nts9A=;
        b=GKSpKhPeXwFsB5LTgLshvKAOUahlOFPGzUpwJQE2ikzjuo40xsyxSim0WfeDGbvK1h
         JiOOK5e6SLHsKgvGrXnRfsfiweUazrjpXdE8+8UtATFgNGRlkvQdvQghnmEuSP7z4KS2
         Voow9rTrBuz9wrAaZNAKlG5O6zn2EAHfwjwZhM8Ee4OazatIb+dY75PPhjRKSOhalfIJ
         Ptt9XOOq4FMroDF8WboJ9FUEaBhu5Wk+f7r+jhtBL/nCaaAW7bbbphJDrqQ+C2EN49tW
         Wg0BTr6JThAR0yFGZeaM1d/PR2q1obb6ExuzCwm8Fik/W11Iz/zdVD7g2TczV8RK3wYP
         +08w==
X-Forwarded-Encrypted: i=1; AL+hErHLTeD/Li1a/aR9LBJNsgNH9fr3i36vNbAdniN31n8Hh0vSIL3zB2J9+CY18eMa0OhC2PjECygBsQ==@kvack.org
X-Gm-Message-State: APuU4Z8hOjwaSsq8fjGQId8B6vEhNL3CHa9k/O0PQSHvnMvUdFKROR2o
	WLxaGYrNspcaky3ACsMjfXc87PvuoD6ggY8LjPn3OwJLbktsVS8MIHedwXXJQUuqpuZoazWsZ40
	DGzMCIuPy2MaAqzLLKCCTdw==
X-Received: from plco2.prod.google.com ([2002:a17:902:e282:b0:2f1:6daa:948f])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:32ce:b0:2ef:d0b0:c386 with SMTP id d9443c01a7336-2f03f170cb6mr439510155ad.32.1796179166968;
 Tue, 01 Dec 2026 18:39:26 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:08 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-2-jthoughton@google.com>
Subject: [PATCH v2 01/12] xtensa, nios2: Don't use __copy_{from,to}_user() in __{get,put}_user()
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
X-Rspamd-Queue-Id: 84BD018000C
X-Stat-Signature: hogmesqzzku6ufryqoka619uoxu8q389
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796179168-411577
X-HE-Meta: U2FsdGVkX19CdFwYMfjydjbnU9PkHdicPdcl51vBRg9LUe8gCOSqg4NJKJa0gYdzLma7WGJyPRuXjz4aVZ4Cat1Jt2kF/i8DUr5Fwv2RZKSf/CRum/BRg7J164SEq+rW1eCDrsK1jc1smkwfJtdwbmny2LASrF2ZLlOFub5rXYSFjrTJDv77JXg7usNWi5rTR6Y72Zcd519+y3bBEC2TluywQAPL+kqhDoQ3e//ueoCBln0woGHOI/JnlPE2qwX0kYY04fsraOiAEeP9PP7AZS+qNzQBhbuo5s++C5YQtjeTGJc8DqTAO2MNYeLqd0kOySW1Bne9Ra8pyOwEkMZilKL8sbAkPL4gl/WStpRlzxCyl2/MC+OJ0A0f6HhVS4ZTyXCRV+SBw9fmuDryUZFosnWm4bHvaX9v7m1Rtka2kGoat0PHFPkpuRMVSvpTvXmb5FVEoceWyWH8DTeWup4fw6//+HXuAQxrsJM4yn56uVXqsEmFHYYPU+H3aLnAHDJXjIVBwAYsjZ9o5i3BzeEp8oUBvw9FRFF0gaKATUrjR5JBGU1qnpZfyB1xaZQ3Vhl6gI3khC6nisMwIrqwYHjaaNEWyo9joiSs9ImYdGdOpE+fRSAUqrYuZH2JlTzfiz7RMR39mUBlYuR4ndc2D3h1rfqw+UwrLNNG0RS9M04U51CjUrGAyd3U9cTPlDzjQyGSrMtctkqtrEd4LXjoqb74LmYPbNhbfkUl7OpTlPIh02WFYlztQF70qXA3j24qy/QYv0cubmWqUXUAKCrFzyeKwBjHp0bjaeUTcj6M3V78dGeAIn6rH8UlDN8SRtSR4/UDlJIf1z72I0Ywgp2SuTCRadGGwh40oKdTnBdM6bv8MEQjb2LLnUOzubEK1eeWAcfsrtt7FQQPsTsP2FLEVwYLg2qejmCmhZe7a1oOY0aEUAQrsBEJMFmFcXWhMZJ3SGFbvkufR42ut4hud4775an
 E83xvf/0
 OOpX10P+tWmU8lLkqkKgGnyUN83TNSY3Z7sz3G1ulLaSMW9AIdCfk+AAjkvFGG4vI+9r1dWihhx8oISmc7LD5t5QNM83/nu+Yae6q1UttF+uHA1/7RMCKAocvP6lhw8SsYes+76UnKVTgkIwNL7kVd14F8YNsZnOkwUfQH54v7KeRmcjcbbJeKN8jWgSxsSOQJC1CtDNFbtEfODxGQZZRtqbtjU1RikdONreOJe8KlLVsruVRhltxAW6YVw22/3pOYyvHQiYe0pm9AdvdDcqSdKoDeJGnPE4yOYrZ1DNHPLsVO739uS2lplBKn3TpROQ/EJXZZlkqhQYwLpxEZV/jjuqwDj3gYA2CP+nlLydnDnp8oubh4d04IUrE4fO8K4DqOFjxXW+3fKAO9kSvI5V++zf7Kq90FKo5jhY6X2dT+rLmBa/y1REUtg7HKilXNsAM6si5QK7/vT3iVJ1FgeM8BvTw1fcc4D3baCn9Is+Z0Kxo/z0ASDLz+dNg0FRWShxHLxKg7i5uZz+/DPZGCigs2m0fB0TItKe0Dkxwl1g6JXUAfzPM8Xd7zhvKgzTyq+V5L51ksSuTHZ6IaR5H4StfrnJS4d5kxV41ujHnx3QWLRxptRBVWtmQVsmxwp80qToMeoC5P9eevO3h+60KpgOuFYjQqS2LOjfBR7ePoODcFWWy0dL9naqXboRRxdMofv1M9vfBgyyVrtBgsT+vBc39bByoFeIAPfOct0mfrHqLoAz6bJMDyIybcaz3lsHXVl3JK6tDsTi0KeXPEqcKHKWOVXqO8UwQ/W96BvrgiAOGPStB6yyeJFlwVbBBxqyNcRP7kyXw4XGYpC7bPvZlNfxnjXmIXw==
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
2.56.1.911.g883d8bcb20-goog


