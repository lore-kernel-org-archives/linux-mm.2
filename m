Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2857B606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmq0oG1R
Received: by kanga.kvack.org (Postfix)
	id 2906F6B05B9; Sun,  6 Dec 2026 00:36:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 268B46B05BA; Sun,  6 Dec 2026 00:36:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17E236B05BB; Sun,  6 Dec 2026 00:36:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D3C646B05B9
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:36:30 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 58137160779
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:36:30 +0000 (UTC)
X-FDA: 85512448140.27.537E2CC
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	by imf25.hostedemail.com (Postfix) with ESMTP id 7FEC9A000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:36:28 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wmq0oG1R;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796535388;
	b=gU+hctS/iyh1rb6gafpA1AzPnU4K1pmBbGzfNR7KLxS+Pqa3FQKItbNXs+eWTLr9zlATTi
	4qkkN4sZwDNSzbCq/pISJdT2cRq3byNgjsa3SRCPjnLJ1wsMVw1/rAAHkf6v7wzwyV++UK
	zpqvW/p6ToXJR9PNqcfGGGX7WUyJIhE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796535388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8ZNLhyQZK9yJ0XBLFFEj1BndBba1A/4PA+BN9F1h6cA=;
	b=PQ7xy9BE1bEeb3r9qHlNP+2SAjyYF3wGt+VmC6FFMnpiusFQiw2sCVlrR7vqNmPYWqP6HV
	F0OGzti/sQihVwvZQpxlVhVWB1xv0JdGmRZ7f60cVf++9EQGr9xhaCGvdtsNGsPvoH43yS
	Uc5sceP6NIznLk6r766Vup+I7dYbRMI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wmq0oG1R;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1663067a91.3
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 21:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535387; x=1797140187; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ZNLhyQZK9yJ0XBLFFEj1BndBba1A/4PA+BN9F1h6cA=;
        b=wmq0oG1RPRTHwQPYNRAUxThLfcYLeXK25EEDnbNQ7pXCzMOvB0G2w7ZrDzLq3CgJ/k
         gJg5vxjLbSFTAoGnVShNe5yrhKDGDYbcZduIYGIvC13I68nbmbz8xR26mPmSzDWYxp1+
         nH5Eel9b91t5oFw914Y2uHR8aa6fa24BwLnQikY1SpgoxvxajFuJ2wAuYPdcTJqSFTTT
         X4P80mmP3ECquhFQ0y0z5fgTNnh1jygpg+bHxnyGLGuPSt0A7zDB9SV8n/92eXKH8z4J
         mXdPO67Ch5CLpDWpQDE7pUgdYagexV7K4P1TM9HfmxwCtix7wG65kM4tckAU9ePVyW84
         Nqjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535387; x=1797140187;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ZNLhyQZK9yJ0XBLFFEj1BndBba1A/4PA+BN9F1h6cA=;
        b=KiOovFyiSVo4o1aKtRRUnHk2Shi/PWQvhJ3vdM0qj/mSVAXIT36btL97E4q5Ps1+SE
         AkS2ldn0IqGnnFsqZyNyoD7qh5bQTbkb2lJNNLx/T7Mf5BkKjDxCu9zvqcS8gADW3kWG
         if2+VEhTy3MTeDAaectIbAzcjQ5plhZw5WXcZ7qGRpdyhIPe9zuYcEPDGtsrDnkjPJgH
         hndMsio/zLN2axc06DmTKjJ9OehMZTlty8L+CXP+lqAgAfE78H7Uk6fV7/aA+R6eVtae
         s/IfLVruqkmksF9qTSu4ujpvzRCv2SVoLrc9Z1S+xj5mIvt/coU5JGM/XRKo0dF3U6DV
         7BWQ==
X-Forwarded-Encrypted: i=1; AL+hErGynqj5cKnFiPhYQnHvpC9VwyjtMyl2cQxvnAkDn9b4kC1yLyecqheDm/wEWgIWodXnfJ8tC+9Llg==@kvack.org
X-Gm-Message-State: AB4q+uFp/YLDgTolHIZ1luYbfv6RxAMuioW1/pIeGPbv6yffzuD644Vq
	VL/5c+n5G7pJXHSEtNntWSWulkxyxvHY4ihTksmaSDqLBRHtfnWoPSzG
