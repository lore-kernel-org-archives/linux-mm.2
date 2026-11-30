Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C3C0606A680
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAvU8/my
Received: by kanga.kvack.org (Postfix)
	id E03F16B05B3; Mon, 30 Nov 2026 09:10:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB41B6B05B6; Mon, 30 Nov 2026 09:10:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF0E66B05B7; Mon, 30 Nov 2026 09:10:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AFE0F6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:10:29 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 48A93A0A9B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:10:29 +0000 (UTC)
X-FDA: 85491970578.07.09FB430
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id A8672100010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:10:27 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FAvU8/my";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796047827;
	b=AdhG/mCHNHzOS/UJX7kFdy4f4miWqtJ8riIa1nz10dMyhEih98QbfJ1P9gMmJdY7dzyW3F
	UfE2X9XOh80Sa7TdRcraCg6TmZS13Yr8SoS9Z0ln+Nqle1uFgPOwl4k3gfaROkeIqBcMXS
	8/h4ZrrjP7KudfPHXePPLTyBYImhDuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796047827;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ooIHQe27KOQHTv42nIfdf3Uddrz0K2hyIV56OM2+Mpc=;
	b=0HFWJxI97sEg5c4JGyLltq+klCnXuvODRlIWs5ZpVjScipZpK2Cl7/wuTouy3CQ/N+zhSF
	64ozVS4EwyTIy1xTQkoEDwuEJ92c3HoFpGsE3tpdF715BOMSmugoRfnVa8Yt4uZTkuCKP2
	/pWUw6fAaC5khRHsK/zRhwqG12zhMls=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FAvU8/my";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 48F5860D22;
	Mon, 30 Nov 2026 14:10:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0231F008A0;
	Mon, 30 Nov 2026 14:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047826;
	bh=ooIHQe27KOQHTv42nIfdf3Uddrz0K2hyIV56OM2+Mpc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FAvU8/myAkz9yN6t+U9o4LqqJhsBJ3WwplD57ZOEkD0NxPiTzSXXC9TKv+ycTO772
	 /bEDZqBLAV0sgrRSB51rbhbzvmqTfdS5zUCLdn2IkBFgzK+JESZYRbdAuhaWyQlJDz
	 YEoj5ZsVCJHA4DszkYTNPexqxvUUzJ1ZhwqLYLpWou85IgDlxawxQ9hBF2MzdGPjjF
	 3n0A+XVdQ4Mu4AiB5gfZDlFwsN5FVFmjeEjqnqNcuyXTKZVZ2UednsI2Pu+p5HuRLH
	 dXaZQyK9p64cRaK2cxktAFqLyEKaIIFMHfyneLj6CZUJLAxb5J/rCkQEAW9Vy4M+Kl
	 fNIESz2ByR4Pg==
Date: Mon, 30 Nov 2026 14:10:24 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/slab: drop __GFP_NOFAIL when refilling sheaves
Message-ID: <aw2Ah-_g0LGyRXpo@thinkstation>
References: <20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org>
 <20261127-slab-ai-fixes-v1-1-cf13b6be6692@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-slab-ai-fixes-v1-1-cf13b6be6692@kernel.org>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: A8672100010
X-Stat-Signature: k9bcpnkspm8695hfyi7mb5i9xmm3cr66
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796047827-497463
X-HE-Meta: U2FsdGVkX1/fGq9O6MGsA+GBySBmxIUUQQQ6nwHO4idfuy3oMGRS7fK5MrCeBAHzABkXiMXQzKUvMvZVM9GyIB4Ya67nUPpnYFEofTipGmGes0fBJXJLiFt13iWtg8W/vQdK6dV+5cRnIuKd/qLeX6s6+mIduYllWfAWQKnjRA3XrQMSWeNmbBdIKVK6f1E1Rl4q84ief1fdnHrt3cSoLDbZTD6/PAn4i6+fUBAvMnbfDtfNMYaOhJgG63OSQk5KJpBqQ9V+sTut6SHKn1xTxh2IRSUf3VEOIb51UAgRb9PnYrGhi2As8rWOwXpn6Q4VxtIzMsoN20qIdvpUlVjBeDw8DvgCIzqRZn0/BpR1PrR32dAEN/FpcZexnK0O23G7RQeFW0lEZMTGMJBAlzf0rujWtDBWFDY6QkZhTVEBHs1izH+HRYWFeQe6058n003O567UtWQm17FVDGis9KC+mNsGciP6xycytv/e20qXVzXZXaiPgBhNU7rp5QNnXyYYvwEDJabAWriHgMXvsebqrcXLJQRZfz45ACLaneIRxXer+10MPfL575iontOAqf7qkv0PBD96p+6zuG4Z4fOidgZkgVODTg/tIAoc8IBbyKACz5pI50vWkk3lwypcJEwahAIB733HGhD1hrdaIwoczRSIxLBRUXrTeeWWGzTw6IrOj3J6dPwVRFOJc3snImBpYTXwyM+4i7wTzIkqQ9sCYcjwL0dbuvwRRWk/eGFB4rim32GMiHgqmmYb+6YweSBtnvLDgfWcbwBtcKIISVL9uyvXHCssecrc120cBVloWIeeFgUKRiFzEucNggjCItHOLasCAWCZT7QxDbiUM5iqIU5l6SJmziPlGIsOuhI0jNKmKl/KiMQxmrhV3Kqoq9YxnExYwRZlpa1poStE4NG4QK1bjeV/8e4I4tAwG7gFNPnYqAzmrVNJam/8vRC1OS3oWUeOxdMYORusyEeazEr
 8T6OG0Gx
 klPEN6O6nDBXejLik8Up4j73JMHRviVdnQq0s5O3HF19r3Dilf31A9RZQBajUQaKTsyAwzto69S7NlirCEf0lDp5IhYDI5xXu+Xe6DkibyWiWBzl/nQtpto3UtMHwfmnUDy+9bNrW6wm4XnxJQo42B9oc3G4Kg4UOJ6YoXtn7MbwyKLWh/NsKcyAhraefGx8R/TCq6U+qObNV/VfoqREsdG4SfYr9YOiP0gEDC93Tma+NX6eurbWU7XTdyJGWn77dRbxKqgs1nC6seZUteJ7X+IQDIHGoMTIWLOMGjFJM8JhD1vMN5A8WlOsCjiN4XCwb9Kj8inPWFOBJY6Ut2egb0PfJFAGFljmw8hfvvZ92r+vFNVPg65zXVKMlsNcEFA8Cx2OfEW05DE91+gpNZ7vvY6qTmpbY8946yqssZhF8pv8Ml1TLC4GGuctjsIpq0Q5yg4Ar79SyA4WnO4rCrGTbPCbW6sv/J7yO42nYE3pXsP+4MtD9VHTdyihJJJ3aHuup9VJ01szTAHLH1UE3NAdxvWoc5kBR8bGMeJd+6J3raVnhU9hR4I7Or+cyuBKLaZVKnXzYSvpo+izYopE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 09:12:30PM +0100, Vlastimil Babka (SUSE) wrote:
