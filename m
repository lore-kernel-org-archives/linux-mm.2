Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12D39606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 00:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z6PUFK2r
Received: by kanga.kvack.org (Postfix)
	id A70F06B05B0; Mon, 21 Dec 2026 19:14:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A21DF6B05B1; Mon, 21 Dec 2026 19:14:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 936ED6B05B2; Mon, 21 Dec 2026 19:14:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 324096B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:14:27 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 55FFBA9B22
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:14:25 +0000 (UTC)
X-FDA: 85569697290.26.2C74DAA
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf05.hostedemail.com (Postfix) with ESMTP id A9B5710000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:14:23 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Z6PUFK2r;
	spf=pass (imf05.hostedemail.com: domain of 33cApawYKCGYaIMLWYKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--weihsu.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=33cApawYKCGYaIMLWYKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--weihsu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797898463;
	b=bLz/976DqfzhWoi0+pg/VpdIVJZIzQz+8qcL9RZ4fahGKf0085UBq70Ra27Mhmr1BVn/Qw
	U0pDZQyW+kqeOo5aBA/nvjerQQ01JlOevuvqcqHiwpYZKIbIGydCs+EUFaE3FImaTLT3cv
	0eKHjABHcupwYDFIcjYmMHn+FX7Ku7w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797898463;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=;
	b=iJkUAb+kQeCbG+1UHdYzQf+966S/FqdNiJZvur7yrxRsRLCC/lote4kV1gtvrd2V/2kJJR
	yPiHIq6r532MRrRVP3is9nIUM644ejLd/K8AvDBKrq5wXjFqtCQsxe6CFEKLD1cKtSwVgV
	LWtUsfxOxnm2xVW7OfHEevM+9n3pkq4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Z6PUFK2r;
	spf=pass (imf05.hostedemail.com: domain of 33cApawYKCGYaIMLWYKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--weihsu.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=33cApawYKCGYaIMLWYKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--weihsu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ab915dc72so287307eec.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797898462; x=1798503262; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=;
        b=Z6PUFK2rSVze3r0+gHty6QEGPaVsbYLHm9UYIFr8pt9zPEe1hqAtgoLKkAwbSEWm0T
         txipaHHZLOpivc3m3/Jbo5lFPFMS4YEeI9q7k3EV5AjKmB8IK6CjcySVbGpbl8olG2yh
         OF7oZXIXETYhVE0Qh+B4RMWPc5MsbXDoARfFzGaaHhXLehZ1b/Zgi2dMkbmXJaz/beWN
         t6u6vUa37Zn3aNDvtUqWAglsV+0ZmdiDRSlNisRX9GypAKlV91jYXIP50JJo6qGRhTTM
         0ppz4Gw7vHxPyc9EzHjayVZmcXamKzka1CuSQBL554+PJLFENhgGaWy4Sd1+1p5nyeig
         /saQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898462; x=1798503262;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=;
        b=FUNSBdp/QIvfCfNLuHmliBVx01L1aGHs+uaT9c7iRs06++o18olib/W1TZEN3fwjE6
         nfLZ1EShIm+bFL5CPp114QLfDaC06fFA8Re8CVjLdP2G437q83px8T2F5AZz6arjsLVY
         DfWTidHhfGqC2Uf/Z5vWPaEmoArqz6nvZAfI6TuEOfDFRYqxechtZIHyqyo/1DnND/E3
         5mKh3RTMHoK/TwndXXvTtHgqBZdSQvxe0FdlkHbf00RVUaShzyubg3Rk+wmuL8LNlufZ
         feipXtrTtCP5ns63g97xoZdU0UQCjjAUUh9i3/Ff+gm5Ok5o1QSIRK369WUhKrnfUgUf
         70Hw==
X-Forwarded-Encrypted: i=1; AL+hErEjYlgujBB1wtlEuzUDiBCAtSBUnFhZs8ZxORp5XQF6Jpj9y8IkuE11yLgtT+Pt6cRUHyd/CjTj6Q==@kvack.org
X-Gm-Message-State: AB4q+uFW4KUPV9j62E98cu3y2ROUu5w1CLu0TQyG3OhDemzXqzuopxM4
	JAjN/M39XDJId3Kiu30/CXSNL4zNBhHwzCo0uU5RPh9FxaaY6ESqXRgdjIpW44tYovryjmCu3Jh
	92rONpw==
X-Received: from dybry4.prod.google.com ([2002:a05:7301:4d04:b0:386:9a0b:1f64])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:72cd:b0:378:1191:43ca
 with SMTP id 5a478bee46e88-38b182dd204mr313412eec.18.1797898461456; Mon, 21
 Dec 2026 16:14:21 -0800 (PST)
Date: Tue, 22 Dec 2026 00:14:19 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001419.2966196-1-weihsu@google.com>
Subject: [PATCH] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A9B5710000F
X-Stat-Signature: hs467id8s9rj4ep1cyimpqkzjow91fxc
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797898463-818267
X-HE-Meta: U2FsdGVkX19Fyvd8+/JgqpuWJ99WAnIg5hLTMjYDFc+NoWHDljgMvYeywjDC+V6JiJfMpvLccqme6/Cu+be+Yt/XWojp1m0jce8w7pG4J+fMlnnjpq3VBynAkMmYfSGhf5htnDsX3scI4kOgtYsImpD/Uq4tZZVvIdseWmep0vP5FRzbPbyRt1jb5XG7LcRNqcTJ8acjYL5h4mgX1w+nyvG7s5xE9iJ9gvYMMQhFoq1aNcXJaQ+9yFBzwNvs6HgaxdkF71ABFnqufXEqbEwOVMPUfvO2QxGFfLTgei/RntARmydK27dkQlyn2Zl4gfL820/93pB7nZwo582cA3AuSHWPDyw+i5DrSUfdNzqJ6bgNa/a4CF+Jgle+Vm27/fVVNZFD76srUL0+cncJa7Vudu0YxXYoo9PHehAY9uRwQTHgnlsjScu1kVN6zjOsqD4yXt0gtawvNgOimeEBEm2cZsxORaEXbw6ZofVzcl9V6bCRY+1ZwERaDvH3CKcySZ6YABiQonePqCJWTlbOc7bxODfSl5tdM65xosTIub4xBknnyswof/IxssJ6235CQdPe+T8it7XmhK1O4mBxvI11ezJzRzDXilsZa02x94ceZyRUlK/rqOxm+qNxJTSPV5HsEyOnIXINY5AiqIMxD6KxZtNrd1NLvpqKPs4ytLPSTPZ97dqVbN71hf3TkLjni3RT2YKivYRnRO4kbARhSbT/Z5LloShU2ECb6CDbyvuRkTM7RFPKTKOS+5SKDsC8Pz76RpSgYob8hcFwVNNLlmokh8TF6gre8qssIIP9CWUcYUKZ228bLvgHBVHB0XpovtXP8x10roDvlX6gcSED2dj3nPUXWGzKwZgXG2mTMC8MwWlOnyfOvRz6Yx/k5tZBUpsfovjJ3qTT2y8FFRcddCG4TjVznhn5vSZnolp+L2CLkLrNk6pSd6+2Uh6SbNtNliBSBwWJRY7k4viNYsvY921
 gAxDE2Tg
 stsVKXmhHZDYfIwPx72QkB5tN6ugwohcEaRldNW4QTv+e6ruBCXbgQ1/ECaha7gomnJo/8ePYsDWDNw57iumc0yNfinFukbTR3GT95Zrj4jRFIsZLh3bYe74/XJKWop89SClKCjCV6ACpcOhjRS45gbZjGEKza8ppLOFgOmsMkLWwqoQlP8wQSrv1SoIfmwwF2djbsBxz9N9I9WIqWl/kNRy3zzgVv4y4GepRsLBwnYcYB/2VnPQKphg5nvUtLLUEPpPDMgkI7CtrpaHDLKrqdUJ2RQysICVZcAiY7QNqTL0Wiy7aMszp4vTOgUocgMEArWJdXzRa3uhIxqDL9g7rkltRlF3OnA/YV3wo1FykLbUgICovbS4qWycxEjCkr7ZirXuRFVkPNM9soFGtROYH1GUstM1kJOxu504Z10YBXxL5lHxNyY5f4LIzCZzKCIlPIdanyCRN9t9u5BLvZNXwde3/AHdjLEgVcuJPN9K5v4oPzpQ8xyWrol3EcrDMAmHVO3gPZcX8Cpb23YgPFAIHZrUuy33TYCc/2emeQGVijhyW0GyO6cucdoaR4+feih+hEjPGWOTlMEkF1z78WH7QzmCimcX1GnHPN3372NcSGEZ9cANHUhehkapIwGX+O8fMHX8iyfSciu6hATtZvN08qdaA1pj/tG1BDw1TnhqLk8zVYsxhHwfeVGyqI0fq2YhUPFxEC/sTUI4vdmsKPiY2z55drH12pN2LcsWvzO6GyHa94xdXMnLGo0RMYwwPqgC5njGwHe8B9bypdEc5tJo3efZv1DrSz62JcTR4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local
storage") switched all BPF local storage allocations (socket, inode,
task, and cgroup storage) to kmalloc_nolock(), joining bpf_timer and
bpf_wq allocations in kernel/bpf/helpers.c.

On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
unconditionally returns NULL on non-debug caches. That breaks
kmalloc_nolock() callers (including BPF_MAP_TYPE_SK_STORAGE, bpf_timer,
and bpf_wq) on 32-bit ARM.

ARMv6K and ARMv7-A (CONFIG_CPU_32v6K && !CONFIG_CPU_V6 && CONFIG_AEABI)
already provide lock-free hardware 64-bit ldrexd/strexd compare-exchange
via arch_cmpxchg64_relaxed() in arch/arm/include/asm/cmpxchg.h and
already select ARCH_HAVE_NMI_SAFE_CMPXCHG. Guarding with
CPU_32v6K && !CPU_V6 && AEABI matches the exact inverse of
CONFIG_GENERIC_ATOMIC64 in arch/arm/Kconfig.

Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
CPU_32v6K && !CPU_V6 && AEABI so SLUB enables __CMPXCHG_DOUBLE and
native NMI-safe kmalloc_nolock().

struct page size impact (measured on ARMv7 multi_v7_defconfig):
- CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
  32 bytes (already 8-byte aligned; 0 bytes overhead).
- CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
  from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
Compile-tested mm/slub.o across ARMv7 (ARM, Thumb-2, UP, with/without
CONFIG_MEMCG), ARMv5 (multi_v5_defconfig), and OABI (assabet_defconfig).

Fixes: 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local storage")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/Kconfig               | 1 +
 arch/arm/include/asm/cmpxchg.h | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a71..fb65649eb 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -82,6 +82,7 @@ config ARM
 	select GENERIC_SMP_IDLE_THREAD
 	select HARDIRQS_SW_RESEND
 	select HAS_IOPORT
+	select HAVE_ALIGNED_STRUCT_PAGE if CPU_32v6K && !CPU_V6 && AEABI
 	select HAVE_ARCH_AUDITSYSCALL if AEABI && !OABI_COMPAT
 	select HAVE_ARCH_BITREVERSE if (CPU_32v7M || CPU_32v7) && !CPU_32v6 && BITREVERSE
 	select HAVE_ARCH_JUMP_LABEL if !XIP_KERNEL && !CPU_ENDIAN_BE32 && MMU && (!PREEMPT_RT || !SMP)
diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
index 9beb64d30..35e86ea2d 100644
--- a/arch/arm/include/asm/cmpxchg.h
+++ b/arch/arm/include/asm/cmpxchg.h
@@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
 
 #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
 
+#if defined(CONFIG_CPU_32v6K) && !defined(CONFIG_CPU_V6) && defined(CONFIG_AEABI)
+#define system_has_cmpxchg64()		1
+#endif
+
 #endif	/* __LINUX_ARM_ARCH__ >= 6 */
 
 #endif /* __ASM_ARM_CMPXCHG_H */
-- 
2.98.0.rc2.307.g244b56dba8-goog


