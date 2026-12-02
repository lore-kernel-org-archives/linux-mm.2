Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4B6F606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ol870kPa
Received: by kanga.kvack.org (Postfix)
	id D36DC6B0634; Wed,  2 Dec 2026 14:22:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE7146B0636; Wed,  2 Dec 2026 14:22:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFE5A6B063B; Wed,  2 Dec 2026 14:22:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F6B56B0634
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:22:27 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5760B160472
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:22:25 +0000 (UTC)
X-FDA: 85500014250.03.61B0925
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id AFE254000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:22:23 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ol870kPa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796239343;
	b=JANZvL16NCfNkmHhZrx3YB3NHKZyWVVWRdyj4cY7/Y3fPAkMwiLx+RjiWKqydmjy6yTMED
	FqOGCT9tQSbu8dtFyoCdjXr7eBrxc0yam2ZRQSuLaTAM/cYm6RNL+oaMUGFYqQ0g2qJ5G+
	2i0vml8IsJaX33m5lnIF0MAqxC0kGz8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796239343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TmfMBhfaad98D9SaPZcz0wnawIPUpdaDdz/dEEwTlDY=;
	b=dElUIapStxVRc6DzVMgXK2oTTlQd8KDYe5PYBCULSqbeCjsPNzGtlU9cg+0sCAUFPzgqCT
	cyT+BwyOMq7VXoOhrjLQbYqdf0/tJme46ixg3VjJmAyTItK+qOX0Rk69iJojnBqWV87oHo
	MxvgHvYDWUUeUAeKFB2Drc2mT7uLMuI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ol870kPa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF378615A3;
	Wed,  2 Dec 2026 19:22:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2401F00896;
	Wed,  2 Dec 2026 19:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239342;
	bh=TmfMBhfaad98D9SaPZcz0wnawIPUpdaDdz/dEEwTlDY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ol870kPaPA0V8Mky3aCEDsYj9l8mLnjJtgnzrwrsBdYOyCKA6pL5EB4N+t6A8VTnh
	 HryJMPjRkwp9s9qh4c3MufnQFBWkOSTblNgrIOCEYuiseIs40RD7pof/oOehN94H0f
	 OzKdTh1ykQ9+Dl3SuPHZg60YNfts810mqpUPEP2N2MGXSx3v2oHjJUvB/0XzhgcOJV
	 JJTvlfkeTz82eXqmmbogkI9bIDmhmhjOArD1fD5m8cTI/fHKYwsBrqRyMzvCmS0lHE
	 31eqpiqrnkQBVUe68h3ZiIAno2hQqaiEpm7nVdq7VzlqKM8+TV+IqrVYYOGcQR+GWs
	 kZy5jRTv/N3BQ==
Date: Wed, 2 Dec 2026 19:22:20 +0000
From: Harry Yoo <harry@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, mhocko@suse.com, Andrew Morton <akpm@linux-foundation.org>, 
	linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 07/10] memcg, oom: wait for rcu_call callbacks before
 retrying reclaim
