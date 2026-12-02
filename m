Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB280606A333
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XRglOh4G;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oH3541uR;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Grl2GnLg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EwTcblS0
Received: by kanga.kvack.org (Postfix)
	id D7F186B0653; Wed,  2 Dec 2026 09:42:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D563D6B0655; Wed,  2 Dec 2026 09:42:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6DA76B0656; Wed,  2 Dec 2026 09:42:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A57376B0653
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:42:20 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4A13BA014F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:42:20 +0000 (UTC)
X-FDA: 85499308440.25.6DA0649
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1725B1A000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:42:17 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=XRglOh4G;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=oH3541uR;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Grl2GnLg;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=EwTcblS0;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796222538;
	b=5MXkPZGmg0V0O2x8tuZBOZu6BPxPV1kk+Hxht+gbUq4mFAZi2C8hhLidkN4o5gVZhFzvLv
	P1otXM5hZrmC8XwqQ8tnNJ/86i5CovYu5m+hPGf22GR3mep1JMSyf5aj1fSJK3HdIQ92U/
	4tiV11qFTW2Q1zMaxPD3mBCf8uoAliA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=ZRkwpGxZYJOPlRrUnxsr7ws0mJ4tPc2rEbBLlw8kN2ndAgoTsdBvPt7Obcbgj0u70TwSOU
	pK796emxnHe3Px681fQ+Jh+fn1qJE/Ck0dXxlMdRXwv2tPVgqo6zJ+tzCyavG0F8JZoVaj
	DlexBfhDxuGk5jcublzkZ2rYqEFI/iI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=XRglOh4G;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=oH3541uR;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Grl2GnLg;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=EwTcblS0;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CB9B21FB55;
	Wed,  2 Dec 2026 14:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796222536; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=XRglOh4G7DJke+rf9ShTLeqxbNGN9AC+obJDSlGwN9yotRjIqaNl8Sb2CLUy4eNOYaqbsI
	pBTyEbFRcgBWdcijgtUAlTDttXREoSWeov0gajrG7sC3hZqRqrOYUY/nRC73YWHgV+Ca9e
	dzPcqUQq/JCvCGPIt4KT72JAvKpepj8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796222536;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=oH3541uRlUQZ7+wQooF/mXg4snNoVvK+l+P1whU5/1hMdDcgFWMFTNCWhDmnim/ahxeloo
	XbJouDK7DJrPg1CA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796222534; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=Grl2GnLgtaaYGUAgLq2F8XNXVgItcYFpW12WfKN4Y761t+osI4VWFOXqcCQp9DLpG1soWK
	F3LAhpB0CBmaaE07WYhiCe+XqH8S0aeJF6ySIYKbZPMRuDPRmuebzKJqq/zoU2erq29Rk0
	Mt6+IdQ26wVkhM/W3xFodGPifJ1mukQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796222534;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yQakxPafboiy0Btu3rSNQb/rYzYQm2lJBaVz/apk7GA=;
	b=EwTcblS0lxsrvQ7oqvDTSDMFE2jfNFSX9IA5Db6QkBo2wKXQ4UMD7x4yzAWsMnfjE2MJjU
	uB+Vm+/2hE1NZRDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9A63213505;
	Wed,  2 Dec 2026 14:42:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id C5FiHUYuEGuhbgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:42:14 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 34D018D3CD; Wed, 02 Dec 2026 15:42:14 +0100 (CET)
Date: Wed, 2 Dec 2026 15:42:14 +0100
From: Jan Kara <jack@suse.cz>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org, 
	jack@suse.cz, david@kernel.org, axboe@kernel.dk, 
	Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, 
	tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, 
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, 
	joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, 
	clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, 
	shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the
 folio lock
