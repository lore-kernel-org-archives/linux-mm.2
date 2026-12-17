Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2ABF9606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 00:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcG92QtU
Received: by kanga.kvack.org (Postfix)
	id 2954A6B00EF; Wed, 16 Dec 2026 19:14:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 245EA6B05B1; Wed, 16 Dec 2026 19:14:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 135546B05B2; Wed, 16 Dec 2026 19:14:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A44CB6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:14:49 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2D6341C1D7E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:14:49 +0000 (UTC)
X-FDA: 85551554298.25.8416DAC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0F83B80011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:14:45 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IcG92QtU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797466486;
	b=nZrrdp88iH+K9/uNSRht0Cvg57Gki1fYBv1JmgDODhoo5R/PPnd/6aqFDsV+oCkUJJK5kd
	WSup7FK4CzmyefnKQk+3YfV7tSNwizXrz1pgvBcUKfOeojALAfRA7axf2q6YXp9SKHNGC+
	Hdotc4wDFmmiCeKEc1ehOhBh4CSpRtc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797466486;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ATGVTtDQLaM0xi4lHrx6zAiJnBFmeO3CaOam9yHW144=;
	b=rzWOYZyYzp7w4UfkGxInoQumf6WzYqrECSAtckZa5MeRjKzGrNrKisyjeKAG0Xj/vaJdV/
	cLkoI55BBrfdxt3oFiJKnOZDUsL1EbCc6tQlJyasblnvxDdmSJKUiZbRW7Eyu4wTifH9Cv
	VtbT2aoOAwR43xngZ3vltwFExbrCy0I=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IcG92QtU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF3A460D3D;
	Thu, 17 Dec 2026 00:14:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A34D1F01564;
	Thu, 17 Dec 2026 00:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466479;
	bh=ATGVTtDQLaM0xi4lHrx6zAiJnBFmeO3CaOam9yHW144=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IcG92QtU77KzSQ2qFu1YotdclDfC+DKnMx/NqjgKNejUJQkOTxDohHuuc5FTfZNtE
	 Tzf6eJdFItR8zEiVQM4AsvTwvLk6TIGjKpf45AcWZhTgoWW82U+LYUn/Z4msUDf7oK
	 dbrA4nVKrVqws1LQNzoMM5jDTs0uk5bdeKkqLh1n/ewz4im99LTW04+tHgHlpFKbaF
	 2D0/9+tSFoSC56Wy134l+bMCo4OVq2Zuq+OC00dEqTrSC27W+MzNP39zj+IachzyaY
	 OszpSL2iAib6DUHEWVTJ+B1iDP+je5qAecMowQ7FlidHvW+tvys+v/QGkT1KuZqWE7
	 UMyfZ38JVLzwA==
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the
 netns memory cgroup
From: netdev-bot+sashiko@kernel.org
To: flashhhhha@gmail.com
Cc: edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, dsahern@kernel.org, idosch@nvidia.com,
 willemb@google.com, horms@kernel.org, fw@strlen.de, hannes@cmpxchg.org,
 mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 muchun.song@linux.dev, netdev@vger.kernel.org,
 netfilter-devel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 00:14:38 +0000
