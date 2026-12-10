Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 302C8606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 23:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOXKqA4J
Received: by kanga.kvack.org (Postfix)
	id DFB976B05F0; Thu, 10 Dec 2026 18:14:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DADA06B09B6; Thu, 10 Dec 2026 18:14:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC3176B09B7; Thu, 10 Dec 2026 18:14:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9E3C56B05F0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:14:57 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 12B7EA8538
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:14:57 +0000 (UTC)
X-FDA: 85529630634.08.393D8F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 70CB740013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:14:55 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JOXKqA4J;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796944495;
	b=FsZ8ioHkw66eDTWtNdCUteIIrGHduSh1LLhy8ZF8q8PKhyBmJhlUe8BAsjGkB8QVAykNTF
	L1rNa8heP7QBrhXbClp0ezWPuMwhdHVq29CABv77TwiBRtsQTFUhBgmd76x7dCzTWpKLgA
	cgTmj47TxcZlu674mMvdGA0u6lEbXPA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796944495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I4Pp2gq1Hh+hjfo8rwJ3eJono7bz0eZEZR4SuTn0/IA=;
	b=NmsJE1R2UABLQd1qX9a6OYikqDtofw5c4lY+6QuJZk6LX8zBNMg5o4Th5xrv6qWxvFP+LC
	FAo8Ru0HD2AE8R836moaRU3bbV2f2E3LIHv1L0oVSiBTaydyCoMaHUeUUl9npkbkqqKQ4H
	KwdMlJ6nAwLQbzQB1XfZJDy9GCDEviQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JOXKqA4J;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E280A61F3E;
	Thu, 10 Dec 2026 23:14:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2301F00A11;
	Thu, 10 Dec 2026 23:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944494;
	bh=I4Pp2gq1Hh+hjfo8rwJ3eJono7bz0eZEZR4SuTn0/IA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JOXKqA4JA39jwWPKNs/Re78BAvOATnZJEvOMnqV55z7qrnXV0k8hA11HZEJU+Lkbg
	 1k6uSEdPAfRs+pStW469ze+ncfxDdjIyj0Q9HKxX99A9qUFnYPHwTSe+IS7/0F5Mkq
	 +abLKoysmpsHGkhyd9iNw9URAQVFuvu+Bsmh/9RgKPfFXrIRgjL7QkSDClWZCOwoSf
	 Y7Yq6CP1zQPRR/y4knXMANeJ0KvGdqNlboKqL/a1NCqE/NLH9rAUwXf/4bF9Y3aL4z
	 /RMfu0bkFIxjBBehqYrVs6Zmm7x93TMxLXfxazUcgBKie5lrC/ml4zWMT1h0SkRG14
	 001GicYMRtgJw==
Date: Thu, 10 Dec 2026 23:14:52 +0000
From: Harry Yoo <harry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axsZJTp9BJ0sccsi@minisforum>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 70CB740013
X-Rspam-User:
X-Stat-Signature: r1agpwzf1i1m3znjf7itrih8j36mfe9z
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796944495-592096
X-HE-Meta: U2FsdGVkX1+bk7wYXXbuCV1lrTbbvkJXhlmY9e4XDIj22iZ//vowqtRyiIm5rEMHY8zsw7vJoEA1pUSdm027w1GvSBypb3yKsAObcIxMVgP3oDG/IXuVy8pAdg7M9gRbcgVoknBgKQMgw4/pPxJNQ0rqpWS3TCPNySMgRDLeuBWnpYMpJ+ez22iUea+2iP200D5BnGAHTVyZfKQZWEFys4mKmA9QC154WOlleeQMLY8QpZZCR24Ax0YfeKeH+HATbzXhikrkZl0RzUyW4OsvB8wv419mtj7CUlH4e8RI8wgxVVKHOV+rDMwmTfMTUYiG1Ki1EtJVKFuhgk3BJhNhlcA5OeHurUT5YApLtKKEe18EeTYZ+7VS+mHbBBRHo3tSp+jLk6FZxxd0TuQjhMm5Qi8pVYahjglscAjYijhq0xDn/g9v3w36QUmXuBY5A9LOSQ1BvZYxTPsVRk4QmmrDi84eq5RMmOhYAoNJOZq1LU27ewgkrBEagdZLJz4IZz+tj1wJBB6rksBne0CHJn/ReekYbcjO/u+8BpuQGEYQdyxH1FsfCBz7AET3ixBjjBRLlTgq20ebNCrgIs1rPsCX3LJwFw+1iRFVOZcwNYDG4vbbON5Rn31gp7fNiX1fe0jUufP9fYGTwsLQGe31RhoCD/PTTR7jocexamZS1LVU/ODfvnSzDuMHd7aGJWoVO3Ea0gJVX0EMP+USoLsvDclN6gQ3OTJE/hgDtwF98sL/ScdAasOS3d++FAhOSdyNX1QSC7EcdcB1+wgxaGCmp+eDMQKutqRWqli37o7eS+aMNBgyBQwp/VeFedXn+bxZQE3xcwGC8uqHv0OFPkdSmUo+9vSETGTOo/RsPYUxt95vzb0XDcjWVAuHrh5PPgrwZiTlZJZ5HNA9jfNjACXplcJVhpKeIVdBeK27DyAl1eSXfzeiHrWWLNfsjHFM46tJRBT764Fsoqy29hhzyaxaU4i
 Zhc3lbl8
 cBPBztH2bWT1GmcEPWIS7MnqtuYwtnViNYaBKJ+VjKrOeLenwL0K2ay5ZPfDp1Q/Ahb7xnfG15MibM14zeX4Gb/PYL+Rqek6MfWTe2Odjmjt1NCBUP1TrOA1Cz2QJOCSOzaFzhaxUYNm743VOW+i74cd9F+QLVj79zveDAtyadPjXqg+XDn2XgvAf62H8Xc+QF7oTYTZJ0GJw3ebz6NRHW4318SH+nFtKZkXesToxkIIOrmIGJWlTTzAgTgrPPpJshK3T2AzR3W2gxNAMbYpwZnSh11TjxiCrRLBkMBZe7j5b5tbecoW0kIP38hwsO2IkNz6oHp4bDdgkbnidGhzJp97FM+2J2gNuyfG4PqAaYJU1VXCkmu1jypba+qKzZPtd8s/NJneY9DbSqru3GQJmlURlnvcrkhTooDwM3z/h+oqEr0l8VK0cVL0wiWVjh+n/ZLaMmNAG1KVPty3bl9VoKBMidy1nW6RltouuQWua0Q6j9r9YFjaD52vgbBqi0Fw6eBMTiduEP9PhWcGLaV9cysWIRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:39:41AM -0800, Andrew Morton wrote:
