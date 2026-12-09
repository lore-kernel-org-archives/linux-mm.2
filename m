Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C0FD606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RDdF6Yc
Received: by kanga.kvack.org (Postfix)
	id 10FB76B05B1; Wed,  9 Dec 2026 09:58:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C15C6B05B3; Wed,  9 Dec 2026 09:58:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF1636B05E4; Wed,  9 Dec 2026 09:58:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C28A16B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:58:13 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B75001603FF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:58:12 +0000 (UTC)
X-FDA: 85524750024.03.C9BBD48
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf31.hostedemail.com (Postfix) with ESMTP id DAD662000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:58:10 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0RDdF6Yc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828291;
	b=Aw6TZVWjQkpJ4qqrtLKyKCfsjO3kt/jJ5lHj0Wf+XuWWVUQrqIj17MuyHAUQjYPkEUagN4
	axiqZOfODpM7DX/nYmblWKZ/ZAqxqpLAUEw0v763zJYdolVZ0YDLzDWqUQ2vXoNhl3Jb28
	KkVIm7rIkm25ybgQVolLZoR4ZDyURyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828291;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
	b=SsooUzPhBx/dNffNXjfjMcaQtXcsxFYRmfHOVg4347Vtaq0LOR2pdnpjQiMLZm/Ho1x1N3
	akqsKizEy15FlON25xANCUbNith0uUXYgll5oloXP1qh8L3n/YRdpFwtXtUSmK0ChszahD
	Ectpqs5ydU90Z1dPTfsmZDcMcCzwGNE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0RDdF6Yc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f07a960666so8214905ad.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 06:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796828290; x=1797433090; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
        b=0RDdF6YcSJ9M8o2fD8H/DJqhV4xWRwMb8eHj71njUKqWmBFQQcnxytEzSiE1SUeMKj
         3CWF4lzpCAB45IjrBnRSJ3g7mFVn4hjGLK8osNMhzIdzNULziwU4bN9dkzNM9jvd1n5c
         Od1GeRCH6qdGB0a7ssBZWRC4Hgr2GHoJYk4e1Og3FzbcVM4oGcHt7k3HGHqyg+zJ4yiE
         VTA1uHCgmbIDYWSVMIBcGuf8zZXNK4W8RJk+G20MnhQf0v1VoXhlP7v8W+e2QF1jIHMh
         tINp9j5u+V1OTJcpUnCuahEtTJDJ1bMYS5tZWTm1pvdnQ13Y6AbCfAntZODUDfVc57H4
         6U0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828290; x=1797433090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
        b=hco/wyTHHhzR3UJ2u4qOTbI+XbsbdP2/6zhAsHxDh19ntbIF1BX4ExGvKQpeEfKD26
         UtwswiV2+lP7xxBIeDn5gqP2BryC3d+JTSplUlRorCY1EmWCMYjquy6Nl08BrynsdhA1
         fVFDwm6KsBQGDCmVvbuVsUsssMfgsISXmZ1kiRsZpQ4YP4U1iEzfanZ6SmjrCo4GvWlN
         RQq00GBQI+7xtMt6SY2JDvPzVtbO4QNa1BiKejZcUUAXGfeIA158CrtKCzztFhXFPXDn
         emjyK8H3jerYp7hg73WkItv35LCU9hQdLXrDGPooPismYBm1dkBxLwvyLZD9L7emaoxl
         9ijQ==
X-Forwarded-Encrypted: i=1; AL+hErH/L8dN5kSVW48d07DtpnLZZl3Enf2IAgP+0aIGcTEn5wAp/OjhZfB6Et+kkENoJBv4mavc3PGFRg==@kvack.org
X-Gm-Message-State: AB4q+uGi6LTZHdRKtzYuyBMdlbUMz8O4PcT16x5hw9BPADPVBc8l018p
	NSDci3HYDFKoaHDVXcIxHrBRmMhlSHKnc8cSnhDP1FWGqIx9g88LH2Ow
