Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9240B606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U74Zb6Dh
Received: by kanga.kvack.org (Postfix)
	id 771696B0697; Wed,  9 Dec 2026 22:24:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7219D6B0699; Wed,  9 Dec 2026 22:24:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6109C6B069A; Wed,  9 Dec 2026 22:24:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 392FB6B0697
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:53 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C3886A81EE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:52 +0000 (UTC)
X-FDA: 85526631624.03.4A08AF1
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by imf07.hostedemail.com (Postfix) with ESMTP id 0280C40010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:50 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=U74Zb6Dh;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 3gRsaawoKCIAnxlsyklxsrksskpi.gsqpmry1-qqozego.svk@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3gRsaawoKCIAnxlsyklxsrksskpi.gsqpmry1-qqozego.svk@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873091;
	b=63FnqZmy5iJiIuhHfTgCTtf5xxtyDfdUf9OZj2RRw504Wavffkj4sCDv47VucXaqMwGCnY
	XdxnV3VdOLTDQvrHDAjrWSOvoBn1QIf+u2xLJ6kLknw20LnsBdVZblxZPP91EYlgk5htPb
	bMLPxGcu+yWUW/cc+1NWIdaozpLASnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873091;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hRnSmsd9oZRXS9Jusa6EgXx9fj/gnScLGrAIlSCCzjE=;
	b=76cZH5YgAJR7T+XmbpjTyimDNs3+wVfFznPG4/0Z7YYZAKl72oEh3rbaMcoUIjiPmF/0ww
	JJdrHPkYO11onffmzcLr1J8+mNrP0G2t/2ZESRjJbJfMZ56XvId46OYXUbzNgSulnFmBTp
	cYNdOyekW2BUWoawtGSoo/ImVieB3EA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=U74Zb6Dh;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 3gRsaawoKCIAnxlsyklxsrksskpi.gsqpmry1-qqozego.svk@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3gRsaawoKCIAnxlsyklxsrksskpi.gsqpmry1-qqozego.svk@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so1841110a91.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873090; x=1797477890; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRnSmsd9oZRXS9Jusa6EgXx9fj/gnScLGrAIlSCCzjE=;
        b=U74Zb6DhIr+x17nLJBE4MFH5cIHoUY4STnqnU7MfrobnY9LTZlHNDIjm5vtnL/3YCZ
         ypC0cMtKcxr7bayXqcBD4NEaKUyDh9j8uPsWsMZHo4mq03sjf6JvJwuzNnm9izzFe0Sf
         0TM+ehJ29H2/x6VUCRAqiuAeQ1zBBQrdts4X84qK4gbei3KXSJrRl1kY6NSgbm4cpgiX
         6OeN1Pg98CHERNDNgK46grG8B+ZxOdM0IRnFHjYkXPo6rNEMf7muqYnhgUfCGUs5Xgbd
         5TwPWb0HuZpt1NXEaTdh5A1p/f7zTyDUW93nDVrllNf5f3AoDrqX3JqxGrNFccjT0D7m
         Ne1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873090; x=1797477890;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRnSmsd9oZRXS9Jusa6EgXx9fj/gnScLGrAIlSCCzjE=;
        b=HN2uQSCD6jvyDyCLTHAnjuERzgqqwV/kmk9aVoCIymrVS9qRn93YZ+yUNCSYQf+0GJ
         9zpMPnZheOJz2306MFevZ3BH2f09PKgdDUuRTidzmL9tGjj5w4avfxovaWau1d/T7vLF
         WgBZat9457O438H/YwFH8Os6hp1xy1+CIRJYd3+6XUVLxeRMP+cz5rPv+xvZl33LLBWj
         1bbyXZFSK/btXCLbnWRnu0TGlHA5fwgSzFx9zCjRrRFLIVNgX9eHtIoH/GN70RChT+UA
         hFwNKuZa2CH8rLSi6OQHK2ExEC3//bmY038Rk8aqMf9lrkCPa49UxQe8INY290UqMDgD
         V+Tw==
X-Forwarded-Encrypted: i=1; AL+hErGjNkf4OUlbhAnGfkCaxfTFFWptYh7bXR2CH5/1GezHDIo+rY6PQmgyWxa/uBXnxaeA0K+CKM9bpQ==@kvack.org
X-Gm-Message-State: AB4q+uFy3R+qG2k/JFMFP2CaTKhTh1joUJamlz2JVTcRf8jhBlLi79yE
	R244s3CBn8AedILOY4kyrpPx++F2UcEJJ4WZqt+lNO2QG+3sCGxFrkubkSW4MMBBcBqcCXiqkbM
	afgnDUo8alPlQWvPZxRnHiQ==
X-Received: from pjbnu10.prod.google.com ([2002:a17:90b:1b0a:b0:3b5:ec72:8a6c])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3a05:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b86f35a6f1mr5161512a91.12.1796873089582;
 Wed, 09 Dec 2026 19:24:49 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:16 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-9-jthoughton@google.com>
