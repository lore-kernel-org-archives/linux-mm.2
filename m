Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92927606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 20:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nNxrz1ta
Received: by kanga.kvack.org (Postfix)
	id 439416B05B2; Sat, 19 Dec 2026 15:48:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E9A46B05B3; Sat, 19 Dec 2026 15:48:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D83F6B05B4; Sat, 19 Dec 2026 15:48:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 099756B05B2
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 15:48:07 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 798B9160DC5
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 20:48:06 +0000 (UTC)
X-FDA: 85561919772.10.80889A4
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by imf08.hostedemail.com (Postfix) with ESMTP id A54AF16000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 20:48:04 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nNxrz1ta;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3g-0mawcKCFoOADD6E38GG8D6.4GEDAFMP-EECN24C.GJ8@flex--willemb.bounces.google.com designates 209.85.222.198 as permitted sender) smtp.mailfrom=3g-0mawcKCFoOADD6E38GG8D6.4GEDAFMP-EECN24C.GJ8@flex--willemb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797713284;
	b=kr4nxyJIp/mlBu9C3YFM0/ydLNu8kdMhKxYTmYrp8ImTX2Wclg6o/s7eS+N0ZTGVpVw9sn
	fSV/XAY1CK5+IgEHyxKSbvnuDoHNLahoq120/EzyuDVC9/bpwBmDk5QXbA09peTbJEHe5F
	S+iFBSYKRMKl6zl0b74E+K+56P/H/0o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797713284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dn8Ukgz6H6BtfsqUYOqkQ5jRwBwXguE8+qSo+0ABQi0=;
	b=Bpnm4nKmLsjRCAkgTwxYbkz6+22oNCByYi/1WXIMs1G8jCP4AdJU1cXPfcxX7a1YtrN/pv
	MPFa2jV1+hvexMr/tY4Ccu9IAtr6T8c/JRgJjVkDobOdueahE8NOJF8CNzgxXH7H8EQbF7
	ywjemVc8JvGwtQhUk4m88y/mYW+7MGY=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nNxrz1ta;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3g-0mawcKCFoOADD6E38GG8D6.4GEDAFMP-EECN24C.GJ8@flex--willemb.bounces.google.com designates 209.85.222.198 as permitted sender) smtp.mailfrom=3g-0mawcKCFoOADD6E38GG8D6.4GEDAFMP-EECN24C.GJ8@flex--willemb.bounces.google.com
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso569595085a.1
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797713284; x=1798318084; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dn8Ukgz6H6BtfsqUYOqkQ5jRwBwXguE8+qSo+0ABQi0=;
        b=nNxrz1taPNMMGRH0IXH3wxpk8/8HY9UGNhqkVMmldmSGboB4ZmGuXz9yt6FmH5UAX4
         Ps2uhnXT/4qSYKVOECJZJnATc+u13dZDher4k9wFte1zZaHIQJNgYa3I7qkG/rYUhEdi
         gvBTJyxqSIiU+BvQYstHRMsMInQAeW0vJBMsG/Cvy9DAEFgt9NuUz1bhAyiEZQTCX/Hb
         c6uSPRJDPcxObputf/XmrWuXksBZcKt0qMcrwqL6mWApChB2HCU/m1QS3wHym0Fa7WCG
         V4CeKFPDQ8LxOcy4F3+ldhS+k7o/e+kauyZ6NZ6vT/jA9PUaCKQRSq9yHlqZb4et9SIh
         2fgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713284; x=1798318084;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dn8Ukgz6H6BtfsqUYOqkQ5jRwBwXguE8+qSo+0ABQi0=;
        b=eORqT3FjT6wH7KIHVcIB/iGiznNlh543JNDi9A7IQRgXUlthIEJepqlUgwkSDG2jsE
         Ftt2AX7EpC/886UPLV48R19heLOdn/oa0Bj7sAkAMBVSU5acyDwqujxTJO3MraXqinbF
         ZEQGafrFSdlgyL8hylfNxxi5Ga9W9gJdiemqsUzKhnGtMDvyl8NDlKdqTZpDtsJ1/Wfx
         Hv+9kCWEXkDUigJs8ewFYNeLNn2HzE58YaADJtcflMtOSKW5uTMuEPfl9iOK7ftov09h
         s/92YLj1KapTYcrJ/dn7sdFVTA4WVM3bgmUbZKeQjfZhFRb85HnN3Mk1nXnDVrSoI1sN
         WWfw==
