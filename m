Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F19CD606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA9KI2oO
Received: by kanga.kvack.org (Postfix)
	id 209F56B05B3; Wed,  9 Dec 2026 10:38:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E14B6B05B4; Wed,  9 Dec 2026 10:38:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F7216B05BA; Wed,  9 Dec 2026 10:38:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E11F26B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:38:44 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DF34C12041B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:38:43 +0000 (UTC)
X-FDA: 85524852126.16.7073DC6
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf19.hostedemail.com (Postfix) with ESMTP id 29ED01A000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:38:42 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fA9KI2oO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830722;
	b=7a4XUmWyyV5jAEFQ8TIFFW9EfsVf9E9h5gi7xJvlYEZoWARZj7hLjA224hZFaKMrLtFiar
	3uqyePhl/Z4J5NLRO3eQ05RZaJErcuHgQFD/4QfStIWPPUYL/GU6MV1uJ7eE8J6CD1nRKY
	o5VBSQ4L+bkJLheQvKcUaNjxllIa4xw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830722;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=sSRwRUfKq/6N6xTGuzBd5r/p4YtwmHzwaVbm+zp7n1c=;
	b=yY4RM2PZkwpckFAxq5/rSQRdjo1LsppzMNce0PPXAEBnEj/PmuE2zJjg56YRcd89PH0fOu
	UJqWOMs2u/kDL8vj4EUpujqXzu2rKQyWh71xyGfcwXuSpA2ivRjMlwKpeXxW9UgCzQ85Cc
	PyXV/4euxnkR2MgApwh0ZzGW0gcRQqY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fA9KI2oO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1525052a1so483355a12.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 07:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830721; x=1797435521; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sSRwRUfKq/6N6xTGuzBd5r/p4YtwmHzwaVbm+zp7n1c=;
        b=fA9KI2oOBtfffFA2HGHLmBS5lzieVxgCnf4egOKesweMBzjYzrRduKEIWJeJQYkdB1
         mrlDR7qVwo71O8VQxot8V/C7DhD6rNCIctr0Aygp7J8VC1jwwF1WE1yPz7OWXSw81S8b
         5hc2pFULpz/2AelUI6qME2w1AsWULJ5wjIdcLxLCLYzTFAcjok9TMoWMvFqLDh0Zu9Gu
         ep1KJXJIZc1nrcYdHMpTlB+2C7R1aHCYAq44/C0mRaHoZ+2YaRvpaXy7f/zSjOn3/8uj
         vO1IpvN5l0KSkfW02acxrWRTpltuuo1IWlzJzAhF5jiVMiHsmx26X+pQv4KnWGwpxJ2E
         mHdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830721; x=1797435521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSRwRUfKq/6N6xTGuzBd5r/p4YtwmHzwaVbm+zp7n1c=;
        b=uJs+E3UyupaBWp6YlSR2dUUfUREjCZoabx/GygUO4qof3VkLX28RD6StoOS32OfEi0
         ia/LvPPC/Ooe6Qvk80hrq5GukbtXq+r5YwcGapr1kjtvRhRSDcY+RPyVhIE4w48CgcPn
         UHoOIFNUlL8gjcD/7Whfpk1ccj9E552O5y66Hf5REAdYGBdAhzQSQC1vQmteCkhQiL6P
         bfQRuQQU7XfyKg+/iS0WCxsj9rNX/XfSwP/Z6QjrzQKtUH6Yu2xSuHhv8jTZhHZfs9fm
         2omapVf87r+RQUZWMFbdl9N2Ay4PPyutqoH7Yv3BnHE48LZIu32O7SE7/0XDT88aKDrB
         IKPw==
X-Forwarded-Encrypted: i=1; AL+hErELfKp8kt3x0Fvg+EfQ0h2uLoeyfwIcuPOumhT+uBTJF3hG7NQNzgvlbePY2mHCmAjBkROBVgLeBQ==@kvack.org
X-Gm-Message-State: AB4q+uGGpkr4Ly0JO5pOKl04LcrRxAxJ7F5KOlxIV1W1np6EBpB0z3RS
	DxTPc3CjDgA1FrNjiJc6s5eg0fzK84RY4IYMqcM4e+sp3mgIS6iq1FMLqXlQtz0d
