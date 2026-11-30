Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B75DD606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSTK6lIh
Received: by kanga.kvack.org (Postfix)
	id B5B986B05BB; Mon, 30 Nov 2026 10:14:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE51F6B05BC; Mon, 30 Nov 2026 10:14:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 986B36B05BD; Mon, 30 Nov 2026 10:14:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2F7396B05BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:14:45 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 247C6160ABB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:14:43 +0000 (UTC)
X-FDA: 85492132446.01.774FF0E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5B64F20008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:14:41 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oSTK6lIh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796051681;
	b=6oGSrmzERg0Uzs9JxrhIbwmQLu8FmYeGapAE/bY1c0zvKpVctdpls/fiRblT32ExCNTcdO
	sRNryTHpkEbDf7+0iT2twBTXK1TManfhiI2aXcuibZHWlMLWqK5WqFbo1QP2Q3TPiE5WMT
	bDgD4f5wiCjUE2PxTRI5a1hO/G8UnUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796051681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kz+8dGmAHx0N8xMIzrGUkuqEnVBhsJyGM6Fp5sCABaM=;
	b=KMrG9EZkRw315Snb5sKEFTkr3EEeUw4+xgvzq8qGITOItwcxhSXHInLLngHHgu6lQmk9kB
	57TDBYML79ZZi/Z2Sj+n43VwFCinFno4UPWMUIzT/ha9om4/+i6rlXboXXUz8Gj8wyIjDF
	u37tLn8c35HFnOhHnaKabZ2QUyOBPuE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oSTK6lIh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76DE5404AE;
	Mon, 30 Nov 2026 15:14:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5069A1F0089A;
	Mon, 30 Nov 2026 15:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051679;
	bh=kz+8dGmAHx0N8xMIzrGUkuqEnVBhsJyGM6Fp5sCABaM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oSTK6lIhD6gdWu8EajLB++GRWQzoyxdApCHtSxyyL7hg7nC4GFK2yh0d9sgd1QHGu
	 emXkCDYTUVvQs+ppgdfpRMUSOHC0CCFRs7F8mVRsSuSWBF00ILuQEK7DSs51eitToS
	 puHaOkcOcqinOJwVrW2DK7AnfTcuyghADXZg8RubupA4xfPdteUCATLuG/5NkLjUPH
	 lBDhpaObv+kzWJGdm06MatkQMB61XIE2apS6/wh58IncxtH3NU4sEDJu83giWvTj5F
	 Sxkojg3H+Y5sgUpdX3Y5yYpEj4RM9RHeuylpln09qM+6RmsV34o/46vjAcO7iwjKAA
	 W9LJeuiq/XtYQ==
Date: Mon, 30 Nov 2026 15:14:37 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/slab: keep caches that drop debug flags
 unmergeable
Message-ID: <aw2SILdLhNrtW5_D@thinkstation>
References: <20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org>
 <20261127-slab-ai-fixes-v1-3-cf13b6be6692@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-slab-ai-fixes-v1-3-cf13b6be6692@kernel.org>
