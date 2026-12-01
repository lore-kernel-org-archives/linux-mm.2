Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F3DE606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dsWr9xnc;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dsWr9xnc
Received: by kanga.kvack.org (Postfix)
	id 372C26B05B8; Tue,  1 Dec 2026 05:05:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34A056B05C8; Tue,  1 Dec 2026 05:05:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 212816B05C9; Tue,  1 Dec 2026 05:05:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D863E6B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:05:57 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6E78640DF7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:05:57 +0000 (UTC)
X-FDA: 85494983154.14.423C15E
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf22.hostedemail.com (Postfix) with ESMTP id 37CEFC0009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:05:55 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=dsWr9xnc;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=dsWr9xnc;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119555;
	b=NttMr7HkVGb8rfgFov/7jJEOeLxZEHAgOoxYtTqHh/pA/L/5XjKekuEx1iryRgsD32iQyp
	qLBvaprMACRQu52Dr7/dKtAMTW+TSFsxC1/C3NdKTPWCOo175tNJD4iUsyDBceCYTguQ42
	Uq5bBjuZAy+n+6/DuG6JrMiI61qVhzg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=YvXY2o5QpKI5v9Enh6fT1hl2dC3bKPGZRtGfKo6I1V9KBCipY76p6iITiKt5VrVwWsiqRp
	m1skCP2GIqVSIv7ZVfoZOW1bu3e/PBIJYwBRhhKG6k5qTmu32Vg7qR1dSTdWpjx0TGSd0p
	T3vjjds4MQkdTWzwU7imZkmwqvBvQLs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=dsWr9xnc;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=khWs9ZmN;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=dsWr9xnc;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A44A6222EB;
	Tue,  1 Dec 2026 10:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796119553; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=khWs9ZmNUoyY7IKtpZSCYaM045uOm0TB/mBmlX1KtwuohXftbEvLTMRCnJ6UnQj6npiGv+
	0PVNuSMeoG0eag/xrWGGlbJKKKN4iemrJsffg/Rr0sh+Gcw7EC20SSc24gfzLl1xHeYKTI
	YK+2NzG91E4TDaqLPA3JQ+TEGX41pmY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796119553;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=dsWr9xncA6Pqzc87kSwwTZr/7i1tRYdj3M+h7Rr8nAleLz4xzk1kNc7qdRWYhRui3rFhfZ
	nLuzn768m4B3l5AA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796119553; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=khWs9ZmNUoyY7IKtpZSCYaM045uOm0TB/mBmlX1KtwuohXftbEvLTMRCnJ6UnQj6npiGv+
	0PVNuSMeoG0eag/xrWGGlbJKKKN4iemrJsffg/Rr0sh+Gcw7EC20SSc24gfzLl1xHeYKTI
	YK+2NzG91E4TDaqLPA3JQ+TEGX41pmY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796119553;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lPHuIFAsXCdfA5aI+J2NF0n2oWB9UGnMqcWdvw7fMU0=;
	b=dsWr9xncA6Pqzc87kSwwTZr/7i1tRYdj3M+h7Rr8nAleLz4xzk1kNc7qdRWYhRui3rFhfZ
	nLuzn768m4B3l5AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 78406134E9;
	Tue,  1 Dec 2026 10:05:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4kNmFQGcDmvdNwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 10:05:53 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 029F5514A3; Tue, 01 Dec 2026 11:05:48 +0100 (CET)
Date: Tue, 1 Dec 2026 11:05:48 +0100
From: Jan Kara <jack@suse.cz>
To: sashiko-reviews@lists.linux.dev
Cc: Jan Kara <jack@suse.cz>, Christian Brauner <brauner@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, linux-mm@kvack.org, Mikhail Rudenko <xyzzy@yandex-team.ru>, 
	Andreas Gruenbacher <agruenba@redhat.com>
Subject: Re: [PATCH v2 7/8] fs: Protect deferred inode reclaim from freezing
Message-ID: <qeemmoivfvr64gip342lmwyckvoxetzdjocsvycmxhyjvqnkju@o526arddnyes>
References: <20261124113450.3451-1-jack@suse.cz>
 <20261124115850.3512-15-jack@suse.cz>
 <sashiko-outbox-233316@kernel.org>
 <q4yof5quxzttmn3pjqq3tm3lhupwsmxdwfn2zjrlm57qjdmip3@mukbj3ii55h7>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <q4yof5quxzttmn3pjqq3tm3lhupwsmxdwfn2zjrlm57qjdmip3@mukbj3ii55h7>