X-Gm-Gg: AZFdTZdo+VVHLBdPhU9b60sph+K3TaLHLjl00RexAfxZ+33ouhTOEYg5u5d5nMY0LrR
	NrG8asHrMFdUUtIB0aa9G6HYvi7NS2yYtLig4WtdTmA+nixjKywb6qlJcqG6k+zK+Q9ab9rFDqx
	+LxJkiGsBzJPPR/lb8/UccqxdvKno49vhxS8zAtPCCaNc/5rl4hRpV78y2LHTQp+5SkPVrQ3m2t
	Vhpi0lM+1NK59kUJn0ZlUXRHh4yt/GzB3q9UdB7PAEu7G1VZ/Z0FqoACloIwdfo8KeuYbA6H1Ek
	MqNM+PPdb+kq5/KpzqQQMWg0Nk83pGSIL+74lF/eOxHO7tUkqT3TCNb9n/errtZrJWbz7jeO/UY
	FbJ/fWAyy5YLeagrTiPJ3LswyrlVK57fVnL/PTx8AVDjrVg20il4cqNC1RsGPivZczec86KaKeq
	Pc10E3pCJK9ObFKCJhRTKPhdwra4iJye9mS/+00w7QDs6vTnwXUIST5fhLG1maXvq4NV3KdOsea
	97vBAwt0DUWzIzIzWH6dLQ1SES61pvoaKb9y0tY/Tcgl7Da9WTiZTjut2xzL7evGc6ZRRdp3Mk6
	Ajq/9W9lp0EGKXeXePGl/mu1oLd75171oXrVg71IjlSiFCSTj+ywUuZJjaRKlhzsgOQkRCA1WAe
	rqAGkDbNQaR16kGPy
X-Received: by 2002:a17:90b:3d92:b0:3b3:fd13:6846 with SMTP id 98e67ed59e1d1-3b5e0648c4cmr6369971a91.11.1796535387160;
        Sat, 05 Dec 2026 21:36:27 -0800 (PST)
Received: from eric-hp (36-225-91-181.dynamic-ip.hinet.net. [36.225.91.181])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm9956195a91.7.2026.12.05.21.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:36:26 -0800 (PST)
Date: Sun, 6 Dec 2026 13:36:15 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, 
	Chia-Ping Tsai <chia7712@gmail.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201091829.16311-2-yphbchou0911@gmail.com>
