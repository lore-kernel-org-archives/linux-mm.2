Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC039606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiGKz+tm
Received: by kanga.kvack.org (Postfix)
	id B80C36B083C; Thu, 10 Dec 2026 08:22:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0AB16B083D; Thu, 10 Dec 2026 08:22:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AC0B6B083E; Thu, 10 Dec 2026 08:22:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2F6006B083C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:22:45 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B484580711
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:22:44 +0000 (UTC)
X-FDA: 85528138248.27.147CD08
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf06.hostedemail.com (Postfix) with ESMTP id DEEF418000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:22:42 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xiGKz+tm;
	spf=pass (imf06.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796908963;
	b=uy/YhMLw2M/mk3dfIcDVHN4C0Y9BPqPwL34Yv1vZcKM7h2qY2sSiPIbxQsJL6NyPWJkv07
	2MtYRA1gKSoTXqeVhVo4WNJNA56nNcQc2tKfVwaFiORwLLQUy3GKzji6/GpGlLcJ7K0j4F
	YdfyHJlw/+Wb6/XnRSN70y4dQJJlH3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796908963;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
	b=xZF3/D6xDWGr3OsrCd/5abOH/++C924rqI/tkwDTfdf+2ASxIqg6eBbC7+iSY0HshH9jmr
	xZqxqCgi0L6vK4XclKmi/NkK+gtfpQlD6W+C+t2VlTwCaYn9SOOsOWH0w5dwe0A8oUFg4/
	AZw1phitBg7F1j+ColkAxlb+60Vtibw=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xiGKz+tm;
	spf=pass (imf06.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.179 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so583002a12.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908962; x=1797513762; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
        b=xiGKz+tmiijI6fc1clqE9w+i47OSEuSHuJzkvjMwbFl4Baq8w/92XtLeMmDh8O5G32
         1SntYJQYVTe2evT/uNE7nTWWnBS4E5b1A6hJMjWRmcRSTsgkl/XV4vw4WfLJOIVFpU4e
         0AKn3OHNuEObUyMNi6UA3jgoU8v3BERBTqIZuSn6zE7yAUko4YjPiPrKlVQJAGwif4WT
         A2RlQ2lIC9HmwVFg7YDOKXdKtkWG4JEXCKZi0q95dYrv6xKrsYrI2IljGGhwVZrp8qrL
         /RGetEn5J6XaHMNCKSmtJHfP7cBXo212vMx6Rao6XIRTmEomaWMKifxE0I6Hh1b94D/f
         Qf5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908962; x=1797513762;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
        b=IFUmnK34mGWx2w54tJ/k7/vae8nHhk+E+rUOVfpZg+54ePWBdOZ4VYu3+tp8B/yuSI
         PCeLvf/wIurSdIw19/zFNbfOnVo3xGj9orwBnGRLcVYATECKE9KCJXmHR9gxttQbsrsa
         z6OFwGvgNTQsXtMsIJkBh1FJ35OpFjBhaY/JXp94ukTXTLkGWlqlHT5BrTtyVKSl4TOD
         lwD5fYJgoiM3sd8Ygm1E3wY2MUui5doc9MIuXAdF1s4L3OO9d1XuSP6F4+aimQTSiKFA
         IJMBAWJY1PpAVBg0Ok3brhOQ2NZJA8drowqVNz6wm4AEtnPLidOVSi2/CRQDgIr09Yqa
         +u4g==
X-Forwarded-Encrypted: i=1; AL+hErHGaOkzO6JY2xhshMwOiz77LWEb8JbaXF02RTV0CUGNQIIK7la505bRd0UUVeha2LP3o6OgzAZjRw==@kvack.org
X-Gm-Message-State: APuU4Z/bcMhCwtVTEvcuYxZ1Y5fkTyzxjU4Vw+Ukp/Jcczsb0vfcTi5Y
	2h5b0s/Zra5vAUC2yG/PK7UUZ1mp9+AUnW7K4eNUr/JCb2Yvn0qw4/NJ
X-Gm-Gg: AZFdTZeDMiboi6s3Eqn/jaU4ltSNkvzGfc1QWaEDxgGmtqUYmW7JlPRgTFQy2cA+DkS
	+oqczpswDpP8NaZ2nYz+v3nyom27pSgDt9H3wXN2ymINQtnDY/cvy6wNKa/z6Y9jPvEFTU3XNLr
	m8qoi23S/ZiXEFuVJ+QounwZAinQvLcUZuVZPcLrJK/CNdBvEJc4A91eHdKqaBmbyI2nZ5C0nmY
	U0lxANS2qLbhRnjf0AMRQ689508nJaeMY2IsFzMR/m5eZ2Soh7+8NnQ69da9QG1isp5h90n1ILK
	yQsDv3gwoH86eWyPkpInc67sT9AwGPp09q8FegMCKSv3BSY/JRuYHQKzTrPDB+xyDPV8HfVve4x
	Iser0qUa4Cw6J0nAEnb7CXlkAeijS75CWLoYP08m3jvUT/5VxXdQBZLw+f2LAXDLr8bDiaP8sfN
	gomVmsly5XoQSWUOH7/T9xQ3L/vKndl+HGRTP8Giw4pKeGZ0iC8BG7tig/m6Ofw+GwO/Riec3bB
	0zPz53KCye3T6uuWlrDeDsruIPNoB/Vr84uq0Fb1Wi55ULBUyo8hL5clLICldloBlxqDmfFQTDp
	Ytfs///cNBonTa1GmF6f5DcrvBFg005bRciQ6EJ8Vhnemxgfp1LCeVSW+C7VS43Y40qiPWQyXyF
	eLL3pEdYERF0tk6Z4gTrH8K9l949OTMMIWPNiOXaksw==
X-Received: by 2002:a05:6a20:d705:b0:3fb:2d3e:e61a with SMTP id adf61e73a8af0-41c5b9d3e84mr6196506637.30.1796908961346;
        Thu, 10 Dec 2026 05:22:41 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e81c0sm3562609a12.6.2026.12.10.05.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:40 -0800 (PST)
Date: Thu, 10 Dec 2026 21:22:22 +0800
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
Message-ID: <20261210211534.Gef6a@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axmD238pr7JcIMb9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axmD238pr7JcIMb9@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DEEF418000E
X-Rspam-User:
X-Stat-Signature: coj7ixsnczk7ykacyodtxu7hggnqn3wf
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796908962-512649
X-HE-Meta: U2FsdGVkX19fqmSMlOVw2ufjOxpBRVKlOICCsI5OE9Y2zqb392qvmFQevImWDEIIrD5XVBowSi4NVLDKYSlPEO+q9hF5ARkcEBynFJ7AjerKAd6KJ37UpPGREJiMs5yOgWXElsfJ8WrsnD1gznzWNJH4Jn0qlEmi+L5HV3m84W1ZiEZNrKCG6gupgV8JmSYz39W4SZCZiEH/Jvl9APeCr7gD+3VpqsWxDaSxXi1hWAlFskMq7+FgQWNpajONFG1eK4tkitayRQUZts4/MyMgKoVCB+4VST0YDXZsaeKSk/FXt6Ztj+My1Vu2JnHMTfruhYcVlG2HHB8Rq8X4XZ5FP0lE+v3X+MrIqaIQ/rMDgUu/d9NBcxHMlKgheW74/4dX6+WGfBH2MdGVMM2Dockxj0MPakT62yLWo/zpWVyMmF4Y13VSbLThtCkLHDRU9XYwtp+u9ME5xiAcp8Ee3qCKW37sWwIOJvK6PzC85EFImNeKggidwMn2K2+NZikCyA2+HgQgMkfOZ53yjGkV/VENAVwKDED7jmeUJ+U2vBswAZRKK3FhsEoab7I6dyTcECV6I91iCAmEz5/5dQ0/IeaE1JZysTkUPuyl/WNbBoXpcIRVZAyI8XBTIdYEiPHRKuPkVtaNtA7MEiSNYRI0uZf4/Yp3AdHwPEjy8nZeebQ0xqnMovCDIySG2sp9ALduV90tJXc1SVfnaj8ZH/+vm3JmOBc8fFYs/fsyggaIE24RwKvQBcyKhBX0d6lc99bXDOxw1+N6jp/Uckz146Ldd8mMqlDmJ4zENPYXbpd7aYF2aiu6i+VnzmhuoJSBgb4ykGNvhjKIbV/9iYKOjTvxGeklBSMHFyXN4LmTNjSchlXbc4R6AMj5fLwYScfeEvX0sZq7/4S+EqqE0PFu2b6XeZoceAuTyxxSq7GX+IKQvh+z3vusDDxGxhLGKlEd4/gYAVmU4fNNA916VTC1zwKvvuL
 Y0YBBSPA
 mDtFnLdu7xZyeRNKE6qzeaaEDry0A6mytky2UxeNzbodRefUKB15ov/TfHo6VxZb4uhCCyswrxHW9wUDhkFJSCEv+NbILH3tit4DWe1eKvyzmeL3SzjUJq/DO5pP/zBCNNEngFpdWZSmbAc0KmCwgC1Gk56/IkAFR2VuQH9CO8BgxiQn+0EqFDO3J2FFcThxgCmQ/Xo+T2Dsf5g10R/hl5qshzHbVFHbWj7sqEaQBBerzGTvD748zX+0IWZCs9WY/OKnbauIMFRdGd1z7DsCGFtSRAWNz/hN57Lj/7mw/zrP3TMHPS5DjEMwJpLjWfpjDkMixb1LaZwrGwqLHG/kDmOohJhObWoXJJGXpzMFvTdwfYV9iL30kzJ4egYE1CqW98JHJyAdGjE0+QVerRnGd7Y56csnkZUuJaOL95V/ATiOJJ/KKw/KSgs87jzbLaCq2Ozm1fWd+eLyU/TKk855FySdJmUCW7wBdBLTADHRZlsGmeQPwAE0qWt/x9eeU9D+mAK3/qacGZBzJi3QE/TJDk+1SAXKY3j+932XlYStheqGPu1AgOQ+vLfahf8pd5JCcypts+IVCCh6+hB6Zfn/+r2Mdjtnk03Tn3oDtMdEvBM+5MaOCWq+ZM5nilKqxLgUsfUv/8z1+OEE/DrBldc1oipHTF4K2Kk981oWIBrO4YIqeTcRZ6AQ37/sVZe7LuUezj7oDzXNXYHMmEsqp3xSntRE3PVCpn9mMFO3g0BpCDS8vcPLRpDPzlehOBIvk3nYQBwB+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On Wed, Dec 09, 2026 at 06:37:47PM +0200, Mike Rapoport wrote:
[...]
> > > > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > > > memory over all eight nodes.
> > > > > 
> > > > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > > > 
> > > > Hi Andrea and Mike, any thoughs on this patch?
> > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > 
> > > fake-numa is a debug feature. Could be that the real problem is actually
> > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > >
> > 
> > I found this patch [0], which explains it right at the beginning:
> > 
> >   "Obvious question is why? Short answer - it can bring a significant
> >   performance uplift on Raspberry Pi 5."
> > 
> > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > which the firmware passes as well.
> > 
> > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> 
> Greg's question for that remained unanswered:
> 
>   Why not just properly describe the numa topology in your bootloader or
>   device tree and not need any such "fake" stuff at all?
> 
> [1] https://lore.kernel.org/all/2024062627-curler-unlucky-51e0@gregkh/
>  

Well, idk either :(. From that thread, it looks like Tvrtko's series [0]
was replaced by your numa_memblks series, which added fake NUMA to arm64,
and nobody really answered Greg's question. Is that right?

Thanks.

> > > > > ---
> > > > >  arch/x86/mm/numa.c         |  4 ---
> > > > >  include/asm-generic/numa.h |  4 ---
> > > > >  mm/arch_numa.c             | 26 ---------------
> > > > >  mm/numa_emulation.c        | 67 ++------------------------------------
> > > > >  4 files changed, 3 insertions(+), 98 deletions(-)
> > > > > 
> > > > > diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> > > > > index ced66e68a68e..55d0fe9cd0b2 100644
> > > > > --- a/arch/x86/mm/numa.c
> > > > > +++ b/arch/x86/mm/numa.c
> > > > > @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
> > > > >  
> > > > >  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > > >  
> > > > > -# ifndef CONFIG_NUMA_EMU
> > > > >  void numa_add_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > > > @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > > >  }
> > > > > -# endif	/* !CONFIG_NUMA_EMU */
> > > > >  
> > > > >  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > >  
> > > > > @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > > >  	return;
> > > > >  }
> > > > >  
> > > > > -# ifndef CONFIG_NUMA_EMU
> > > > >  static void numa_set_cpumask(int cpu, bool enable)
> > > > >  {
> > > > >  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> > > > > @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	numa_set_cpumask(cpu, false);
> > > > >  }
> > > > > -# endif	/* !CONFIG_NUMA_EMU */
> > > > >  
> > > > >  /*
> > > > >   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> > > > > diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> > > > > index e063d6487f66..f7397c158860 100644
> > > > > --- a/include/asm-generic/numa.h
> > > > > +++ b/include/asm-generic/numa.h
> > > > > @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
> > > > >  
> > > > >  #endif	/* CONFIG_NUMA */
> > > > >  
> > > > > -#ifdef CONFIG_NUMA_EMU
> > > > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> > > > > -#endif
> > > > > -
> > > > >  #endif	/* __ASM_GENERIC_NUMA_H */
> > > > > diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> > > > > index a4b1732274fa..c69d301129d7 100644
> > > > > --- a/mm/arch_numa.c
> > > > > +++ b/mm/arch_numa.c
> > > > > @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
> > > > >  
> > > > >  #endif
> > > > >  
> > > > > -#ifndef CONFIG_NUMA_EMU
> > > > >  static void numa_update_cpu(unsigned int cpu, bool remove)
> > > > >  {
> > > > >  	int nid = cpu_to_node(cpu);
> > > > > @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	numa_update_cpu(cpu, true);
> > > > >  }
> > > > > -#endif
> > > > >  
> > > > >  void numa_clear_node(unsigned int cpu)
> > > > >  {
> > > > > @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
> > > > >  {
> > > > >  	return memblock_start_of_DRAM() + SZ_4G;
> > > > >  }
> > > > > -
> > > > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > > > -{
> > > > > -	struct cpumask *mask;
> > > > > -
> > > > > -	if (node == NUMA_NO_NODE)
> > > > > -		return;
> > > > > -
> > > > > -	mask = node_to_cpumask_map[node];
> > > > > -	if (!cpumask_available(mask)) {
> > > > > -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> > > > > -		dump_stack();
> > > > > -		return;
> > > > > -	}
> > > > > -
> > > > > -	if (enable)
> > > > > -		cpumask_set_cpu(cpu, mask);
> > > > > -	else
> > > > > -		cpumask_clear_cpu(cpu, mask);
> > > > > -
> > > > > -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> > > > > -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> > > > > -		 cpu, node, cpumask_pr_args(mask));
> > > > > -}
> > > > >  #endif /* CONFIG_NUMA_EMU */
> > > > > diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> > > > > index 55f26b22bb0b..63f3ce5ef839 100644
> > > > > --- a/mm/numa_emulation.c
> > > > > +++ b/mm/numa_emulation.c
> > > > > @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
> > > > >   *   are mapped to physical nodes and match the actual distances.
> > > > >   *
> > > > >   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> > > > > - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> > > > > + *   nodes.
> > > > >   *
> > > > > - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> > > > > - * identity mapping and no other modification is made.
> > > > > + * If emulation is not enabled or fails, the NUMA configuration is left
> > > > > + * unchanged.
> > > > >   */
> > > > >  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > > > >  {
> > > > > @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > > > >  
> > > > >  no_emu:
> > > > >  	numa_nodes_parsed = physnode_mask;
> > > > > -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> > > > > -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> > > > > -		emu_nid_to_phys[i] = i;
> > > > >  }
> > > > > -
> > > > > -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > > > -void numa_add_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	int physnid, nid;
> > > > > -
> > > > > -	nid = early_cpu_to_node(cpu);
> > > > > -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> > > > > -
> > > > > -	physnid = emu_nid_to_phys[nid];
> > > > > -
> > > > > -	/*
> > > > > -	 * Map the cpu to each emulated node that is allocated on the physical
> > > > > -	 * node of the cpu's apic id.
> > > > > -	 */
> > > > > -	for_each_online_node(nid)
> > > > > -		if (emu_nid_to_phys[nid] == physnid)
> > > > > -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> > > > > -}
> > > > > -
> > > > > -void numa_remove_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	int i;
> > > > > -
> > > > > -	for_each_online_node(i)
> > > > > -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> > > > > -}
> > > > > -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > > -static void numa_set_cpumask(unsigned int cpu, bool enable)
> > > > > -{
> > > > > -	int nid, physnid;
> > > > > -
> > > > > -	nid = early_cpu_to_node(cpu);
> > > > > -	if (nid == NUMA_NO_NODE) {
> > > > > -		/* early_cpu_to_node() already emits a warning and trace */
> > > > > -		return;
> > > > > -	}
> > > > > -
> > > > > -	physnid = emu_nid_to_phys[nid];
> > > > > -
> > > > > -	for_each_online_node(nid) {
> > > > > -		if (emu_nid_to_phys[nid] != physnid)
> > > > > -			continue;
> > > > > -
> > > > > -		debug_cpumask_set_cpu(cpu, nid, enable);
> > > > > -	}
> > > > > -}
> > > > > -
> > > > > -void numa_add_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	numa_set_cpumask(cpu, true);
> > > > > -}
> > > > > -
> > > > > -void numa_remove_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	numa_set_cpumask(cpu, false);
> > > > > -}
> > > > > -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > > 
> > > > > base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> > > > > -- 
> > > > > 2.56.0
> > > > > 
> > > > 
> > > > -- 
> > > > Thanks,
> > > > Cheng-Yang
> > > 
> > > -- 
> > > Sincerely yours,
> > > Mike.
> > 
> > -- 
> > Cheers,
> > Cheng-Yang
> 
> -- 
> Sincerely yours,
> Mike.

-- 
Cheers,
Cheng-Yang

