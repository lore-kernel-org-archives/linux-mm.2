Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19FB1606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYzzOyBy
Received: by kanga.kvack.org (Postfix)
	id 77D4D6B05B4; Wed,  9 Dec 2026 01:38:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72E4A6B05B5; Wed,  9 Dec 2026 01:38:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CE846B05B6; Wed,  9 Dec 2026 01:38:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 247476B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:38:38 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 110CF14012C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:37 +0000 (UTC)
X-FDA: 85523491074.17.A47C037
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 70C97180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:35 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fYzzOyBy;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798315;
	b=AptB1mqkyZsdSAQLXhBpZqs0rXdS5UVD5bY9vcj6oZF0Alx+lq4HC9hZF+5W/omfRnXkby
	APTh7MN1bSafH2uZ2Tzw12NAHo54aDLE7napdMEFO5VIcuYZkGWCyiRTjdNTMoBx2ArBH+
	uywUYqr5tmKlAtAHAJgo3XFMEuaC+UU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798315;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pfG/Bdk5AlJF1RP0J/wfSYrC1u1ZDyiz8jUaWp2DtCM=;
	b=vomu0HS9o199mirYl9dRQH0RSAtMEzsRuYAor33fzHkhA+E33Wuk9S8XsymXLyO/zWNXww
	RIPqUSjAcKUBWCMkx0sIactItjdMzDYVDZS3vabWTBn8/H33s6xj6DxMEDfjD6DMADsc8W
	pKynPGj2Ne3S4lIxfwNQ1UBSzh4KnsI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fYzzOyBy;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14C0D601D1;
	Wed,  9 Dec 2026 06:38:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A481F0092B;
	Wed,  9 Dec 2026 06:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798314;
	bh=pfG/Bdk5AlJF1RP0J/wfSYrC1u1ZDyiz8jUaWp2DtCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fYzzOyByM/hahQwlr9P27ezVHxMRCcQ25x2kTjL+4reZboiYUrmIY15JVpoLTppqW
	 70AgiNjGB+8xKuRr/HH+kEvV4iYI/8+8kiKjR301Hug84Ao6MwuqWLIQm1CYXtnxAN
	 zk7vEchiADd+CDBMbdSH3kGaKNThIJ5qVyqX/X/firnj0/WrkFXGcUmxvkguPRENI8
	 YgLWtqI9sC0hATx2Jj/NSWI+JtPGEqHf0uNQsBW2MbRvRX9vleQHYVtc+TT+9bC1Bd
	 tSxZwd5/C+mWMh82KinOefrAgdSztNxaG6510OubTaTQNW9gheA49q3xLHeXkkIEHM
	 MyNcB33OP1ENg==
Message-ID: <sashiko-outbox-258142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/8] mm: zswap: Store the folio's node id in the
 zswap_entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-6-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-6-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:38:33 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 70C97180005
X-Rspam-User:
X-Stat-Signature: pcfdc6cm9yfsx3yerpm5yxqao4wkwhb7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796798315-155351
X-HE-Meta: U2FsdGVkX1+EZ+zIXNEj4ZyYfddzQeC0DUeVQOPX2dDCdkaLrkyskI8XEtZNejOyHqfveEdXvbI7jnL4zu/IK/mppyxeHcYhhTbJ6dvYFpLLaG56DWgYRdf7uxXcOkpXRQtZuroDdbSr9Pqp7v2WmTPXG8YZAD4a/6/Zh3N7W7vesbolosS1phtGMf1WyTVCTBZAe+VdngKpEeVELef8E+jHIV6gx4GoD1EWW1DieJkFVYQ2nELpuPn/fVU8Q2eWeA1qvbLBDugrZfBbVJmxguF/ouh1bxzqvpAKLM4izSRCuzXtjiz//ZOVgqva23vD4kOj0K5Srx1x6z6df+dR+Jrsj5wgVWwpSi9yZyFiCeIfDr9EA6WYyTQzZMhISXWfHcs/NHJFXWEQBom7y07Pkf82Zf8dagWzdpJXCeq3Vujti8XVntPVHfOvbcYW9oXa6js48cGUiKw6zxvUTe5l62YW7mh0d4xlbAL4i+N21JRxvJixMPGXR0EMtMMtH+if7VzknXzdfLDSvEhQn2fygU7zK9RQu7SXy+NCkItkLWicbK28MUxY/3FYuOOHDiW1ZiRtDuPlCAJSB5pg5h3HFssZhQOsnVf/b+n7+X7BmNn52VDmLAdVzFE5f1cB4ThQaMX7rl4WwfLdgOmcN05L1sLXhkn3/kVlTj9ZTCaS+KR9Nkk9VHy+b0vBkKQaO7z6ToyXhD/JqWs3PIx7n9EZCViaCRUFRiTqhj+phW2v9u32F6Dn5NMJq0L+oZswFaKeAXwCp+guo0hOIBRn4GfgNtTYVVUL71368PaUbNkxeWUjJ9bRGkQG/AStlRIoiTRFjKOceD0JHr5prxchwVcmJ9JHw5HIeNEXl3ifmCbxKG8MxQreB/c2Cs+PA8SJVKZs/BbXb6AVsV+pKAE7zoAZX4tEcntfEfWjDcIPzTIF0ZWtImrX9sbPwQGjS5yvvTXLQYCkazzq3kf4wuLZUc4
 tOXKCRY4
 CnGtzQXc0kjzuhMMsbk4yO4t6FTfi26DYXzbTi7xod7IJz1QKK2O7zHrcQvlhT+sIyVWkDJvBNeDEoIEQpcayWGbLhZ11jiy4Sc36jlr9flsxXEtXtkj5R240A5e11ricc8Y9Y8WyUNjO49pTXQemELFoor1I9ucuwJGNXLee6Yvca5Tx1VSiMJoz/Pt+6DLVcVnv3RXC9Q0PlvDxwK30IIyRxXPD3XbnUAmb1AH9oaOwj1gGo6xXzWm5XGwVJ28esER0BeEgrbig/ucrTP87yHUAS4e7BKOkaZyfVBQTrnzSdkdcRZ4Yyin6zASsSXc5j5BzxDdE4EbkDQLZLLt8ijw9Fiw5NHu/8/XjkXp3IAm217anOecI/19VO0HnsueS79OqG8h215XvczXOGK4DuVGKbJYn8L8rE523hOy3mHy1yQVJxuHMg8Szvr/IlFlFK7fyJDSg2xxofNzLxvX+HNHqN8NvxcODV4IInbowp578WPtfQFZ3zazIwHIr3or9df5s6cR6iXkkPqquYzNDFw+l4/nCJ46TDwfei07hxBcBbI9KBtLDuhMqycVGVPZLIndbkTBvDZSCdEvixwaw1z2/S98wnJUg4fw7912N1MSNYt2w0PaNCwlxAEjEtBSSFFVx/o2EFj8NjlD4wFlOPeDu5T2D6y4UXNwMTAjgRzmOTTev/7Bw+s73IC0ZOHGXaun04xyx0WzK94oiMBpYPjnq0ZBLtPmOS7JCQiT6fdG0zkUZ5gN4gNqKE33ufmg1ayDkKKkBNLCRrsQg0U/URN/6Y4mCbtnP7fS99eXeBrmjMOpZBQOu+fbdGoRbjtL1AYLH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: zswap: bitfield data race on entry->length and
  entry->referenced
