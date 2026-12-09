Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 641C6606A6B5
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYtpMdhN
Received: by kanga.kvack.org (Postfix)
	id 713E56B05BA; Wed,  9 Dec 2026 14:27:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C49C6B05BB; Wed,  9 Dec 2026 14:27:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B37E6B05BC; Wed,  9 Dec 2026 14:27:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C9C16B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:27:01 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 84D3D80503
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:27:01 +0000 (UTC)
X-FDA: 85525427442.22.975233C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id D90DC140003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:26:59 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aYtpMdhN;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844420;
	b=v1S95vAPqPzwvRYhcs+ZrB+JwiEhA6dfP4oSj4CekUp01F+ub5btFvqZ+qNdHC5puwLSKc
	96rBkxEkTuva5/+Z5koWLO0eJ6y2u0B5xLcjyaIqnHe60yZEuLuDi8qyDhy+FA8jxq7P5s
	lRCgVspCRbQgkzLgfs6zpaz92iHLJa4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844420;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0URIVafmesF8aTWw8KPCsxbJrYqB3AuqE6Ddjv4JGj8=;
	b=O1+WAsFtK4EG5xbmZSq03gN5Ii74kixVBhsIdZ2TeHVNPI09KIHzGuKQ+JI1XRFpprNlyj
	3L5Xr7u98mddb0mgqt+M5eMIHVFiccNcAc+bDxI7hIG2DNMlTgkPwltZFTOcKFVm6fIHVH
	GHEpdtd0qOMLkW1O5+hISAEAeD02j/E=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aYtpMdhN;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72A4B61FBE;
	Wed,  9 Dec 2026 19:26:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B131F00936;
	Wed,  9 Dec 2026 19:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844419;
	bh=0URIVafmesF8aTWw8KPCsxbJrYqB3AuqE6Ddjv4JGj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aYtpMdhNc/EC8q3FogavXYEp3wobwTgYG96fLTFvNDFbxxIr0pYSaH6NWMzROtYky
	 KV1sdBHgeSkt7es+Z53HuGFKd7lUuvFXzwSmLFE0o3DTOJVk+MvC2SM5H66ofZcaeB
	 NYnJX3himjnK3hZFJtuZzH+lTGrmjIfExvhHnH1QdSPbIGqlCdeWbpXhRIi8Urpjm3
	 QipGxvpMpgxPxQIDg4nZYE9XjT/NNDsi8z9MQf9yHmsd60ADaaDP8qroT7cTc/nFgj
	 DkKRHAMDMAT7XVjSxCDJ4SKkatbXWgX/aMlbf+f9TeSWbk4pWvtLct1tcrp71Q49W3
	 59BKIRUvTQ2Aw==
Message-ID: <sashiko-outbox-259466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 8/9] mm/workingset: drop the memcg ID and node ID
 from shadow entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Matthew
 Wilcox" <willy@infradead.org>, "Chris Li" <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Jan Kara" <jack@suse.cz>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>
Cc: linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209-b4-objcg-map-v1-8-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
 <20261209-b4-objcg-map-v1-8-a896dc7ca970@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:56 +0000