X-Forwarded-Encrypted: i=1; AL+hErHvKh4QoIAsUkiw/9AgxBNfCRP516l9lamWDR9/O0pRPXPFtMpff2hTqZxxtHuPOuS5eCMxY+WocA==@kvack.org
X-Gm-Message-State: AB4q+uHt4GAZd7MgXnmcgt943ndj9+9rrJBREhs2cDE+VJJMQgPZUW7p
	WBIxFNsylgXhzBwsWi/44uu5g2c1fomiJJ36OClNBaCOqPu1umGpPR7D+WzE+59DKvHB6VhVC0l
	NU6u1Fqxp6w==
X-Received: from qkip16.prod.google.com ([2002:a05:620a:22f0:b0:94b:5166:8327])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:6301:20b0:93c:6534:d04d
 with SMTP id af79cd13be357-951ddbabed6mr326274585a.35.1797713283460; Sat, 19
 Dec 2026 12:48:03 -0800 (PST)
Date: Sat, 19 Dec 2026 15:48:02 -0500
In-Reply-To: <179746647810.3147.4254481929577127743@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261213081138.2237272-1-flashhhhha@gmail.com> <179746647810.3147.4254481929577127743@kernel.org>
Message-ID: <willemb.256c4de5afa9@google.com>
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the
 netns memory cgroup
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, flashhhhha@gmail.com
Cc: edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	davem@davemloft.net, dsahern@kernel.org, idosch@nvidia.com, 
	willemb@google.com, horms@kernel.org, fw@strlen.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	muchun.song@linux.dev, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A54AF16000E
