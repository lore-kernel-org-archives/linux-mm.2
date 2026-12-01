Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B94AF606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihzYfdxP
Received: by kanga.kvack.org (Postfix)
	id D433D6B05B3; Tue,  1 Dec 2026 04:19:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF2D86B05B5; Tue,  1 Dec 2026 04:19:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B94336B05B6; Tue,  1 Dec 2026 04:19:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 966556B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:19:24 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 356201C479F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:24 +0000 (UTC)
X-FDA: 85494865848.02.F522C74
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5C143140002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:22 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ihzYfdxP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116762;
	b=o+R5PqSMj3Y8JlZzNupzPVND2ED6iBJOf+6nk1bLN2kZ3Uz0Nim6UhqKusxTHEZZLoZsF8
	x5t7ganmwKccvEY4EtHmG1PQJ+kTjgokqxgYwEC4c3iDi8ZMucM8bz3gxJGdwcnO/RvwUV
	T6Rx+MJE8OTatTMnJUp3nyjgTenXBqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116762;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nJwsbYRhzmGu+KsDFyWg4rwJL+Hy9jFtOTWreqPZays=;
	b=2qx9kT2DzjVsECLXberQU7UD6WXCkQk3qYOdFs9aBE2otJsSNMlxaAGHA890X2t2658UVA
	An58392/xX+tadwF6o5qhRXWKHouuLwjxHktwoVDwvNzdhGl7ZYyGDPdcP79MGaIK1gf/i
	NEtziESjiI/F/FDkESw6pl5RzjgSeOM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ihzYfdxP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cddc250d815so4428348a12.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116761; x=1796721561; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJwsbYRhzmGu+KsDFyWg4rwJL+Hy9jFtOTWreqPZays=;
        b=ihzYfdxPjbaWNMFwLC16o79gNOx+Gqqjapubw39wAGujfMctQmGKhkJB5/oEjyiAWa
         RbJCs+xlXVcIr84VYHkz77IvdpAfVZvJev6gUU6+UL/OAm7oZOZ+YqnRcV418BmEkeis
         HSIFAQDIuiYTa1tL3D1EiRC53NgG4j/2t6kKPk1LdnJCqDuWn+9nE2Tocwhvb/9oUDxA
         aHxaPz2OM9x7BMPURAsO7o7p+yByDDAKKN0PXMH4YJtcEt5TfrLWhELKEgPXcCcJq8Gu
         OlZmKyrtC0/rAqTQJiAVv6+jR1OLwszk/YW4QD5I8pxNDuqlkNoBrnu0ywoSZ/HnMVEG
         ivMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116761; x=1796721561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJwsbYRhzmGu+KsDFyWg4rwJL+Hy9jFtOTWreqPZays=;
        b=Y5ALUpoK14mpcnI4jZ2FoyjGpdT7lgHMzpd0pUEfS9k9n3I+iTNWnKzLy7yDmdqwvv
         W53QF9GCAyzJhfBfUQK9DUwFuX0pLnA7lebR0QuLT+coa9egfgyAFZKj4SfDHl5GrHY2
         f4/ST0rn9rrgIzbKr/Do9TIexxa+7ma4c5eT2b6QxXPFiAJMaWYUAENkyHZub2P/HXEo
         JjuXdvO9ki12hibaSbZ0WUHlgAALV1IuPHattl9qoEYonCqDbApNEmDPj7C9DxuXP5S7
         tVoc6p2dq3kL6l2xeP+S+u4TywAjRR5LagkaApSpmbSgu7MJ1juu5xda4NK1qUekXveU
         4ulA==
X-Forwarded-Encrypted: i=1; AL+hErHHIOog9rYA8KPS3bleSHwtksU5rK2z87otdeW13MAu9L8VZD/AazhfSJxR566RZfh9fU0Kcac0wg==@kvack.org
X-Gm-Message-State: APuU4Z8bie4qOoOE0cOfx142wkbngJkHWPbX6PtjE/qCrTkhDOrOIIs8
	Rqg13GlVG1y5pU6QY2QAS/qyMfFAkwO8slLPwfJRxqUkui3BivnxhnoR