> A __GFP_NOFAIL slab allocation in a low memory situation may end up
> refilling a whole sheaf from slabs (possibly newly allocated), passing
> the __GFP_NOFAIL to all underlying allocations. This can make the low
> memory condition worse and it's unnecessary, given there's a fallback.
> 
> Given how we use __GFP_MEMALLOC for the refill, there are also some

s/__GFP_MEMALLOC/__GFP_NOMEMALLOC/

> undesirable corner cases, as reported by Chris Mason. If the allocation
> happens in a PF_MEMALLOC task (which it should not in the first place,
> but there's no guarantee), the following can occur:
> 
>     refill_sheaf(gfp | __GFP_NOMEMALLOC)
>       __alloc_pages_slowpath()
> 	WARN_ON_ONCE(nofail && PF_MEMALLOC)
>         retry:
>         reserve_flags = 0           /* __GFP_NOMEMALLOC */
>         goto nopage                 /* PF_MEMALLOC */
>         goto retry                  /* __GFP_NOFAIL */
> 
> The allocation will loop without reclaim and no access to memory
> reserves.
> 
> Additionally the slab page may be marked pfmemalloc, which the sheaf
> refill does not expect and handle:
> 
>     refill_objects()              __GFP_NOFAIL | __GFP_NOMEMALLOC
>       new_slab()
>         __alloc_pages_may_oom()
>           if (gfp_mask & __GFP_NOFAIL)
>             ALLOC_NO_WATERMARKS   the slab is then pfmemalloc
>       alloc_from_new_slab()       its objects go into the sheaf
> 
> Improve or prevent all of the above by dropping __GFP_NOFAIL for the
> sheaf refill. Also perform all adjustments before potentially calling
> alloc_empty_sheaf(). While that one already clears __GFP_NOFAIL, it
> should also get the __GFP_NOMEMALLOC | __GFP_NOWARN flags, since a
> fallback exists.
> 
> One consequence is that the WARN_ON_ONCE(nofail && PF_MEMALLOC) in the
> page allocator will now only be reachable from the fallback and thus in
> case such a caller is introduced, might lurk undetected for a while. If
> people think it's an issue, we can duplicate the warning here as well.
> 
> Reported-by: Chris Mason <mason@kernel.org>
> Fixes: 1ce20c28eafd ("slab: handle pfmemalloc slabs properly with sheaves")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

>  mm/slub.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 145a32c334cb..5fd148f11efd 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -4807,13 +4807,20 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
>  	if (!allow_spin)
>  		return NULL;
>  
> +	/*
> +	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
> +	 * succeed, nor to warn on failure. Leave that to the fallback.
> +	 */
> +	gfp &= ~__GFP_NOFAIL;
> +	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN;
> +
>  	if (!empty) {
>  		empty = alloc_empty_sheaf(s, gfp, alloc_flags);
>  		if (!empty)
>  			return NULL;
>  	}
>  
> -	if (refill_sheaf(s, empty, gfp | __GFP_NOMEMALLOC | __GFP_NOWARN)) {
> +	if (refill_sheaf(s, empty, gfp)) {
>  		/*
>  		 * we must be very low on memory so don't bother
>  		 * with the barn
> 
> -- 
> 2.56.1
> 

-- 
Cheers,
Harry / Hyeonggon

