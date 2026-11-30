Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B3FE606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmLCKwtE
Received: by kanga.kvack.org (Postfix)
	id 56CD26B05B0; Mon, 30 Nov 2026 09:58:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51DB16B05B1; Mon, 30 Nov 2026 09:58:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4333F6B05B2; Mon, 30 Nov 2026 09:58:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 23EF36B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:58:27 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9D1B780AA9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:58:26 +0000 (UTC)
X-FDA: 85492091412.16.D3B7C9D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0446CA0016
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:58:24 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VmLCKwtE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796050705;
	b=ce0mloIw6WkZ4YyW22VaPK3mMve7iLh51+7iGxcePIgmfrepEHGb5Ks3x+68rwGsqJHuvj
	j4ceCefAtJZuI4HT5UeWA8ePl/lNjKvfIz4rA/sypHcLH7dBB5q6s57WDmvu73oPT6qSgp
	vQJ1Wg/3Pl3b6AhbUmyZnYG9t7aK25E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796050705;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q7wo853ldcRjtuE10cOilFu+8lA4kjNHA/mmh+uFsmI=;
	b=CpRaJzaXzudBjL2B34IuZPjbKFWkgy/6t2ju+FW+l6GsixlIDPmKEbLJfN1bgB2yob+8Yp
	Eldd9Qq6bS9ScxXf6xsqOGqR5MR1b5c3AbH0kEvtjaUMyoCHWMjThwBIAqsjzasMwpwXNh
	Bq1pZP8QRlutOg1HX4JUCcvWhlx8XoI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VmLCKwtE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6FDBD4342A;
	Mon, 30 Nov 2026 14:58:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73BF31F00897;
	Mon, 30 Nov 2026 14:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050702;
	bh=q7wo853ldcRjtuE10cOilFu+8lA4kjNHA/mmh+uFsmI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VmLCKwtE3JMQevmwo20lknkKZRvbqh7rlQpLpnJKWvb24dZ5dLvRpCgA6ud42yAVz
	 maHRzrJBgmaxXrLWg59doeSNrUOmMPOOQJxlsgYQRaVJs/fYWAuCJGjZGK2Euh30PP
	 QM7T86vtcmQPuU5LvP+UUk1zJX3XGo2OD/ijjX9kcOFeir+ufYE41htjSBh5j+DvVC
	 qFL1LMshn3ZEJTnV8HiW3Jj6nPgyFeL/C2xtTlTCPT5TmagsXsaAoB3xU5NYzQO/sm
	 hrkwr5QduWpGyaBP+i1rLq780RIqmZ9nCHBXC4sgLZTRTnSb/ikzBfkocYEOP69MtF
	 Sl6/yK3Wqdsww==
Date: Mon, 30 Nov 2026 14:58:20 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/slab: handle __GFP_NOFAIL better with prefilled
 sheaves
Message-ID: <aw2HygPvtVAnjRZ3@thinkstation>
References: <20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org>
 <20261127-slab-ai-fixes-v1-2-cf13b6be6692@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-slab-ai-fixes-v1-2-cf13b6be6692@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0446CA0016
X-Rspam-User:
X-Stat-Signature: x579b7x3mn5famajaki56juuhzayyzqg
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796050704-925428
X-HE-Meta: U2FsdGVkX1+Vp2iDgiUwiL51SlcvEZsmqb5V0iYlsnVOyMxzp5UKBRM25R5HWaA7I+ztQOzDt52rnIIAZdvO/Tu13Ukxgm8w0DYe+f2QX2tOkWIoTFwRiI9zd7JUXwKy6cR5Rn3oaF2R/Uz7/sixOpBXtD1FaqnemjEmLU3EV6wVtFNELM/BK4cHFBA/eJzzcA6UTPNaIajH0OIRsmRYD8yq9NqT6Cc9EnOPSjI4KG3fQF4Jg/g3ia783d2ErqOKGWxzLHDTwXcrfe2Ua2QkQ7milNrZsj826gVmubgaoUR2tR8+mL1wdSTM2+4skagy0tNdF6Vht3muTJ+3ZoITAtefRiH4UXnDG37TEWZr7c9+WgmURLBaqXJn1yMvVyaa3hgH/HRLMLY3Ds0gxSV+ZbTJ1wiLnkowxbRNWhQKPnPQmZDV0In4qDK2XV87RFhq+fHZs2LE7A0ZZKuQDJ5FIrt5O+nA4Ky2X8kgRkU2+aihxbjxeN96eZ7TShNAIw1EyL30UqCPxoarSslsuiHMfVTKhFcDYfQ6FqhuK+8nfMWMsQ+wQ/Lxm5EbbSXRKsN77ANQWarKW8rJzDEgWD2Ea8rw9VOu9tXxjSRk1dmusiYp4pSp33r3mz0IHCr+BGJpkXVv0ALtg5oE4IVQEW6D6neBEbG25ESqLi9YHTl4Rmf0qi6KDMoiBytxyWUVi1sSu4VFZJ7LE/EQjDdDujiz4NpOCTxRZ1taotF8lD+/Kp/yT3KddtL4k2CRBMT47CsMZ9msWy+UGT+J+xDa36p3fu0etIqBlMO2ty78DivdEJvXQdASmqT1kQN1VGQQRebOKWIk5/UEnjIXToUb6QSWdPv3dFMSdOE9fe9wBj9mlD5Ca6UC5FEApFrITeJpEkDNALJBS8yS9oXRCGnQFg+kKvS2ULQdSYggmUvXKNpeOeCpJkff72ncnHttZSuazAUFxPsB0Nhet9ygA/b8rQh
 5e6CISW3
 A7lhGTCzuRqk3FuaPRYv1VUcrcx8TnONfWyNPXzOF0/IFAxhatUW3XNaOStYI0DInTrJwOOxwDdWhHF59Et5kxFz1PLgo5FswV5nuwkHnlh/yF2iNBqxZjqhHYQSCKCXrxPH2um9E0hBboLwgk+BQxDoPMs/thRD13VEOejxG9USAfT4ohaoRjwGc2ezi1JOs1un70QwUHrrIuVMmPMVKsUPttbVIt1fUmoTGoClyCcL872zmBUELOopnUB5KCG6+Haa7F1iqS2uqJWCq719pibJQfdjjIoyjXbUqgo7Fw3zxOfo/zjGj3ZcgWARGj8eir7iOGRJelxRWbO/APxR8/DdB1qsRYVaO0dQQn4ZroMNFludTGZC3bQHq+IKPvK1DHKSg/fiq3j/I+N4abTSRB5LSnrk+9fTM/6FweKGfcll0SfczDM+0jVQftUt9gBJ2kt3K1DLK776HMyRvJ1B8bNoT0keLJYJgsMoKHLGEyJp7UxrYdx2Xva4nunp0kOGsHO8Sln8gg3Q9Mza4q2kSZ0MLDb9JsMw2/Zol8u1xNlVGB+4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 09:12:31PM +0100, Vlastimil Babka (SUSE) wrote:
> If a prefilled sheaf is requested with __GFP_NOFAIL in a
> gfp_pfmemalloc_allowed() context, the following can happen in the
> initial __GFP_NOMEMALOC attempt.
> 
>     refill_objects()              __GFP_NOFAIL | __GFP_NOMEMALLOC
>       new_slab()
>         __alloc_pages_may_oom()
>           if (gfp_mask & __GFP_NOFAIL)
>             ALLOC_NO_WATERMARKS   the slab is pfmemalloc
>       alloc_from_new_slab()       its objects go into the sheaf
> 
> So the sheaf should be marked pfmemalloc, but isn't. Fix this by
> removing __GFP_NOFAIL from the __GFP_NOMEMALLOC attempt.

Hmm the underlying problem here is that slab can't tell if it might be
allocated from memory reserves or not just by looking at the GFP
flags?

We should probably set sheaf->pfmemalloc to true in refill_objects()
when it ended up allocating a pfmemalloc slab and refilled objects from
it.

> For consistency, also adjust kmem_cache_return_sheaf() in case somebody
> would hypothetically call it with __GFP_NOFAIL. Just drop it
> unconditionally and also add __GFP_NORETRY there to make returns
> cheaper - in a low memory situation, keeping the sheaf from being
> flushed isn't a priority.
> 
> Reported-by: Chris Mason <mason@kernel.org>
> Fixes: 1ce20c28eafd ("slab: handle pfmemalloc slabs properly with sheaves")
> Cc: <stable@vger.kernel.orG>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
>  mm/slub.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 5fd148f11efd..20570e4f1795 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -5204,8 +5204,10 @@ static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
>  		return 0;
>  
>  	gfp_nomemalloc = gfp | __GFP_NOMEMALLOC;
> -	if (gfp_pfmemalloc_allowed(gfp))
> +	if (gfp_pfmemalloc_allowed(gfp)) {

As pointed out by Sashiko gfp_pfmemalloc_allowed could still
return false with __GFP_NOFAIL. __GFP_NOFAIL is not included in
__gfp_pfmemalloc_flags() but it _may_ end up setting
ALLOC_NO_WATERMARKS.

> +		gfp_nomemalloc &= ~__GFP_NOFAIL;
>  		gfp_nomemalloc |= __GFP_NOWARN;
> +	}
>  
>  	ret = refill_sheaf(s, sheaf, gfp_nomemalloc);
>  
> @@ -5345,12 +5347,18 @@ void kmem_cache_return_sheaf(struct kmem_cache *s, gfp_t gfp,
>  
>  	stat(s, SHEAF_RETURN_SLOW);
>  
> +	/*
> +	 * If we end up refilling the sheaf, don't try too hard.
> +	 */
> +	gfp &= ~__GFP_NOFAIL;
> +	gfp |= __GFP_NOMEMALLOC | __GFP_NORETRY | __GFP_NOWARN;
> +
>  	/*
>  	 * If the barn has too many full sheaves or we fail to refill the sheaf,
>  	 * simply flush and free it.
>  	 */
>  	if (!barn || data_race(barn->nr_full) >= MAX_FULL_SHEAVES ||
> -	    refill_sheaf(s, sheaf, gfp | __GFP_NOMEMALLOC | __GFP_NOWARN)) {
> +	    refill_sheaf(s, sheaf, gfp)) {
>  		sheaf_flush_unused(s, sheaf);
>  		free_empty_sheaf(s, sheaf);
>  		return;
> 
> -- 
> 2.56.1
> 

-- 
Cheers,
Harry / Hyeonggon