X-Gm-Gg: AZFdTZelwu+8Dfgw+Et8vgOiOqnRwutOGkx563yXU4oLCF8uijbj1X+aVVHRMXV/WZb
	A/jfcTDAENJs6UtOSuTiq7Wdza2X6g3jnw3Js4z6f9i6R3jKMxio8JT3zyKG0OJlmFI7zBEdOC4
	cf2OJBN/2D1kWTt2/XadWVIijo6MjD8RzQj2vak+2vQD5Gt2BY0rda+SkK01YDVh85BEjODhQm+
	Vx/3tuZXrFgAwPcIeW/lFX/Vz7l49zuCIXKIm9ltZS0cVa4pmi/G4bUZFJ4v1x8TS9aDtFZPWsq
	SZAmuXZOp8Zk1DjApOmMIsRqOu7GZ3FyRG/eySZWB5mmZfyoRaPGHKQIarkEl0DHEiGpoGZ3tXD
	tDRp5VjslTzEg7AQ+8rg/zBnJFbeCAhd326vPfhx/YNAMdyQNxk4qdAQ4KRmKmnDU/+F9bS1WsK
	dmnyDnwsPjcsQ5dyaC0dU43G2cQp1TsF/6JSuihFGD3/Fta1XhJ0qpEjK2HYERGZdrfm9SAI62a
	lQv36qNpFqIRY/jvWL3V39UZyz/vYJc18cL6VNIlFI+d5qHmot/7rtp17mC9zFiMesBa6QjgA1a
	rGvoDEvyheWPAvixsrYhymAxQXLaJmU5b9ycN+PsHJk8OrOOfUm1ugFU5OhXslJgwklsG0xq1mf
	GcHDMr6HpXf0g+l83N3urQVUul6mJRSvw/ano2ueJrQ==
X-Received: by 2002:a17:902:d546:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f42c536593mr32502435ad.31.1796830720715;
        Wed, 09 Dec 2026 07:38:40 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm18978125ad.63.2026.12.09.07.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:38:39 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Date: Wed,  9 Dec 2026 23:37:22 +0800