X-Stat-Signature: tgnqee7q4oxxy1751iqhrxm4s9jfkbi3
X-Rspam-User:
X-Rspamd-Queue-Id: D90DC140003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796844419-214894
X-HE-Meta: U2FsdGVkX18k+hF2UNNWfBdz+jAbwRIHGGymf7QZuu2Os9MViIHpSvAkTX7KUSWszbTZefHB5B/OhsT4fuqd9opEXNukqCQJpd35VH5mEyc1BfmNo4nx5XC+RPh0URyTSKvroE3XwChO9UpVyOXcfLIsFETJxKqcmmY9NZAWja3adUW5XwMDSAzNubRtUqQxWS1n+TYnxscqZIMP+XAqxl8Ll0MHoathDtGlzKjtcn3NvxOwJEoOnJM3WBViZhfx5JRV6DMZ4kFZnEdjta8Lh8J6SdWGMpZ1gGA/SUuBStWB3Cc9JxyVSI5686sf7WiE4cQHhqHvzq9vDGQzObsdYd80D6I33WMhebd7ZwxXaUT5/W0N/q1uq3U+bWjqrBRShyC/sI0pR9iaqBS0+wvvvT+dDvrvj3XC5qgdhws97E0ZXAH1dNN9joMT/Nn5s/E8wHRj+UMnVc77buiauwtc/1X23D4pZORfp5fj8tDXlVpMhALqsTUG/RZ2UsHjXmbOSJJH0Gxp0fLZylnabkMdW/Ejv0oqFKx9HP5+B6mxJmQBHgt1aZaMrmtyk5Zqx8y4jkoM7vtYvK8k36sonrTDS2xqMhJh4ShYjxSZZiPRaaBPtSRxQHRxqWhSGQ9kCr8FjJ2A996Sow7Faw10uls+7PHBbCYmC8DYt3+VNTEBb+LrQPrWbWoy/wz/wI8PZPxuJn52OyHW2jXPbKpiJXnjAdDPh2yKaEY7GSSPicpKVA+OOgt9Rjh7ZLNkVplWIfUjggmByXmF1AXyIduO583KEE5AWyZuLvJpbTbmKRE9CtwfZj75dY9FB4YrFtV8vKnVqhsUNlYB7VYBYsOpDD/JZF3Kh6fNp808waNW1rPClJ3BWZlpXp9cccVnvbzYEMMJk98orZs6Fo52D8QeAXziBKO+2WxWZ3OAcg0KdkWYxREu1r58+sFmMy0meLpih8j88b0BMx9AcOmqnHdUtJK
 U9TUj0G7
 8rfs+CW+mpyPGEw1XAZy25osU4Bdr6hel+nurKDXlaKoxAEUThNFSlI/igofagLEBjEc405BESCc6WKEAget/kgSQQEbBV6mZQAzF8WiT7VnX+ZaB+MYbRYBujdM3f0tRrDQmsD8CuOGi5z0blsRdfkub8fgaTfl5iQV+nepaLguUaIPoxsyGN1wuIwStxm+VzSI3p5p84fSmA7mp6fvmgw71bQ1u7OwR82RiV6xsmwE9n5YXAzb7ybvw2tZcypHHZwsfgaVKDARnXsZ49S0PjAYNMOwAW2mZXC3H2mSfNGh5AXF1jnaQMiGf7z+BW4Tt2UV0u/K3VIGLYHc/H4fNH0bShcC9XjzjYou4HAIIHF1PZR3EOxrRI9585UxVdhIB/QTATWDxX/DppdMxtPyfUhx19zcCz19B4QLicvEuCq5PnP3cqTzRifxGwKqdbm/877k6wnFYpAFCkvoqzy2+m26q2JpxjWhIi2xeUAmPHyrAivi9sRre08rV7x33vNYGiQvh1mU2BjZOeeTGur/14jKjv/dL9TRt8v30oN59e8MijLvXcsTOgvgauVpQNhvj9ecMnvJjvL44xBLgQ/LMFzinBjNlV6e6O9oQ8sFi7ci+5jPD+d20q5olu8dRn10YqzXLCL6wBgmshF9wBp9IhfUopkG18EX9QVlED9NMatdTxrb6xVw6CNFAefmmgnRueM+a2PwBOeC8z8KjonM/1M4DfwKhgQ82i85P4JOcdBNLTOjacrCupTMjg/9Yu/xrUxzmAYu0H2zz2v0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: unowned xa_head shadows break workingset refault and
  cachestat under MEMCG
- [Medium] mm: workingset_shadow_init() unconditionally pins dead objcgs
  under xas_lock
--

commit 58f955c23189e209c9d64645d1b7185a6d3005e7
Author: Kairui Song <kasong@tencent.com>

mm/workingset: drop the memcg ID and node ID from shadow entries

