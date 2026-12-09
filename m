Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 895DE606A689
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YYP6Q8Ur;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YYP6Q8Ur
Received: by kanga.kvack.org (Postfix)
	id 14C676B05B1; Wed,  9 Dec 2026 07:30:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FDE16B05B2; Wed,  9 Dec 2026 07:30:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F0D1E6B05B3; Wed,  9 Dec 2026 07:30:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C14096B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:30:34 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4DC72A7E2D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:30:34 +0000 (UTC)
X-FDA: 85524377988.24.D41BFFF
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9FB11160013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:30:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=YYP6Q8Ur;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=YYP6Q8Ur;
	spf=pass (imf08.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796819432;
	b=udTa4r06LBhz0qXiITvwBMWwv+4DEQRlaDhsSqok9c83uE6DXW28z+WK1A//d29nenhey0
	9ZhV6rEwNbP2dUhOABjJ/f0c0O0haMAju10s50PcUVCQ3Pt2ahYmlJEoCW1O6h8zKkFr4O
	0E7uiWMXtGIJjFH4Nwkmnt1ZQ0ZYkG4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796819432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=qZ30bqLfNKyZlEdqa9gsj2cTNhQ+Y+PVnsegLCx5aGkGQBkl2JW8Ym5H0/4Id5Udcm1IR0
	6dtO6MVXgo+xIcElEFivgITN22xj1F0PCDkn9HOegNymyHMFUL8pBowRs4ZS06SIIabY86
	XG5HttmGjsspwzHMtm3bUKHkpXSl6WI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=YYP6Q8Ur;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=lIJ54+Ut;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=YYP6Q8Ur;
	spf=pass (imf08.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B21971FB30;
	Wed,  9 Dec 2026 12:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796819429; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=lIJ54+UttYmwNsC4RQM6jvD+bLifaLNUfGgRxwD4AE6mpiJWZwoTJv5UhbjCGjIsLCSiUr
	CAZ4VgbcoLpelidw4VZ+XQ457IIBLVHCZKAthiG7DBIeg7ncU0lXJgjB4uHT+6bWK71/Mr
	7zOqXUbcfld6PfZ7miR2qv1ZNbreD5w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796819429;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=YYP6Q8Ur7SEdcS6YHp9IEygM/LXxnvO2YhVxrMyRy4uYbKwf/NGkV9tMj0L9WhC4JLSA1M
	YEuMHVUC7PpwxFAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796819429; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=lIJ54+UttYmwNsC4RQM6jvD+bLifaLNUfGgRxwD4AE6mpiJWZwoTJv5UhbjCGjIsLCSiUr
	CAZ4VgbcoLpelidw4VZ+XQ457IIBLVHCZKAthiG7DBIeg7ncU0lXJgjB4uHT+6bWK71/Mr
	7zOqXUbcfld6PfZ7miR2qv1ZNbreD5w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796819429;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m9hoSFgRQ/JQDx70I7TNrTH6G6LGQSDoK5yaIc66jrU=;
	b=YYP6Q8Ur7SEdcS6YHp9IEygM/LXxnvO2YhVxrMyRy4uYbKwf/NGkV9tMj0L9WhC4JLSA1M
	YEuMHVUC7PpwxFAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 82633134AB;
	Wed,  9 Dec 2026 12:30:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Jv+OF+VJGWuLPwAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 09 Dec 2026 12:30:29 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0C306C9FC7; Wed, 09 Dec 2026 13:30:29 +0100 (CET)
Date: Wed, 9 Dec 2026 13:30:29 +0100
From: Jan Kara <jack@suse.cz>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Andrew Morton <akpm@linux-foundation.org>, "Darrick J. Wong" <djwong@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Dev Jain <dev.jain@arm.com>, exfat@lists.linux.dev, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
Message-ID: <hrlwfc7xb57agn4nzeu3vvfyvl645kcs24qtjhbpggb3p2hlcx@tdsybpbhiyzd>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
X-Rspamd-Action: no action
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9FB11160013
X-Rspam-User:
X-Stat-Signature: ikc3azewpdfog38ffqrimzxf9ct8h9ay
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796819431-588418
X-HE-Meta: U2FsdGVkX1/oWKlnjx7ubIrXR9/UMHt+Be+6IQhbdxpz8DzsX+w3y2QYoLO24zja7svx1C8r0c947qR4vMNa41XXPFs86+Zco+/t8i8a66KJ/qoyAHMFdQKEdSZKDspacMfPfw3TYw1mOWtAaLo+XEGSDeLYBIzvNCrupARXEbpq1MQKJmbxKNuUfRJsyWR4ZOSCTl53mnNn7J1IYC9p4LgKfCa3HGXHs++2HwmldOyGJTDUyQr8ulet47nIjmMA31kuYuxt+tJmBXoSn8a+8a2yWmXKcwGnqLJ5a0JkP63SrT8bU4e29HsrvTqSI7p6Q/uWNenRNHy8AYlCMAOfEAyaQuF4FcXUnmUWF/tJJMTZ8R9OZhElMWqTF8o8t35aS+efqz4u23DmbrZMtlF8rvJ9TrvkO2jNh43BauwbV26tTQyoBm8mcM0TurCpYg3sUxi4S3RsqwkMNEvI/oI05BXqGAY0s2uzg9eoRebY0x1kYjrF8TKOHIiVs+B+VT5IVvSlhdH2eU+geptNN6bjCDlqw5ENifufh6Wr3f4Uw1VYSUPlRXnNncjbQ70GGon/HrO8GTr0aktGufdhPRZr50oJL+Fez3pgd/mfaqp4TD7+omR5SNMHeN/9OHrD6QMjbs5l88zxlKH4NiYZovTa4N66wsygzGqPkpfjqpOAy//FJUfGv4UYzh3ww4QMhj7TaH+5R1VBPefA1cxCcnH1+wYnElzoV36uWgzz3sbGwqiDCK2K0enaXeh9m0K3KjnEHnjRu8oYjZSkZjvbI7xZj8/T5gYBV7K3fRu7SLQ5k0CshNVG4bODaXEfU7OPHrBo3+KeibLITgAV78z41yjds3w8YpaWt7+cUcgjbSHy/gbQwtrvhLEFkHSXDi8RFByigzjVgDA5y4GIQvAe2uliNKMOrZOKUIt63nCyT8e0en2gS3H5CbkSNyxWdv22nKUFmNW2cVisM4SM60rz8Ju
 O83hfQWR
 PcnU32BKFGQifiD+TdPs4TvH6PSJNydIid/7PQNvEEEFEwtGIxv5tdbb7Dgh1Llf/1MoOKtFpOyPTV1ZW+fpah88knBsKW7EE5OCzdxjI7aqBU0f8FH7oZC2/VY5umRWT1lXzsuj5butIMDb4CgwwmcgjUybev9Yq+BvtXKFs3US8TSpaix9MLqKKljqX00XXwlnRSMCEQml+WIsextbX0kZb2BNjAk9fAbIMLPZNtQW78ULl3BZAutFutOceETOyVZ9BeCXCKoZI7ZS/QSfGpgwc8bZ/wc3USULbsyn+dZPF/fpA8qBLrWOnigsGkDNwE/bL+hn44rzatU5L79CeHesB+4snVmH8C1Ar09knggJPJAQyZPnvXdd3VI7liYrYQhOFSi3Kj1JFnuSAAszxGea4pOJU0WBw8IcJ5DbIxCkBZy5NjaSmwco3OstI9izy834f5CByaJwsi/S7jjMcTS3jrqLy6GRq8ZGkXBhlQJuGWp9vrZFstAsfBkw/tWK7txtrCJiBR/aDw0s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 08-12-26 10:13:18, David Hildenbrand (Arm) wrote:
> When growing a file (extending i_size), pagecache_isize_extended()
> write-protects the folio whose page the old i_size straddles, so the next
> write access through a shared mapping will properly trigger
> ->page_mkwrite().
> 
> This is required for the filesystem to prepare blocks beyond the old i_size
> before user space can write to these blocks.
> 
> As soon as the folio is dirty, we assume that the entire folio was
> prepared and can be mapped writable without going through
> ->page_mkwrite().
> 
> However, pagecache_isize_extended() was never updated to handle large
> folios: it only looks at a single page straddling the old i_size, and does
> nothing if the block size is at least PAGE_SIZE. With large folios, a
> single folio can span multiple blocks beyond the old i_size, and we miss
> these cases.
> 
> Consequently, we can end up with writable PTEs mapping pages of a large
> folio beyond the old i_size, without ->page_mkwrite() having prepared
> the corresponding blocks. Stores to these pages don't trigger a fault,
> the blocks remain holes, and writeback cleans the folio without writing
> the data, resulting in data loss.
> 
> Two examples where that can happen:
> 
> (1) finish_fault() maps the whole large folio writable after
>     ->page_mkwrite() prepared the folio only up to the i_size it
>     observed, but i_size got extended in the meantime. See
>     set_pte_range(). For PMD-sized folios, finish_fault() maps the
>     folio through do_set_pmd() even before commit 19773df031bc
>     ("mm/fault: try to map the entire file folio in finish_fault()").
> 
> (2) change_pte_range() batches PTEs of a large folio when restoring
>     write permissions, and can_change_shared_pte_writable() considers
>     all of them writable if one of them is dirty; but the other PTEs
>     might map pages beyond the old i_size that were mapped read-only
>     after i_size got extended.
> 
> Reproduced (1) with ext4 by racing the first write fault in such a folio
> with a write() beyond the folio that extends the file: after fsync(), the
> blocks beyond the old i_size remain holes, although the mapping was used
> to write to them.
> 
> Reproduced (2) with XFS with 4 KiB blocks: write 64 KiB to a file to
> get a 64 KiB folio, truncate the file to 8 KiB while holding a folio
> reference so the folio is not split, write to the first page through a
> shared mapping, extend the file to 64 KiB, read from the sixth page, and
> mprotect() the mapping read-only and back to writable. Writing to the
> sixth page then does not trigger a fault, and the data is lost after
> writeback. With CONFIG_MEM_SOFT_DIRTY the soft-dirty bits must be cleared
> (e.g., through /proc/self/clear_refs) before mprotect(), as PTEs with
> different soft-dirty bits are not batched.
> 
> Let's fix it by write-protecting the folio straddling the old i_size
> whenever it extends beyond the first block boundary after the old
> i_size, independent of the block size.
> 
> Use the maximum folio order of the mapping to avoid the folio lookup if
> no folio can extend beyond the first block boundary after the old i_size.
> In particular, using this, nothing changes for mappings that don't support
> large folios.
> 
> While at it, update the comments in netfs and exfat that refer to the
> old behavior. Note that netfs_clear_stale_isize() already handles large
> folios correctly, and exfat does not support large folios yet.
> 
> This has low urgency, as it is harder to trigger. Still CC stable, as we
> can lose data.
> 
> Fixes: 6795801366da ("xfs: Support large folios")
> Fixes: 19773df031bc ("mm/fault: try to map the entire file folio in finish_fault()")
> Fixes: cac1db8c3aad ("mm: optimize mprotect() by PTE batching")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Good catch and overall this looks OK to me except for one thing:

> -	folio = filemap_lock_folio(inode->i_mapping, from / PAGE_SIZE);
> -	/* Folio not cached? Nothing to do */
> +	/*
> +	 * Look up the folio containing the last byte of the old i_size.
> +	 * Nothing to do if there is no such folio.
> +	 */
> +	folio = filemap_lock_folio(inode->i_mapping, (from - 1) / PAGE_SIZE);
>  	if (IS_ERR(folio))
>  		return;

Why have you changed the lookup from 'from' to 'from - 1'? If the old
i_size happened to be rounded at the folio boundary, we really want to look
at folio at index from / PAGE_SIZE. Plus in this case we don't really need
to zero anything which I don't think your conditions now detect (previous
this was handled by "bail if !(rounded_from & (PAGE_SIZE - 1))".

								Honza

> +
> +	/* Nothing to do if the folio does not extend beyond that boundary. */
> +	if (folio_next_pos(folio) <= rounded_from)
> +		goto unlock;
> +
>  	/*
>  	 * See folio_clear_dirty_for_io() for details why folio_mark_dirty()
>  	 * is needed.
> @@ -931,7 +948,7 @@ void pagecache_isize_extended(struct inode *inode, loff_t from, loff_t to)
>  		end = min_t(loff_t, to - folio_pos(folio), folio_size(folio));
>  		folio_zero_segment(folio, offset, end);
>  	}
> -
> +unlock:
>  	folio_unlock(folio);
>  	folio_put(folio);
>  }
> 
> ---
> base-commit: f29bc496032191a1ba7a827124014d40ec2eb8bc
> change-id: 20261207-isize_extended-99b125cd577c
> 
> Best regards,
> --  
> David Hildenbrand (Arm) <david@kernel.org>
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