- [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY and
  offlined nodes
- [Low] mm: zswap: commit message says 23 bytes instead of 23 bits
--

commit 7b0325c8080789366a2ceff58d23df384df56759
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store the folio's node id in the zswap_entry

This commit stores the folio's NUMA node id directly in struct zswap_entry,
switches zswap_entry_cache_alloc() to node-agnostic kmem_cache_alloc(), and
packs length and referenced into bitfields so the struct size stays unchang=
ed.

> A build time assertion checks for the zswap_entry's 'length' bitfield
> being <=3D 23 bytes to ensure the correctness of struct zswap_entry's
> bitfield packing.

[Severity: Low]
The static_assert() checks ZSWAP_COMPRESSED_LENGTH_BITS <=3D 23, which is 23
bits rather than 23 bytes.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 1def7fdcd8006..d8f65a1da60b6 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -207,20 +208,24 @@ static struct shrinker *zswap_shrinker;
>   *              logic if referenced is unset. See comments in the shrink=
er
>   *              section for context.
>   * pool_idx - id of the zswap_pool that the entry's data is in.
> + * nid - NUMA node id of the original page of this zswap entry.
>   * handle - zsmalloc allocation handle that stores the compressed page d=
ata
>   * objcg - the obj_cgroup that the compressed memory is charged to
>   * lru - handle to the pool's lru used to evict pages.
>   */
>  struct zswap_entry {
>  	swp_entry_t swpentry;
> -	unsigned int length;
> -	bool referenced;
> +	unsigned int length:ZSWAP_COMPRESSED_LENGTH_BITS;
> +	bool referenced:1;
>  	u8 pool_idx;
> +	int nid;
>  	struct zs_handle handle;
>  	struct obj_cgroup *objcg;
>  	struct list_head lru;
>  };

[Severity: Medium]
Does packing length and referenced into the same bitfield introduce a data
race between zswap_load() and shrink_memcg_cb()?

CPU0                              CPU1
zswap_load()                      shrink_memcg_cb()
  /* holds folio_lock */            /* holds l->lock */
  zswap_decompress()                if (entry->referenced)
    __zswap_decompress()              entry->referenced =3D false;
      read entry->length  <-- data race

zswap_load() reads entry->length in __zswap_decompress() while the entry is
still on zswap_list_lru, without holding l->lock.  Concurrently,
shrink_memcg_cb() clears entry->referenced under l->lock via a plain
read-modify-write on the shared storage unit.

This violates the bitfield synchronization rule in
Documentation/memory-barriers.txt and triggers KCSAN data-race reports.
Keeping referenced in a separate byte (for example, storing nid in a 16-bit
type) avoids the race without growing struct zswap_entry.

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
Does storing folio_nid(folio) in entry->nid cause shrink_memcg() to skip
entries from ZONE_MOVABLE-only or offlined nodes?

Previously, entry_to_nid() used the GFP_KERNEL slab page's node, which was
guaranteed to belong to N_NORMAL_MEMORY and stay online.  With this change,
entry->nid can be a ZONE_MOVABLE-only node outside N_NORMAL_MEMORY, or a
node that is later offlined because the slab entry no longer pins it.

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

Because shrink_memcg() only walks N_NORMAL_MEMORY nodes, it scans zero
entries on those nodes and returns -ENOENT.  When shrink_worker() hits
MAX_RECLAIM_RETRIES, zswap_pool_reached_full stays true and denies zswap
caching until those pages are faulted back in or freed.

Iterating for_each_node(nid) in shrink_memcg(), matching list_lru's per-node
allocation, avoids skipping those entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D5

