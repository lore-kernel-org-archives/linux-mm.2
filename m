Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65620606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rGg11uNo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UOAFXWKo;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Gt3ZFf1p;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kr6Vw3Xl
Received: by kanga.kvack.org (Postfix)
	id 841AC6B05B2; Wed,  9 Dec 2026 07:40:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F2E46B05B5; Wed,  9 Dec 2026 07:40:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B9D16B05B6; Wed,  9 Dec 2026 07:40:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 419626B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:40:34 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C7CCD4037B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:40:33 +0000 (UTC)
X-FDA: 85524403146.26.E8E4D1C
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3C56480002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:40:31 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rGg11uNo;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=UOAFXWKo;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Gt3ZFf1p;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=kr6Vw3Xl;
	spf=pass (imf30.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796820031;
	b=am6JtnRxuiZ5wjYLmq+LXdEDfVBcY1J23NSRcxJS+7YN02qNpbQOsj9amdsuXdgWaLekRf
	Whf0oUwkyE+JquCpDJ4D47HPHwt3fn1l+lBy3y2Z8AsD0z1ESjo/Icg1zU+c6iC+SUaibM
	nsXw8EbHtHXkn/GFazMMpHIo2eBtDG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796820031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=puBiB63iUFHGOEUjVHU3iMxtsKjjOuVIkOTPULhIyolefCf66Yu0bjHZ87g4ouqgbprtMx
	BWwo9NYZKcCEAAnpue26w9ZMkBXbIk7W6JFsAzuO0897Yu19VAJZ7IXxU5dO9ugaAHUdXv
	rOEirIUiC9cckZlZU7xEAt7eyjR4SSg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rGg11uNo;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=UOAFXWKo;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Gt3ZFf1p;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=kr6Vw3Xl;
	spf=pass (imf30.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C8C6B1FB38;
	Wed,  9 Dec 2026 12:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796820029; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=rGg11uNoWBGmNltHOWVOl/3owcjbRSO4XTE4jcTT2JctYfj4X1eXSisGP91yzieO5pHVxa
	RY2qXJdSvyY1rTusu3JOiMCMIxvk4wRDyVUpU842aN32G5Y8bTyTzmCIeBCPfcoTE+T2cv
	wZCFjR5puOzzjtr22n/vClnWyPEFWCo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796820029;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=UOAFXWKoWTJOcSYD6h50wV7ezdVIChc5yFTzW3N2oQZRbYmuxGQptdZxQzFKaxMm+qRhOq
	mxtt/DZiIxxELxBA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796820027; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=Gt3ZFf1pP2BFDJVSZ/qdirP1PjQsij06a13xQzYKGWdoVhd8rOnGviTBYRiiOg7re2hZgM
	u78J/5HhMIcB3HFW8kn5/MckexQH8mWEYN4mJ7mDHm1nQfRIxG05hPx/FIgrCbESg3cibW
	d2R4fdJjN3l5dGVMhC7flDo5OzR8ytI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796820027;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=kr6Vw3XlJqfj2it5TLrpMTxeM4GvuK6T27djdqbaAg4AYOOr3hNbMVi5tOV5gwTHXQsubF
	TGxLTgM9fFLcVTAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9A313134AB;
	Wed,  9 Dec 2026 12:40:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id L7jsHDtMGWsqSgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 09 Dec 2026 12:40:27 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 28369C9FCE; Wed, 09 Dec 2026 13:40:27 +0100 (CET)
Date: Wed, 9 Dec 2026 13:40:27 +0100
From: Jan Kara <jack@suse.cz>
To: sashiko-reviews@lists.linux.dev
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Namjae Jeon <linkinjeon@kernel.org>, Sungjong Seo <sj1557.seo@samsung.com>, 
	Yuezhang Mo <yuezhang.mo@sony.com>, David Howells <dhowells@redhat.com>, 
	Paulo Alcantara <pc@manguebit.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
	"Darrick J. Wong" <djwong@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>, exfat@lists.linux.dev, 
	linux-mm@kvack.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
Message-ID: <cnofr2t73j2gcqvxy6xdr6kxntveor6gskrp6o3wfglmapvwd3@b4srihynhybn>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
 <sashiko-outbox-258359@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258359@kernel.org>
X-Spam-Score: -12.80
X-Spam-Level: 
X-Stat-Signature: f349jecfmjae4qkbkmxw6bx3oonpjd8r
X-Rspam-User:
X-Rspamd-Queue-Id: 3C56480002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796820031-661226
X-HE-Meta: U2FsdGVkX18IQ1Eaz4Wag4tW3ItEP16AZKpbiLyzeXDMw11HCCW9pM2FYYBZexTUb/JIopvl4ff0Gjo7nWM8AiQU9xfNAH8SwuskE2fvHKq/6I0dihuh6yiFSxrU4lLed/VCuPnnZJOx0xdTw/5WbGuoJSMV7gxQ7W+cTBLYATercQ1qj84JHmNc9Irhk7TVdnvimVKpIqEEMWtsgapZ7K638QvKmQAPLlpY1DmzzW1EDln6q1kCGah0tulhT9oN42RAK8jimg7ulv6XVnHv2h6yzFmaDHPGEXmF4qvgL1H3ILUgnrR91MchdmF4XOrJN0mQUonHvTG99U64P/4G0hwPfT4m3oYrZUEhKE/PlTFsd8E4ZnhM17Nktf1RG49WSQwL6v3ZeNU/y/l/zACGdxWwgNNfoXBbyn4bqBSXaHPTN0HO5dTPgW4CTAeug30H8AQZcgzbxEYnKzmz5KdJ3o8Z2+o/Km3QHAr9wYPiqlO1an/7Sfyurk1n6oC42erEUm79ykbad8ah85lna9u8cBjohzz2hDuxzLfbMGmMMyv9HedeasUUmXLCk8mMJELaPPBW4MdZBhJ3fHNluA5mmP/oLvAfoFp9rge10eoRvB4kS3ppcChULZ3jSl4m5psW/xk+Yuy7Cg6sUfJ+Cro399mHFdOArEa2xcHNoaZRGbfjM6JKwkzLEnBaaP+POMPxtb2+c4FkslBrJNJ/Tv71P6tfyy9pEg7g7RTY6ZuBDpFpi5FbPWgJEbYad8qi/P2FLlqoE4Jo54qGCSW+jLGKNcWnAQJkgmh+Q4O/NpDI2y1aRI1WcEDabvIvr4LFPXFIS2aEfzCZORPsAYmM4UEKPgYboZb8KosGPWMx58yVIfAX+ZPV/qzKfYAYqPdilTKDQc3zMu93ooGRFbJMpOLTfisYk0uDAmgx3OKAasoAFhvhtQl9aNN2s7QAxfcXC0y+mo8bUYsOjOSCrqm50bP
 ZnPUA+db
 CP89kUbqbZ6tiIjOKnxAXeXdGNM8Ot2VyBepFS7VJmAZGnF/6cc8mvKp+HzDW90zR7dkglfLToC8beIECrJdYBnAGORcZ6T4vPfs/o23Yn9bhXsxxc5tECAhVyZ6rOaH7+6o1kKP+xRHArtAIdcjgZa2MK5fD5FvSd0sGJrCNhhq6GA+PgW7fUdeJAYzbpPEh19QuOiZXHSpW+K1IHTX2MZRQ7UInMZEE+D8kJGFdCbpeAyNyV18KeCXR9txGBcqOFpDb13V3ktyfGMtQy4ESLef+uQCl9O7xU6vxI8R4mIBXV5S8Q1s1VP8CihRTxbGNQQycCAq/8Z+aYMYEoRqlopozdhRqWXMlPhMuT2oYlyQCzvhES19S2iNLwInHCAXvTYaavVVObexQW5CGGbxOyCOnqrpQx98bV86qhHer8DL5cqYMY1TcL1QUo0K0G4AARIlecygDbpaj4LKc+tT5g+aOkfLGihbGymfYoVzLF1zaCLkbF4VxlA4deacdIEzSVsshp+v73FyY6kvYj/5nORlkQ63E/V/LzmejLNTlgl7lcky6DSii923a0AzkdEPl8QQh7chAV4exuEut8zwgBKQh6oj2fwFst2NA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 09-12-26 09:13:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] afs: AB-BA deadlock between io_lock and folio_lock in
>   afs_setattr_success()

Might need addressing in AFS, didn't look much into it.

> - [High] mm: pagecache_isize_extended() races with mmap writes to zero
>   large folios

This is preexisting and known issue. Basically the argument is that the
syscall extending i_size didn't finish yet and so userspace should not be
relying on file being fully extended (although it is true that some effects
of the syscall such as i_size change can be already observed through e.g.
statx(2)). It is a bit ugly but so far we got away with it...

> - [Medium] mm/truncate: signed loff_t overflow in
>   pagecache_isize_extended()

Yeah, I hate how these overflows complicate the code.

> - [Medium] mm: pagecache_isize_extended() locks non-straddling folios
>   before size check

Nice to fix - this is basically one of the comments I had as well.

> - [Low] mm: stale pagecache_isize_extended() docs in netfs_library.rst
>   and ntfs
> - [Low] mm/truncate: open-coded mapping_max_folio_size() in
>   pagecache_isize_extended()

Yes.

								Honza
> --
> 
> commit cae16549a5b3547f994e720e8759c0ae8bd966c4
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/truncate: handle large folios in pagecache_isize_extended()
> 
> This commit updates pagecache_isize_extended() to write-protect and zero
> the post-EOF range of a large folio straddling the old i_size even when
> the filesystem block size is at least PAGE_SIZE, and updates related
> comments in exfat and netfs.
> 
> [ ... ]
> 
> > diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
> > index 5465db834b949..6700d697ff44f 100644
> > --- a/fs/netfs/misc.c
> > +++ b/fs/netfs/misc.c
> > @@ -610,11 +610,11 @@ void netfs_wait_for_put_ra_refs(struct netfs_io_request *rreq)
> >   * and never dirties the folio, so it can't fool this check into skipping
> >   * the zeroing the way it could fool the @exclusive false clamp.
> >   *
> > - * pagecache_isize_extended() can't be reused here: it is keyed on a
> > - * sub-page block size (a no-op when the block size is >= PAGE_SIZE, as on
> > - * network filesystems), runs after i_size is updated, can't honour
> > - * @nowait, and doesn't wait for writeback.  Keep the two in sync if either
> > - * is changed.
> > + * pagecache_isize_extended() can't be reused here: it is keyed on the
> > + * block size (a no-op when no folio can extend beyond the block containing
> > + * the last byte of the old i_size), runs after i_size is updated, can't
> > + * honour @nowait, and doesn't wait for writeback.  Keep the two in sync if
> > + * either is changed.
> 
> [Severity: Low]
> Should Documentation/filesystems/netfs_library.rst ("Clearing Stale Post-EOF
> Pagecache") and the comment in fs/ntfs/file.c:ntfs_pagecache_extend() be
> updated as well?  Both still describe pagecache_isize_extended() as a no-op
> when the block size is >= PAGE_SIZE.
> 
> [ ... ]
> 
> > diff --git a/mm/truncate.c b/mm/truncate.c
> > index bd571a7f46a19..513e3059bf893 100644
> > --- a/mm/truncate.c
> > +++ b/mm/truncate.c
> 
> [ ... ]
> 
> > @@ -896,22 +896,39 @@ EXPORT_SYMBOL(truncate_setsize);
> >  void pagecache_isize_extended(struct inode *inode, loff_t from, loff_t to)
> >  {
> >  	int bsize = i_blocksize(inode);
> > -	loff_t rounded_from;
> > +	loff_t rounded_from, max_folio_size;
> >  	struct folio *folio;
> >  
> >  	WARN_ON(to > inode->i_size);
> >  
> > -	if (from >= to || bsize >= PAGE_SIZE)
> > +	if (!from || from >= to)
> >  		return;
> > -	/* Page straddling @from will not have any hole block created? */
> > +
> > +	/* Nothing to do if we are staying within the same block. */
> >  	rounded_from = round_up(from, bsize);
> > -	if (to <= rounded_from || !(rounded_from & (PAGE_SIZE - 1)))
> > +	if (to <= rounded_from)
> > +		return;
> > +
> > +	/*
> > +	 * Nothing to do if no folio can extend beyond the first block boundary
> > +	 * after the old i_size.
> > +	 */
> > +	max_folio_size = PAGE_SIZE << mapping_max_folio_order(inode->i_mapping);
> 
> [Severity: Low]
> Could this use mapping_max_folio_size(inode->i_mapping) from
> include/linux/pagemap.h instead of open-coding the shift?
> 
> > +	if (round_up(from, max_folio_size) <= rounded_from)
> >  		return;
> 
> [Severity: Medium]
> Can round_up(from, max_folio_size) overflow signed loff_t when extending a
> file near MAX_LFS_FILESIZE?
> 
> On 64-bit filesystems that set sb->s_maxbytes = MAX_LFS_FILESIZE (such as
> XFS), any old i_size in the final max_folio_size window below LLONG_MAX makes
> round_up(from, max_folio_size) wrap to LLONG_MIN.  The <= rounded_from check
> then succeeds and returns early, skipping folio_mkclean() and
> folio_zero_segment().
> 
> The same signed overflow occurs in round_up(from, bsize) in the final block
> and in folio_next_pos(folio) below when a folio ends at 0x8000000000000000ULL.
> Using u64 for the rounded values and boundary comparisons avoids the overflow.
> 
> > -	folio = filemap_lock_folio(inode->i_mapping, from / PAGE_SIZE);
> > -	/* Folio not cached? Nothing to do */
> > +	/*
> > +	 * Look up the folio containing the last byte of the old i_size.
> > +	 * Nothing to do if there is no such folio.
> > +	 */
> > +	folio = filemap_lock_folio(inode->i_mapping, (from - 1) / PAGE_SIZE);
> >  	if (IS_ERR(folio))
> >  		return;
> 
> [Severity: High]
> Does removing the bsize >= PAGE_SIZE early exit introduce an ABBA deadlock in
> AFS between AFS_VNODE_IO_LOCK and folio_lock()?
> 
> AFS uses PAGE_SIZE blocks and enables large folios, so
> pagecache_isize_extended() now locks the folio instead of returning early.
> afs_wait_for_operation() invokes afs_setattr_success() before
> afs_end_vnode_operation() drops AFS_VNODE_IO_LOCK, whereas reads acquire the
> locks in the opposite order:
> 
> CPU0                              CPU1
> ----                              ----
> lock(AFS_VNODE_IO_LOCK)
>                                   folio_lock(folio)
> folio_lock(folio)
>                                   lock(AFS_VNODE_IO_LOCK)
> 
>  *** DEADLOCK ***
> 
> CPU0: afs_setattr() -> afs_wait_for_operation() -> afs_setattr_success()
>       -> pagecache_isize_extended() -> filemap_lock_folio()
> CPU1: filemap_fault() -> netfs_read_folio() -> afs_issue_read()
>       -> afs_begin_vnode_operation()
> 
> Moving pagecache_isize_extended() from afs_setattr_success() to
> afs_setattr_edit_file() (after AFS_VNODE_IO_LOCK is released, alongside
> truncate_pagecache()) would preserve the lock order.
> 
> > +
> > +	/* Nothing to do if the folio does not extend beyond that boundary. */
> > +	if (folio_next_pos(folio) <= rounded_from)
> > +		goto unlock;
> 
> [Severity: Medium]
> Will calling filemap_lock_folio() before checking folio_next_pos() cause a
> latency regression on large-folio filesystems?
> 
> Because mapping_max_folio_order() is MAX_PAGECACHE_ORDER (2 MiB on 4 KiB
> pages), nearly every sparse write past EOF or extending truncate now blocks
> on folio_lock() for the folio at (from - 1) / PAGE_SIZE even when it is
> order-0 or ends at rounded_from.
> 
> In callers such as btrfs_setsize(), this runs while holding an open
> transaction handle and root->snapshot_lock, stalling commits and snapshots if
> the folio is under writeback or reclaim.
> 
> Looking up rounded_from / PAGE_SIZE (or pre-checking folio_next_pos() via
> filemap_get_folio() before locking) would avoid blocking on non-straddling
> folios.
> 
> [ ... ]
> 
> >  		end = min_t(loff_t, to - folio_pos(folio), folio_size(folio));
> >  		folio_zero_segment(folio, offset, end);
> >  	}
> > -
> > +unlock:
> 
> [Severity: High]
> Can folio_zero_segment() here silently zero concurrent MAP_SHARED writes on
> large-folio filesystems?
> 
> Callers such as iomap_write_iter() (XFS, ext4) and btrfs_buffered_write()
> publish the new i_size without the mmap/invalidate lock before calling
> pagecache_isize_extended().  With the bsize >= PAGE_SIZE guard removed, a
> concurrent mmap write into a large folio can be overwritten with zeros:
> 
> CPU0                              CPU1
> iomap_write_iter()
>   i_size_write(inode, new_size)
>   __iomap_put_folio(...)
>                                   MAP_SHARED write fault at >= old_size
>                                     page_mkwrite() -> marks folio dirty
>                                     stores user data into folio
>   pagecache_isize_extended(...)
>     folio_lock(folio)
>     folio_test_dirty(folio) == true
>     folio_zero_segment(...)       <-- zeroes CPU1's data
> 
> In btrfs_buffered_write(), the window spans the entire write loop because
> i_size is updated in the first copy_one_range() while
> pagecache_isize_extended() runs only after the loop finishes.
> 
> Pages at or beyond round_up(from, PAGE_SIZE) could not have been mapped before
> i_size_write(), so zeroing past that boundary after i_size is published can
> only clobber post-extension writes.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208-isize_extended-v1-1-53c546980e16@kernel.org?part=1
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