X-Spam-Level: 
X-Spam-Score: -12.80
X-Stat-Signature: a51x7w1h3ic8twug6df1ymkkcqoo8jza
X-Rspamd-Queue-Id: 37CEFC0009
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796119555-860275
X-HE-Meta: U2FsdGVkX19wgeIBxXlrw9O/fstoZqPcrMH8Xe9V+AVNAH5e/xqHSrV+kY9YIuuQPAtrZ4zPAKt+JWmw6TGPnqCbynKkncADIuyN2EjjkCUF2JeJGHmvu94dnH+8Pv8JmETb5OXel9YMc5AiHswc3d/DgTE1qzB1NycA530QKC3x0EvfTeHzvLB+N41K9ZrEkVCz9XP2SCe1eAcDfAcgAVGcnqQSqrUrDyJf9JECzY9BI2/vj6k0uJq8GsGqn/B2XpuZ7Mqh7F094DNKgeXMwduqNXEIDvXrrAk1nVUbZrnYwXcTaRbwFE9hD8dC4/VI3g2pCJFSQtY2yevFJUPflUI1CpgcYBhEZEDA6nViLLoUGQaz1HXUGGnE4ZFzKxMnzYBmsR48yG3dJxWUbmu0Q05QpqBQuBZDCXdDwZtuIwSFjqCA7RYCEzZJZ14Vb4FSCtiLmXhF+50+FxBQlx+VQdnmbxOGI/ZAdslNXT9BZHRWuvoqDq3jEaTEFY48XBzyNAMAA0A/7KAZJWygWd5+pIK8U2/o8dFtB/K6dTHzQtHb8E9Hbw7l8EajG8Jvu6NIEJq4X5jvyiXi4k+clNOZoeq7/7RxX+rRNUYPEY5X3LVRKYWoWrpgYUT0itojfqgSKkjFo5DovyOJtZsY21RtnF6KAKIZcFobM+QLVuyTKNk14hQnYQJDYXx8H/0gx4QvvyzHzINT9y3bK8czVU0vC3IEACyE+gP3X5OoFtqlt8xb13T3mPAC1MojFeCzBdn0znFUHjzSeXzbDKFJxS7GZMN4Lrbi5AcDWjt0g1GPBCsOmqf1C5T1fsUGo9E5ourXCOcj9ML3TOsQtTFGzvSoq2BweecPLVOnRgUSX+/7d+CGZi2I/asgI6nLQ0RI44yuH1bBeeT7hcWBGh1X/I8XRSsz3xjD71yW6OAM1ssw5yfOl/YWpehsr3BIGTaDGTVfhVIy31wUAmB7w0Rk2KF
 Zpjqqv0z
 I3sDHrKGGsdJGozer7/dbeeF/DJ/Qa6HnFQHfDRvleSO32tlQ6Y+nvOqXk2GWZdUdxJk2UewsoT9mV/227DqC31JSAtFH+SiFdc4jRPAR3f8m21TuJ8dxj4beCQQuGGerwXFvJDXrFzcz0VKQlbOz4hson7uMThk9jQfy8T15HHRJDsF63PnrzcDYFtLKXjV4ysW8CV6i2SZyVKf6tE3dq4C80wbashW7Of6NXPdco0NgoA9DcgzJkSqT4/S+7GvIJ6wZ+dICKGsVtLr3NY1AEc+R3p7mgg6y5NNLeBJF2LiHEoKu16urOe5qgrMYXsxJACGRG9vU7TE8xyGxtBazE889GAIzS+Qst0hUeviuLlSZspH3YLVmyERKu61O1DftAN7QIVb78btHlKScIcGw3w+lfEV7T+jZgaGIGw0nBtvOSCy6GX+ZtKGTdmWSDderwpHoyVTP8OuOi1OBQ1apfaNXeT6KQdf5DP/L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri 27-11-26 21:03:44, Jan Kara wrote:
> On Wed 25-11-26 12:00:07, sashiko-bot@kernel.org wrote:
> > > @@ -1108,18 +1126,24 @@ static void __get_inode_reclaim_batch(int *start, int end,
> > >  	for (i = *start; i < end; i++) {
> > >  		struct deferred_reclaim_queue *queue =
> > >  						&deferred_reclaim.queues[i];
> > > -		struct list_head *entry, tmp;
> > > +		struct inode *inode, *next;
> > >  
> > >  		if (list_empty_careful(&queue->list))
> > >  			continue;
> > >  		spin_lock(&queue->lock);
> > > -		list_for_each(entry, &queue->list) {
> > > -			if (*count >= INODE_RECLAIM_BATCH_SIZE)
> > > +		list_for_each_entry_safe(inode, next, &queue->list, i_lru) {
> > > +			/*
> > > +			 * Skip inodes on frozen fs as we'd likely block. We
> > > +			 * always accept inodes from read-only fs as there
> > > +			 * eviction cannot require writing.
> > > +			 */
> > > +			if (!sb_rdonly(inode->i_sb) &&
> > > +			    inode->i_sb->s_writers.frozen != SB_UNFROZEN)
> > > +				continue;
> > 
> > [Severity: High]
> > Can skipping queued inodes here deadlock freeze_super() and stall inode
> > lookups?
> > 
> > Inodes queued for deferred reclaim via prune_icache_sb() or iput_final()
> > already have I_FREEING set, but remain hashed in inode_hashtable (and
> > filesystem lookup tables such as XFS per-AG radix trees) until evict()
> > runs in inode_reclaim_deferred().  Any lookup of such an inode blocks in
> > __wait_on_freeing_inode() waiting for evict() to finish.
> > 
> > CPU0 (freeze_super)       CPU1 (in-flight writer)   CPU2 (reclaim worker)
> > -------------------       -----------------------   ---------------------
> > s_writers.frozen =
> >   SB_FREEZE_WRITE
> >                           sb_start_write() held
> >                           iget_locked(ino)
> >                             __wait_on_freeing_inode()
> >                                                     __get_inode_reclaim_batch()
> >                                                       s_writers.frozen !=
> >                                                         SB_UNFROZEN
> >                                                       -> skips inode
> > sb_wait_write(
> >   SB_FREEZE_WRITE)
> >   <-- deadlocks
> > 
> > Also, while the filesystem is frozen, super_cache_scan() ->
> > prune_icache_sb() continues isolating inodes with I_DEFER_RECLAIM or
> > I_METADATA_WRITEBACK, setting I_FREEING and queuing them where they will
> > not be evicted until thaw, causing any reader looking up those inodes to
> > hang uninterruptibly in __wait_on_freeing_inode().
> 
> Hum, right. This is actually not a new thing - previously prune_icache_sb()
> accumulated inodes with I_FREEING set on its list and evict() could block
> on frozen fs when evicting some particular inode and following lookups
> would stall the same way. But now we're more paranoid with the freeze
> protection so we'll block on frozen filesystem even if evict() actually
> would not block (but we don't know). I'll put some more thought to this if
> we can improve.

So I was thinking about this. The scenario suggested above by Sashiko
doesn't look real (we don't iget() on write path, we have struct file with
dentry reference held there) but in principle the problem is real. E.g. if
you freeze the fs, then do "echo 3 >/proc/sys/vm/drop_caches" so all inodes
with deferred reclaim get marked as I_FREEING, then the process supposed to
unfreeze the fs can easily deadlock on reading some inode from the fs
waiting for I_FREEING to clear.

As I mentioned this isn't a new problem in principle. We can block in
->evict() on frozen fs today. It's just mostly limited to cases like last
close of unlinked files or last iput() of unlinked file on lower fs from
overlayfs ->evict(). Unless deleting unlinked inode, filesystems generally
don't require filesystem writing (only reading) in their ->evict() method.
The freeze protection handling in this patch would make it a more practical
issue because now any deferred reclaim would block on frozen fs.

Based on these facts I've decided the best way forward for this patchset is
to just drop this patch. I've added it because I was concerned about some
corner case (like overlayfs dropping last reference of unlinked inode)
blocking deferred workers on frozen fs and stalling deferred reclaim. At
this point it seems to me the cure would be worse than the disease.
Because nobody complained about these corner cases blocking kswapd on
frozen fs until now, blocking of a deferred reclaim worker is going to be
even less severe and we can get away with it. The problem could be solved
in principle, but the changes to inode lifetime rules would be complex and
I don't think the complexity is justified at this point.

I'll send the next revision with other minor things spotted by Sashiko
addressed later today.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