X-Gm-Gg: AZFdTZdBPomXsqt0adt54S6TJAizP2hxGik3q8D9y+eGGyAOjdQZHxUYPtZtIbvSCGh
	IgPi7ixF7ntG6oBSKS3QDacNpMdK5bGi3SfL7ZBxsvlUeGQqPHzec7QU7pJRXYuo6Q1mgZb8KtL
	owWPPWG2m7D2fx6FRwzSP1gcw/mMKh0ycbKJFqSVKfe7Ay3Satl8MtyV4wx2qS0EKrUixce8E5Q
	+5w5KcGct354FQDOGpsqg2J9OpLW/mk6/hyYN2rDtl3CIZoy8v3hcoQZD2Rkof7Ec4ZBk5+2bvn
	OOKoZ0GdFXlOgZtCBNWofxsSI9fX/Zjtir7+c1zRs/3nq0nO+I++HFBzzpkl6WOKAfr0E+Bscd3
	yBXnitXm7ljELKEZdvFhl+9psefCT5gM487IKcGZaWiZp+vxXNYvyTF6S+I6L+uiOXhpJ+7VmOC
	XG3I6FaH/c4HbbwoqVnAChxqo/KnXLNvqfmLyM3/gMBvnQoekwxTSNrVypHxtQjhGWAzYcbDVlu
	SgCd/CFiJpf7ztJPOjKkDnp+W1GxtJog58XuFl/IxcsNtFiUhP0gjkxF4bEV3fcRi/5XB4qJWJB
	t58Vaapb7L1CnkAOUDlGsSb6kIPzvRas2EpDUlnHiWNVD7sz65HNfIe/E+voXJ7+NCtgD8iNCYG
	3DTOGRuc5lY55XtdrtX08
X-Received: by 2002:a17:90a:d885:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b4609433d7mr30492406a91.46.1796116761030;
        Tue, 01 Dec 2026 01:19:21 -0800 (PST)
