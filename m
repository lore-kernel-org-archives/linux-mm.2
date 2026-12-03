Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EE4A606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DOG6Tcz5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t6KBlf4g;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=y9WHbtiL;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zkn+wYAE
Received: by kanga.kvack.org (Postfix)
	id 537806B05B1; Thu,  3 Dec 2026 04:58:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50F6C6B05B2; Thu,  3 Dec 2026 04:58:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 425036B05B3; Thu,  3 Dec 2026 04:58:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 190B26B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:58:25 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6AFA61605BC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:58:25 +0000 (UTC)
X-FDA: 85502221770.24.125908F
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf18.hostedemail.com (Postfix) with ESMTP id F23591C0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:58:22 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DOG6Tcz5;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=t6KBlf4g;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=y9WHbtiL;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=zkn+wYAE;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796291903;
	b=MIlOtGyMOCCTiFMscnd7yH4AA0Q4y4HffT2Kj11tqu8bkuuVTRjZLnacbEtgoQolRiFKJe
	455tbvA/PkBdRM0qPXKI0lRbOWemmpEMBXLTHcDbrwqoJyagaVRoEtw6Bv4XY/2iJbhwI8
	Ql8Y26Ypl7mwNYxgxEbMCmG6WUDj5mQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796291903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=HfPF5+Gv0IFkD3+5YkJ7TIqyKhzwaodhpy3DEBP44OiYV1uzJRe7u1DVaTPvGsG2C6Re2I
	/hEp+1RcGK1oWGWN2Py4uepy8mmmIz59NjmPhq9gcRVgjXa0lleAJfuqf1XhQjJUkFuYrG
	pQqD3IiX17nS4TB7Xvld8jNQK/LsDYk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DOG6Tcz5;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=t6KBlf4g;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=y9WHbtiL;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=zkn+wYAE;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CCC7F5CA05;
	Thu,  3 Dec 2026 09:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796291901; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=DOG6Tcz5dcR9CVKi/M1s7LMiB8ngVV090L1rR0+3+QKgwLpFaP8hG0Qu7r2UrhsP4Iu5xo
	oOD10PB4SIW+5wWcF6OjTldmADEa0/Wo24T3rijleQPQfSMAJMSLOTHlxWPecp0m9UMEYK
	svNDBOQGaVD3ZxNB57krsOJY6OLmFzo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796291901;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=t6KBlf4gQYw/HWELL0iA7clOphGs8xPlCETPaZ/CARrnsgn6qrTZU4OAHxBMhAZ5AOaqUc
	jmeNJvvV1Ew44nBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796291899; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=y9WHbtiLLNsExW4o1kCvXHMB+4eBNxntkB9zrtmck+EAw3x20e5SC1GQW199KlQboqDvOR
	FihpIrFx1iFfDz2tf2IMQvJ8uKglrnkth9eZMZuEZTWxDnESIvQHwQwWG/ymumCqHZb5kQ
	5vkqyfbRFyjU+XMxSFPYyUlBG7oOKcQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796291899;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dehvVHE6POcKen8aOMFMK74Etli3e96GnTMrajUL3JM=;
	b=zkn+wYAEMKdTnYYgnB2HokbSvKM6dX+34y+0ojjJ4KTJEkh3Twf4HGgsicoHtgAkvs76dt
	O4FevU0yQcGQ0hBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A0F311348F;
	Thu,  3 Dec 2026 09:58:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZNkBHzs9EWtFfwAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 03 Dec 2026 09:58:19 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 337178D7DE; Thu, 03 Dec 2026 10:58:15 +0100 (CET)
Date: Thu, 3 Dec 2026 10:58:15 +0100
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
	shakeel.butt@linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