Message-ID: <179746647810.3147.4254481929577127743@kernel.org>
In-Reply-To: <20261213081138.2237272-1-flashhhhha@gmail.com>
References: <20261213081138.2237272-1-flashhhhha@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: kuuc3poru96wgwjpnfn5uo94shw1yddo
X-Rspamd-Queue-Id: 0F83B80011
X-HE-Tag: 1797466485-159491
X-HE-Meta: U2FsdGVkX18yV85Rt8zfCizoLX1/EfYJBoOH6fV869a1xTFCwmPJqHPH2/nIjkfl6XOH8YwWim8juLehgCJnCj9kdWXglVsAkdE+2SVhJq+IFNqiAe9qTbgbNy1H+bwSzHEJbYqp/mg4pziC3TLl3cWlHw30Xf8EKwI58fzynGDsD9cesyN4at2IZ4414Y8O0XorwuSeyHzUSomsaRfdOyLEAY8L7ELfXTd0E9P4cL1lGlTG9yBrGUOhLnvVRX8sQmRapMM5wJT0OQsyWj+oAwYnJT3DVaxiW3VloK+E/CH61LTmGihTuvA53exK58vwgy7t32Klyz45BErSWvil++f/wWGKQoPqPgGTOdJBvOrn7Q6rDjQ7RSVmBVg8GZMw/KQyQn5DSmhw/pN17q1JjNkjXFVv5bkL+cgZywDfvo3LrnogB9M0r4ovNbjzlc6UlZ3PFPATBAE4pYAR149qWDBC1iP9IsFx5U12uU0k6ftROlsrYaiZOrWLbIngVYfFnf/bGny3m4CKo2Vnn8htvmbdKunj7W/cwBzbe7ZvNf8aVzbvm4c59y6gqG4Tpb+OYjmFVn3L0bsyk54cU6Bt+sLexsNJ+lw8SyBuw3m9cF0dMLq4xmrADKX3BobDYgzG3mwtks1TUi2TfZG6k07fPaO8v+lqvpZiEuhEsGXuzsQzYG+hqpYnBX9POiSBHk4f4tnDxBBd73rg6/DDahWE1a9cUU1Z/1S6ki7FRG8CBJTsLfgYsQ/btnCgdEBhiXiYKL4KTMGMXPzdKldy6qpv0gU6ED9tWlq5NVid4dkWfDdNNmXNmUgdkNYNdncv95kNKpvIcfKhVk4IYW/zLX4DkhO1p91eMEAjhDAv7VV4U1Cx8HAPBk2DSpSu/k9wCte03kLewWDwGTi4+S8+u6GcqEXtpVdUWrbMP8JziuyNMahq+Y8o6uEkYzO7EqCKHneQESD52m+SNKLYi7rAKm6
 RK6IhYkk
 nWjeth3Bg+zOo3PlE6NRlALJK+aapEdRD3XfuBZT4/d3Tl2cNeVufcHdyYoeTnenIh4wjXBr+1KoQcECsVa/TQOA9zSvtVdpzX0rasGUZ69BX6QA0AMVklMeMuUtLYNUJbUqPOwb9tZ+yo+UHzUpc9A6jgt8scmZTyhhDpv/D2VevYayHz6rKugxXD2dtTFD3Cxe9ZGczwK6+dGuXHgdovmXdYpr7PTb89AjNIFE9CgzwNQYJsTfx66KfOdZbeTgbYh6C/gotGBb10H6T6OpEEMHcJalarYwASqeuUhCFssair4HVzD22+nf03Sfjc6oS5DYPbEgS0GEAUfKyEhi8/Eq5Xk8J2Xw+PAKU8JloTsMVQb5uKZA1dWrhHUp1RaToB+rJJw9Sg4hGzRtgL2JnYWoLvtdOc4wLMCf/5TT1GJj27Ilzc3vVuNgUSPj9qzRy4yE5CmJMmrs0TA8iLYt1A6Y0TJKGvJwEoGmeTicCLKuSymG+mQQSDLmiTVsu45ZKjukrVOvPGut5czNukV833+TfPz5M6lugwBrcYjM+MyRhkHCBDoPO7v3SpR2rA1rbHO+wTsI3sltYSnt8IgPEXlcqP0nAhNh2EIes/TzeeOdnQacqXPFHEYpkvFGDGEDADrXdPhrzfdUomjLiBvupxMVXfkj4zUcan1u+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Legitimate fragmented traffic can be dropped when the netns
  memcg is at memory.max only because of reclaimable page cache.
- [Medium] Any host that can send packets to a netns, including remote
  hosts, can now put unreclaimable memory into a memcg that does not…
- [Low] Drops caused by the new memcg limit are indistinguishable from
  malformed-datagram failures.