Received: from eric-hp.. (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm63580544a91.8.2026.12.01.01.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:19:20 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>
Subject: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each CPU only to its own node
Date: Tue,  1 Dec 2026 17:18:02 +0800
Message-ID: <20261201091829.16311-2-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261201091829.16311-1-yphbchou0911@gmail.com>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wo86zq31d78xfjxq9hwurd1qpmqupnj6
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5C143140002
X-HE-Tag: 1796116762-844061
X-HE-Meta: U2FsdGVkX1/U73vVxV3HSrzstTOJPDR3XgMXn1N+uYdLGX5QwOSotf3I6058JiQYxHmASsExR7w54KClajamMo1px9/QZdm2rsIknkaPZ42smaOOGrGytnpFZOmajGwm/VMmv0T0EyBqMecx14T0+YFJhIXB16azEnjdVgKoONFDeN+IydXvFzr8dbvlSvKXe19rVm8B3VKAJjEH06594X39SyX6cOa8lrgBbeXVIYxkPRwkrtM01lMfJmJP4KTVJNo+qFhrtolwZIrPg7toLxsjqVCV3YlCWkW1j/3qR05AGL2enbfB07tYf3/k7YbAUc182449oh2ZdbAyhUHk2tdzzc21g2dykqZSSEVlY1ifSPOLjfGB+PJ+NCm0HgJ0dSL32Qj7UiF/AJEE/JZIDPLqDacWo2VnCNE9OZm+0oa0WWVG1GZuFfTLwrBt8NavQxdJL2meTFZnMY3FefLuH3xijCopnTRZ6l9eIQd43pkNlHVcPC2S69NtwMq0ivZnAXG1yRQDvH0v+xp3jovM94bEKlkMl3HofY+C0GNreDO+xBfzipo8nMJHhQDD7QNnTfEAhuk/k2+QAvoTBknlqMmgULRM06rLfgCnGi/YV5nr+mwbAcTDLKw+hOTiTp8UwjY625FFB+SuehAuMgrXIc7HQLHnjSCdpPixeSuog7bwZKblBd/BFkMh4jGvlZy/DUCbZqGBm7/GAIkDB0x9gVaWDhPrEmHj863sYc4b3gEyw6H+WYJELP7BwCfIet0BF9H4UWdW9GE40qrpPentOD3GqE02j5+kyDodv9LB33qnTpI3bERx08qFKOGeBXMPuks8lR/29ir9kz7sKYz9CWDi1kZIWax/KcKIzkxDjlz8DqR7g3yesuEqyta+aWcs0Q0Ls35Bj4XTf7dhpyxabBUWh9ZEk5zy/wI8wAqvIk7YOMmOqAcR5/xVMR5XL/jw80YeQ6rfvnAaRwE/tUW
 EoS727AV
 AYHiFYqwKCwZuiB6J3anJQ4pG3ZAHnxkTQiQwAA7RmmHJzVWRDSY3DZJ/wLZg1LPsSBP4/bqS2X1jKdXr/dY1AjA8R3/Dt8U/6Kp8FfUELARkdRDAxJWzRf2LJMFq9kHyOivHVk2smPfHSIBua8ZmxvBsu+SgcssoQiUZT7/ZhRQZIBGNp/Ef+MrhZVHWuHt+t7euotq3EVy9/QXXY5qRK6631/UNugbX9eNmlZqT4yXZja6VCdt0nOFnfvj6/roXNl6CvldfzNxrpf3iI7/JQHchtU8TYvTOk3wFqTKY3Yhw3x80MaB+4glNVmKMWqNELhlA8zJnOjaRSYmNrlu6obgDNJQ/kMPrFP0pppSLTTISBE+nrvt9v75WleHSYNVRKV9W4PPZ/n1RbZDxcI7E3/fgWhf3zmmXeJxbbSbtJiqpE52kHUeZDvG7ZYsPndBquXH3rsEaP7HZhWD4KZYCF3R6YNzTeN3zmsnkdgHD0GxaJWney2Lo8g0s4h2eX6bvbGq9paDIP4AnDuBrpiK+ifnDF2gCzPJ56cvCKph85hgJFPkxUy5IE6lsroDFXmJTS9LjLZJlIYFw+jAApvBbA4Xscp48OtZH7XOS56UR/00cHJDOPGnZCrTGT6W6oLKQ/qQ+VHG9Cz5Yl8zHllPbbdVAYAd06070JyPzEdMlk3okGbZuJngYVQEMH8i8aDkZTUc2e8zvP+JDCpvrcAVzDBuEca2s24FU8S28
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
emulated node on its physical node, while cpu_to_node() returns only
one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
for every CPU.

No real topology puts a CPU in more than one node, and code that walks
N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
other nodes can never have an idle CPU even though N_CPU says they
have CPUs.

Set a CPU only in the cpumask of its own node, the same as without
emulation. The other emulated nodes on the same physical node become
memory-only nodes. Also drop the code this leaves unused.

On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
is 0, while the interleave policy the rpi5 kernel sets still spreads
memory over all eight nodes.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
---
 arch/x86/mm/numa.c         |  4 ---
 include/asm-generic/numa.h |  4 ---
 mm/arch_numa.c             | 26 ---------------
 mm/numa_emulation.c        | 67 ++------------------------------------
 4 files changed, 3 insertions(+), 98 deletions(-)

diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
index ced66e68a68e..55d0fe9cd0b2 100644
--- a/arch/x86/mm/numa.c
+++ b/arch/x86/mm/numa.c
@@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
 
 #ifndef CONFIG_DEBUG_PER_CPU_MAPS
 
-# ifndef CONFIG_NUMA_EMU
 void numa_add_cpu(unsigned int cpu)
 {
 	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
@@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
 }
-# endif	/* !CONFIG_NUMA_EMU */
 
 #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
 
@@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
 	return;
 }
 
-# ifndef CONFIG_NUMA_EMU
 static void numa_set_cpumask(int cpu, bool enable)
 {
 	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
@@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	numa_set_cpumask(cpu, false);
 }