X-Rspamd-Queue-Id: 5B64F20008
X-Stat-Signature: dhmpq7qpj1nbwr34xtta8mez3ngzgmu4
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796051681-770124
X-HE-Meta: U2FsdGVkX189i7Abv3ByYrE0RQYbIHnhQz95qc4abyK6gdZOctkIMP/v3aJAxU1Sm2Y3sj2NRIGeg58Om8tN/w6FFuURqrQCtalfRVGeuiP/WVnMG23asCQ1zzhWfJ5Tt+WBBH/HtzYkMxnEQjK+EhyC85H1sGgtEb3tCV2W1fHJEk1rs/FRrOetJxTNHXBdhhd6LwTWKSk2hyqyIvl8qH+0jHU3AEsqCZ8VttaItDg0e4L/asgk4OcGHXK+UXPGqOPae6ZW6hhIkLJycGvASS8JLu9TvWrELmk/42+7U3Z71cAZExkTSxmPdc815iRQDuko+aHCZ3yImgtxznEvsOjfK5IL/tg5cqRGHWuUjofIrI3Yoe6Xd62X16wre6cM6FshanRlTFsdsb6y/VXhL0C+8seWeHpVpS71Wc6m8xSjp9Bttvgkr6S1b32vADxTSlqPfgrlsDN2EQV4rPvafFJ/K4bK9Y46ilZLOkrCZ4zdGUVN+BMs3snmONy3egMHXQu5WIVggAv2uXPdfyqdAbhPC51b8WkhBVPu/+I3BItHcKCLdOoFP9VzHd9EGLaMbZ2rD89ufQDupiH12N0iSjfYouHy+8MxEaI5p91pLGpvLLQTvspeklJoDAQ3hkknmkR3d3TmLS1W/UK0rqbjsAGeSuxv0Rtis92HU65Xo1OI6Ir192JKaPVfKE/yn+x136AKt0R7MA66YGEl0HcRKBu922Czap2rIA3uRkpf/+E2giyfEQy/yfqkgGiEmngSrFUa5euGzyB8JTRBftjD2WLpq3vM1eZGNRmIOh0kDNul1SG1hPT9IuUX62TKPKYIuPxg307e2SndiFGHxIDmtW2GcHTMIxtT+GjimAuoPZGBa8USpufZGaaoJ8NgXG/HKASTQcDL7U6w0FzkbBkvyA8C22CaL6Ud52E+LaqQZ0hG9iAP99wm+qFxRH8lEAPhZeaYyxSoOghCQ0FE97l
 B+4FGCo1
 yXM3CSychRdfZLdoACZQrZV7bpUBoIQ89aoXXGnBxXhfSgiJrq0sVkXcdY45kbmcaFykPVoo1/PG95RzN1D08rejCRHtYuBmc4VAwEOJU9XtVG/Dq93C9i61RTV8Apy/TgO6hcnpnBKekeCqsaoMiGOnTAH4ZcETTsI7AgXBw470GQOIhpFGWo62b0lhNlXMq6XkR+TsaNYiwpM3rxczySD+Qkt+y1AOHMMg1k9I+plDR1Gs82NnHq7AlYLfA5idumxNR91TtDJltWnhwjKjNLPyn8QIhFBytmvaFqC10pFNysatgssu4Rwjnpp7zRoIOT7Hr4wcDAteNF+Aef1qeULgmHLKrNVHNCzBg+DRhKxckivW5DYxTt94cpK33D9Z8H4xp6ft3G5RzWZAs0duplDNDblZo7M7r7Nf1CnDrP/qVGQnlrD2sn9BcIsLM+ulSqC8au1OGC9YJPvA41U2QIgqohNwzPUmJxGtRvRy23Vit0eyoojQ9GuQslXbKeB9tkxl/uRGlvrIs+BDcwec2w349sphyiVa3B5cs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 09:12:32PM +0100, Vlastimil Babka (SUSE) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When slab_debug boot parameter contains the O flag and a list of caches,
> two caches can get the same id in /sys/kernel/slab, so sysfs warns about
> a duplicate filename and one of them is missing there as a result.
> 
> create_unique_id() builds the id of a mergeable cache from its size and
> flags, so caches that are mergeable and result in the same unique id
> must get merged - otherwise a duplicate id would try to be created.
> 
> But find_mergeable() doesn't merge a new cache that has (at that point)
> debug flags, and with O do_kmem_cache_create() later drops the flags
> that store metadata if they raise the minimum slab order, and the cache
> can become mergeable again, but too late. An example with the id:
> 
>     slab_debug=OU,sgpool-128
> 
>     biovec-max   mergeable                              :0004096
>     sgpool-128   has U, so not merged into biovec-max
>                  later U dropped, so mergeable          :0004096
> 
> sysfs_slab_add() has a check for such caches since commit 11066386efa6
> ("slub: fix sysfs duplicate filename creation when slub_debug=O") but it
> tests only the global slub_debug, and flags given for a list of caches
> don't end up there.
> 
> The fix used here is to mark the cache unmergeable when its debug flags
> are dropped. With that, we can also effectively revert commit
> 11066386efa6 since the global slub_debug is covered by this fix too.
> 
> Ideally we would evaluate mergeability with the O flag precisely
> (dropping the U soon enough to merge) but that would be a more involved
> change and probably not worth the effort.
> 
> [vbabka: revert 11066386efa6, tweak commit message]
> 
> Fixes: e17f1dfba37b ("mm, slub: extend slub_debug syntax for multiple blocks")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Co-developed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