Subject: [PATCH v5 08/18] arm64: Add bbm_through_af capability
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0280C40010
X-Stat-Signature: h848xd7tiw5yheb4ukwfnq74to87eqqy
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873090-412625
X-HE-Meta: U2FsdGVkX19VPnaYXYIj9ZtmmzAN520EapZiK/h2UMFjG7Iddq8YlbksJQE66DCHzqL6Vd+DbEwbC3khXhawZFLF73a98QCs/8WXq/yRKT4/3TybTejoAjxc0Y+r6BdB5oDRKYYUmfXGViB3vSOAqLd11fJYgAqD7PchcekHj8/F6EXdlHPz+lujgzKI0DEjPnjesVRe00EiurMOsoyOgqP3EVkIO8bpsaqRTiC7S6evqH0ds2KujDqV59K+zlBMz64/L2XFRZnIL5sEGS/A8tw3j/T17P+/Ss0zBN9DQ8fbBQNfIvDdHqg+55LIw0fIWnSGqBkt0lLMEtFsShhhOO0iGWZY5bJDahgYIh58/zb1h/qv/quZ8cYXFg5ZQE/yz5ArqUdpUrJpW/r/9BkcEaFZD4IsKQwphfrdL/YxoUhWKRcCuLpomAXr/+APo16hhu8JWzTCAyO3VloB38Qq8eXUroG8k8wrm2MGrtKq+WKCR1tLVJs+vw5YJkpGY2NtuYLfwpCUj04GNJSIgolf9fg7fJfLvmWobBXS0QOQ3W4mdBm1U26IkORu8ttqP14uImvRMCUBSx7Kutg8ZTX0lXQhUvoopY3wAF+l2OO3LT4hTmI61jdOsxWfDIRrMWAYczkSdVt/asgebaSerxTf4CGo1asPd36hPR04elkJmPLXN81yfeqkdY1yQyf/CgQFZnaQa1vsuIrXSxR8ZAB8IJfPvbMd4Taqxo2TmW+skh6JGeTQ6RLBF2RZuigqQTztD9cavpMn+vx8+JWD/1FrSzflIapZzyoi/4rPN4AksJNbJlHD9Bq/DUeE9l4Yq2shRR6GcKUKSZiGNqIFdBGK7BpNGAYmeTZ4fieT/v6daoBB2/3qnzl6EhwQZR+Mn3Q3bD8PqY7H9KlP+DEVyHXOqFDN62HTUJFzijHcD/xMnf5lXeCwC+pJW0gK31SXL0eU2wIOF8kyA8gDC6NLndG
 U4fyMpSf
 kZyvSl4opbOaL3IIpaOOmF9RZpzBB62vVXbu8m28k6N9MVtgmLVvuzsjP8XCOHt+72UiLyX7WKnABXScRDKqJ9R0pevIwnYq6vacR2TghkcwoZ8gZ1FUxZRUgP2PFJDeVzgvqnhccEWDr1XEsMeLILFKMfVlP4pcfRBioN9jc7aYXL+wItopisBPxgaxEGfpgxEQujj/H/60XznFOZdGeT4SWkfGjajrr9Hi0inizt5/PfT45C78bb86lvhudIMG/2jqxAshWxdjFiyHifOL/Uw6ClOb5iw7aOrgywvDNtykH/p4xhgA9eINbhBnoLWSQJtQRdBaQ1kHuXxHErZnTmg/3/u/gD3Yuiys1J5vjjck0SsKP0Lh3vGtDzNOAeikhTn2NY8j7/2ATZ6zb9fDXXF4hG4W8cZpUpBIn+D1GXbhha2xrsDafUklxG5utPmAvmA2kcGm84SMiCsnflI3M38eh2h4zLiqXbWiHYekWqGj2/fLFvtF199esg8+dr6lzmPEkKyOzWo45PbQ6PEs50FZ0ljWlkHYSin5a+BzzWWw9XPdLwISgPEy01GTitdAy0bCqrk83a2IxwZ0EGysx0iN6qirL8bFmrAjQdsSuoJqb8rz/Pw4Ye+2+WmjvBIud60kbExwczEU31wazmXVXjs5uaudDnRbB2f3TRAQylcqF9G9oJZTn6tvqxhwg81BLoEt+BWjcle4W5QCjP3dhQd3K1lEFTrK3Rn7fPtEIZkXtp3JsVPHpnkfBon2lLx1JdCHdZl7iaclkdCuQyCseLs/DUXFYfkLCeZwiR03BHLhUSPOUsgkN32E0E6J2iUj2cCNsJ7EFZBULZfcURygpgcs32g==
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
2.56.1.987.g2ec0ab4260-goog


