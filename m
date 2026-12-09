Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D792606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBqD+J3x
Received: by kanga.kvack.org (Postfix)
	id 795EB6B05B5; Wed,  9 Dec 2026 11:38:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71FE96B05BC; Wed,  9 Dec 2026 11:38:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E72A6B05BE; Wed,  9 Dec 2026 11:38:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2BA356B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:03 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9BA43160455
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:00 +0000 (UTC)
X-FDA: 85525001520.02.4D85D51
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 001DC1C0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:37:58 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NBqD+J3x;
	spf=pass (imf20.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834279;
	b=8YGUoW/18DsTtYWKIc/tA3DV+TbiX/JJdODe3qkhJH0hHCy97grqdOu1YkpHr72D/E36cx
	A7F0B083Wa7B3+75rxW75xyKVUb3jNcad7CiKg2N2wTzl9jsNY0LlG8WUgg2czT9+24RMm
	LQ+RTdMLVo0LrqEHqewkS24skcsQ6vw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834279;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5fl4EsVSiDD+1ZoRigmWbDJf+G9BRn/C2E72srFHJ58=;
	b=5yjhPoiky2qiKIWUGUoV+suDZp7yC6EQKC1DEtwcR1clMKy0mIQrvtG2mT4Zjj+wDRJMWy
	ZXMXK3tlUrDNmzoUnFmtAg1eaw95aj0KzMZkF8Ss3hxQOjFzEjB2oaYlFcFtdyBQmzF74D
	LaCciQ43xQp2DIxnftxzz1YBxK8cQhQ=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NBqD+J3x;
	spf=pass (imf20.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EAF9E45344;
	Wed,  9 Dec 2026 16:37:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08F731F0092B;
	Wed,  9 Dec 2026 16:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834277;
	bh=5fl4EsVSiDD+1ZoRigmWbDJf+G9BRn/C2E72srFHJ58=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NBqD+J3xZeDDJ2vSAX4JWxAwaWnndQrF1t3v/YXvokBXzVVOGIalocNpu/J6X3VNX
	 AS9gWqUgVkymbxMubmx7sz8my480bdJnO2uWdyNmnbgVbqffFWmDUjrUh8NOVCkZ3m
	 DRFFQV8rQ9WKx+JdnjRT1jh8nXBgdX9x8tAdUpvy/jMxEtTpySbZEdb06lPavQftfT
	 iE4xohT+NcDmGcqirz93wmQ0J/NF/plQKhfafI50uI4S9oOm/vZTTULOvtK35PHbee
	 ZPF0LDEpFufgXx9xcJrH/Izm+YQxYIm0fBp83Um3xWHWwayKDHeR+ijpme3ATgAbyj
	 3JSnQSUIgM2vw==
Date: Wed, 9 Dec 2026 18:37:47 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <axmD238pr7JcIMb9@kernel.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209223202.G67ae@cchengyang.duckdns.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 001DC1C0010
X-Rspamd-Server: rspam03
X-Stat-Signature: wth7ciiuqac4rqojswd4r6tb661jw3mt
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796834278-260666
X-HE-Meta: U2FsdGVkX1+TLiOaewLf0I9bfPeeJZzHtZmFJOtJjtVqceOQNgetdPey/qsMMMpeo3vW+Zk0EbxSnTgYMjaf5MhtcJno774UYnteV6hjHUNdxkpFHdgs88B/fpz24uA2317XCJnOWWtfN6OR0605NVgsGwQvY2IMbf2rIiXnu4lGH+7OFbfLK0tVKQNi1dBj0eVq50q5hgzNUy1CPbFpdNbmRMMnh2pwdfS6S/P8yqBGaNHdPsbH3s4YiXIL5xNU4mJH/cXmPtfSjdE3Deo5cTW4+IOqMF4xOMsDa7QrV9WOHkqHSB95COlhtFup5javwtNcJWib9jHWz9mwTJbmK0ZUDxWfPJLx0OdJCBqXeRz1H1zkKFLHZam0uSd6K7IQl/DLQhAvuv67tfBuQMweUB8kaqSJpUxDGgJKvoriHcL/F6Cboj+zWlGvNVEXj2lv/9KQemasO/SW8YF8wrt2wvVabQGatedv9pmGtqwz13yssnmwR3hkBhIt6nVlCh8zBpgCBfZ1SWLHZOY1E3apBgHS/c74Qg6A5Ytl/KiXpKmZSCIYgNMcmzLA61ej8GpHDZTv6rPjyCJHT6PBy3/RPmx5zZFKLipmwMKpRHdGJL6Gnq+AwSSWZnv/u7t2pdVc3ILinWbHOWK/DzNjkoCoqlXvypVrl+xhoBn3rR703PJHnrNocZDt1CozXRxbpku3LjbI9pl5UGcuabNYMWn7b5nN0GiqFG7DPgbDiYC4SHghp1Hse8QuDBn+PZWtYQuRdlGnuaLoOstRqwf0AkAfHqNEaWJ0VgGl5X7mZoWj02llBs1CAFNSe/hkoYOeo4qTnMNU3mQsgMi0sdHXXu0V+5j2q+iQ0YTlgCauKlPtUtP+rFdcIJtIRQrECA6cBLkJcGSeYd1Mj6fpPniGV8yCBuP2l5ws7uGO6TIws1KCn3DgS3MP4Yxo7zfyPyIhF4PRl4HBx1t4rS+vkJ/t11x
 IicUYYeG
 cOkDorXORIaASm9NrM4R00vrU1v6vprilzt3sySRYsKtmO9UntoVU8OkGxpcMTgMNKu4fe6qgC4c84noJ273uDmx64NhvM0J/EKP7gG2VXpnSnPNl0E4KIH4qc/ck5UaPf6o3gRiGYpUJFLBQ7YYnFEhxwozymIvNEdyem6zvhH+Sttnp88rCXs6i6Cp5EE3XMFlwcVV+8mvC5tv26NMlWiHEg6x1nuDgo1T/q0GFnbsSA7V4Kwm9gLLocv6MmTftJCxhGX9JmRflVbVNoKlWJWct6cjQgZO0dEMOmIR398/XGkqB6goCuPDyBuEKG9z9aY6dYkBGde+XGPgwb0RftYBkCH5BZ0bqvsAB5n3WFh7sxlbgpvoSB9ciOIZfs6Bq11UMeONfLewywqtQ2Nsabzt0Y8vUI+Q5wPDjqxV7RuFQqkEC2JO7eepq8zij/VLMrLl5BBXFyiDaLrBeNoIizFQcSTfR9fB3j05IuoN1qlUyTpN4eDZXDqS2KpAq4fNzPH1PViccImkm2UsVU4TEidAjnx/op50VTlmZu2rfWv0BE5ahi9/K2mgg0O4JjYK2v9YyV5iKE5qGHpxeCz2asXa7FL65a9Akkh8WTfuVkaYD3q9+ioGZnjLyF8sZl/VOBIaA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:58:02PM +0800, Cheng-Yang Chou wrote:
> Hi Mike,
> 
> On Wed, Dec 09, 2026 at 11:52:37AM +0200, Mike Rapoport wrote:
> > Hi Cheng-Yang,
> > 
> > On Sun, Dec 06, 2026 at 01:36:15PM +0800, Cheng-Yang Chou wrote:
> > > On Tue, Dec 01, 2026 at 05:18:02PM +0800, Cheng-Yang Chou wrote:
> > > > With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> > > > emulated node on its physical node, while cpu_to_node() returns only
> > > > one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
> > > > eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
> > > > for every CPU.
> > > > 
> > > > No real topology puts a CPU in more than one node, and code that walks
> > > > N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> > > > For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> > > > other nodes can never have an idle CPU even though N_CPU says they
> > > > have CPUs.
> > > > 
> > > > Set a CPU only in the cpumask of its own node, the same as without
> > > > emulation. The other emulated nodes on the same physical node become
> > > > memory-only nodes. Also drop the code this leaves unused.
> > 
> > This is a significant change to the behaviour of numa emulation.
> > I don't see an actual problem with it and I like the diffstat, but it
> > should be called out more explicitly in the changelog.
> 
> Will do in v3.
> 
> >  
> > > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > > memory over all eight nodes.
> > > > 
> > > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > > 
> > > Hi Andrea and Mike, any thoughs on this patch?
> > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > 
> > fake-numa is a debug feature. Could be that the real problem is actually
> > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> >
> 
> I found this patch [0], which explains it right at the beginning:
> 
>   "Obvious question is why? Short answer - it can bring a significant
>   performance uplift on Raspberry Pi 5."
> 
> So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> which the firmware passes as well.
> 
> [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/

Greg's question for that remained unanswered:

  Why not just properly describe the numa topology in your bootloader or
  device tree and not need any such "fake" stuff at all?

[1] https://lore.kernel.org/all/2024062627-curler-unlucky-51e0@gregkh/
 
> > > > ---
> > > >  arch/x86/mm/numa.c         |  4 ---
> > > >  include/asm-generic/numa.h |  4 ---
> > > >  mm/arch_numa.c             | 26 ---------------
> > > >  mm/numa_emulation.c        | 67 ++------------------------------------
> > > >  4 files changed, 3 insertions(+), 98 deletions(-)
> > > > 
> > > > diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> > > > index ced66e68a68e..55d0fe9cd0b2 100644
> > > > --- a/arch/x86/mm/numa.c
> > > > +++ b/arch/x86/mm/numa.c
> > > > @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
> > > >  
> > > >  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > >  
> > > > -# ifndef CONFIG_NUMA_EMU
> > > >  void numa_add_cpu(unsigned int cpu)
> > > >  {
> > > >  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > > @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > >  {
> > > >  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > >  }
> > > > -# endif	/* !CONFIG_NUMA_EMU */
> > > >  
> > > >  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > >  
> > > > @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > >  	return;
> > > >  }
> > > >  
> > > > -# ifndef CONFIG_NUMA_EMU
> > > >  static void numa_set_cpumask(int cpu, bool enable)
> > > >  {
> > > >  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> > > > @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > >  {
> > > >  	numa_set_cpumask(cpu, false);
> > > >  }
> > > > -# endif	/* !CONFIG_NUMA_EMU */
> > > >  
> > > >  /*
> > > >   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> > > > diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> > > > index e063d6487f66..f7397c158860 100644
> > > > --- a/include/asm-generic/numa.h
> > > > +++ b/include/asm-generic/numa.h
> > > > @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
> > > >  
> > > >  #endif	/* CONFIG_NUMA */
> > > >  
> > > > -#ifdef CONFIG_NUMA_EMU
> > > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> > > > -#endif
> > > > -
> > > >  #endif	/* __ASM_GENERIC_NUMA_H */
> > > > diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> > > > index a4b1732274fa..c69d301129d7 100644
> > > > --- a/mm/arch_numa.c
> > > > +++ b/mm/arch_numa.c
> > > > @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
> > > >  
> > > >  #endif
> > > >  
> > > > -#ifndef CONFIG_NUMA_EMU
> > > >  static void numa_update_cpu(unsigned int cpu, bool remove)
> > > >  {
> > > >  	int nid = cpu_to_node(cpu);
> > > > @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > >  {
> > > >  	numa_update_cpu(cpu, true);
> > > >  }
> > > > -#endif
> > > >  
> > > >  void numa_clear_node(unsigned int cpu)
> > > >  {
> > > > @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
> > > >  {
> > > >  	return memblock_start_of_DRAM() + SZ_4G;
> > > >  }
> > > > -
> > > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > > -{
> > > > -	struct cpumask *mask;
> > > > -
> > > > -	if (node == NUMA_NO_NODE)
> > > > -		return;
> > > > -
> > > > -	mask = node_to_cpumask_map[node];
> > > > -	if (!cpumask_available(mask)) {
> > > > -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> > > > -		dump_stack();
> > > > -		return;
> > > > -	}
> > > > -
> > > > -	if (enable)
> > > > -		cpumask_set_cpu(cpu, mask);
> > > > -	else
> > > > -		cpumask_clear_cpu(cpu, mask);
> > > > -
> > > > -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> > > > -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> > > > -		 cpu, node, cpumask_pr_args(mask));
> > > > -}
> > > >  #endif /* CONFIG_NUMA_EMU */
> > > > diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> > > > index 55f26b22bb0b..63f3ce5ef839 100644
> > > > --- a/mm/numa_emulation.c
> > > > +++ b/mm/numa_emulation.c
> > > > @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
> > > >   *   are mapped to physical nodes and match the actual distances.
> > > >   *
> > > >   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> > > > - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> > > > + *   nodes.
> > > >   *
> > > > - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> > > > - * identity mapping and no other modification is made.
> > > > + * If emulation is not enabled or fails, the NUMA configuration is left
> > > > + * unchanged.
> > > >   */
> > > >  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > > >  {
> > > > @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > > >  
> > > >  no_emu:
> > > >  	numa_nodes_parsed = physnode_mask;
> > > > -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> > > > -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> > > > -		emu_nid_to_phys[i] = i;
> > > >  }
> > > > -
> > > > -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > > -void numa_add_cpu(unsigned int cpu)
> > > > -{
> > > > -	int physnid, nid;
> > > > -
> > > > -	nid = early_cpu_to_node(cpu);
> > > > -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> > > > -
> > > > -	physnid = emu_nid_to_phys[nid];
> > > > -
> > > > -	/*
> > > > -	 * Map the cpu to each emulated node that is allocated on the physical
> > > > -	 * node of the cpu's apic id.
> > > > -	 */
> > > > -	for_each_online_node(nid)
> > > > -		if (emu_nid_to_phys[nid] == physnid)
> > > > -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> > > > -}
> > > > -
> > > > -void numa_remove_cpu(unsigned int cpu)
> > > > -{
> > > > -	int i;
> > > > -
> > > > -	for_each_online_node(i)
> > > > -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> > > > -}
> > > > -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > -static void numa_set_cpumask(unsigned int cpu, bool enable)
> > > > -{
> > > > -	int nid, physnid;
> > > > -
> > > > -	nid = early_cpu_to_node(cpu);
> > > > -	if (nid == NUMA_NO_NODE) {
> > > > -		/* early_cpu_to_node() already emits a warning and trace */
> > > > -		return;
> > > > -	}
> > > > -
> > > > -	physnid = emu_nid_to_phys[nid];
> > > > -
> > > > -	for_each_online_node(nid) {
> > > > -		if (emu_nid_to_phys[nid] != physnid)
> > > > -			continue;
> > > > -
> > > > -		debug_cpumask_set_cpu(cpu, nid, enable);
> > > > -	}
> > > > -}
> > > > -
> > > > -void numa_add_cpu(unsigned int cpu)
> > > > -{
> > > > -	numa_set_cpumask(cpu, true);
> > > > -}
> > > > -
> > > > -void numa_remove_cpu(unsigned int cpu)
> > > > -{
> > > > -	numa_set_cpumask(cpu, false);
> > > > -}
> > > > -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > 
> > > > base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> > > > -- 
> > > > 2.56.0
> > > > 
> > > 
> > > -- 
> > > Thanks,
> > > Cheng-Yang
> > 
> > -- 
> > Sincerely yours,
> > Mike.
> 
> -- 
> Cheers,
> Cheng-Yang

-- 
Sincerely yours,
Mike.

