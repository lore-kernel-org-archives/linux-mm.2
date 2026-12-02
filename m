Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3A32606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lV70r6CV
Received: by kanga.kvack.org (Postfix)
	id 164B36B0625; Wed,  2 Dec 2026 00:38:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11C506B0626; Wed,  2 Dec 2026 00:38:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02B276B0627; Wed,  2 Dec 2026 00:38:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CB7086B0625
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:38:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 67DB91A01CF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:39 +0000 (UTC)
X-FDA: 85497938358.07.1600877
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id CCDA21A000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:37 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lV70r6CV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796189917;
	b=XFDANVjbEsjHPrQ1d26acAwjY9IvNaZJFrYBDqY6nYkMhnJazvPEQRKA2Clk2W/kPU0JRb
	OQaej5EH6hWsTbT4rnT66U7Sh2wWnAKjMYPlf2f7Xfikk88/Z2f+i/7FEylmqsUFzs6ajd
	flr/kY/oUDyDeMiGZVy2IfK+XbAeLv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796189917;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cSHPBYnZNG2wfYUsD5K645Llu7zQ6V4Im7ATSnnhjBA=;
	b=jf1grQ2G+giDiKsHSLFXiZQXNwsaj4umjXr3bVgyMX7PPk3t5vLtj52lv3vlIpewWyAOjV
	LqgPzfH0yArjxg4l9np4ShIxslwSSzPVXyOOCG0l78gLFJBz3jak4eEVIWsAk5jXW1bQW8
	lXx9kWYEdAYscQOS8ys/iLPKwHCLGa0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lV70r6CV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 221C760DE7;
	Wed,  2 Dec 2026 05:38:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAEB41F00893;
	Wed,  2 Dec 2026 05:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189916;
	bh=cSHPBYnZNG2wfYUsD5K645Llu7zQ6V4Im7ATSnnhjBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lV70r6CV019JtynWWonEUYn+Q/wDRPXWHCd23/HnHjZPyMreqrOzZ0VJQa3gNljUO
	 myawwfJQS8hm452gzM51EfVzp+B4AOmFG5+FNjOouYcobcehwzXofAhTFBQQnyaDFO
	 P1IvrOQ7I1TU8H0ThUw9i3f7WKYJJthvPnAkjeu5qHTawSWhd7n0FBKJm7EFDVnCnD
	 uCo2Q1sX8lnJ0EMNquzvE7hlsoVrHlK2k1igmix2PPRnsq5AReJgKB+FcnI+aOiwLA
	 ovZyoxDWEM/KzvrRDJhIIuVDeP8ZnbhEoFotaE1R9fVzYVOlGi1NCL915QkBrMh2sG
	 aBRbmVANrMIAQ==
Message-ID: <sashiko-outbox-244913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the
 zswap_entry.
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 05:38:35 +0000
X-Stat-Signature: jdzwycyjt8iwhgeokkqsecg1kic4itaf
X-Rspam-User:
X-Rspamd-Queue-Id: CCDA21A000B
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796189917-356428
X-HE-Meta: U2FsdGVkX19bw1hb7Zir9mhxxVCxDEQ5z/MVYAhjcaV+cgpiQK6IWO5T41FZAJBRvKV3sI407OXy/Gn6XaBbTLfoyHlb4QEgRUiTgn/b6P93yK+DFXIYo5jApVX+GSTpQPRU7YFWvdmIxQdHbke7T5KwQD/VjsfnxagxqSwLi510G/mF8oHP6VUJEVZHANcwb6PbU8f4lsn+5IqG9LmYq2GRCN9u1FDtBaTTuo1AuFZCrHAkh7pW9T7JmUih+Gp4h89zTZgTD2rwOv8QE/5Z5RgFfaRRQxURULMy/m/ccYMo5GdAlNxQmZBWtsRBMXmYTYTqs/li8NFI0VDc5/Sv8dAaOYkewojmCFtlycGWzavqWg8jhIfxn4e4teoqskQoTelx3ve3QjytUWYPuDb/lLHUDWTMiecajjjYcJv0m44XrSob/0Qvzu4WfL5jqUWM+YMzSc0rI/vAnEEWe0RJRalNDLx+crTYXuGudh+up3+CRsl0Vrfi4XspTmHUm0ha6+3P+4euhnSjSNxKq9Rccfv4CFJoU2ssD4IfAgpYt8ZNbBcTsznN9hcuaojmoSu6LnS24VSAQIESkJAS/AVAiZe9BIkZw/mTNXuAfm02aTVy0M4hBDZ6MG3xsXgJbvOkS7W6I9rsy6bHO8K4gJuvOMWoq5lzJxvHjdb4Q8iN0uPIVWSKZz/+m285yH1EVAEg8K3fqoHIY5VoUsgZOrSV6Ei0lefloaDDl5Wk3at22GPYYJfdhpQKDR/il5aASpu9n4nEpdS07Grs3NfRLcKe2DCUGMU/rcusUEndupo16USiT/vPXYQTs+xqk0saBHZ7ylbOxSadh7jvSbogreZN6Ihu3SVcfbByxN4luNPd/ILNKJawJJ118gMKmX5ZvUtewO3Vw7WokT8F82J5vIk8iIJJPsX/hoI173MP7ZeB77fFhSstsxwiIPswEXayjrStPPS3gEQ5sM0Lj9g+5qO
 IMabZ6QZ
 mq5TVcW9ce77jOSqTkdUzD0Zv3WRrkzEFj5G0pK81m/9fUf/UGzKEavY4YGQKfAUvkpG6vjhodNprcDBKgbw0uhjwt5b05/JhJd4iZLq3kT8+3eFmAWC6x24L0LXtS7ZsXtRWudd8p0SmIKUlFoasimALbrFU3MGTV/52M0my6K8qWhYli42midkPmN9uKdXiIC4+DRg9kWwgxFFccOLlhEVcIE7uxVgFgQylOSce4XpwbviGgpgvA8RNGN7WrB6hw0NCm7jgihowMYA9GvcuVmlMXLVDJzappVDFKQvUH4JuLdZLY8rRTUUBovmQIEMkDLndPOKBHWs2LECBYMvAtTUP1mK1ghwYCimx0ERWKCUQmd6U6glkgQjroXLCb/kS0r2CnZAo3jWLRAOyLxMB3Tfle3v+5zNnEJzQUgRnb2hED2ekpR+SkhcXuZMGI1n8H7nT6nU93U1igvkG+r7daa0aK7Prs9CDmQgRkFAzXkMT0Ltv0AiRqfkV3bI7eHh3YpKkhXGhyoTeKXSOSbQseUHS+a9RIEFcQDoHps8nTtxE/cC1pIbpU6RQg4/szKGfNOMcuO5Erzc5mXqP19tgj9sc9zZjaSL7eItBewOUmb1bW5I0Za4qwqXV/agnaQWrPfD8+3vXDP7EbVkKXIfo9nxzmijTPezLgU5TK1u4vNwJ+G/7+8ltAdAnfM00COL0rjKJoO52YxvL30A2PxgE+dB4bU2Sd2Cbu2Dpmi1WNWTP+98+6+mZLPBtqwBfqAqI8PmMb5Xhy/ikokxbp5DI6aA4PeAaFVv6UFsoNMtD/2/CKlPsB/4tSPUBy5wAcjU/VmR7ldvif39GRG9wbaOjaAZrqiV9civ7z/9ch12OTS3zYZo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY nodes in
  zswap_list_lru
