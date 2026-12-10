Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 484BB606A338
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guktm39g
Received: by kanga.kvack.org (Postfix)
	id 4D43F6B080B; Thu, 10 Dec 2026 07:36:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B2456B080D; Thu, 10 Dec 2026 07:36:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39A9A6B080E; Thu, 10 Dec 2026 07:36:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 185076B080B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:36:36 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9A555806E8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:36:35 +0000 (UTC)
X-FDA: 85528021950.05.1903048
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id EF894180011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:36:33 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=guktm39g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906194;
	b=FJRhAklw1mBCKb2t6ZS5rkeEAC7q65l44hmfwkBs+v2oFFzFOnk22fkTVwCbrR5I4Ez00G
	UuRM3+y/G4U16q4U3+R/HaLIY+qH0gP0LSRTliuP37wR2Rx8AQt0KREXlJV5Hz7fJs97p3
	mpJ8ITgb6ib8vmiN238tqsHYPR48rWk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8ZLLa5ljtKZvrrBmwsrpJxn/BV9mkPRQCqTHyXs+q7k=;
	b=ifGp8TJbSDOPNWuEqEa5j30uRbMjVbIBs5L2W6j1XVNdBvPwulY6opDeN7aoBxBlanQqte
	+hpNnlkLguQqWllwo4HVmUQ70JCLHFnIbqd3PTFyyzK59OBxOu0nrrfcPk82eabspOW6iq
	u02WkKpa/KHj3S2VkQK6hqvvbld48O0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=guktm39g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 41C9842E75;
	Thu, 10 Dec 2026 12:36:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119CE1F00A1B;
	Thu, 10 Dec 2026 12:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906192;
	bh=8ZLLa5ljtKZvrrBmwsrpJxn/BV9mkPRQCqTHyXs+q7k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=guktm39gNiF5m5f8QW4xVxS7f/7QNTtaU7QAjt9INdURB/9tI3etJNOoX14eWQ3iV
	 e2HtH9LMb2c4uv9wYzOECZsNQcfOLNWZwVTZa6pi9OfC/I++oXfTCbBm2YvsxTmJao
	 Lrt5Ed58HRY+kh7YtDgqFmuivKOZ6w5+jXSUPlLsmgFoGH5M2AsB9AiMOxuVN0/Tkf
	 +qsTwygFzKIBdMnPpXZ5Mvpwm6X56qK6jccZhdE44CvFGgf85tL+ZbJBSpt0ewals8
	 2phN6Au8lVpW8c+IuB6nEuBPKkwtCkuHqFoguUz8YeTa7aWP7iJr+ZvNjhDrg1KA5V
	 NYAgd9YjIx8Tg==
Date: Thu, 10 Dec 2026 14:36:23 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com,
	Tejun Heo <tj@kernel.org>
