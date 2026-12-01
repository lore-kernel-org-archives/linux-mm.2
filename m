Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91AC1606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BYwTimlI
Received: by kanga.kvack.org (Postfix)
	id 138A86B05EC; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EA576B05ED; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1B5A6B05EE; Tue,  1 Dec 2026 10:08:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AB0E76B05EC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:18 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F034DA0B0E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:17 +0000 (UTC)
X-FDA: 85495745034.14.3F803BB
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3BA581C0013
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:16 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BYwTimlI;
	spf=pass (imf20.hostedemail.com: domain of 33uIOawoKCD8kuipvhiupohpphmf.dpnmjovy-nnlwbdl.psh@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=33uIOawoKCD8kuipvhiupohpphmf.dpnmjovy-nnlwbdl.psh@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137696;
	b=eIGnp8X9+T6VyTlz2S8ITFLzKTdOfm0XOLsap2xwOXFtwq99/eXZwoAoEbNK8ocmxePA3r
	gSv0oynxy+SdugMKhrJOtfM++9lbj/M6LUals5cHJivYX2+CsMFlxRvAXxTlbtadud5GMp
	jT+SMZ9l19Tb5nIPf+A9ddZ6oy7Cf40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137696;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L80cFBmwg1c3A1WoD5qFzXotf/qlD1t/FF9rRRBu4Ag=;
	b=Es/WtIJzwwjLv2kNbmrtsZwyi9IHGEPZGyJqF4AF/faHAoI2+4dC89tuzkdV7pQTKx3Rxw
	CnWh1izTiIs/1jBb8saNiIm7p6Gwt7X2DxPy/3P7VsVyMLCgY3NFJhNa+qr0y/EzjngoqW
	DgYZorf+uea5Rf9jcGGVNDfXEqsy6Bs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BYwTimlI;
	spf=pass (imf20.hostedemail.com: domain of 33uIOawoKCD8kuipvhiupohpphmf.dpnmjovy-nnlwbdl.psh@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=33uIOawoKCD8kuipvhiupohpphmf.dpnmjovy-nnlwbdl.psh@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso101648535ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137695; x=1796742495; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L80cFBmwg1c3A1WoD5qFzXotf/qlD1t/FF9rRRBu4Ag=;
        b=BYwTimlIIYFOLap/fE+x/Ebx/+ot03hQoRRb9Rxvt/ICCU+3ea4keh7E78vO4iCxSK
         8WmPcsRvFRmfjI2x0n9hFUx83hw61KiYsw10rzN5MIAzrfH5xDnjKCkb0Gwg/f7Yc2Tj
         sGLa4j5j+hxVoOFiaYgEGCPG+hwsnDBytrkqrEFAbcGahccd2wHtAVbowDTkiVNk7TSE
         0qssWn5R5fejLzpr9WL8CoGEBAncB3eCBR34kLENBlOuDM/Bv6hkCx9M/hIPwLZlt7sD
         uq3yzt3x8yEgVG5tVgdq9Nb4O5M1dQMus7ixD4zXlILLgAfvUYJKwoC53cR41BoO4woE
         irjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137695; x=1796742495;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L80cFBmwg1c3A1WoD5qFzXotf/qlD1t/FF9rRRBu4Ag=;
        b=grKibRFJeLSpmN+4P+jqCHiQPJMqP3OvxHW59EpJp2P4cl+BGDb1rStQsTyuIu7U6D
         We0FQQt0boxDsFT3J8yGVQbDr3Oh6UW+i38Em6WYZo7k0x8u/+sgZjSmK62VJceI0vcg
         3/1DsGOeREmKTSYxYvqCmSK7TeEZPccK81SfDDcDSDj3oxUzpW9//Fct1I2VgaOAfYYh
         TqwAAFNawerwtenVc1EGVnezBepCqd65Z3uOnaCOp3C4SveKNIkNte32/Mf/sY2kZnjm
         MdsbeVHZDCYzqv7Yb5J+lV8kVYsU8M8Hnge+x4cj9ixnBBcdflQZ6i7rxqDewfZuoOZQ
         U4xQ==
X-Forwarded-Encrypted: i=1; AL+hErEyt5kcwb+cRiTRF20m39B9AaDi6MQSmaWvy95GwX7nD8/ziJI4iCkMFwLwpesDmwQJJ1r9rIGwlA==@kvack.org
X-Gm-Message-State: APuU4Z+emIKCYR7h5dbegqIeNWNkd7QNmLUUBPQP6tSmVdLYX9HLr3vg
	QmnkGFEdi++ORdPNdLNVUzaNOsM8fnuPCkJbSXWjEM9uD9j0n6BnExt5EWEpgnq/d5uc0nfXnSZ
	AERIa5hJVrXpGyPiDbNb54A==
X-Received: from plbmb6.prod.google.com ([2002:a17:903:986:b0:2e9:84f0:65ba])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d2cf:b0:2ef:dd60:39d1 with SMTP id d9443c01a7336-2f03ede9407mr416551445ad.0.1796137694637;
 Tue, 01 Dec 2026 07:08:14 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:50 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-9-jthoughton@google.com>
Subject: [PATCH v4 08/18] arm64: Add bbm_through_af capability
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 3BA581C0013
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 4zs8y561dj86unaqqiqenymycud6x6mt
X-HE-Tag: 1796137696-637563
X-HE-Meta: U2FsdGVkX19azyjjcC+Rqqntw0kfEnQrFKgy9Rqo4s1HWu61eAHc6aXTxHIds8ArikfPi7BXXK8bYRt39zNGbVjukQUxtufQH4Bf6ERr+tLlJqcJ9d+tAUaiiFx4FouwIPzz0zOfKjpiYf5vbAdMdEpR2krNmoNxgfSxVvonuAPpQT4RGX4MvRHhhSLoa03eG3oyo1fKpDkbzGk+LigHpFdisHJJb/XAzXTYZsuZIupLT+iH9MqBXH16PZEE2+XUiLBAc/xO8rNyXC0yvp8BfNo6cz2J/0UFg1ssgYkNZ0I4EKIxcLZc8P9r0Qm46AyrIEvjJoEbmZ5/sBDjtbdPB4iQDv5E2ZBXbKln+zgJuhpsrCU9Xc1sAev7nD8EuIX8vlHeNB3/mhfbF/C9hWIsh+8n4GCQ35C9W9i0dg6ogOx2StLqzCwh8mgDlcK0ZoZ057gXTybHwjks+niY7rt6sJbHrPCV5e6gmm+K0+PX3D+zWQIu7dngwYfD+Sc9vCGXDYUyoI9U3CVGfpqMUEuEC4inulDilm+Bh2jYMTOgcYlkuhXN8iFB9/6eOD3h/bUe8b0PxqpdAe5UYCQ+wbmCns3qi7gg8K+w6M2gN7kjjXud0szJwPsk/e6ZZyXmln6UHQT0tH0JDB6+JadbN5DK3Xy22GmSUphKfs3jUmbos3pDWZgDHUywJWX+lW0+AuWSkhRx1xgE+FFNB16MG2qnBgXX0CoGe79SbB3IDLqG10i/CC+rxx/LV9MhnniZJmWph/cxrfUeC6xXxGNK3bDaBWrSbJekKTNmy1nwHT7zJvCGYJP9+jORm89je3Skk388Ri21HpqYnVsxMn2HJCwbmOisqpCPEp2Q6P/LhnAQKa61bcEb2X8zAYnfSGHaozAZ4J7G8GzojmwsnK4rpcq8+WI/1F3nXQQnwrPhkdNGn2IqB3TCLFbvntagVMAqp4cILNyIcZLaVI9h3xioJtv
 9zsIMUAd
 dtYarviCzZWEVmanjPdk7eo4oMPy3TXEriU7IxRxqaBHlXDCvfdjfI96B+XXF0CVvPuI8mNVJyQN18sMiUWQg/ENvCXy0TkUZZ05SjVswEqBxN3NcSfIaErV9SYqEjuZtT+dDi4zLrt9XJQhv66xvrZxLKZqwc0zlA5niNw0+Fclflmn1NgxRC4bBmCKbLbzX5VIzyT5XmDt8SI1/tEMKfO19+neGJuIC2EYuHkhks/Mp+dWwYTHp4QPPEZyhsxCcv1TH82BSPSVaKJznSccMZJi9QBTojqD9W/yTFN5+BPw5wuUApXrVqbpmZVOG0qeTDNCY8631gNkNRCsYZCTeg9XUgYGZ2AjzvEHDl/XB98LUBvDSHTDF8WHNstmO4nq18JnXZlNfg9zJSMdMZd15+CBUpfp+u408ghxjzjH66bW1KAhS8HhDeSnPITZ8oCOdCP5+S+kpDoxx79yImsISen/rT5ebcnWw89wx5ABf2aNxZN5cHRTguM1+WNO89NSVbMC0NvKrbwQSypDhQapP7x1aGle9FscLRqgfafjQC0urtYOmBUt41f47r0u6AdvB/WhfSPvJVKTyOuR+FVZ7pWL2z0JkQQOaHrv5pTgqij2SRkB7FUSgwUtw5kY4bb2h5Oa38gL91ebu6p84cNEVyjh0plu6gL7L3dMv3TDfr6yEngSZuWltmdoV6nl0Y9x6828gX9wcSHV7Jb6oO1OaMr5C4CUUhQUnrJSskiX5HT/oW6hLzk7rsZGdtXu+KzdGbsKQwUe9ky4AjZTcKLExPbHVRPS4GK+wPwC2SYXm+GSSul+5ydP/XtfFCSNq9QlFwQn92xXP3RqsaBDDqGLPqzkL1kY1ktlMUDZ/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HVO requires BBM Level 3 for the block -> table transitions when
optimizing the vmemmap, and it requires hardware AF management to avoid
taking page faults on the !AF translation that is installed as part of
the RW table -> RO + new OA table transitions.

Call this requirement "BBM through AF"; i.e., all CPUs support BBM-less,
in-place TTD updates. All CPUs must support it for the kernel to use it,
and BBML3 support may only be known from a CPU's MIDR, so model this as
an early local CPU feature: it is checked on every early CPU, and if it
is enabled, late CPUs that lack it are rejected.

It may seem odd to check for HVO support directly in bbm_through_af().
If this weren't done, any system with mismatched HW AF will no longer be
able to start late CPUs that are missing HW AF if all early CPUs have HW
AF (and BBML3).

This depends on HVO enablement not changing after boot, so select
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO.

To know whether HVO has been requested, parse hugetlb_free_vmemmap= here
as well. Early parameters are parsed in setup_arch(), before the boot
CPU's features are detected, and all early parameter handlers with a
matching name are called, so this does not interfere with HugeTLB's own
handling of the parameter.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/Kconfig                  |  1 +
 arch/arm64/include/asm/cpufeature.h |  5 +++
 arch/arm64/kernel/cpufeature.c      | 50 +++++++++++++++++++++++++++++
 arch/arm64/tools/cpucaps            |  1 +
 4 files changed, 57 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..4cce60c2de66 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -61,6 +61,7 @@ config ARM64
 	select ARCH_HAVE_ELF_PROT
 	select ARCH_HAVE_NMI_SAFE_CMPXCHG
 	select ARCH_HAVE_TRACE_MMIO_ACCESS
+	select ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO
 	select ARCH_KEEP_MEMBLOCK
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE
 	select ARCH_USE_CMPXCHG_LOCKREF
diff --git a/arch/arm64/include/asm/cpufeature.h b/arch/arm64/include/asm/cpufeature.h
index 7d7b8eb7f72f..4434bec2cbd5 100644
--- a/arch/arm64/include/asm/cpufeature.h
+++ b/arch/arm64/include/asm/cpufeature.h
@@ -914,6 +914,11 @@ static inline bool system_supports_bbml3(void)
 	return alternative_has_cap_unlikely(ARM64_HAS_BBML3);
 }
 
+static inline bool system_supports_bbm_through_af(void)
+{
+	return alternative_has_cap_unlikely(ARM64_HAS_BBM_THROUGH_AF);
+}
+
 int do_emulate_mrs(struct pt_regs *regs, u32 sys_reg, u32 rt);
 bool try_emulate_mrs(struct pt_regs *regs, u32 isn);
 
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b490eb..5259c620c0ac 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2041,6 +2041,49 @@ static bool has_bbml3(const struct arm64_cpu_capabilities *caps, int scope)
 	return cpu_supports_bbml3();
 }
 
