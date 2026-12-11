Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BA6F606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wAMu085F
Received: by kanga.kvack.org (Postfix)
	id E99D06B05D6; Fri, 11 Dec 2026 14:14:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E70616B05D8; Fri, 11 Dec 2026 14:14:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB3146B05D9; Fri, 11 Dec 2026 14:14:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B78FC6B05D6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:14:47 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3563B809B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:47 +0000 (UTC)
X-FDA: 85532654214.29.31518AA
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	by imf15.hostedemail.com (Postfix) with ESMTP id E845EA0012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:44 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wAMu085F;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.199 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016485;
	b=AGUJ8EEwE5Tqvhh6P3uuCrsPP0DSWIPg+8nU9Rxb8hYbSY0fhrPIryVViHFT2zkj4YMPO3
	V+p8HWuU4Tc+zZwzUQ6uOjYZ5bk2NyYevaslG4mizvGS/m8RiFxLgRWRLVrGUwM1ivYOuk
	m8DGQO0EtLEvfAtrlLdUz8FCYNdRK4A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hdrj8TI/n6e+xKlotBkzmicjstgXTdaNalFd5H3o4R8=;
	b=pFJe7XcHFPgfwM+aj4IvIBLXr+Tbpg8OXgmU06Bp2q5ktm0BQAENuQsaALYE9MTG/dKG0F
	nzDdurs8Bo/p9YJK9B4Q7JpsHMp5wceapOwQux4q3TiWKsJhPFODIbWsDzq9kkEzwxT58f
	cOw3kdcLCQzyxKUzv+0ADZrjkmtQr5U=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wAMu085F;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.199 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=WFgWIg2XhId49X+cXOOgUHcJS0BjFTkd0IUmSkHd/AM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797016483; v=1; x=1797621283;
 b=wAMu085FKKWlZv9lUEMzBStuDdh20OrFawXEfSB66Wn2OWBESgEHhRao0gjzZVKZv4ssrQmR
 wK8PmQ8Gx4SHoNVOh8tM+j9Cs0NGCEvzt03ryNEmdqvBqnOs9WMogUs5hhDmPh2p3V9JJU8Ma3D
 mo1q0lEZ5SEaNh1SpEmQG5DM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 516a1f3ef9252357;
	Fri, 11 Dec 2026 19:14:42 +0000
X-Mizu-Trace-ID: 516a1f3ef9252357
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 11:14:37 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Konstantin Khorenko <khorenko@virtuozzo.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Dave Chinner <david@fromorbit.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, linux-mm@kvack.org, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v3 1/4] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
Message-ID: <axxB5I0k3I5cuibu@linux.dev>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-1-3681ba9901b2@virtuozzo.com>
 <sashiko-outbox-264268@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-264268@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E845EA0012
X-Stat-Signature: dgrr9t5b8qo5yjsz41ruciq5whi5c5gp
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797016484-515004
X-HE-Meta: U2FsdGVkX18FMIqC9ehCO6jWnk78cKeCmK4LapUw1X/KXXF0bx1YwdE23VnWDRA61z6Lb5FEQGgk8DW76uS+Mdnz+D54PUWYK74zQGkLUHi8tYZMEqtVDccVr7n8cab7sPtkgaWz/MSgMnK9gwXivRcfEuWZX5i95VrfvypR8X/RiNX6wjKOVlkvPzx5Ois09r8B8pp/fh8TMPJa05SFkByjJRDgQVLRNGN+UHajYmf9smebLhsSpkv2XDh4njpsSAJwcREbYbp/glgMi66UF3dV4Ehm+fOshNvzd0ZwjLBiym/+eiKJCZvqlld7n5aOfBJ+b+jaiFqpwNpyYMMw5wFRuXabbgKm+xFVArUmjealHsx8MnG/muEhAXCHPGM5mj2AXJFMHlpSJvnVo/o5GKrmIt51EhGDVTm5bG+drPOmeDQqV+JHc5U2p1xu5b5WADb1hqtuAhALLZpXYLP/NKyIWh31ck0FcDFKpzihnPLfnfCnOFTErX+H5GDmj6bVuHaAtC3SN+67Rz/wwWTYCGxNlZclfl48ImSlKOpF4xiaiFITS9oalit5UUoQFfFwE186elj/A91B1Mv65guz6XZFXqwSKJov8hgcnOxeNMjS0rcsx+lXPNllKiauvWfk8ypbgkKr/pJQyLDFIAM2CeOUPTERx4xdngrjh62t26d/Wl1y7808VHQEegfXCzw702a8NCp4WwO28eLzoKmDGGu6C5T6X17NmbuZ/gQORYqXUDcXKIcdMWKdeooT/CA9mhpgRET9LJi+CDa/bIKoWyyZpMu8UlzUdQVplB7ijwBf5ZD7QQu4Wgu5LbJ5IAiy2YYr0Vtau+pe3eFRuN/JfBqwWlUzzEOODT9/H7W1du39yc4GRuG3S/9GrdB8tvzmm+JCPenki6lIgDQAZlYo85TPUie0/m/6pXHv9Q5VvJUIXXviwFQhfZGi0cJ6J/FJv49vA407u0G75ai0hnv
 ciEHJf6A
 cvZMdF/QPem6xjp6iFgf5rlwxap06iSC8jlgLAyqH9eNquIbKYPMtS19Kftgw7xx/iK+VVKNshc6s2ywETCLHWZwP5fnyI70ppY5HDRs9yqswAtQtf/zjhrw46nVeGVl2AP0uNvZrmFAyIZkxQixz5VBt4ao9J20QO4PkXUGmW63cbsqF/b5aKP+XKmCVKhNFB0Cehc6GGXuDp+JdgHmhmFt7avcTh35OO59coRI2ELHgjPZRO3pMhG8u5uNY7gT5eindPrilZPplJYaB6OCrznuT7FUF6hQy2J9CmAz78g3w+GJfwUQRfKkSURbApHaD0oOK2GGbKrXQPo00HlDc6S1sklLeLLFDNMFmVndlRpHLBj1Ce74p3825TfsWI/xsisCvS3bWJQPhljHvNenuSzz+hSeO3vME4CUxaCiPc18cggE7fc2znvKMkSzfstPJvzt0A0n/fiO2SVNCY+3sZ5Q4cYa8mfKqJpdK2a17ePZf1iqFKlcDb2twqDne7Bw5X84F6f20Q3R9Tu8Ny2ut+u5VQmDuhA37gi9BuYTtOPW/f0jXPENAHFjkVliz622Ir43xjlQGv5EPtYfDvAWiXsyAxlwPVWf6eI7N4sLXPJCopFINmmrNHp8IaUf4957NTD9GL2cWNQWbAte02PIlXqxQBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 06:19:28PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: shrinker_units before objcg spills memcg_pn_read_mostly on