> On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:
> 
> > From: Hui Zhu <zhuhui@kylinos.cn>
> > 
> > This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> > 
> > [LLM-generated eye-glazing wall-of-words]
>
> argh.
> 
> Please have that empathy thing.  Understand that your recipients are
> humans who are buried in this llm-generated-etc.
> 
> The first thing we humans ask is "why should I care".  So tell us! 
> Right there in the first paragraph in three lines or less!
> 
> Fortunately we recipients have LLMs too.  With some prodding, mine
> produced this changelog:

Not one of the recipients but...
I refined it a bit, please feel free to take some of it.

------------------------ >8 ------------------------
This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.

Commit 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is
not dying") assumed that the RCU read lock is only needed for the walk
from a dying memcg up to a non-dying ancestor, and skipped the RCU read
lock when the memcg is not dying.

The commit overlooked that the RCU read lock is required to guarantee
that non-hierarchical stats are reparented and do not get lost. As a
result, it broke the ordering between stat updates and reparenting.

The sequence of memcg offlining is as follows:

  1. Set CSS_DYING
  2. Wait for RCU grace period
  3. Do reparenting via mem_cgroup_css_offline()

Paired with rcu_read_lock()/rcu_read_unlock() in the stat update path,
this guarantees that either:

  1) the updater sees CSS_DYING flag and redirects it to the first
     non-dying ancestor, or

  2) the update is applied to a memcg that may be dying, but if the
     memcg dies in the meantime, RCU guarantees that the update
     completes before reparenting, so it is reparented correctly.

Without RCU, reparenting can complete between the dying check and the
stat update, and the update is then lost in the dying memcg because its
stats have already been moved to the parent.

Revert the commit to ensure non-hierarchical stats do not get lost.
------------------------ >8 ------------------------

A pointer to the past discussion...
https://lore.kernel.org/linux-mm/wvj4w7ifmrifnh5bvftdziudsj52fdnwlhbt2oifwmxmi4eore@ob3mrfahhnm5

Yosry Ahmed wrote in that thread:
> What prevents the code from obtaining a ref to a parent's memcg before
> reparenting, and using it to update the stats after reparenting? A grace
> period only works if the entire scope of using the memcg is within the
> RCU critical section.
> 
> For example, __mem_cgroup_try_charge_swap() currently does this when
> incrementing MEMCG_SWAP. While this specific example isn't problematic
> because the reference won't be dropped until MEMCG_SWAP is decremented
> again, the pattern of grabbing a ref to the memcg then updating a stat
> could generally cause the problem.
> 
> Most stats are updated using lruvec_stat_mod_folio(), which updates the
> stats in the same RCU critical section as obtaining the memcg pointer
> from the folio, so it can be fixed with a grace period. However, I think
> it can be easily missed in the future if other code paths update memcg
> stats in a different way. We should try to enforce that stat updates
> cannot only happen from the same RCU critical section where the memcg
> pointer is acquired.

I guess we need either a comment for sashiko to look at this or a debug
check to enforce this. It's easy to break this by mistake :)

-- 
Cheers,
Harry / Hyeonggon

