Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEEE6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCkmKLiA
Received: by kanga.kvack.org (Postfix)
	id 27AE76B082C; Thu, 10 Dec 2026 10:54:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 252376B082F; Thu, 10 Dec 2026 10:54:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18F6F6B0833; Thu, 10 Dec 2026 10:54:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 004426B082C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:54:52 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6C7F2A07D2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:54:52 +0000 (UTC)
X-FDA: 85528521624.01.E4D6ACF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id BB83A2000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:54:50 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YCkmKLiA;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796918090;
	b=EJYjlWzVKYedF6BaDGkaL4FN6XvYWIeq354Y2PhvGMmeZ4Jg0rct0AxB07Gs4TExVhfPvx
	01QIJUtYvyBNbDKxzBuWvRcIYbHapIoNTt0+cuQQ98jhlsU4BftxRtCnStuUEzRFvQibYc
	rN1GGY4ONaTliQpzwHScswh0HRr+mKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796918090;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e9itwD6HhdJzbI52ljONJTfeNxV0YGY2CWdYKH+tdR4=;
	b=uzhTOpQWJN0eopYqDH+wUf+/UNkzHJQQMELj5OOI9P5W3hY46eUM0no8M4UyRrkrTSzcRU
	DFlx701biZRFWwaIJnLYlb6opHFe2CsHQesgr80xV1U+NjW1t76iVIP+c9wj9l/YxcyCh7
	MeJ2NAVXJG/tAwxpq9wyqp6R9EKwm0E=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YCkmKLiA;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A67E62F81;
	Thu, 10 Dec 2026 15:54:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57ED11F0092B;
	Thu, 10 Dec 2026 15:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918089;
	bh=e9itwD6HhdJzbI52ljONJTfeNxV0YGY2CWdYKH+tdR4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YCkmKLiAKHtwwQoUWEgkQK/W9/18lXw0sZPJ8GnR1z+It87TuHNyiiRbEa2Ij10xA
	 qQEVcP5lAm93n/MxR62cOMN7Q1GuoZJt0wlsQvjePjhC22lftBuIWyDdp3sGPZIKBH
	 Vmf+7FQcJoS63F/xCiNVHFgzNG+YG2NQ+U4Q+GiiRO6E/tCZ39KVaid/8mSpfMSNnI
	 JAfrzSUhGIvr1Qg/jxhb2PpwjoUuoZkpzKvV+Wnbdh/FHfRpJzE5DPLLhmOfzYfTOZ
	 JqYppyfiwPNZJC4Vhmoo6m8Sdl6QDQ3NjoSnceZTUAFaWR5/YV516b3cBCUaRFCd3h
	 o/YXRFomAdWgg==
Date: Thu, 10 Dec 2026 17:54:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: tarunsahu@google.com, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Baoquan He <baoquan.he@linux.dev>,
	kexec@lists.infradead.org
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA
 (no non-CMA -> CMA migration)
Message-ID: <axrLO5LMv8ayfgR5@kernel.org>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
 <axq9PthA3hlN6G3V@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axq9PthA3hlN6G3V@tiehlicka>