X-Stat-Signature: 9bqmtikp7jt1c3yshy74pyxmiakudm9b
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797713284-568557
X-HE-Meta: U2FsdGVkX19d/uUsCS0anUjWoHUNtqPF1V2s6GSxIU/YcVRH3u+V0f4Lc9AfiHQ5424WARRmILUYUz2RreF/EtHJVxuIMg602E8ibZk+te8PGAR+aT0TkFIiXDDpf7vORYocDlhjWR6bocIGBFWDSerg4aKHTzzg3z/FrqeejUbDsZnlL5G6Pi3oEVjL78mXkct/yF85JHrpl6td+2VvwuwnG2RUJoT+FhnyNTL6xbH9HbwwcDoppj5vUdRKJQST2e0lsxj+JFAGQliPawKdjCY4a6ck3HFWPQqecwjT7QbGKrlJFK/fod6fdCV3Aa6cgBbZbvObhVqZewqO2EU6UsonmwoZXf64eqzeSzXGsm9v2tredQiORUhUjrrlHDL9DzinX6FzOuYe57hBz0W3154ITq/2BtHQf6PSXnnhWl+pIAN0WoDQK3cymiR4MHdcgYWTaCE2SaC+zX5c2vdoMPdecdv6bpCC8nZrL8kgQyRZLfyuYTPurs0d6k8UYGF1Q1TQsCa9TgNQzQggh61SPcwy2LzAwyrHe6XIz0XShfHrvezMRE0oqWyPD4E7UwxBBokHK4Dd1ZDhRuQYz15+MrKe+wGUPVOYd0MQCf6+hBtWX1lR5yVFdhIqc8OxjHUv3HFm2rVgLRpJrVl/D4qC4Cu7/wDAQQy2RhjO+XRSf0PR4m3VtC1gaqQKcdHrcQolypKaLNgobzj9WKOHgNvAvMNdl9kAnfuEWwIDSgct5sz3zP6X039bcRKqLZEXLovVTmeJTta6MaY6aQU6ltzltGrKpI6199wTuawo+Sd7zUB4qgi87JmoeHFM05GwLHapkfXtxJP8KAj/C30LOZKKUZKHH1hvhpyq/nDF7ddKHP43RiXEq1WjRp7FNAgoyfB8TgZ66mBz0CFkxYA0XuFibm5bmvmpKQepxHui/eFHQsHjaTa1IE2OsxKqlNJtxBevsGvAwgv9LRsU2kDTR6U
 BwNSJgQy
 +Mu/c+11J2V1ywhCtNQCnjd+oFJD/v9PLaHYMxCvz9WyY+NmQJxliFOxi0fW5u9bZXOqQlyEf8cJXXN9ZRX1O7kq2lgrpjuv+lVC/Lux1BG28Ki9tUGIYFrCAatU125q0Aj7jAkaSwpiHsCz2H/Ug1EXKhPw/6TAkd9zS+dgfVOERnhJL8igazJqu0kxeRjnbbIoRDdwG4e0Q56IJQ04qXN8NAQ+iSgv0iJw6FW8l30Xy1N750lBv5U0X9WMnMm653GEUDKc3kji8Uz2ymX00Ku1wYhKy68Md8A3+GWGWKd0RlVR4PIK+tdZnVflApBz0bJDUbhFoJA3JApKd6EMz9hr/KtuJm15etC3Vx9hdhlFEz+TIMZIdWdr51+EZ8kdYwPZO6snz+5wIijTYBwlLv2uNdMKbFgPclCSnaNcavRr+05zIvVo878qmiH13GtDHf6th8hEZD+umb+XpuWaRWLjTRjuGw+elJmj5Yj5Um3OSYMgaLenXwwM1M/0wJOV32yXHiQhQyZhE/WEix/l3d35BeBaGUBLcNxshVwpXYimPTafrEl0nlqg+X4qbxw57ryRtbaQ2NMMElYEfSkq8Ns2rGlG0kcNa/P9BuR4fzW8W4zsJX8k0zuX5QelR7BYFF+oECUh9l6XXzz5nzm4rP3Z1HQ3PsW7oa8Hy53L8dyPqIc9qjL01mMR2VLhA35P2X7kYleouZ3dfMDsz2HSB3u3fG20NRupJlwN80C9/32Ne18rYZ30+nBeRiL5tYKQM6Y7FaeXBVgz43svMdjpBTBSUbgJEEBM7gohN5ezd9rI2SJoXWslJ4woUCX8vWTBkghnXe3tNCjuhFoJ6BZqROQZMcRW6WtUiHS51AkQa7vo5coKCuKnnThIlB59LzzlW7bzxgAfyUiqKpVpz+3M4n896fASGSypqweqmZuydpKRuJUh+Ry/3A1G+ME1QoNQYXzFogqE8xc2AK9MKzJQR36OC2zBR
 MUoU31oo
 6yGnjEmUAUfkFYbAv+Zqv1DsmZe8h1NKYS8ZUI5Fm90=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] Legitimate fragmented traffic can be dropped when the netns