-# endif	/* !CONFIG_NUMA_EMU */
 
 /*
  * Returns a pointer to the bitmask of CPUs on Node 'node'.
diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
index e063d6487f66..f7397c158860 100644
--- a/include/asm-generic/numa.h
+++ b/include/asm-generic/numa.h
@@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
 
 #endif	/* CONFIG_NUMA */
 
-#ifdef CONFIG_NUMA_EMU
-void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
-#endif
-
 #endif	/* __ASM_GENERIC_NUMA_H */
diff --git a/mm/arch_numa.c b/mm/arch_numa.c
index a4b1732274fa..c69d301129d7 100644
--- a/mm/arch_numa.c
+++ b/mm/arch_numa.c
@@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
 
 #endif
 
-#ifndef CONFIG_NUMA_EMU
 static void numa_update_cpu(unsigned int cpu, bool remove)
 {
 	int nid = cpu_to_node(cpu);
@@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	numa_update_cpu(cpu, true);
 }
-#endif
 
 void numa_clear_node(unsigned int cpu)
 {
@@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
 {
 	return memblock_start_of_DRAM() + SZ_4G;
 }
-
-void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
-{
-	struct cpumask *mask;
-
-	if (node == NUMA_NO_NODE)
-		return;
-
-	mask = node_to_cpumask_map[node];
-	if (!cpumask_available(mask)) {
-		pr_err("node_to_cpumask_map[%i] NULL\n", node);
-		dump_stack();
-		return;
-	}
-
-	if (enable)
-		cpumask_set_cpu(cpu, mask);
-	else
-		cpumask_clear_cpu(cpu, mask);
-
-	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
-		 enable ? "numa_add_cpu" : "numa_remove_cpu",
-		 cpu, node, cpumask_pr_args(mask));
-}
 #endif /* CONFIG_NUMA_EMU */
diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
index 55f26b22bb0b..63f3ce5ef839 100644
--- a/mm/numa_emulation.c
+++ b/mm/numa_emulation.c
@@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
  *   are mapped to physical nodes and match the actual distances.
  *
  * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
- *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
+ *   nodes.
  *
- * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
- * identity mapping and no other modification is made.
+ * If emulation is not enabled or fails, the NUMA configuration is left
+ * unchanged.
  */
 void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
 {
@@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
 
 no_emu:
 	numa_nodes_parsed = physnode_mask;
-	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
-	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
-		emu_nid_to_phys[i] = i;
 }
-
-#ifndef CONFIG_DEBUG_PER_CPU_MAPS
-void numa_add_cpu(unsigned int cpu)
-{
-	int physnid, nid;
-
-	nid = early_cpu_to_node(cpu);
-	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
-
-	physnid = emu_nid_to_phys[nid];
-
-	/*
-	 * Map the cpu to each emulated node that is allocated on the physical
-	 * node of the cpu's apic id.
-	 */
-	for_each_online_node(nid)
-		if (emu_nid_to_phys[nid] == physnid)
-			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
-}
-
-void numa_remove_cpu(unsigned int cpu)
-{
-	int i;
-
-	for_each_online_node(i)
-		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
-}
-#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
-static void numa_set_cpumask(unsigned int cpu, bool enable)
-{
-	int nid, physnid;
-
-	nid = early_cpu_to_node(cpu);
-	if (nid == NUMA_NO_NODE) {
-		/* early_cpu_to_node() already emits a warning and trace */
-		return;
-	}
-
-	physnid = emu_nid_to_phys[nid];
-
-	for_each_online_node(nid) {
-		if (emu_nid_to_phys[nid] != physnid)
-			continue;
-
-		debug_cpumask_set_cpu(cpu, nid, enable);
-	}
-}
-
-void numa_add_cpu(unsigned int cpu)
-{
-	numa_set_cpumask(cpu, true);
-}
-
-void numa_remove_cpu(unsigned int cpu)
-{
-	numa_set_cpumask(cpu, false);
-}
-#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */

base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
-- 
2.56.0