X-Stat-Signature: t1de16d49d194mdkgwud9zdzs5qkiyz9
X-Rspam-User:
X-Rspamd-Queue-Id: BB83A2000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796918090-749926
X-HE-Meta: U2FsdGVkX18UbKedLZBrbugGlzcNpy1Br5O7vyD7p5F+TRGvwIOvG3SsMrIk55uMCT98jr2P7j1nFnU2IQaWs9fIwkk6V5tSeo4PE0YZc0VAB7tq7PTTzb3zmSGOY7TBJ3maypz6KtCIbSrnepimfn6SAOq1lQ1eYuqWaFmRESUtnVhNeg+nggPym0E7WfpA+0gIJbBW7p7Ln3moaNcJ18D1SGpY0FxR2u7+aO9niGOywgQONitFuxOxSyxiqd3YKO6R+dSoZicfuctLEABc0ZuU7KV08aXJIU1pVO6dTryF1MiF/r1UA5pl0wKs8n/MNmtxF/KITxkmeovInWczgzQ58ALtf9RgI4l9AOwky05ZcMONTls0/DRw7SAMICYAi/53P7W/Uej1hm0INu+mGqGcy8q+JA1QrprU2Oo04o9ftixBFxFju0W+h7nBiSmQymKAgZvbDu7vxylkWrxg4sZm4G2juyAvoeeMRUNQhfdtIqHZO9k489t1D9q184NsQ2R4N0vO/DvPf62ePjWICTE+V93H9HpaALzbIqn7c0XrlHg3uUtYjG2QXKhVKyhvHqVIZK1n+800iMxJMXE6150EMgwx0ftUxVnRt58Xkpg6KlcyBANldc9H7iKCtkhBQhqKk/u8TP34/cokjAxjLds9xPBz5B85l4S5xLbZDEpEwQ3W9UOTQw3kwcbTpDaNbFBcnQntY8gvGWfMNYGPn8yANSWEfWdKlbKzfxBWL4DvNnN5dqKQi6fFeTw57cPiIjWWHxb7P/CnNWw7Vxa3YlzHFU+R7szicGX35yfK77ZsV3bKfgHcFlOunjAJYo2cOBN/58UtKlAtxmfhObEK95sXwp0W/DKCpift9cuFZP1L+0wcwHJtejrdEhZ+7MuPxVjDlyks/ASXMnQZOfHDNpzHakQwjVTP6WMUTQO/XMXTzRHbzpQkobt2do9COmv0R6eEJ0HEQ8CaTymiucv
 3n+xfUYq
 uu7UNOBzGR3ifPSqlMY1o+9e7OYzJK84+yThSHa8Nd6tvdRtQVlBz8hiJeTgACw4+HUkkx80PeRjFeE9+y9uqCTTOrGitam6H1uDh/uJzs0nzQ07PcC+fSYIvZHCzU8yq64nlwvmgl1KvkhxYqnqtm/J8eD0Yw9F2MRJDuoAYABsGBPFMD+w+wREyqyoH7u2RzmTdu2lCqpYvEGRn6hYfksXISScGupTcuSXdF1SFT+JxhlabyEvDCpc/KbW8WdIy6yNnAzgwd89Wt4p2jg6Pqgk5NE5k1YM+ffU83ium0UWpRK9cLxgncMS/38BaO8yylGHyqbUCdXso1qqBENfZRNrUT81hiZ36K/4+IoQKGjRNlSpwA2Dio2SYzpfMjM8MkPcUZIn/E0RZH+ZXGkWvXp6BiEz2luERvhuvifhc4fRwkoujrszh/KBmjRLvVuherDZ0aGy1l1GHGMds8E5EoiCXsCZ8Dp6VG+QC7mubcX7+63U0jkfLPaABgQw2EaUpVWTVpkKUy4RZmO5dZRDKjjOMvyhtuM4GI++KCgNoqIQh1fFsyKSJO6zjWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 03:54:54PM +0100, Michal Hocko wrote:
> On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> > Michal Hocko <mhocko@suse.com> writes:
> > 
> > Hi Michal,
> > 
> > I have tried responding to your both comments in one big comment below.
> > Please take a look.
> > 
> > > Sorry for cutting your message somehow aggressively but I suspect that
> > > with the current CMA semantics there is not really much you can do about
> > > your problem. You have reservations and expect you size them to your
> > > known users. From that POV you are effectively creating a restricted
> > > resource (similar to 32b low/high mem situation). You can (ab)use CMA
> > > ranges for movable allocations as an optimization but at the end of the
> > > day those need to be migrateable away to preserve the original intention
> > > for the CMA.
> > >
> > > On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> > >> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
> > >>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
> > >>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
> > >>    swap-out makes progress), the zone is declared all_unreclaimable and
> > >>    the OOM killer fires despite large free_cma.
> > >
> > > So what happens when you have your real CMA user to request the reserved
> > > CMA and it is occupied by movable allocation that simply cannot be moved
> > > because there is no target to move it.
> > >
> > > In other words isn't this just moving the problem around?
> > 
> > Not necessarily.
> > 
> > Ther is a CMA user that does not need CMA till the end of kernel
> > life. They use it only just before kernel performs kexec. This is KHO.
> > and KHO reserve CMA at the beginning of the boot and this CMA memory
> > remains till the end of the kernel life.
> 
> OK, this is similar to crashdump kernel cma reservation.
> 
> > CMA area currently anyway are used for movable pages. It is just
> > allocated based on some conditional rules. What I am proposing is to
> > conditionally enable (which will also be configurable) [0] the migration of
> > movable pages to CMA area. This will utilize the memory properly and
> > avoid unnecessary OOM caused by non-movable pages when certain CMA area
> > never going to be used till the end of the kernel lifetime.
> 
> So essentially you would like to consider (some) CMAs as a memory tier
> and allow demotion to them, right?
> 
> Whether that is a viable plan I cannot tell. It seems that kho and kdump
> are mostly piggy backing on CMA just because it is an existing mechanims
> to have a reusable memory with some constrains.

Well, yeah :)

In older kernels kdump just reserved a chunk of memory at boot and that was
completely unusable in runtime.

With CMA, the memory that kdump/kho will use during kexec has usage
constraints but it's still available during runtime. 

> Anyway I would look into
> how/whether memory tiering approach could be leveraged for this purpose
> first rather than inventing a copletely new approach.
> -- 
> Michal Hocko
> SUSE Labs

-- 
Sincerely yours,
Mike.