Message-ID: <whn4cxqhnpqrmctzikfqjmjckt4elijgma3ulj7smxyd6ta5u6@pws3o7sb3bey>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-5-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202142513.2951661-5-usama.arif@linux.dev>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -11.51
X-Rspam-User:
X-Stat-Signature: iqby3hbgi61y3yrfiy355czqfe58bs3y
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: F23591C0009
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796291902-665867
X-HE-Meta: U2FsdGVkX187ikZ9JgZMJm67udXQCC+MHvlqkwGdOPKZWmY7/U/TOk7pL1gUTjeIVrP3vPFRLmLcK2saNMp+PnwRixhmHWS7yQFppI1sxqmdwqbX/zT2jZoCyh36y9GcemNikhs+z6lcA1WHONR1+No50xnA8na7G0OqWZg+X6Wcx2jaBAml7xlg2IO03jLnjunH1VjH8oUpa7fbbnGwVkRvjeYAKmBG4ver4moN7jTm7qN0GY02Oy+2h1BAxdFayAuuZExkAimynPm2Fk+ODt0BgVETHKgrMmF95JfQOJleG6eB1eN03n9ZYRi6HWtDPRk/aej0kODpDuyenz1q5KhAKfHytgzdfVjYEOM9pUX72sVEy6lj3gPDoCYCsxrboJGmTZ/8Eilu2XRx5tdixiwnGhxBk2izluFA3ttOJbDIo+sXonvpw/omH2qjgZiA+41rIWXZi427sJJu4MkgUctawDKT22GApO3DABRbK+EmTjrWsJJfA9CPY7hFv8BVzr2Zr9sOs00CBHomafq4oaeVQV9q6ZEaLGQey58ZeJuDkFD2s8e46sA/Q74OrV6Si4UcikooA1c4UdmyMTBs76ZcgOSthYlJJAx4v/QnxLcFElBXpIsCS+4RD4cR9KhXUr3QMjuS/58a1PnOsStAcAue2pwIjD2FMxvCtQKeMK/anefopSKBSCHUu6DCclM7uEqLhbLYmR6quCxfXoDhMbrAjOnbpndyR1Xb6WG1ug7K+SG13eJ4Zxa9e9N2Qdf2EUG/4+TE5dkfh3vmcEcTAStQBqEaO7ZYAnAIIBA31gdEJDsNrci0+MOKHen01wcrku4ixRSpo5id2R8wj3Nj6Zr6gu2CC9zkh3OAVYb1+UkddvPdxISMm4EfBiJnQHMsV7wVNUyXvRyxj7AyweztEM/UhfxYKSefc5baZ0b2XCck2pSBYl0eXxNjDuTeLl6m2srD/Hg5oGUj9+9BSjp
 LmIRyXuE
 UBnRyLqguZH3XOYMyAW6vM+c29WigVMO3UjQRsGoEThiaNrF6buurwc9FkrxlN0xmzZT35TMso5yEQo30WMvxoN8Bv8PfmMV+zmQpRcW8VmqJPpXxV6Tc2Bw1V8ohsu5xenV/gU54OZJbGkxk2ZKAUJfon1jYN3JLbl0wQ3dVXJARRHpjPXKNpnadAcqoNehB0s3sf6QQ6tYbcLrMQF8+1cn8lw/wp2fuab2KrnRbm57SphXObbb1mZRWBL+Tin4f95nXGyuGnOJLowyayUL6j83vn/o+Om6kPfH/NE0GKbqWN84DW0qQOle+qv+SrtgDOoQsMiloptpa57zuLUS0gsQIEA2/LwNAWHD/fbJ7gzzSKEBfnm93CDsYWXu8tclsKtBJHbF/bYZVVYZsDE5Nwtpof2NI8I6UOhe9hpfMHOcAAAztTvARvIkJmtOB9yMnqZERpu/0AcH+wSkF1X3/u55Q/u0xwXxZFQBE/wxnYZ9qZwgqd7s9POiuWn4SMM6vi2/q/3pYTD7Ko/tF4Rfof4QMZKOuDwdL9BODyb2YGHQYRgCMHXD6rCh8MSEbieDHj5aaXal8OSakLVxIZ2l1cEj5pGwlcpIanh7TU6SUYPULztBxXr0U2rajG4p4yez/OBPl4foMFZ8ZRRM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 06:24:39, Usama Arif wrote:
> POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
> under writeback when invalidating. With large folios one writeback bio
> can hold hundreds of megabytes, none of which leaves writeback until all
> of it completes, so on XFS DONTNEED right after writing a new 256 MiB
> file left all of it cached. Syncing first avoids this but blocks the
> caller, and RWF_DONTCACHE does not help writers using a shared mapping.
> 
> Mark the unmapped dirty folios in the range dropbehind before starting
> writeback, and the unmapped writeback folios after it, so that writeback
> completion drops them as it does for RWF_DONTCACHE writes. Marking the
> dirty ones before submission lets their writeback complete in task
> context, where they can be dropped. Folios that were already under
> writeback and complete in interrupt context stay cached.
> 
> Skip the folio extending past EOF, which an appender calling DONTNEED
> after each write would otherwise have to read back. Only do this for
> regular files on filesystems that support RWF_DONTCACHE: those are
> prepared to drop folios at writeback completion, and unlike block
> devices, regular files rarely dirty an unmapped folio without its lock,
			^^^^^^^^
This doesn't put peace into my mind. So we "sometimes" corrupt the
WB_DONTCACHE_DIRTY counter. Not good and I'm not sure why you thought this
is good enough. See below for more details.

> which would race with the WB_DONTCACHE_DIRTY accounting.
> 
> On XFS and ext4, new files and overwrites, written with write() or
> through a shared mapping, were then dropped within a second, apart from
> the EOF folio; before, most stayed cached.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