>   PREEMPT_RT
> --
> 
> commit aaa1bfb2ce070ffc610a85315402da799d0535d2
> Author: Konstantin Khorenko <khorenko@virtuozzo.com>
> 
> mm/shrinker: keep the per-memcg shrinker units in an xarray
> 
> This commit replaces the per-memcg, per-node shrinker_info pointer array
> with an embedded struct xarray in struct mem_cgroup_per_node, while still
> allocating shrinker units up front.
> 
> > diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> > index c0833d853da1d..1835c5ef63f31 100644
> > --- a/include/linux/memcontrol.h
> > +++ b/include/linux/memcontrol.h
> 
> [ ... ]
> 
> > @@ -83,14 +84,14 @@ struct mem_cgroup_reclaim_iter {
> >   * per-node information in memory controller.
> >   */
> >  struct mem_cgroup_per_node {
> > -	/* Set when the memcg is created, then only read. */
> > +	/* Set when the memcg is created, then mostly read. */
> >  	__cacheline_group_begin_aligned(memcg_pn_read_mostly);
> >  	struct mem_cgroup	*memcg;		/* Back pointer, we cannot */
> >  						/* use container_of	   */
> >  
> >  	struct lruvec_stats_percpu __percpu	*lruvec_stats_percpu;
> >  	struct lruvec_stats			*lruvec_stats;
> > -	struct shrinker_info __rcu	*shrinker_info;
> > +	struct xarray			shrinker_units;
> >  	struct obj_cgroup __rcu		*objcg;
> >  
> >  	__cacheline_group_end_aligned(memcg_pn_read_mostly);
> 
> [Severity: Low]
> Does placing shrinker_units before objcg spill memcg_pn_read_mostly onto
> a second cacheline on 64-bit CONFIG_PREEMPT_RT?

struct xarray contains a spinlock (mutex on RT) which is not read_mostly
anymore. This xarray is mostly accessed during reclaim, right? We should put in
some other cache block. Most probably not in memcg_pn_cold as many intel CPUs
prefetch that one with the read mostly cache block.

> 
> Under CONFIG_PREEMPT_RT, spinlock_t embeds the 32-byte struct rt_mutex_base,
> growing struct xarray to 48 bytes.  After the three 8-byte pointers,
> shrinker_units starts at offset 24 and pushes objcg to offset 72, doubling
> memcg_pn_read_mostly from 64 to 128 bytes per memcg per node.
> 
> Every folio charge reads pn->objcg via charge_memcg() ->
> __get_obj_cgroup_from_memcg() alongside __mod_memcg_lruvec_state() reading
> pn->lruvec_stats_percpu, so this adds an extra cacheline touch on the hot
> charge path.
> 
> Placing objcg before shrinker_units keeps all four hot pointers on the first
> cacheline, or moving shrinker_units into memcg_pn_cold keeps
> memcg_pn_read_mostly to a single 64-byte cacheline on CONFIG_PREEMPT_RT.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com?part=1
> 