Message-ID: <axBt-bpsIh1CqjJL@thinkstation>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-8-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202095450.296675-8-mhocko@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: AFE254000C
X-Rspam-User:
X-Stat-Signature: kuksxwzwi1ekm77s6acf96uieb5dfhtz
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796239343-908362
X-HE-Meta: U2FsdGVkX18fFaFZC2MiTnW2NOkPhKlSNJSBOqhbe0i6DoHaT3EygSPuHJXO7e4CL4MYgl7j6fm4R0W8y7FQqTHbmj0v/SwVe7ElJaBB6XICfX6AUzXZi3zsalx0NcBIdjDjpCj9VCdlmmbl4kJd4T6DTsXpw/pZD0+hA4vINJ0oGNumVaSl+f2V2fE9CkgajbQs1bN1qaUZO+1obzXyCaHwbiHyOM6Xgt43MIOzCsm1gimPpXsS12C3SwS2Tx0c6FB7RuNs21aFVeejxTLtv/Ji4+1WTKZS0yFvfg+JtzLnSqopNGp32jZRufCOKgtVONfaFVqcYGbvoFb9ElbKb9O6fqi1tf/hWsX4/ILCCE3NTpUDCT5chSbIT8ZlMyn/M09lDMploXySx8XFZjOyMYZMxFUU7t1z1OQzofeYKMifgeL9KmSEIlInnIppirB3BlMfomlkSYbCh5UQ6dlvg/25FjzYN1u+aD583n1ir/pb3AHUHAIbbcFRL590ISiFeeI8ReqXCVwLs6zUC1SNbii+y3QIuF59Anp3XnbmTQdAfl7uJNC0vet0Ml0uJ3DWWOBW8EO6HC4O2KQ/ZC4lT0LZxXgdpQRXdXBNC42Wmi9n0Bdf7XQwRwjNi/yr8bnoyqmOk5ltyxMOy1vVvq5ZCuM51NtgWrANSds+NsC0XTs3qHzdoPEDCW6hEDa1Gy6HJKFB2XTLM/lg1r3SDscggaq1IiaMLdzNeZW4QIG8mejrbYd6pvQeKthpZWzF0RPyxtX4CL8thOBGxpt47GAirIHWYcqvXkTgJSfAzpBDKBYgXpEGIhR3Dy+UJOB0CZx+LmIFo0tfuWCUKkwOx9FTaJMTvNzPU9fvbSiq5b+gsVuHiNt0ZQ33syNQ3HeWM/dYMrx5VnEpHCEr36BPD8jz9LBH7Fhkv1aHgIYIE2bk83eIt6cP69sSZnGDn5G3QaGygr7GnVRU/mvx8yoiikh
 2cZL1ZKb
 nCaAJqDCRnA70hSL55GZ8vDSFHQlv20ZE62KmhXLphYwupCA5d89wuTonM3qHomVzWtxQLIxtsn9koG+lxGWfj6U7ZUJl5av5s6hqYmJ0Rop1PUaMi/eZtHeujlKx7F51yms7Wy+lk+PE7K9TvNgl0UcGEdv2+qb7vhyfvU+LPVpquNWl55/cojv3NXeQDnz/nue0FWNlPfA14gzsGDbtLuvfyeNy0hvo5os6a675ZBZizeo2QWC3lyqyJwRvNQ+IfR4Ad+hUYMb7fRjqFMzGvf38fPZY2cdEWs3QTGEDncj+mH4fr4X8WD+8zbCZ3PjhEYVhcCLSXa2IWT7i59yPOiyE0OsMGjJBHSKt+dUO8dMfxjGQEf5cI6vjmqbaavXwhMAJMGMLDnjSk5VY0XiFGq9zPjW8NDCtXy6bGjZIOVqR0qf/ldo7CkN3Nkcx0K/gozdiNGTVj3WD3UHcacOuDbMpJXvTMUhK27RN/vgwiws3S6JDlWzbfyEWRj80lgrBhUk1cJBbwTi/CGmQMKefc1MINPTJ6lKXpK+O1mlffxpgAKwxMv2SH7GBRxfpyT3YcmA42kvvn7Va6omGUUofWM6osuMCFDWz45eV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:54:00AM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> In a memory cgroup with a small limit, the OOM killer can kill a task
> while most of the limit is taken up by memory that is already queued to
> be freed after an RCU grace period.
> 
> Memory that was passed to call_rcu() stays charged until its callback
> frees it. The task_struct and the credentials of an exited child are
> freed that way. With MMU_GATHER_RCU_TABLE_FREE, so are its page tables.
> Reclaim cannot free such memory, and call_rcu() does not throttle its
> caller.
>
> So tasks that fork short-lived children can fill the limit with
> memory that only waits to be freed. When a charge then fails at the
> limit, try_charge_memcg() reclaims and drains the per-CPU stocks. It
> then calls mem_cgroup_oom() without waiting for a grace period.
> 
> Call rcu_barrier before retrying the charge after unsuccessful reclaim
> (slow path) to reduce this potential issue.
> 
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---

I was wondering why we have to call rcu_barrier() for every retry
instead of just once before OOM. Retrying memory won't free page
tables anyway.

Apparently sashiko wondered it too.

>  mm/memcontrol.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 84f4a8fd4d16..a8dd933273c8 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2800,8 +2800,11 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
>  		goto retry;
>  
> -	if (nr_retries--)
> +	if (nr_retries--) {
> +		/* Wait for any potential call_rcu memory freers */
> +		rcu_barrier();
>  		goto retry;
> +	}
>  
>  	if (gfp_mask & __GFP_RETRY_MAYFAIL)
>  		goto nomem;
> -- 
> 2.56.1

-- 
Cheers,
Harry / Hyeonggon

