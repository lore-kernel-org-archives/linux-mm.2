Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 625ED606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 23:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aqMg0DW2
Received: by kanga.kvack.org (Postfix)
	id 34D376B00EF; Tue, 22 Dec 2026 18:12:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FDC16B05B0; Tue, 22 Dec 2026 18:12:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 215006B05B2; Tue, 22 Dec 2026 18:12:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A33746B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:12:13 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 253B0A0494
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:12:13 +0000 (UTC)
X-FDA: 85573169346.27.D333D4D
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5AB624000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:12:11 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aqMg0DW2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of 3ygMrawYKCN0VDHGRTFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--weihsu.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3ygMrawYKCN0VDHGRTFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--weihsu.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797981131;
	b=Tokw/Ma43D73jfTQgFp/og8S/ydoBRaCFoe4TGbBar9N3Fc6pRo2fgI5NhMqQLnXe/swvE
	PkfrNEqRcy2G9vs/gDUe1Zz3vRGQ0UaVLdxKx96uZplHMi1+106B7hHiDdv9KcuXdDOL/9
	U9/QUaBSYQGae3RkgWOFV/URM/2lfvI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797981131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
	b=MKN/FUt7pZ2S9tBKwpxNJkcwB3JD626gs7rQNzBD56YYpnJNxQ0080IbISmg4RG5FVD3t9
	yR6pWFJ+jt4TmSUBFmkocU+HkKPxzxQfl2ts3lbAycX0pdm00oPCqWItCX0jTLBrbouW5+
	a9bbo8d8m6pNzxYNiEO38mdRiqt4AsU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aqMg0DW2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of 3ygMrawYKCN0VDHGRTFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--weihsu.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3ygMrawYKCN0VDHGRTFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--weihsu.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-58688320465so1562784b6e.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797981130; x=1798585930; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
        b=aqMg0DW2HHTvg/ILIN3a4yHrk1i7Em+opr4nMS5OZUnHo9jnLFLQkdK/GXkVW/CIfT
         QSOiCYyp9j7FABpVWiE00DrANPaxsSSzj8/3NXQR8KFV+lczjHlqilz53DFp2Vh7FtTZ
         0s46caifAZXb5CfoB/d9tWS1MzBAgGhZKip96tldAWWbhAie8XQpjCpHSCiI8gH7FFMb
         ymUH4jbIMmnkSF2Az9ztM4a7Ba+0qItl+uL19agHo5ewTvMFnsqyaiQO+rYApQ/PVmo8
         RZDdei0OvqzoOmmY2EHZfCSUlD0hZOYbFRGmoZTW1K/gMA3xp+swI8vO0u+05Yfa/DhD
         Ymaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981130; x=1798585930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
        b=e6YQgA2cszaeWZvBj8ezcCDv2/iM7y0qWNp1y2md4rTzyaaTdOcJMV0MYX4vV6YedV
         McdPcvDfb78Kdw+ZfrDfCQglN90NPEo3lCDnklrtC0xh1usBRh3I78VMQZpU0KItZ9jf
         AiL3xmo/xOJ/lN5/kmnOkQ4gyZXasrXc5P2oXgx3GWtWfxsEUPtqOuGin2t12at759Sj
         8L2tFbC2h69aEs72FQ4Y/gMjG0rXpEsNGsl8uh6eYlMqCJSsF/Tx69VzraDt8QWnNFME
         O/4mTzSAxPmEaI62N0bTesru7s09eS/Zy3zEEVe5SovXyVnWJLUl6MoIrcFCrfXBC8Sr
         7m2Q==
X-Forwarded-Encrypted: i=1; AL+hErHKxCrNvc9+DtfR/AwXqKOB6SWOp+Dk+PGnVQMeUPbw5RX6Gl6pvoW1N6cMvvOWuFTv0q5Ufu/UXA==@kvack.org
X-Gm-Message-State: AB4q+uEtn6lnt0TrRARU33MSHA86FXZ2WVCuFXNCwGhJlVezSrVMdOY7
	VjLcGJo7GfLlGJyfSb3DVagGq9vcyqwPrG418gafs8+enhx5weYatBeemgpMrvcYskAUVChsfaw
	D/3avJQ==
X-Received: from oacpl10.prod.google.com ([2002:a05:6871:d28a:b0:506:90b3:5c07])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c234:b0:586:73a8:c8df
 with SMTP id 5614622812f47-5899ebcbc9cmr3384243b6e.57.1797981130042; Tue, 22
 Dec 2026 15:12:10 -0800 (PST)