X-Gm-Gg: AZFdTZf4v2C6U0Wx25gK5BRh7cqd1+GKDt6m0+qejVCq1geMVuyPDIBFry9aHIwN0Dm
	/n2LkfOhBXom+eOkpapTg3fM81vPeH4fjhbBDIaA21fUk7FRMebHecy8W0PLd9KT9bx48E1azC0
	T6z7lzQa1y6KpFW3r1MfmwN0/zQSOws/+zN9/8RSjzeXu4qSzW4JpXu6WLp+1KJSWx/mckHD2gl
	KCel/xJSPHEhZgmsu84sM1PncKjnpYwrK1IWIzFGhPOxkrjJenSo0zaSArC/fJlukz4F8hpiJki
	ykwVRL3Dq02gAPSd8Elx8ooghm8upPgLkm8ic6hDdYtCbDZtm3nZsbSvg7J5O5Nc4YMKUHaPuRz
	RuC4o080JHU9wcPEeBYljlKb9czFxKVr+NYu4nCK5cTrnGJzPqFLQjVzOAUqMEimRqAFGc1IgaY
	W94mBH/6b5NhF7vDuGu4SBJcgI4R3fDgqdoEw6WjOpECwmUUcciayRT/qEM3rYOxqTpDvHPaEdv
	RBiDMVmY8GmB2oRFes8iVr/BPZD7jVYvDpHVnn/Vy6qVyDNL6nNa+JocGcAA4LO7XSyV4N6xLp3
	tWkekBaCmJio9U5n2NMDJHTtvoaWm9Wggm/qadBD4VflE1uRHThiWU3TlHVI+0jdXgt/NlOPaSW
	weIOstv99xO2DKMnATzG5lub1xf3OUj/sAD4=
X-Received: by 2002:a17:902:d54a:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f42c42cb8fmr27715775ad.46.1796828289514;
        Wed, 09 Dec 2026 06:58:09 -0800 (PST)