...

> +/*
> + * Folios under writeback cannot be invalidated. Mark the unmapped dirty and
> + * writeback ones dropbehind so that writeback completion drops them, as for
> + * RWF_DONTCACHE writes. Only filesystems that support those can do that.
> + */
> +static void fadvise_mark_dropbehind(struct address_space *mapping,
> +		pgoff_t start, pgoff_t end, xa_mark_t tag)
> +{
> +	loff_t isize = i_size_read(mapping->host);
> +	struct folio_batch fbatch;
> +	pgoff_t index = start;
> +	unsigned int i;
> +
> +	folio_batch_init(&fbatch);
> +	while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
> +		for (i = 0; i < folio_batch_count(&fbatch); i++) {
> +			struct folio *folio = fbatch.folios[i];
> +
> +			/* Don't mark the EOF folio, appenders write it again */
> +			if (folio->index < start ||
> +			    folio_next_index(folio) - 1 > end ||
> +			    folio_next_pos(folio) > isize)
> +				continue;
> +			if (folio_test_dropbehind(folio) ||
> +			    !folio_trylock(folio))
> +				continue;
> +			if (folio->mapping == mapping && !folio_mapped(folio) &&
> +			    (folio_test_dirty(folio) ||
> +			     folio_test_writeback(folio)))
> +				folio_mark_dropbehind(folio);
> +			folio_unlock(folio);
> +		}
> +		folio_batch_release(&fbatch);
> +		cond_resched();
> +	}
> +}
> +
>  int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
>  {
>  	struct inode *inode;
> @@ -37,6 +75,7 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
>  	pgoff_t start_index;
>  	pgoff_t end_index;
>  	unsigned long nrpages;
> +	bool dropbehind;
>  
>  	inode = file_inode(file);
>  	if (S_ISFIFO(inode->i_mode))
> @@ -111,8 +150,6 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
>  		spin_unlock(&file->f_lock);
>  		break;
>  	case POSIX_FADV_DONTNEED:
> -		filemap_flush_range(mapping, offset, endbyte);
> -
>  		/*
>  		 * First and last FULL page! Partial pages are deliberately
>  		 * preserved on the expectation that it is better to preserve
> @@ -135,14 +172,27 @@ int generic_fadvise(struct file *file, loff_t offset, loff_t len, int advice)
>  			 * file cache which is not what was asked.
>  			 */
>  			if (end_index == 0)
> -				break;
> -
> -			end_index--;
> +				start_index = 1;
> +			else
> +				end_index--;
>  		}
>  
> +		dropbehind = end_index >= start_index &&
> +			     S_ISREG(inode->i_mode) &&
> +			     (file->f_op->fop_flags & FOP_DONTCACHE);
> +		if (dropbehind)
> +			fadvise_mark_dropbehind(mapping, start_index, end_index,
> +						PAGECACHE_TAG_DIRTY);

Why do you mark dirty folios as dropbehind here? Isn't that unnecessarily
expensive? We could just filemap_flush_range(), then mark dropbehind folios
under writeback and then invalidate whatever is already clean and that
should be good enough, shouldn't it?

> +
> +		filemap_flush_range(mapping, offset, endbyte);
> +
>  		if (end_index >= start_index) {
>  			unsigned long nr_failed = 0;
>  
> +			if (dropbehind)
> +				fadvise_mark_dropbehind(mapping, start_index,
> +						end_index, PAGECACHE_TAG_WRITEBACK);
> +

...

> +/*
> + * Mark a locked page cache folio dropbehind, and account it in
> + * WB_DONTCACHE_DIRTY if it is dirty.
> + */
> +void folio_mark_dropbehind(struct folio *folio)
> +{
> +	struct address_space *mapping = folio->mapping;
> +	struct inode *inode = mapping->host;
> +	struct wb_lock_cookie cookie = {};
> +	struct bdi_writeback *wb;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +
> +	if (folio_test_dropbehind(folio))
> +		return;
> +
> +	wb = unlocked_inode_to_wb_begin(inode, &cookie);
> +	folio_set_dropbehind(folio);
> +	if (folio_test_dirty(folio) && mapping_can_writeback(mapping))
> +		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, folio_nr_pages(folio));
> +	unlocked_inode_to_wb_end(inode, &cookie);
> +}

So as you glossed over in the changelog, this can race with
folio_account_dirtied() which isn't necessarily called under the folio
lock. Both places will see dirty & dropbehind set and increase
WB_DONTCACHE_DIRTY. You need to hold xa_lock for &mapping->i_pages to make
this safe, which luckily shouldn't be that hard to do...

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