Message-ID: <20261209153749.15475-1-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 29ED01A000C
X-Stat-Signature: tjo6dsh9gy7f39b3hdfpc3n6ko5kkhx5
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796830722-468492
X-HE-Meta: U2FsdGVkX1+67ai7tKVeKPtbPpO+PeOqHp2+mjOm33Kql+3g58G5h2gx2JIib0UhQ+PTwcastO/20Kzn7Pxc/4+59nA5v2oKeBaghJuGBYqpuG4Al+WfhLgsfOEB5lFceZAk5Ee4vdiykE2Nilm3Mjfbxct+Ev38ajuyAWbEMRlaYEVUm8nutZ+5j2exA6Iud3snM7nA47qRMKH7tQpq4Tdl3DnwYWy+5Jt+qeIYmyu/2Dg51gLkGv8nTii83NtMtPHTLcRIK6aotWM6iMrbaN7Qz+xIP6MPp5a4a44hgInMaAE3M3T6rANlbBnZvaSy/mF9KoNE2N+YaVqo18OXssTMmyq79hTuY/2anI16VMnaKDL88az0TCiS+eCvmMC5+KxfON5ochyVukZ75c71P7QFqaw9vKmZ0rfl+dQhYisxJL18Rn8YWnsyU7EAl4aoPRvxT1aliYeTWYRmPnzcmcgR1uLDarIWG8SVSKInr6nzdewmPSfoxJTxPt2uUQh5u8uGW6Zpi9cc5MyznpTfKt91c81kOMQeaMfdxPyQDUPfdl314+CSYNrk/aE4nARxsgWmBEHoamLIIufgksjCPB06ZDZwwnrtLDHJYWXSUvR6lmtwHzUzIFY78rUVcA/LPmKeTLwmBjcvugusAzQGNQ7hs1T8xEYsGj5Sr+nhRT3V6MjqhcIrNv2RLa9PREyebUKvTqMXVqconVkeuBSRdSTONAHvU5GyjHrd+CNp7ly7GyfwwWPTUSJItGY0msrmxTtxHfQuRtVQ/YMoD/98B4nejYoSwmv7fHA1RBRGuKWENyBaXcqcGmqL3spXdAstDXdFOxmdQuX8Q6xfmz5zx3tFeEM8j4Lz+G0lVPc0o3A5KzZknXNGpIObYJyXFJGdtLleerAjjuQKuZJxHSJqszInMzYdn5vFxT9ovKSfoxPmdPtOIR4oYOIeibQzCggCY9Ldzufq1Gw7vN/menx
 Cv2EKByv
 KQxNUlcvXbjOTx5WBpHcQtR03/zfzxv56M/dl4ICmI8rOqPCjpFGCXyNwLPTkWMr1zt4IobaL53eQFb2Iq//sBwKn6k3rhFKV2bjwz1uN4XjAnvmrH+YmoY3ofwCvojGj4qvXP53XW8otHnhNMqR0v8RpGb6pEU96Jj+ICwGdKhasSCpVM4WrmVAqbfQ07Uf8/em/8tlO/OAL5gFS+TmZg87u59DMWkOAIZIw+j6r6jU6On80zoQbk6AWwWXj5HbuvKEta2G45i7NOFyI1XYBsr46BUsvz864Spej6Dbt7ShEWaj5mRWORtJl4gJRzv+HOekYgNnYynonXuwmJv0+iiAE2rnKXPhH9WnrRfmTw8x7HRvyTd/hhZsb28Bxr/m9Jga0kF3lXh/W71X+E/8lHQnoQ1fG1BJuj4K9nJBOq2Z721+oO/Aqb6WUCM6rQUcqdCHYA/5x2cSN6nmxDDhkP6vmdxt26AHLz13ayemnaeePExjLkxz+8SMZuqNTFfzTbVGxtM3q7Zj0tj/+B/qPp4FBlurBcp9NcT5g0fxWO/WMw4E286tKNT3iNm/BcJVRwrF/CwE9Ztp4KZ8r52koE299C1MUIhweIHb4qq1f9kCehaGBAln60icg/EMmhvUGby2rMj8iBVHa68dkmkVKAsZyjbPaB/pIjtlbeA3BZO2Sui8mNbdQ48uiVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
emulated node on its physical node, while cpu_to_node() returns only
one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8 so
that memory can be interleaved across the emulated nodes, all eight
nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0 for
every CPU.

No real topology puts a CPU in more than one node, and code that walks
N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
other nodes can never have an idle CPU even though N_CPU says they
have CPUs.

Set a CPU only in the cpumask of its own node, the same as without
emulation, and drop the code this leaves unused.

On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
is 0, while the interleave policy the rpi5 kernel sets still spreads
memory over all eight nodes.

This changes what numa=fake looks like. Each CPU is only listed in the
node cpu_to_node() returns, and the other emulated nodes become
memory-only nodes. Their cpulist in sysfs is empty, they are no longer
in N_CPU or /sys/devices/system/node/has_cpu, and binding tasks to them
by CPU, with "numactl --cpunodebind=N", no longer works.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
---
Changes in v3:
- Spell out what changes for numa=fake users. (Mike)
- Rebase on memblock/for-next. Drop Patch 2 of v2, which is merged.
- Link to v2:
  https://lore.kernel.org/all/20261201091829.16311-1-yphbchou0911@gmail.com/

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
index 940e6d5f0023..0388b50bad63 100644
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
@@ -332,28 +330,4 @@ u64 __init numa_emu_dma_end(void)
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
index d79b5e42b541..c0094808285f 100644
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
@@ -548,65 +548,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
 no_emu:
 	memblock_free(phys_dist, phys_size);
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

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.0


