Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D9FA606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTJM9cZx
Received: by kanga.kvack.org (Postfix)
	id 1ADE06B05BB; Mon, 30 Nov 2026 07:30:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1858F6B05BC; Mon, 30 Nov 2026 07:30:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09B146B05BD; Mon, 30 Nov 2026 07:30:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 960156B05BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:30:44 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2D716160991
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:30:44 +0000 (UTC)
X-FDA: 85491719208.21.EF8E309
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 50F69C0020
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:30:42 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dTJM9cZx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041842;
	b=cdVtZNp6deQJfYmfEygI30bpkR4+Zh+Rfs3c1LPHPhty3ca9o0iipCCwuOKQeaXpvpIBYr
	TfLZIb5j+/fE13gzAlvetG1cLxcOPJSZLk2j5JW90tLbwQqSK/RpuGzxlXL2Bqsin8MCF7
	xgcKOdWEUFyCBPZBlcHCsQHAvEeeJs4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1cjk+4D6/DaqwN37SQjzgr8qUSV1Zihuk8RTh084MDI=;
	b=NSkIz4rv04co9bQh5he4uQ0t9tYYmowcWbFA+e47H+LQTIFRtBqo4cqYMJ0up4CRGtXjlk
	Ku60tRbnfONJlDpB0iXN2osUh36pWKHeJax8Qc+BtCeG4raDioljzzA8kxiCBrurVHu3xs
	EGw4F/E3UVFU49sBlOvYe8SABJPsW7I=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dTJM9cZx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CBDFA61FF2;
	Mon, 30 Nov 2026 12:30:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BB31F000C1;
	Mon, 30 Nov 2026 12:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041841;
	bh=1cjk+4D6/DaqwN37SQjzgr8qUSV1Zihuk8RTh084MDI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dTJM9cZx6bhEp90EANqA/sWI2fi56YVvVQZ6zJ0DqbJqi6OzVGrWMpTFgpggTJwlk
	 NAs3SSPzs1p6AWOYqcEMetzLm+SftjlVUk1hvzr1cnqC89RcGiJ5+RS1ke9f+xAivS
	 YQ/+l0tRDB43Sm9s1KCK9yy036rNYMyOE0B9DUC9MLlw/7gEZQEtFHaBqyQD1GJwMw
	 CBqoEhaEEJZGLnjb8Nli1IdP3KK/pYJIVPe8xnaIAe5KAJeyCK+MuTFvsd4Y9xFV+r
	 oknfNmxazb1DOaZ7dhZ54V6vNqEkJwAZvY+fEhLxZGCa90PEq5ukAF8vKprFftKR6F
	 JBLMcvwY/OzSg==
Message-ID: <245d204c-dd94-4ca9-8676-d277c212806c@kernel.org>
Date: Mon, 30 Nov 2026 13:30:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm/madvise: don't declare OOM for MADV_WILLNEED
 swapin
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Jan Harkes
 <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu,
 Andrew Morton <akpm@linux-foundation.org>,
 David Rheinsberg <david@readahead.eu>, Hugh Dickins <hughd@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Pedro Falcato <pfalcato@suse.de>,
 David Rientjes <rientjes@google.com>, Rik van Riel <riel@redhat.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?=
 <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>,
 Stephen Rothwell <sfr@canb.auug.org.au>,
 Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: codalist@coda.cs.cmu.edu, linux-mm@kvack.org,
 Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-2-e46b2b1eb435@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-2-e46b2b1eb435@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mgx4enck73haxz7b6h6huufeer18rrq1