X-Rspamd-Queue-Id: 7FEC9A000E
X-Stat-Signature: ikairzdd4wnen1wdatgmdjgdy9djmh5z
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796535388-729977
X-HE-Meta: U2FsdGVkX18kDZUmopJZa10cinzqPGBfX2HIp5rHxua0mApL9vDXoExvGixXNOqUiFueGRTzCYghGBqxtJV1jECDVvTgiki1+E8BMtKkjst4Vbuy3Psuadx4K24rjkS5/znywmU2R2fqQQLFKn3HsBiThYyTKHHrMJ1GYiFoJ6Xdt/EyLtlUEaS/iygrJpAnIkOGD1mQBm/2vsw8JoZ4OabpWAgcNFr89pmuuOPk6kbN656sG3ytJIpbfbmOdZ2gYLpw2uUuojBxZj2cHVb/reNjsxXULBu5XzrGGHA59Zk123JC7iMMb4CFxVFEuxsE81V79yK+shflGMY+0y5N2cFRvRe7WNwl6gTGbuRvlu2ixs2eTaTnQDiDEm8n67cofszgqKpWYPNQpvdZjliFrmVZrwyYN0sUj583ugkWTuublPn5swFY2BKcA2THHezvEORPMgMVqEPxBKrKWAzb2QGXJ0WnucXifNZqZ921+8L55Iw/Em9qBBQGgGLcaW7P/FhfPCHI80Hy5cykasdwU7PkGkkx6M0+nHx8vj+MruH1EBl4VxsftfRMNLbmaR6uAyWWhp3YTVSS8scEOOyHkm42bcbc2UY9LXe2H6Rc2lctszWyGjvo7tPB13mzlsVN85HH/ddPxCIzg/JXH4AocMlnt4P7XbUjn9nRFmL3ZUI7p2hQMAoV/9SzHII8Boa7tI09+2M6KeFdSfFGzor/tcbrf8dXsNXeyKWdCZGfutkt25s2zrt2MrOrDXJANVQsEocS0fSxVorNnnn0Rlqo1kyFjqXX5LeaNFDiklh1afu6aPwz5tkjy7GsX/KS95uGVFoelz8IJqXVxsfWAJtTnSE+XXCYKE4ytwiF5NDzaSu+ALsKKvgWrzWxlVta72wk6TaPne1BEw39U3Al0GSxAVJcutOmtdlFCEx+7cE5AKazX2wSTL4lcdQTdgHRDYG1WTRHWgstUMV5SHhKBXf
 rEQDur+7
 cmJAQkO+lKmvWNrIM3AtufTsKAoSQ7eOQjVxqcjEvyrWFLCXvxvZqAp4Wi+7JPC30qfpxm4pkaZ8bXkl5M5xVLiLPvsaucWFU9Yag5e2alLOeNSx4vx9AsMB36C/jB3fdSVBNvvKd7pvsF/l7BUOTmWc2btB/bZuqWkDJ+WmTaHFx/JBZeeQ0f5EgGjPNjwPHqK6gF7gH/66uShUctZJbri9SuKRg1lc++kMvzcFvSJtpeehQNeHv+hA+yO7b1xhQwn1gpAlMixDIDZUkFqnptRIKB1fNt7OWKzhmBnW+SXvO7vWvGoy0XIB3XlCd+QpXVekLu3iVLtGm2VhuNUtIKDSI4Ihom3l1wUQsWQX/yVd09qwH3bM/juPI/Be9AWzvYSsSJ20MNvGnD7WL91bxQ+zHjBhxCa4v4LQWmLlNgdw/Tzhi/ezwqCIiliWG08fLo8FGE/6t04dSAu42dhjAonL065GGcTes7puzhic85snMP5eOWzGQvBcqTCVHJXoyVTLZDHNxhYihHOrzwgnMT923OABYuovkm3AzEDuiKpedWiS8BYCR4jErgQP/lzbKufz/PzgHop6paMInjW04rGw1gg+ccIfYEJDPMWTPTA3kWq9M1ykXvvYIvyb4ZCt9wbflQfnF/bsDklCRlIQMFKOGMpDeaGnf6tWkjznCfCzQkh5w6tCItiw7DvlPWtyjr5oC7ZMpQrQsl0797H9nVLm9/VFRoNyUgGFjJg9Suf3LgHk52p4R+vs084FmC+sW5xD8txmgJ5/5Ezc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:18:02PM +0800, Cheng-Yang Chou wrote:
> With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> emulated node on its physical node, while cpu_to_node() returns only
> one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
> eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
> for every CPU.
> 
> No real topology puts a CPU in more than one node, and code that walks
> N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> other nodes can never have an idle CPU even though N_CPU says they
> have CPUs.
> 
> Set a CPU only in the cpumask of its own node, the same as without
> emulation. The other emulated nodes on the same physical node become
> memory-only nodes. Also drop the code this leaves unused.
> 
> On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> is 0, while the interleave policy the rpi5 kernel sets still spreads
> memory over all eight nodes.
> 
> Suggested-by: Tejun Heo <tj@kernel.org>
> Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>

Hi Andrea and Mike, any thoughs on this patch?
I do think it's a real problem and can easily reproduce it on an RPi 5.

Thanks,
Cheng-Yang


> ---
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
> index a4b1732274fa..c69d301129d7 100644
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
> @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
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
> index 55f26b22bb0b..63f3ce5ef839 100644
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
> @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
>  
>  no_emu:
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
> base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> -- 
> 2.56.0
> 

-- 
Thanks,
Cheng-Yang