Message-ID: <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-3-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202142513.2951661-3-usama.arif@linux.dev>
X-Rspamd-Action: no action
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspam-User:
X-Rspamd-Queue-Id: 1725B1A000C
X-Stat-Signature: wpoectmfwzwctb1xnhumnfgp6mwfi5z5
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796222537-282884
X-HE-Meta: U2FsdGVkX19HlZZ/14i7bYA56Ou+nF7IXg13inso2qL73IaDL7So6Qi9bQO0UHQT2o5AzPgx8swPmVhSIBVUaQ3X53vrdcfEO85x0f2HigwzuIdjB/AMU9j1UqxJYj3RKC7OaLKXPi+5P90cEFF9rNSQMtYAe+6ChnbDl4qT9uzzUJcZA84dJBqSVv0LaH9GKc2SiuNEVry4YGyMXKQw5mjVZiFGt6LGrSWOhlXW2HSvr7uUROgFPDfU4CDA8bqnLA8BUcxi/Pq9Gj6x5k0lY3PgUOEntWc5LIwjXUJhkP33ljV7C3Mr2POv+25aUVD5tbW3oV6ZjCeC/nTkhd2h84xV+kyZ21dGBZJSLgzEereC6k1JOKJcLJW5YW4NHlg8mf62/YRUx7s+gVmivIqN7nfE1fH/iJdV8CtfA436xj6FxW4lSnmyoiijtTX/t2bvV5/I2gLbNyDOyFfUyiRaDQ3Fu2FyeFpsWgfxoBBDr9bl0v+Fv1xjo6al0+YXwJsMk0csnJ9soQdvaNUTt84YfVz1J+phDN5ihzKU88zvUDx2DeYUxKzccA0UcNJRSRPNhlxct5/UVSigO9kfIkkNYBDIzIEPrekBvaPQSJorrajVSBW3YTEXkG31jbPMIkuPQcNRv7pXlqUGQCpZkQeaXWVC7earbSwA9ibfWVBgUaX7F63YK6BE6d29abU3fSup7Y/OGbhQahqQJQAMF8SyhX979BH4O2luHDupHYL9iPhuIM42A90PFwBdVZDnAAbhcgTAplHx2elGXxWpoIxptLvMhBAKo3VdIZL1xVu+Gl8AlWwtGmPUDQziPuQ2qO+Y8CrqNowQHKJmALVJscJdG1xPnf1eF8yvKLFmEWQuvLpdRetJW89uA7H4fq0HQcwYGo69NaxNw4qclZnu/r3mmvOMFIHgAaHk4mnv1r2WVfFkB91V3HFedukUKKowOc/s6+9UJD6cSUS8ZtoS8Fe
 YcS0bPwq
 zw8YvBRFeDPtp0KZmcEcODjm128PsgoS6Ao+wG7p1O0O+CKPNWNHVp0FlSuMsExVvhJ9XNqJGPC+fBqmWJARzwFOKJJpIxpK71iU/i12PkSPipxBfgxB72Ihend458zMeyUXdi2cy1zLkmpOxabe5fUYz8CXKRQk83m4dskWnROsbYk9nHtUHhqgqyYhAmyFQZDlmJIpZpWcaKv5RK8sSHQZGHQ518yDZVVscIpDlD+XVcg4RwCP89ZngdQctREs5WdsqIAiRU9b1Enbo9hKT0i9JTTDIrwtXB2HneiM/LXGpkDivsOhJLRTKfcY75zMSvueuIZ7hPK0BBprjd1dkV/hfZJl0FQYFOfaUp/d5IM3ZfPggEqB5kquAquYmPsBwiZnDoSgLAzTtCo0ARquRrENOAHmrlfKFbo1RuDLeF60lpR8MVz8mhEZnWfVOznUGu8ZBpng6zkakAJb2FZl1YGBPQRI0j8F9lxev0pRQeZ8exkn/6T2qWiAXkKDAdkTb/jq3GQDlbJS2gLwt2h8FrpOz0a1Tvb/X4AOxV3702NuIclPCdGnyN4+eEfJIuFFeE57j8Jt9gzFpWK4ZxSt717CEx8OH1K9G9g6Shlem1EyOJTeqdXb2BGDTwzuvka5bRp/jWVz8SpP5zGSbUsVYHr7AKJA/vvKMp6RL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 06:24:37, Usama Arif wrote:
> Lookups without FGP_LOCK clear PG_dropbehind and then test PG_dirty to
> adjust WB_DONTCACHE_DIRTY without holding the folio lock, so they race
> with dirtying and cleaning and the counter drifts. Do it under the folio
> lock and inside the wb transaction, and leave the flag set if the lock
> is contended.
> 
> With a 50us delay widening the race, the counter was left at 25 to 522
> pages after sync in three five-minute runs; with this it was 0.
> 
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

Although I have a nagging feeling I've seen a fix for this somewhere
already.

								Honza

> ---
>  mm/filemap.c | 25 +++++++++++++++++++------
>  1 file changed, 19 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/filemap.c b/mm/filemap.c
> index 64eefcdb24b393..a49cca600f8c3e 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2104,19 +2104,32 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
>  
>  	if (!folio)
>  		return ERR_PTR(-ENOENT);
> -	/* not an uncached lookup, clear uncached if set */
> -	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
> -		if (folio_test_dirty(folio) &&
> -		    mapping_can_writeback(mapping)) {
> +	/*
> +	 * Not an uncached lookup, clear uncached if set. Dirtying and cleaning
> +	 * normally hold the folio lock; take it to keep WB_DONTCACHE_DIRTY in
> +	 * sync.
> +	 */
> +	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio)) {
> +		bool locked = fgp_flags & FGP_LOCK;
> +
> +		if (!locked && !folio_trylock(folio))
> +			return folio;
> +		if (mapping_can_writeback(mapping)) {
>  			struct inode *inode = mapping->host;
>  			struct bdi_writeback *wb;
>  			struct wb_lock_cookie cookie = {};
> -			long nr = folio_nr_pages(folio);
>  
>  			wb = unlocked_inode_to_wb_begin(inode, &cookie);
> -			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
> +			if (folio_test_clear_dropbehind(folio) &&
> +			    folio_test_dirty(folio))
> +				wb_stat_mod(wb, WB_DONTCACHE_DIRTY,
> +					    -folio_nr_pages(folio));
>  			unlocked_inode_to_wb_end(inode, &cookie);
> +		} else {
> +			folio_clear_dropbehind(folio);
>  		}
> +		if (!locked)
> +			folio_unlock(folio);
>  	}
>  	return folio;
>  }
> -- 
> 2.53.1-Meta
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