+/*
+ * Whether HVO has been requested with hugetlb_free_vmemmap=. This duplicates
+ * the parsing in mm/hugetlb_vmemmap.c, and the two must be kept in sync.
+ * Early parameters are parsed before the boot CPU's features are detected,
+ * and the HVO sysctl is read-only on arm64, so this reflects whether HVO is
+ * enabled for the lifetime of the system.
+ */
+static bool hvo_requested __ro_after_init =
+	IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
+
+#ifdef CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
+static int __init hvo_requested_param(char *buf)
+{
+	return kstrtobool(buf, &hvo_requested);
+}
+early_param("hugetlb_free_vmemmap", hvo_requested_param);
+#endif
+
+static bool has_bbm_through_af(const struct arm64_cpu_capabilities *caps, int scope)
+{
+	/* The kernel only enables HW AF updates with CONFIG_ARM64_HW_AFDBM. */
+	if (!IS_ENABLED(CONFIG_ARM64_HW_AFDBM))
+		return false;
+
+	/*
+	 * BBM-through-AF is only needed for HVO. If HVO is not in use, don't
+	 * penalize systems with mismatched support.
+	 */
+	if (!hvo_requested) {
+		/* Only valid if HVO cannot be enabled later via the sysctl. */
+		BUILD_BUG_ON(!IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO));
+		return false;
+	}
+
+	/*
+	 * We need BBML3 to support Block -> Table transitions without taking
+	 * faults, and we need HW AF support to support changing the OA without
+	 * taking faults. Both are properties of the local CPU (BBML3 support
+	 * may only be known from its MIDR), so this is checked on every CPU.
+	 */
+	return cpu_supports_bbml3() && has_cpuid_feature(caps, scope);
+}
+
 static void cpu_enable_pan(const struct arm64_cpu_capabilities *__unused)
 {
 	/*
@@ -2962,6 +3005,13 @@ static const struct arm64_cpu_capabilities arm64_features[] = {
 		.type = ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE,
 		.matches = has_bbml3,
 	},
+	{
+		.desc = "BBM-less TTD updates via Access Flag",
+		.capability = ARM64_HAS_BBM_THROUGH_AF,
+		.type = ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE,
+		.matches = has_bbm_through_af,
+		ARM64_CPUID_FIELDS(ID_AA64MMFR1_EL1, HAFDBS, AF)
+	},
 	{
 		.desc = "52-bit Virtual-Physical Addressing for S1 and S2 (LPA2)",
 		.capability = ARM64_HAS_LPA2,
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd09..d7d4ab9d07dd 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -15,6 +15,7 @@ HAS_ADDRESS_AUTH_IMP_DEF
 HAS_AMU_EXTN
 HAS_ARMv8_4_TTL
 HAS_BBML3
+HAS_BBM_THROUGH_AF
 HAS_CACHE_DIC
 HAS_CACHE_IDC
 HAS_CNP
-- 
2.56.1.839.g22a8290db9-goog