--

commit 3dca6b735f1c7e1dee1dc2d9901ad7cbacbdefc6
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store the folio's node id in the zswap_entry.

This commit stores the folio's NUMA node ID in struct zswap_entry for
list_lru indexing and makes zswap_entry slab allocations node-agnostic.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 9ee20b576eff8..cdca497ef8dbb 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
[ ... ]
> @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val,
>  * lru functions
>  **********************************/
> =20
> -static inline int entry_to_nid(struct zswap_entry *entry)
> -{
> -	return page_to_nid(virt_to_page(entry));
> -}
> -
>  static void zswap_lru_add(struct zswap_entry *entry)
>  {
> -	int nid =3D entry_to_nid(entry);
>  	struct mem_cgroup *memcg;
> =20
>  	/*
> @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
>  	rcu_read_lock();
>  	memcg =3D obj_cgroup_memcg(entry->objcg);
>  	/* will always succeed */
> -	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> +	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
>  	rcu_read_unlock();
>  }
[ ... ]
> @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, =
long index,
>  {
>  	swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
>  	struct zswap_entry *entry, *old;
> +	int nid =3D folio_nid(folio);
> =20
>  	/* allocate entry */
> -	entry =3D zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> +	entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
>  	if (!entry) {
>  		zswap_reject_kmemcache_fail++;
>  		return false;
> @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, l=
ong index,
>  	 * to an unrelated live pool.
>  	 */
>  	entry->pool_idx =3D pool->idx;
> +	entry->nid =3D nid;

[Severity: Medium]
Can shrink_memcg() miss zswap entries queued on nodes without normal
memory?

Previously, entry_to_nid() derived the list_lru node ID from the
GFP_KERNEL slab page backing struct zswap_entry, so entries were always
queued on a node in N_NORMAL_MEMORY.  Now entry->nid is set to
folio_nid(folio), which for movable user folios can be a node in N_MEMORY
that has only ZONE_MOVABLE (such as a CXL memory-tier node or hotplugged
movable node) and is not in N_NORMAL_MEMORY.

However, shrink_memcg() only walks N_NORMAL_MEMORY nodes:

mm/zswap.c:shrink_memcg() {
    ...
	for_each_node_state(nid, N_NORMAL_MEMORY) {
		unsigned long nr_to_walk =3D SWAP_CLUSTER_MAX;

		shrunk +=3D list_lru_walk_one(&zswap_list_lru, nid, memcg,
					    &shrink_memcg_cb, &ctl, &nr_to_walk);
		scanned +=3D SWAP_CLUSTER_MAX - nr_to_walk;
	}
    ...
}

As a result, both per-memcg and global zswap pool limit reclaim in
shrink_memcg() will skip entries originating from non-N_NORMAL_MEMORY
nodes.  Should shrink_memcg() iterate over N_MEMORY instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.8090=
-1-kanchanapsridhar2026@gmail.com?part=3D5