Subject: Re: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Message-ID: <axqcx1HFyYDxhN_R@kernel.org>
References: <20261209153749.15475-1-yphbchou0911@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209153749.15475-1-yphbchou0911@gmail.com>
X-Stat-Signature: ttpe5katr68ax8uadhpt7esdekdxm174
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EF894180011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796906193-86106
X-HE-Meta: U2FsdGVkX18m/XecI+/ED4AnC1bwlJ2igzuiNMGork6jHqUsHesYkQgZ7Ow8YMKQXeXKkGyE1BkaJpQWc7w8ThhJxU3SKkPpk8bcokFqMJyqGSAuKoDfRC6i4KQX+9QGV8HmXjHjvPdvbutVSOOyJOQ8+bq4K1sY2v2LDKeKUZHjE8EAMqXj0SycwQiIf/NOfIgzM7zYXaHM5DEOYxDPypW8rnzSQKqQk7Zb5VfDeL8LscVDW8ggCatGkJvhJNSJ47phM/z+/1LxDSvhen2mBOR74LkWH0pcjEAod1LxcLmDiyHB+JCWRPNFBFloT1RXcOI7qHXctCekA2Rr/Dc9+t8xGltuX7euHN7rqR45wQ5UEcKYIXsMmdYUMTptcYjrAi/vHoO6z5sAMemqLCPjIGo2vvVzslFtGn+q/EQTa9NRK/5JPePA639UvnOmPZqUB1OGlH103a11tem9YO7kLsbK7FL6ruSHjVxlP25KqTDDb7iXv9qeqQEIAiYIRdN7ch5M8O1+uuVWJte7wePSwTQcUjEwra6Ndbw766e65d0q4D0Yvb3FWEr3G+MK12oDa77K0aajFFGgitmiYKpnUDcsKO/r1YRQkQKaao5nvp7ZVSJ8mASn5fpAHN0X+tZfq+r0twCuCvIL2MGpLSP6/PNDkM3OVs7va3dZxw0Tg7HQDcBzhvLEFwDIkbIVTy+SJIL7zxEh5afmfdSayLKNF/t8qkEh5eIJk+sCY98XCxGd0XVco/qkoRV/YfBpJ+QbxSidTq1FrQVGvX1l28+O7nVhnx+0rgf6j4WUtMdSSxSs31+LsfCKhb/QMIEcp8sgNvJx2uEn09W1HqVeW/W3aUDA9qpR1DxOppuzPWKoRNSHoPqy6YXd7W/99qFJ+xV0wCMqTeHf3aFrWNmph/5A5V6AA8DLr1DkNSea3GVqoeIUOKHfmbajeddzzScQ8xtFjwdmuNuLDa6iHKyKPM2
 BNsrkytp
 1YHplr///M0cB6g2A8pZHPp8UvQiQQ+YrTto4QWgRhFeOR9WKty+nh58IqbLDQlfjBArNEqiXmz/Hf+ZBhqdZOPaD9wo0MUDa9O4mVJnQ8Gwll8fFAMc17BxmAAPY174aQVZyc1/joS6bp4BvM2YKipc2QXz0NpZsBpMBcbtqVFiJnYwtIh+L6Lg9djLovfkN/G1YHoxsGZ9UPJLKNQBjjYTXz+LPpThUA4pIXMo3OxW0hiTZ4XtWqfw+N352t7mQX684LRKfSVoIIofM4wkJoTC4MjgC/wfnMNYxgab3HWu/VM2LpctrMD4unN/fQlmlDEI0KUID4ilHGfQJmCn8uQDNAd84h9jX9GIqIKRkj2OEce7tz0Dcf5rPHP6YwJ6IYQM06KNxu8IMIfmGVx/L/P0jxKtjdj+7DfmupqLJ3HQuLAvHcQjw4cNh5rJdLp0BMyYBCtotbgt8fw9/3I0JXIiOHP162Zz9PLAvBFu7SuetwDA3EbeFdM6TPuaU42zH4A7eOSrW6Jj+TOptYsoaLDY27Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Andrea replied to a previous version of this patch:

https://lore.kernel.org/all/axl4ShrTL0u6GhJg@gpd4

Let's continue the discussion there.