--

inet: frags: charge reassembly queues to the netns memory cgroup

This patch charges the memory held by IP fragment reassembly queues
(fqdir->mem) to the memory cgroup of struct net, and keeps an obj_cgroup
reference in the fqdir. New queues and queued fragments are charged with
GFP_NOWAIT and dropped when the charge fails. Memory added during
reassembly is force charged with GFP_ATOMIC.

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f809ba8b5f7d2..cd1a25abcd4fc 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c

[ ... ]

> @@ -102,6 +104,84 @@ const u8 ip_frag_ecn_table[16] = {
>  };
>  EXPORT_SYMBOL(ip_frag_ecn_table);
>  
> +#ifdef CONFIG_MEMCG
> +/* Queued fragments are orphaned, and might have been sent by someone else.
> + * Charge the memory of the queues of a netns to the memory cgroup which
> + * struct net is charged to, i.e. the one of the task which created the
> + * netns, so that raising the per netns limits does not let the netns use
> + * memory outside of this cgroup. Do not use the current task: fqdir_init()
> + * also runs when a module registers its pernet operations, for all the
> + * existing netns, in the context of the task loading the module.
> + */
> +static void fqdir_memcg_init(struct fqdir *fqdir)
> +{
> +	struct obj_cgroup *objcg = NULL;
> +	struct mem_cgroup *memcg, *old;
> +
> +	if (!memcg_kmem_online() || net_eq(fqdir->net, &init_net))
> +		return;
> +
> +	rcu_read_lock();
> +	memcg = mem_cgroup_from_virt(fqdir->net);

[Severity: Medium]
Can remote senders now put unreclaimable memory into a cgroup that has
nothing to do with them?

struct net comes from net_cachep, which net_ns_init() creates with
SLAB_ACCOUNT. That means this lookup returns the cgroup of whichever task
created the netns:

net/core/net_namespace.c:net_ns_init() {
    ...
	net_cachep = kmem_cache_create("net_namespace", sizeof(struct net),
					SMP_CACHE_BYTES,
					SLAB_PANIC|SLAB_ACCOUNT, NULL);
    ...
}

Every queue created in inet_frag_alloc() and every fragment linked in
inet_frag_queue_insert() is then charged to that objcg. Both happen only
because packets were received. The only bounds are fqdir->high_thresh
(4 MiB per fqdir by default, unbounded if the userns owner raises it) and
a reassembly timeout that the sender can keep refreshing.

In the usual case, a flood of incomplete fragments can hold up to the sum
of high_thresh over ipv4, ipv6 and nf_conntrack ipv6 inside the
container's budget. This memory has no shrinker. The container's own
GFP_KERNEL allocations then have to reclaim other memory or hit memcg OOM.

Some runtime daemons create the pod netns from their own process (for
example a CRI runtime). In that case the queues of every tenant are
charged to the daemon's cgroup, e.g. containerd.service. Before this patch
that memory was not charged to any memcg.

If that cgroup or one of its ancestors is limited (for example by an
enforced system-reserved), could traffic to many pods push the daemon
into reclaim or memcg OOM?

The commit message says:

    When a daemon creates the netns on behalf of a container, the queues
    are charged to the daemon's cgroup, as struct net already is.

struct net and the other per-netns objects are bounded and cannot be
grown remotely, but fragment memory can. Should the commit message
mention this difference?

> +	for (; memcg && !mem_cgroup_is_root(memcg);
> +	     memcg = parent_mem_cgroup(memcg)) {

[ ... ]

> @@ -372,9 +456,14 @@ static struct inet_frag_queue *inet_frag_alloc(struct fqdir *fqdir,
>  {
>  	struct inet_frag_queue *q;
>  
> +	if (!frag_memcg_charge(fqdir, f->qsize, GFP_NOWAIT))
> +		return NULL;
> +

[Severity: Medium]
Can this drop legitimate fragmented traffic when the cgroup is at
memory.max only because of reclaimable page cache?

GFP_NOWAIT has neither __GFP_DIRECT_RECLAIM nor __GFP_HIGH. Once
page_counter_try_charge() fails, try_charge_memcg() goes straight to
nomem and returns -ENOMEM. It does no reclaim and queues no async
reclaim:

mm/memcontrol.c:try_charge_memcg() {
    ...
	if (!gfpflags_allow_blocking(gfp_mask))
		goto nomem;
    ...
nomem:
	...
	if (!(gfp_mask & (__GFP_NOFAIL | __GFP_HIGH))) {
		ret = -ENOMEM;
		goto out;
	}
    ...
}

A container doing file IO usually sits at memory.max, full of reclaimable
page cache. For such a container, the queue charge here and the
per-fragment charges in inet_frag_queue_insert() only succeed when
consume_obj_stock() or consume_stock() find bytes or pages already in the
receiving CPU's per-cpu stock. Otherwise the queue is not created, or the
fragment gets IPFRAG_NOMEM, and the datagram is lost.

Whether that happens depends on which CPU last charged the memcg, on
RSS/RPS spreading, and on other memcgs evicting the stock.

The notes below the --- say that refusing the charges at memory.max
dropped 5-10% of the datagrams in this same page cache case. The "no
loss" result reported for that case seems to depend on the per-cpu stock
leakage, which the commit message only describes as weaker enforcement.

The existing socket code behaves differently. mem_cgroup_sk_charge() uses
gfp_memcg_charge():

include/net/sock.h:gfp_memcg_charge() {
	return in_softirq() ? GFP_ATOMIC : GFP_KERNEL;
}

In softirq, socket RX memory is force charged and pressure is applied
afterwards. The packet is not refused.

Should the commit message at least say that containers at memory.max can
lose fragmented UDP, DNS or tunnel traffic this way?

>  	q = kmem_cache_zalloc(f->frags_cachep, GFP_ATOMIC);
> -	if (!q)
> +	if (!q) {

[ ... ]

> @@ -471,13 +570,17 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
>  	 * Duplicates, however, should be ignored (i.e. skb dropped, but the
>  	 * queue/fragments kept for later reassembly).
>  	 */
> -	if (!last)
> +	if (!last) {
> +		if (!frag_memcg_charge_skb(q, skb))
> +			return IPFRAG_NOMEM;

[Severity: Low]
Can drops caused by the new memcg limit be told apart from drops of
malformed datagrams?

ip_frag_queue() only special-cases IPFRAG_DUP. IPFRAG_NOMEM therefore
falls through to discard_qp, and the skb is freed with the default
SKB_DROP_REASON_NOT_SPECIFIED. Overlap, too-big and mixed-secpath errors
get the same reason:

net/ipv4/ip_fragment.c:ip_frag_queue() {
    ...
insert_error:
	if (err == IPFRAG_DUP) {
		SKB_DR_SET(reason, DUP_FRAG);
		err = -EINVAL;
		goto err;
	}
	...
discard_qp:
	inet_frag_kill(&qp->q, refs);
	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
err:
	kfree_skb_reason(skb, reason);
    ...
}

ip6_frag_queue() in net/ipv6/reassembly.c follows the same pattern.

The new-queue path has the same gap. When frag_memcg_charge() fails in
inet_frag_alloc(), inet_frag_create() returns NULL without setting
*reason, and ip_defrag() frees the skb as NOT_SPECIFIED.

Killing the queue on IPFRAG_NOMEM is described in the commit message, and
nf_ct_frag6_queue() does the same. lowpan_frag_queue() only frees the skb
for all insertion errors, and that predates this patch. What remains is
the drop reason.

The existing per-netns limit in inet_frag_find() reports
SKB_DROP_REASON_FRAG_MEM_LIMIT. Could the memcg failures use that reason,
or a new one?

>  		fragrun_create(q, skb);  /* First fragment. */
> -	else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
> +	} else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213081138.2237272-1-flashhhhha%40gmail.com