X-Rspamd-Queue-Id: 50F69C0020
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796041842-662474
X-HE-Meta: U2FsdGVkX1/OX2ICyctSprks7sFq4cEmheDQJb6BzoC66IF0YVBZ03btWAVx9L5wteOhZIhNMYY9t8iWTqe08lo5Ojwu7qToi6NlYUkbbpLf2qKXrobLRItwLTR/ss+Rjz2TN2bYibRAcqxE9jduGscztCRcaS29/44W39vHCEhTqCyA6YIV0H/6DskUNqjrX9hLqxcmU5SeWO4vbElbzV2VgtwO0V2aeLZfo2lt5NcWoZx2QKDLLHb5qdyiXbVnflBFz/R+rMNr3F+wZt39mPaUfTads111GLMJyzvCXdg0FXmfeRQcbQVLPCuMuPV7eEBVzUUAP409gWP3lRWJxt8oUyC4+J01A9PERk3t/hgFCHOkfh8X/vYD79N1R10ZLkOMGVW0baoGIkhFufH+GIcvtVYVvpotILAaC15j6yDYhnYtmHa5xPjxFq2E2QNelXmM91Y9u6vlR2dAWAVtr3PJKou4NHNYHjKEDIMYE0QMixynE8kdYIdxi9HqxO4sMs3gi4jOHwp4dJEhhqR0/qWMzEaYE65niOUE01X1htECkpgzBsH/LwAn11or0y1mcwKo0giilKH4EowVAEjrBvPbIoG7Q6+3vkq+GyxttFlOBvFEdBzQWWn/WRkcNdlp/kJB+4Xqp/1xvfJY6lti1980NSKDF5jb5KeVxaY2eeiJuEb7LHtAoCRGFlyFpWhzijkOcqwER9IOmpAmoGrY8aNF9kFMTbjwb0gVKCBWPojTuoMlIDH6batpxvkV2Ez+YB+qoKvE3HWaIaup06tnnMGgPdHQ9R0JCA6Wf9RaWvDr2t/GvHb5cCC4r2kqOGGM/qdRdAwUDxxTkZVYO2CeXzc+0o4+tsMliW+zOXjew6RyGMNxBCW88TDL+TJWkOMvyOGdJtKXjsc01l1Eb+KWlh2eqoyla1nk3y0Xk7r0MaeTqf0sn6cNbgXydbKdDWhGk1XVX1Ge5sY5vdu3ZJD
 NgTBp0w0
 0IIjqdqBxaSjOVKy5bqy/rgUwO+2L0EBCmO82dpmePimRwj3RQlA4DoN3W1m6IdVrOmYga/OnhtB8vYndFzFJ2qa4WvMCAZ/i7740BMyW2N1cUq519cOKBCclP5w7vaQQcdYKLvDGDpzb41R2bC1r05SW00ks6qQiOmr8mh3HZBAEMGWrvt141AC1vnFB7vJ5rZv2gHkickzJiLAqHytFws7KhOK9aiihEUs9N7DP6f3R9zetGCQidddbWGF+wBgs8cEwv/hc7ctl79Km8rnUwKk4CY6vq2eT3XvDcFK4TmPCp3za0dhYY+F4Q6ZB5SDMjmeu4rBa7bbFs380ej5zEuwnvtKWL2lH2UYU/hWpVKhTsRlbOunQWeiUhGSaD5zBci2SIhIKOYEWWPVEpK5h/Q8Uv+5MaKbiGqfTcKeXZLwxKTwg9ffwWJQr1C0svgL1h62a/is4beXFuhclJ8vhOPVWJdBeahVOnFeOmS1bhNXlncyctTrbPU7zzn7Jg5+ixapy4WAlK6CXidzEecyluddUVNip1vRUS7r7+YxXyBoIFKE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 20:45, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> MADV_WILLNEED on memory in swap can OOM kill a task when the memcg that
> the swap entries are charged to is at its limit.
> 
> The hint is only a prefetch, so it has to give up on a page when memory
> is short. But swapin_walk_pmd_entry() and shmem_swapin_range() call
> read_swap_cache_async() with GFP_HIGHUSER_MOVABLE and with the gfp mask
> of the mapping, so the allocation and the memcg charge can both go as
> far as the OOM killer.

A lot of the "can trigger OOM killer" AI reports are utter garbage. But this
here seems like something reasonable to do.

> 
> The charge goes to the memcg of the swap entry, which need not be the
> caller's.
> 
> The fix used here is to allocate with the gfp mask of readahead, and to
> flush the block plug when a page fails. madvise_do_behavior() plugs the
> whole walk, so the swap writes of reclaim can sit in that plug. Their
> folios stay under writeback, and with no retries the rest of the range
> can fail as well.
> 
> The hint can now skip pages when memory is short, whether in a memcg at
> its limit or on the system as a whole, since neither the allocation nor
> the memcg charge is retried any longer.
> 
> This applies in particular where reclaim has to write to swap to make
> room. Skipped pages stay in swap until a fault reads them.
> 
> Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiation")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: commit message tweak ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  mm/madvise.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/madvise.c b/mm/madvise.c
> index ebb4ce7daf6c..8b56f7aea935 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -196,6 +196,8 @@ static int madvise_update_vma(vm_flags_t new_flags,
>  static int swapin_walk_pmd_entry(pmd_t *pmd, unsigned long start,
>  		unsigned long end, struct mm_walk *walk)
>  {
> +	/* Only a prefetch, as in readahead_gfp_mask() */
> +	const gfp_t gfp = GFP_HIGHUSER_MOVABLE | __GFP_NORETRY | __GFP_NOWARN;
>  	struct vm_area_struct *vma = walk->private;
>  	struct swap_io_ctx ctx = {};
>  	pte_t *ptep = NULL;
> @@ -221,10 +223,13 @@ static int swapin_walk_pmd_entry(pmd_t *pmd, unsigned long start,
>  		pte_unmap_unlock(ptep, ptl);
>  		ptep = NULL;
>  
> -		folio = read_swap_cache_async(&ctx, entry, GFP_HIGHUSER_MOVABLE,
> -					vma, addr);
> -		if (folio)
> +		folio = read_swap_cache_async(&ctx, entry, gfp, vma, addr);
> +		if (folio) {
>  			folio_put(folio);
> +		} else {
> +			/* Reclaim queues its swap writes in our plug */
> +			blk_flush_plug(current->plug, false);

No idea about that magic. Let's hope it doesn't cause harm :)

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