>   memcg is at memory.max only because of reclaimable page cache.
> - [Medium] Any host that can send packets to a netns, including remote
>   hosts, can now put unreclaimable memory into a memcg that does not=E2=
=80=A6
> - [Low] Drops caused by the new memcg limit are indistinguishable from
>   malformed-datagram failures.
>=20
> --
>=20
> inet: frags: charge reassembly queues to the netns memory cgroup
>=20
> This patch charges the memory held by IP fragment reassembly queues
> (fqdir->mem) to the memory cgroup of struct net, and keeps an obj_cgroup
> reference in the fqdir. New queues and queued fragments are charged with
> GFP_NOWAIT and dropped when the charge fails. Memory added during
> reassembly is force charged with GFP_ATOMIC.
>=20
> > diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> > index f809ba8b5f7d2..cd1a25abcd4fc 100644
> > --- a/net/ipv4/inet_fragment.c
> > +++ b/net/ipv4/inet_fragment.c
>=20
> [ ... ]
>=20
> > @@ -102,6 +104,84 @@ const u8 ip_frag_ecn_table[16] =3D {
> >  };
> >  EXPORT_SYMBOL(ip_frag_ecn_table);
> > =20
> > +#ifdef CONFIG_MEMCG
> > +/* Queued fragments are orphaned, and might have been sent by someone =
else.
> > + * Charge the memory of the queues of a netns to the memory cgroup whi=
ch
> > + * struct net is charged to, i.e. the one of the task which created th=
e
> > + * netns, so that raising the per netns limits does not let the netns =
use
> > + * memory outside of this cgroup. Do not use the current task: fqdir_i=
nit()
> > + * also runs when a module registers its pernet operations, for all th=
e
> > + * existing netns, in the context of the task loading the module.
> > + */
> > +static void fqdir_memcg_init(struct fqdir *fqdir)
> > +{
> > +	struct obj_cgroup *objcg =3D NULL;
> > +	struct mem_cgroup *memcg, *old;
> > +
> > +	if (!memcg_kmem_online() || net_eq(fqdir->net, &init_net))
> > +		return;
> > +
> > +	rcu_read_lock();
> > +	memcg =3D mem_cgroup_from_virt(fqdir->net);
>=20
> [Severity: Medium]
> Can remote senders now put unreclaimable memory into a cgroup that has
> nothing to do with them?
>=20
> struct net comes from net_cachep, which net_ns_init() creates with
> SLAB_ACCOUNT. That means this lookup returns the cgroup of whichever task
> created the netns:
>=20
> net/core/net_namespace.c:net_ns_init() {
>     ...
> 	net_cachep =3D kmem_cache_create("net_namespace", sizeof(struct net),
> 					SMP_CACHE_BYTES,
> 					SLAB_PANIC|SLAB_ACCOUNT, NULL);
>     ...
> }
>=20
> Every queue created in inet_frag_alloc() and every fragment linked in
> inet_frag_queue_insert() is then charged to that objcg. Both happen only
> because packets were received. The only bounds are fqdir->high_thresh
> (4 MiB per fqdir by default, unbounded if the userns owner raises it) and
> a reassembly timeout that the sender can keep refreshing.
>=20
> In the usual case, a flood of incomplete fragments can hold up to the sum
> of high_thresh over ipv4, ipv6 and nf_conntrack ipv6 inside the
> container's budget. This memory has no shrinker. The container's own
> GFP_KERNEL allocations then have to reclaim other memory or hit memcg OOM=
.
>=20
> Some runtime daemons create the pod netns from their own process (for
> example a CRI runtime). In that case the queues of every tenant are
> charged to the daemon's cgroup, e.g. containerd.service. Before this patc=
h
> that memory was not charged to any memcg.
>=20
> If that cgroup or one of its ancestors is limited (for example by an
> enforced system-reserved), could traffic to many pods push the daemon
> into reclaim or memcg OOM?
>=20
> The commit message says:
>=20
>     When a daemon creates the netns on behalf of a container, the queues
>     are charged to the daemon's cgroup, as struct net already is.
>=20
> struct net and the other per-netns objects are bounded and cannot be
> grown remotely, but fragment memory can. Should the commit message
> mention this difference?
>=20
> > +	for (; memcg && !mem_cgroup_is_root(memcg);
> > +	     memcg =3D parent_mem_cgroup(memcg)) {
>=20
> [ ... ]
>=20
> > @@ -372,9 +456,14 @@ static struct inet_frag_queue *inet_frag_alloc(str=
uct fqdir *fqdir,
> >  {
> >  	struct inet_frag_queue *q;
> > =20
> > +	if (!frag_memcg_charge(fqdir, f->qsize, GFP_NOWAIT))
> > +		return NULL;
> > +
>=20
> [Severity: Medium]
> Can this drop legitimate fragmented traffic when the cgroup is at
> memory.max only because of reclaimable page cache?
>=20
> GFP_NOWAIT has neither __GFP_DIRECT_RECLAIM nor __GFP_HIGH. Once
> page_counter_try_charge() fails, try_charge_memcg() goes straight to
> nomem and returns -ENOMEM. It does no reclaim and queues no async
> reclaim:
>=20
> mm/memcontrol.c:try_charge_memcg() {
>     ...
> 	if (!gfpflags_allow_blocking(gfp_mask))
> 		goto nomem;
>     ...
> nomem:
> 	...
> 	if (!(gfp_mask & (__GFP_NOFAIL | __GFP_HIGH))) {
> 		ret =3D -ENOMEM;
> 		goto out;
> 	}
>     ...
> }
>=20
> A container doing file IO usually sits at memory.max, full of reclaimable
> page cache. For such a container, the queue charge here and the
> per-fragment charges in inet_frag_queue_insert() only succeed when
> consume_obj_stock() or consume_stock() find bytes or pages already in the
> receiving CPU's per-cpu stock. Otherwise the queue is not created, or the
> fragment gets IPFRAG_NOMEM, and the datagram is lost.
>=20
> Whether that happens depends on which CPU last charged the memcg, on
> RSS/RPS spreading, and on other memcgs evicting the stock.
>=20
> The notes below the --- say that refusing the charges at memory.max
> dropped 5-10% of the datagrams in this same page cache case. The "no
> loss" result reported for that case seems to depend on the per-cpu stock
> leakage, which the commit message only describes as weaker enforcement.
>=20
> The existing socket code behaves differently. mem_cgroup_sk_charge() uses
> gfp_memcg_charge():
>=20
> include/net/sock.h:gfp_memcg_charge() {
> 	return in_softirq() ? GFP_ATOMIC : GFP_KERNEL;
> }
>=20
> In softirq, socket RX memory is force charged and pressure is applied
> afterwards. The packet is not refused.
>=20
> Should the commit message at least say that containers at memory.max can
> lose fragmented UDP, DNS or tunnel traffic this way?
>=20
> >  	q =3D kmem_cache_zalloc(f->frags_cachep, GFP_ATOMIC);
> > -	if (!q)
> > +	if (!q) {
>=20
> [ ... ]
>=20
> > @@ -471,13 +570,17 @@ int inet_frag_queue_insert(struct inet_frag_queue=
 *q, struct sk_buff *skb,
> >  	 * Duplicates, however, should be ignored (i.e. skb dropped, but the
> >  	 * queue/fragments kept for later reassembly).
> >  	 */
> > -	if (!last)
> > +	if (!last) {
> > +		if (!frag_memcg_charge_skb(q, skb))
> > +			return IPFRAG_NOMEM;
>=20
> [Severity: Low]
> Can drops caused by the new memcg limit be told apart from drops of
> malformed datagrams?
>=20
> ip_frag_queue() only special-cases IPFRAG_DUP. IPFRAG_NOMEM therefore
> falls through to discard_qp, and the skb is freed with the default
> SKB_DROP_REASON_NOT_SPECIFIED. Overlap, too-big and mixed-secpath errors
> get the same reason:
>=20
> net/ipv4/ip_fragment.c:ip_frag_queue() {
>     ...
> insert_error:
> 	if (err =3D=3D IPFRAG_DUP) {
> 		SKB_DR_SET(reason, DUP_FRAG);
> 		err =3D -EINVAL;
> 		goto err;
> 	}
> 	...
> discard_qp:
> 	inet_frag_kill(&qp->q, refs);
> 	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
> err:
> 	kfree_skb_reason(skb, reason);
>     ...
> }
>=20
> ip6_frag_queue() in net/ipv6/reassembly.c follows the same pattern.
>=20
> The new-queue path has the same gap. When frag_memcg_charge() fails in
> inet_frag_alloc(), inet_frag_create() returns NULL without setting
> *reason, and ip_defrag() frees the skb as NOT_SPECIFIED.
>=20
> Killing the queue on IPFRAG_NOMEM is described in the commit message, and
> nf_ct_frag6_queue() does the same. lowpan_frag_queue() only frees the skb
> for all insertion errors, and that predates this patch. What remains is
> the drop reason.
>=20
> The existing per-netns limit in inet_frag_find() reports
> SKB_DROP_REASON_FRAG_MEM_LIMIT. Could the memcg failures use that reason,
> or a new one?
>=20
> >  		fragrun_create(q, skb);  /* First fragment. */
> > -	else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
> > +	} else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
>=20
> [ ... ]
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261213081138.2237272-1-flashhhhha%40gmail.com

Both medium points look valid.

The series also does not apply to net-next currently.

Please address or respond to these medium comments and rebase.

pw-bot: cr