This commit stops packing the memcg ID and NUMA node ID into workingset
shadow entries when memcg is enabled, resolving the eviction lruvec via the
obj_cgroup recorded in the xa_node or swap cluster maps instead.  It also
reserves a valid bit so packed shadows never collide with the swap table's
empty placeholder and removes timestamp bucket coarsening.

> diff --git a/mm/internal.h b/mm/internal.h
> index 375a0b378013f..f055b1276ad2b 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -50,6 +50,19 @@ static inline struct obj_cgroup *workingset_shadow_obj=
cg(const struct workingset
>  	return IS_ENABLED(CONFIG_MEMCG) && shadow ? shadow->objcg : NULL;
>  }
> =20
> +/*
> + * Initialize an owned shadow, taking a reference on @objcg. Must be pai=
red
> + * with workingset_shadow_release().
> + */
> +static inline void workingset_shadow_init(struct workingset_shadow *shad=
ow,
> +					  void *val, struct obj_cgroup *objcg)
> +{
> +	if (objcg)
> +		obj_cgroup_get(objcg);
> +	shadow->val =3D val;
> +	shadow->objcg =3D objcg;
> +}
> +

[Severity: Medium]
Does workingset_shadow_init() unnecessarily pin offlined objcgs under
xas_lock_irq(&xas)?

When a non-root memcg is offlined, memcg_reparent_objcgs() clears pn->objcg
and calls percpu_ref_kill(&objcg->refcnt).  That switches the refcount to
atomic mode and ensures obj_cgroup_lruvec() always returns NULL.

On every later refault of a shadow from that cgroup, __filemap_add_folio()
calls workingset_shadow_init() under xas_lock_irq() and filemap_add_folio()
calls workingset_shadow_release().  Both bounce objcg->refcnt.data->count
with locked atomics only for shadow_lruvec() to return NULL.

In xa_node's default-owner objcg_map mode this turns 1 atomic drop per
64-slot node into 128 locked atomics across unrelated files.  Could
workingset_shadow_init() use percpu_ref_tryget_live() (skipping root objcgs
via obj_cgroup_is_root()) so dead objcgs fail read-only with NULL objcg?

[ ... ]

> diff --git a/mm/workingset.c b/mm/workingset.c
> index c6f62c1b13415..cadc97aea6701 100644
> --- a/mm/workingset.c
> +++ b/mm/workingset.c

[ ... ]

> +/*
> + * Resolve a shadow to the lruvec whose eviction clock produced it.
> + * Caller must hold rcu_read_lock().
> + */
> +static struct lruvec *shadow_lruvec(const struct workingset_shadow *shad=
ow, pg_data_t *pgdat)
> +{
> +	struct obj_cgroup *objcg =3D workingset_shadow_objcg(shadow);
> +
> +	if (objcg)
> +		return obj_cgroup_lruvec(objcg);
> +	if (mem_cgroup_disabled())
> +		return mem_cgroup_lruvec(NULL, pgdat);
> +	return NULL;
> +}

[Severity: Medium]
Does returning NULL from shadow_lruvec() for unowned xa_head shadows regress
workingset refault and cachestat(2) for all <=3D PAGE_SIZE files under
CONFIG_MEMCG=3Dy?

When only index 0 is cached, the XArray stores the entry directly in
mapping->i_pages.xa_head with no xa_node.  On eviction xas_set_objcg()
silently discards objcg when !xas_is_node(xas), and on refault or lookup
xas_get_objcg() returns NULL.

With shadow_lruvec() returning NULL, workingset_test_recent() and
lru_gen_test_recent() always return false.  Small files lose refault
activation, MGLRU skews tier eviction vs. refault stats (evicted is still
incremented), and cachestat(2) always reports nr_recently_evicted as 0.

Also, if such a file later expands past index 0, xas_expand() moves the
unowned shadow into node->slots[0] with node->nr_values =3D=3D 1 and an emp=
ty
objcg_map, preventing the next eviction in that node from using the
default-owner fast path in xas_set_objcg().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-objcg-m=
ap-v1-0-a896dc7ca970@tencent.com?part=3D8