On Wed, Dec 09, 2026 at 11:37:22PM +0800, Cheng-Yang Chou wrote:
> With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> emulated node on its physical node, while cpu_to_node() returns only
> one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8 so
> that memory can be interleaved across the emulated nodes, all eight
> nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0 for
> every CPU.
> 
> No real topology puts a CPU in more than one node, and code that walks
> N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> other nodes can never have an idle CPU even though N_CPU says they
> have CPUs.
> 
> Set a CPU only in the cpumask of its own node, the same as without
> emulation, and drop the code this leaves unused.
> 
> On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> is 0, while the interleave policy the rpi5 kernel sets still spreads
> memory over all eight nodes.
> 
> This changes what numa=fake looks like. Each CPU is only listed in the
> node cpu_to_node() returns, and the other emulated nodes become
> memory-only nodes. Their cpulist in sysfs is empty, they are no longer
> in N_CPU or /sys/devices/system/node/has_cpu, and binding tasks to them
> by CPU, with "numactl --cpunodebind=N", no longer works.
> 
> Suggested-by: Tejun Heo <tj@kernel.org>
> Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> ---
> Changes in v3:
> - Spell out what changes for numa=fake users. (Mike)
> - Rebase on memblock/for-next. Drop Patch 2 of v2, which is merged.
> - Link to v2:
>   https://lore.kernel.org/all/20261201091829.16311-1-yphbchou0911@gmail.com/
> 
>  arch/x86/mm/numa.c         |  4 ---
>  include/asm-generic/numa.h |  4 ---
>  mm/arch_numa.c             | 26 ---------------
>  mm/numa_emulation.c        | 67 ++------------------------------------
>  4 files changed, 3 insertions(+), 98 deletions(-)
> 
> diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> index ced66e68a68e..55d0fe9cd0b2 100644
> --- a/arch/x86/mm/numa.c
> +++ b/arch/x86/mm/numa.c
> @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
>  
>  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
>  
> -# ifndef CONFIG_NUMA_EMU
>  void numa_add_cpu(unsigned int cpu)
>  {
>  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
>  }
> -# endif	/* !CONFIG_NUMA_EMU */
>  
>  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
>  
> @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
>  	return;
>  }
>  
> -# ifndef CONFIG_NUMA_EMU
>  static void numa_set_cpumask(int cpu, bool enable)
>  {
>  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	numa_set_cpumask(cpu, false);
>  }
> -# endif	/* !CONFIG_NUMA_EMU */
>  
>  /*
>   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> index e063d6487f66..f7397c158860 100644
> --- a/include/asm-generic/numa.h
> +++ b/include/asm-generic/numa.h
> @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
>  
>  #endif	/* CONFIG_NUMA */
>  
> -#ifdef CONFIG_NUMA_EMU
> -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> -#endif
> -
>  #endif	/* __ASM_GENERIC_NUMA_H */
> diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> index 940e6d5f0023..0388b50bad63 100644
> --- a/mm/arch_numa.c
> +++ b/mm/arch_numa.c
> @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
>  
>  #endif
>  
> -#ifndef CONFIG_NUMA_EMU
>  static void numa_update_cpu(unsigned int cpu, bool remove)
>  {
>  	int nid = cpu_to_node(cpu);
> @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	numa_update_cpu(cpu, true);
>  }
> -#endif
>  
>  void numa_clear_node(unsigned int cpu)
>  {
> @@ -332,28 +330,4 @@ u64 __init numa_emu_dma_end(void)
>  {
>  	return memblock_start_of_DRAM() + SZ_4G;
>  }
> -
> -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> -{
> -	struct cpumask *mask;
> -
> -	if (node == NUMA_NO_NODE)
> -		return;
> -
> -	mask = node_to_cpumask_map[node];
> -	if (!cpumask_available(mask)) {
> -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> -		dump_stack();
> -		return;
> -	}
> -
> -	if (enable)
> -		cpumask_set_cpu(cpu, mask);
> -	else
> -		cpumask_clear_cpu(cpu, mask);
> -
> -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> -		 cpu, node, cpumask_pr_args(mask));
> -}
>  #endif /* CONFIG_NUMA_EMU */
> diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> index d79b5e42b541..c0094808285f 100644
> --- a/mm/numa_emulation.c
> +++ b/mm/numa_emulation.c
> @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
>   *   are mapped to physical nodes and match the actual distances.
>   *
>   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> + *   nodes.
>   *
> - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> - * identity mapping and no other modification is made.
> + * If emulation is not enabled or fails, the NUMA configuration is left
> + * unchanged.
>   */
>  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
>  {
> @@ -548,65 +548,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
>  no_emu:
>  	memblock_free(phys_dist, phys_size);
>  	numa_nodes_parsed = physnode_mask;
> -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> -		emu_nid_to_phys[i] = i;
>  }
> -
> -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> -void numa_add_cpu(unsigned int cpu)
> -{
> -	int physnid, nid;
> -
> -	nid = early_cpu_to_node(cpu);
> -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> -
> -	physnid = emu_nid_to_phys[nid];
> -
> -	/*
> -	 * Map the cpu to each emulated node that is allocated on the physical
> -	 * node of the cpu's apic id.
> -	 */
> -	for_each_online_node(nid)
> -		if (emu_nid_to_phys[nid] == physnid)
> -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> -}
> -
> -void numa_remove_cpu(unsigned int cpu)
> -{
> -	int i;
> -
> -	for_each_online_node(i)
> -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> -}
> -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> -static void numa_set_cpumask(unsigned int cpu, bool enable)
> -{
> -	int nid, physnid;
> -
> -	nid = early_cpu_to_node(cpu);
> -	if (nid == NUMA_NO_NODE) {
> -		/* early_cpu_to_node() already emits a warning and trace */
> -		return;
> -	}
> -
> -	physnid = emu_nid_to_phys[nid];
> -
> -	for_each_online_node(nid) {
> -		if (emu_nid_to_phys[nid] != physnid)
> -			continue;
> -
> -		debug_cpumask_set_cpu(cpu, nid, enable);
> -	}
> -}
> -
> -void numa_add_cpu(unsigned int cpu)
> -{
> -	numa_set_cpumask(cpu, true);
> -}
> -
> -void numa_remove_cpu(unsigned int cpu)
> -{
> -	numa_set_cpumask(cpu, false);
> -}
> -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> 
> base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
> -- 
> 2.56.0
> 

-- 
Sincerely yours,
Mike.