Date: Tue, 22 Dec 2026 23:12:06 +0000
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222001419.2966196-1-weihsu@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222231206.482365-1-weihsu@google.com>
Subject: [PATCH v2] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 5AB624000A
X-Stat-Signature: jp8tk1e1hgc54h9wm3o9tpacsg5bpj7u
X-Rspam-User:
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797981131-243303
X-HE-Meta: U2FsdGVkX187S9CAPslj1BFv++jS8eGLpJd0bQsOX76tGIDer9AjxHG17IaIFm1M8TIh2TdZ7iUTKkM7IxsT3uuNCqGtw91bIqJ1CGNWtx4THBjdfX1l0cWpFAYpG+rZLGdqwdv9ltZWRr/N0QrvsyRDwwd2QHfenYNaZ/GoKmhLWXQPpYE49wtHv7tM8/tU9/L+eBfuRN5xTcwxOZB1gr1iMspP7IpmyyzHcqmotaevTL5hoZHXKkXw7aJjlmCyaaeradQ+sbuFxs9oWQwND/0dHSeRHdfb1+nlhjGV/I+BoaSsO9HVzUINBK0WdJtMPVq3dFz6buyfNcQ3Ds9Khb02oRsCVxH82iugSBHg+tYxRmeTsEFrfOLkBOBYwH9zmomkQvHjsvPZRGF0Zj4grFaBqxWTBn8TVkx9E3I8P+zUc3fuSQ187jAxPYaUoH8rB1dAoiGMqnmZvnMwzDkc+KE7cMlW+KCTxblhtoslun5MEzh9oVM33A6wI7o2zN8QhiCoHmAF4Of9r6fM0FMFR4fMwfTLvhSMkKre/9876w1gnYF22Gwwidm44k6BkXJGad2xb1y7ozspud3jya2hu+P8xIulNBXYNnbvkS3z/3sr9qpcQTY2HJWl3JhichimQw74Cl+O+rED59Po1b6FKTwgr9ECADFzg7RmyV5debJJ4Fmahvfp2YC/JeeBmlPbkLp71zXjuizgt3KnsSnVjAa2cbrnehzNhhiCdOIQHw/MwCKNYXHti2DpFkhIgO0hisf/eecE+d09X3rCrjrX+mkaNyZJEsms8n3zWisvqSuLqj+uqd9zUU35fxIEgY+6sWYMM1xBbJqCgEKHPkvTvdvq0H2uAU5W+7qy0R4I8O0bIfvE+UGgwA/FOrW3xnxNCsTBXA6QyriFGMzD7rkq+wdOrEklPWeWmatWMJ69F36d3TruzehaekPU+lFWZweDausK7ttDYnL3mH7QAku
 rGcDyUtq
 ISUQBSW/yP+nCbdTTkSsE6YSoWmuy3AT0rqmDWDUxV9pMV/cYpHPB69oxUoOCYWGuFQkpVLs1nbNYYi9b6ti4qBSTlr93s9PVfgUKjQFuVYdJpmmjRXCQirKJlBE3rTal7ni0FNo+Od2tj/50dSg4mwC7J1dDIJrt/BUy4R/lXIcOlQ/HjhQmdMM47k1wKR7nkDWbAnbDHLUnh28agUvjM5lRXAUEmmiI1zwh/ZL7qt/r5y8xZupgu3HBbmETpOK1U282Boo9EDAp82aODNEJqcR7TjN8YySWs6kpK/tpbKaEubsyE0T2EjBuRUWgDI2IWoDAdRK1eyggsdJQTceMvOP0okl7OXz7v1L8Z+Dy85FCR7BH3zyjuezUA+9cdEO72VY9AhLc1vsOdby2Iqro0ZRbKflqkF8TMta+ZTnYSDci7DGH7wpmO4ZwE+hli+r3AdKAMrtS2OwTIB2AEdfCwRo7Pn5NygfwrMmjtstdki6v6xBBIAzH/YHSiW0vwEoxdz+8ytR9YgqCu5ObCJ6MdxvSVpV2g9Xa3X0IGwTW0w/bumjnBAA6fqd5mTHg2XJswtweBGMwOynLx2Z6ID8ydey+V+CWw+6LkDD80X3XUJBDAqeXYtzaETssTO79pWm78KsMUn6qClEiuuYksktC3Tkp1kk7Ed71upOTEmFxGJQLtar15bgXYQgkTosslcfKI70r+02dZPITQfVA+T4mFlAC99hCQRwlppjfPSfkEbaNdOSsaAzYs1nGg/ywacGWQYcZ5HtwofTq5dEJVo3d6ZTZD+BMougu9ALy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit af92793e52c3 ("slab: Introduce kmalloc_nolock() and
kfree_nolock().") introduced lockless slab allocation backed by 64-bit
freelist cmpxchg. BPF subsequently adopted kmalloc_nolock() for
bpf_timer and bpf_wq allocations in commit 5fb750e8a9ae ("bpf: Replace
bpf_map_kmalloc_node() with kmalloc_nolock() to allocate bpf_async_cb
structures."), for task and cgroup local storage in commit f484f4a3e058
("bpf: Replace bpf memory allocator with kmalloc_nolock() in local
storage"), and for socket and inode local storage in commit 5063e7758899
("bpf: Use kmalloc_nolock() universally in local storage").

On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
unconditionally returns NULL on non-debug caches. That breaks
kmalloc_nolock() callers (including BPF local storage, bpf_timer,
bpf_wq, and BPF program streams) on 32-bit ARM.

ARMv6K and ARMv7-A (!CONFIG_GENERIC_ATOMIC64, i.e., CPU_32v6K && !CPU_V6
&& !CPU_V7M && AEABI) already provide lock-free hardware 64-bit
ldrexd/strexd compare-exchange via arch_cmpxchg64_relaxed() in
arch/arm/include/asm/cmpxchg.h and already select
ARCH_HAVE_NMI_SAFE_CMPXCHG.

Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
!CONFIG_GENERIC_ATOMIC64 (matching arch/arm/include/asm/atomic.h) so
SLUB enables __CMPXCHG_DOUBLE and native NMI-safe kmalloc_nolock().

struct page size impact (measured on ARMv7 multi_v7_defconfig):
- CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
  32 bytes (already 8-byte aligned; 0 bytes overhead).
- CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
  from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
Verified Kconfig and compile-tested mm/slub.o across ARMv7 (ARM,
Thumb-2, UP, with/without CONFIG_MEMCG), ARMv6K (bcm2835_defconfig),
ARMv5 (multi_v5_defconfig), ARMv7-M (stm32_defconfig), and OABI
(assabet_defconfig).

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Use !GENERIC_ATOMIC64 in arch/arm/Kconfig and #ifndef CONFIG_GENERIC_ATOMIC64
  in arch/arm/include/asm/cmpxchg.h instead of duplicating the CPU_32v6K &&
  !CPU_V6 && AEABI condition (per bpf-ci AI review), matching asm/atomic.h.
- Point Fixes: tag to commit af92793e52c3 ("slab: Introduce kmalloc_nolock()
  and kfree_nolock().") so stable kernels back to 6.18.y pick up the fix,
  and clarify the progression of BPF kmalloc_nolock() commits in the
  commit message (per Sashiko AI review).
- Link to v1: https://lore.kernel.org/all/20261222001419.2966196-1-weihsu@google.com/

 arch/arm/Kconfig               | 1 +
 arch/arm/include/asm/cmpxchg.h | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a71..aaa00cb42 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -82,6 +82,7 @@ config ARM
 	select GENERIC_SMP_IDLE_THREAD
 	select HARDIRQS_SW_RESEND
 	select HAS_IOPORT
+	select HAVE_ALIGNED_STRUCT_PAGE if !GENERIC_ATOMIC64
 	select HAVE_ARCH_AUDITSYSCALL if AEABI && !OABI_COMPAT
 	select HAVE_ARCH_BITREVERSE if (CPU_32v7M || CPU_32v7) && !CPU_32v6 && BITREVERSE
 	select HAVE_ARCH_JUMP_LABEL if !XIP_KERNEL && !CPU_ENDIAN_BE32 && MMU && (!PREEMPT_RT || !SMP)
diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
index 9beb64d30..d4b39d826 100644
--- a/arch/arm/include/asm/cmpxchg.h
+++ b/arch/arm/include/asm/cmpxchg.h
@@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
 
 #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
 
+#ifndef CONFIG_GENERIC_ATOMIC64
+#define system_has_cmpxchg64()		1
+#endif
+
 #endif	/* __LINUX_ARM_ARCH__ >= 6 */
 
 #endif /* __ASM_ARM_CMPXCHG_H */
-- 
2.98.0.rc2.307.g244b56dba8-goog