Received: from cchengyang.duckdns.org (1-164-85-162.dynamic-ip.hinet.net. [1.164.85.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de304sm18167455ad.49.2026.12.09.06.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:08 -0800 (PST)
Date: Wed, 9 Dec 2026 22:58:02 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <20261209223202.G67ae@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axkk5aaTW5ciFR15@kernel.org>
X-Rspamd-Queue-Id: DAD662000F
X-Stat-Signature: pims13fz3rh7u9rqzun8kojkunnkjh8m
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796828290-152817
X-HE-Meta: U2FsdGVkX19ATHuPL27mtoZVZoAyXEFBokGxeU01AG70SuHA5T5ZTV/M/ClRtXY9tyoedv/dpKCj9OiJjZv3v6diB0KcHTgiRq9YIn4gWarzSKX1Ve7aGH5Ng0eW4lpMYYPn64/Jp2XzNcAUqRdeIof2eaQhubeeTpuoPMMEfBi4NdynFO4KgppimnaEOS333YuvIcRsyJ9TNZBjdcsrFLrtr0ECu9jZaaboxYBVZh+XLK4Qniv5ChmpPqMAX7NM2lzUzSE/HOKSxq2fp+6pb1zZ/wK6ebczF0n9a7OY6htuNs9ccbmlsEWKdZlYhhDiRzaRXSbY1QWJ/Dc6uoYnptsx9BfJoKjX5b/udbeSvZaO2MeitfDwEVW+xAQdwmCUyBb8JCPM87/8bfpWDFDwZf7xrMOsbfQdEG3jFRJ58epHCiD1PSObqGqiPVm0U+t4ap5rbsQ2LCtEuKZx3fcrz3W44Bt2Pw7MLnHWOp9nUv41SYwFsKRsdBQ1q6zPW7ZFEO0dU58iKWVzm/blMwaqEPyUaAS5MJ9Z9yK4kMYwH+gp4NoaJboJX95gqh/9DfAnRg3FAYLsl2rOG2WMa0LFJMxcvGqaPEqYlaHq7obGT54wsx8KXhNXdurqV90+xiHwjZTZAltRKgL08zYFy/a0oaXbUSPCFiJAQtIYDVlB/vNnndEldgQm1HGb0sgTtuU9ksdchyoYWx3uhFLwSjhZrN/0C9RHVqQZW3SLd52mg9yfQT0rXhaVK9WV5TtK7kt0Mi439NAZ5Ilsv+zexZaCMU1ObuVoU/5RJmaULvZ9YGqpJknGyIadOx0yi6rSHcPpkuDwYFkLagtruJ4+BVIbX6gc0I171rivEGo3Nt6uJHTwvFy4rtSRB6x8+EZY1E8L1qpryK/ubuBlryfdcU8odZEvlOEG+pPPXqgzaLKxc7advuM20Oa963cj0J6kkc2MqnmATJUAV3CBHBmOsza
 9bC3I//k
 Cv+q18mYxZoudinP0/CyO9q8C6/GrzOi0cqfA5z4fI9qEVLF7Y2EyaYDT6GF9xRQ00CLG0K8Cr3JY2G6+THkEPNLTCwBuNbpI9/tb6W6cXWECqkVfGpx+qao7d465atfmJRydfrNP/KzT1Pgy8bfDV4o7HuDDDe5lmv0LtYqxLFdsp/y9E5TnWfz9EqnCatDYLsB4pSthUGgL8hf9KBYj1byJ/DsQwRxpyTNJmOoopxyZ1nSkGAaFifVUXdM5kEwHn0rscq3k2MfBRE+6KOySakgeMNU2PXb6TMpQ2NNwZswZItsdY9wsOW2C2flsGIho5BXkI3gbQFxafvPisJDGWT+oAD15l8k0WFnWD9wPbnZPHFpPXZtglLZVrBEbkJROGugnZOCuW8/V9q5jPsa6tPwt0edT4CqQRd6/7+cDxxdvVqyyNZkqXWsMVBA33aYdk0uHc5JON9xVqs5vWETwGR6/wTsnouVIPYxX4ULCABS5zVoxQ30OvV5A5COI4qmuB0uaR7jWEKJgxeMAkkoNjcq38NGSDRL4wV1cfBJI1zjpa+lh7XObUEJoRjHat0f43wcenz71arWIRaYmlBTfmnHXOFWPUIKZyUzAPp7qBBtCOg+GWR43Yx0PlQ3+Imwd/VO5mjQFxbbYMVN+yB3yDQ+1Q86FNWruQlM/j0BrpSSjSOEqgVyiM/eM+1x3h6A2MD3jOQeikkqlqh/zDe6fri/q5fJd33wDEMaOG04g8xYUk4ilP+Pq2kS1AGRV4hLlhx/FY7shWNSpKzaW2y1AfJB2J9AXiFndpwZZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On Wed, Dec 09, 2026 at 11:52:37AM +0200, Mike Rapoport wrote:
> Hi Cheng-Yang,
> 
> On Sun, Dec 06, 2026 at 01:36:15PM +0800, Cheng-Yang Chou wrote:
> > On Tue, Dec 01, 2026 at 05:18:02PM +0800, Cheng-Yang Chou wrote:
> > > With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> > > emulated node on its physical node, while cpu_to_node() returns only
> > > one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
> > > eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
> > > for every CPU.
> > > 
> > > No real topology puts a CPU in more than one node, and code that walks
> > > N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> > > For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> > > other nodes can never have an idle CPU even though N_CPU says they
> > > have CPUs.
> > > 
> > > Set a CPU only in the cpumask of its own node, the same as without
> > > emulation. The other emulated nodes on the same physical node become
> > > memory-only nodes. Also drop the code this leaves unused.
> 
> This is a significant change to the behaviour of numa emulation.
> I don't see an actual problem with it and I like the diffstat, but it
> should be called out more explicitly in the changelog.

Will do in v3.

>  
> > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > memory over all eight nodes.
> > > 
> > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > 
> > Hi Andrea and Mike, any thoughs on this patch?
> > I do think it's a real problem and can easily reproduce it on an RPi 5.
> 
> fake-numa is a debug feature. Could be that the real problem is actually
> Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
>

I found this patch [0], which explains it right at the beginning:

  "Obvious question is why? Short answer - it can bring a significant
  performance uplift on Raspberry Pi 5."

So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
which the firmware passes as well.

[0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/

> > > ---
> > >  arch/x86/mm/numa.c         |  4 ---
> > >  include/asm-generic/numa.h |  4 ---
> > >  mm/arch_numa.c             | 26 ---------------
> > >  mm/numa_emulation.c        | 67 ++------------------------------------
> > >  4 files changed, 3 insertions(+), 98 deletions(-)
> > > 
> > > diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> > > index ced66e68a68e..55d0fe9cd0b2 100644
> > > --- a/arch/x86/mm/numa.c
> > > +++ b/arch/x86/mm/numa.c
> > > @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
> > >  
> > >  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > >  
> > > -# ifndef CONFIG_NUMA_EMU
> > >  void numa_add_cpu(unsigned int cpu)
> > >  {
> > >  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > >  }
> > > -# endif	/* !CONFIG_NUMA_EMU */
> > >  
> > >  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > >  
> > > @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > >  	return;
> > >  }
> > >  
> > > -# ifndef CONFIG_NUMA_EMU
> > >  static void numa_set_cpumask(int cpu, bool enable)
> > >  {
> > >  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> > > @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	numa_set_cpumask(cpu, false);
> > >  }
> > > -# endif	/* !CONFIG_NUMA_EMU */
> > >  
> > >  /*
> > >   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> > > diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> > > index e063d6487f66..f7397c158860 100644
> > > --- a/include/asm-generic/numa.h
> > > +++ b/include/asm-generic/numa.h
> > > @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
> > >  
> > >  #endif	/* CONFIG_NUMA */
> > >  
> > > -#ifdef CONFIG_NUMA_EMU
> > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> > > -#endif
> > > -
> > >  #endif	/* __ASM_GENERIC_NUMA_H */
> > > diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> > > index a4b1732274fa..c69d301129d7 100644
> > > --- a/mm/arch_numa.c
> > > +++ b/mm/arch_numa.c
> > > @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
> > >  
> > >  #endif
> > >  
> > > -#ifndef CONFIG_NUMA_EMU
> > >  static void numa_update_cpu(unsigned int cpu, bool remove)
> > >  {
> > >  	int nid = cpu_to_node(cpu);
> > > @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	numa_update_cpu(cpu, true);
> > >  }
> > > -#endif
> > >  
> > >  void numa_clear_node(unsigned int cpu)
> > >  {
> > > @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
> > >  {
> > >  	return memblock_start_of_DRAM() + SZ_4G;
> > >  }
> > > -
> > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > -{
> > > -	struct cpumask *mask;
> > > -
> > > -	if (node == NUMA_NO_NODE)
> > > -		return;
> > > -
> > > -	mask = node_to_cpumask_map[node];
> > > -	if (!cpumask_available(mask)) {
> > > -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> > > -		dump_stack();
> > > -		return;
> > > -	}
> > > -
> > > -	if (enable)
> > > -		cpumask_set_cpu(cpu, mask);
> > > -	else
> > > -		cpumask_clear_cpu(cpu, mask);
> > > -
> > > -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> > > -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> > > -		 cpu, node, cpumask_pr_args(mask));
> > > -}
> > >  #endif /* CONFIG_NUMA_EMU */
> > > diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> > > index 55f26b22bb0b..63f3ce5ef839 100644
> > > --- a/mm/numa_emulation.c
> > > +++ b/mm/numa_emulation.c
> > > @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
> > >   *   are mapped to physical nodes and match the actual distances.
> > >   *
> > >   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> > > - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> > > + *   nodes.
> > >   *
> > > - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> > > - * identity mapping and no other modification is made.
> > > + * If emulation is not enabled or fails, the NUMA configuration is left
> > > + * unchanged.
> > >   */
> > >  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > >  {
> > > @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > >  
> > >  no_emu:
> > >  	numa_nodes_parsed = physnode_mask;
> > > -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> > > -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> > > -		emu_nid_to_phys[i] = i;
> > >  }
> > > -
> > > -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > -void numa_add_cpu(unsigned int cpu)
> > > -{
> > > -	int physnid, nid;
> > > -
> > > -	nid = early_cpu_to_node(cpu);
> > > -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> > > -
> > > -	physnid = emu_nid_to_phys[nid];
> > > -
> > > -	/*
> > > -	 * Map the cpu to each emulated node that is allocated on the physical
> > > -	 * node of the cpu's apic id.
> > > -	 */
> > > -	for_each_online_node(nid)
> > > -		if (emu_nid_to_phys[nid] == physnid)
> > > -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> > > -}
> > > -
> > > -void numa_remove_cpu(unsigned int cpu)
> > > -{
> > > -	int i;
> > > -
> > > -	for_each_online_node(i)
> > > -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> > > -}
> > > -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > -static void numa_set_cpumask(unsigned int cpu, bool enable)
> > > -{
> > > -	int nid, physnid;
> > > -
> > > -	nid = early_cpu_to_node(cpu);
> > > -	if (nid == NUMA_NO_NODE) {
> > > -		/* early_cpu_to_node() already emits a warning and trace */
> > > -		return;
> > > -	}
> > > -
> > > -	physnid = emu_nid_to_phys[nid];
> > > -
> > > -	for_each_online_node(nid) {
> > > -		if (emu_nid_to_phys[nid] != physnid)
> > > -			continue;
> > > -
> > > -		debug_cpumask_set_cpu(cpu, nid, enable);
> > > -	}
> > > -}
> > > -
> > > -void numa_add_cpu(unsigned int cpu)
> > > -{
> > > -	numa_set_cpumask(cpu, true);
> > > -}
> > > -
> > > -void numa_remove_cpu(unsigned int cpu)
> > > -{
> > > -	numa_set_cpumask(cpu, false);
> > > -}
> > > -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > 
> > > base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> > > -- 
> > > 2.56.0
> > > 
> > 
> > -- 
> > Thanks,
> > Cheng-Yang
> 
> -- 
> Sincerely yours,
> Mike.

-- 
Cheers,
Cheng-Yang

