Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13D8A606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gGY8VHYc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nZ0w4Vy8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G0cNaybu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KTva1eyT
Received: by kanga.kvack.org (Postfix)
	id 1DC986B05B2; Thu,  3 Dec 2026 08:28:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18D1A6B05B3; Thu,  3 Dec 2026 08:28:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07CD76B05B4; Thu,  3 Dec 2026 08:28:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CAF776B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:28:37 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 57BDF160662
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:28:37 +0000 (UTC)
X-FDA: 85502751474.22.48187F4
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3CCC9C0002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:28:35 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=gGY8VHYc;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=nZ0w4Vy8;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=G0cNaybu;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KTva1eyT;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf28.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796304515;
	b=nDgK0omo8+bFrWTUEHl+bNR3G5JCVNa6dshi8QKesVyJpNPzCzYJkNlJW2+SWI+ip0J018
	5DyUOHES3uOqu1phXj4p6fUaSd2o1ZkP8nzwsbBj3Tkq+Cp4uu/hL768JNd7HMnFzNY8QN
	/DYagRMNeCOF14xGXo3Qpra15RqK3Gw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796304515;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5yCurnU9pZyPN21ZG1YWNPyUoLBIY6wSxo1FwhaIoLw=;
	b=Rc7fScAtozi+cQPrOaKETyVjSedcMtUbVnUyyFZjx1mgL1qP6muymnVJnU0NMACBFFQQAw
	7sctj4JP6q16Epe15jjrohRWFWwseZa03I0RS8pQYa57D3D3qNE0AL5paiVaLAiUnuFsIn
	5KZATN5QY0ZF5Z16D5p+q9mAov6Cs90=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=gGY8VHYc;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=nZ0w4Vy8;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=G0cNaybu;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KTva1eyT;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf28.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CF6145CDCF;
	Thu,  3 Dec 2026 13:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796304513; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5yCurnU9pZyPN21ZG1YWNPyUoLBIY6wSxo1FwhaIoLw=;
	b=gGY8VHYca9B7IqEmvySNybT57n40CDAw+pyluWqdus82PvdakwCPD+uzkpvbHYfjtPMMXe
	PSeGkEIEQGMj504MZ8M7juvcBXqWNzqgUH2xkY2KUNolfim04jqxvXgKbII23mwBoQlFpQ
	5Vm5S/bk7iyzXvaC+5Lwl8VFCEv13Xs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796304513;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5yCurnU9pZyPN21ZG1YWNPyUoLBIY6wSxo1FwhaIoLw=;
	b=nZ0w4Vy8fWbGXFjTgOTy05Z0jAsAYoWhKyb6VWsT9xTOEQ1JzsoLXTWUhxhCdyZyU/BSK3
	Z0/AWvRxoUoCYtAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796304510; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5yCurnU9pZyPN21ZG1YWNPyUoLBIY6wSxo1FwhaIoLw=;
	b=G0cNaybuJC8YqgJop3WGW0kT9x8L1cNEFr2+g8O8FJJGx28YMhHMr5cjRriGh9n5UiSZ6A
	yzZnNZUUrkRPu6wZ4vUntpGXkmPsvLfWenWJWSNVBoFVbitQsx/EjfSAM+lFEDqibFRYpp
	EFfUmaNPogQuTNKNYwBS0KTOOj3Gyqw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796304510;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5yCurnU9pZyPN21ZG1YWNPyUoLBIY6wSxo1FwhaIoLw=;
	b=KTva1eyTnlW4nwCKTA13+7U9nX5v9x189mxf79zITgu0Ii+2UBX8suiMDqCcAXUbo0Kld8
	FqZ02QccWmQsiGBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B4FD3134F6;
	Thu,  3 Dec 2026 13:28:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id zKroGH1uEWsBXQAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Thu, 03 Dec 2026 13:28:29 +0000
Date: Thu, 3 Dec 2026 13:28:27 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Brahmajit Das <listout@listout.xyz>
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, quwenruo.btrfs@gmx.com, 
	clm@fb.com, mason@kernel.org, david@kernel.org, jgg@ziepe.ca, 
	jhubbard@nvidia.com, peterx@redhat.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, Brahmajit Das <bdas@suse.de>, 
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
Message-ID: <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
References: <20261202041853.4184717-1-listout@listout.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202041853.4184717-1-listout@listout.xyz>
X-Spam-Level: 
X-Spam-Score: -11.80
X-Rspam-User:
X-Rspamd-Queue-Id: 3CCC9C0002
X-Rspamd-Server: rspam12
X-Stat-Signature: r9sbwjtit14n6ympmr55cfhdtdr8zdki
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796304515-823382
X-HE-Meta: U2FsdGVkX18J+nSnrzLAJQh1lrogehaWhxQW/tOAAHe/5qQWPTyEK6Isbypca1yqYGjnh5hGy4x/of+XveDMxvPkXIf1zIuc1A3d44JgbzuWpW/pfigE19V/OFqdw/UiNhijWGAu1JjnVMeHUJt0OUElpRNkxP0HcSNKxKJN8myquEW6eLrKXHY5brNCi1iy5DCxK2v8LmFfFpLqsgObcCcG4iKj/O0MJ9Vqk2EQW1FxnBm4r1ilFWA7BAA2R/kZil5dGNKWmPYZJXENE7+47NtreqOHVh8E2F7p/YGnhncsLHeOyJlOnd47eM4dI0XbB8yItDQKwuLJ70B61NcrzOlJqVyklFO2saZ0g7UKRPHvxgWzIUaJyRJTIwjtgg4IdBdVGr5dQYkXMRjD0FMeuXLgbmvaKuXj8kTbn/m8mRGeOdUvmMRMpuUJxtcgyVM0UdmVkVo5h0PE6gCpzJ9fpuhwLKMmaVm3MLJ+X6j8bHjf0bQYFnjjOzwBCYuYm5KTyhnUjEjv5Ex1noatbJWiagDv/R7SIcPzPHfDp1QGUW+nERmbT79LlSOAU63vQ0SUyWdYxk6irI9ZDfECPk8vXlq2z+eYjHs/w70Q9rShUh5/3EFRsJ1uYY8g+z1yBXpNRh6dePXm6bQUtZRGUZ0wCWhgTBCnzlNw1gpzD3j47ann1oZgbc4xl1xOz5tJGOTr6WrWYzGsH1RbogrSTwBkFiopC+y9YG5muW3K2NSFl17mtS8ZHUYVQrflwzvkuPF99PB0Q9DPd8GlfgWo0Fj8ZWxeFqgJmIp+E8Lr2T1qqVuVXh5dhPj40KyT0i/zcwjm/kySINmfQ8RPU/V2uqx8Jw2nPbnUm9jZlXFmxnllN1Ru6+KoNHYlppV+w+QlXOVf8Vsqqvb9m+GTv5NcoGvKoUOE8RkepSaLl2MZCDy2tJL4vxChP4l5L5pzToA6DDkz3DF6V1bKjiWJDgQuv/m
 EtQlL4PF
 AHQqiQWkwjVZxZadZ6L+dypbjaB+GHrH4i1Gvi2kPyvmidJIr/jUBrmj4yhepkqkKpHcTfvUqcfmb21zHhCj4K5BFwwcsU/3UrVbJPx4FsBnEZEmu1y1x0J2YXUvl9EolwBmc5fkyORD7vH0nnPq98uNKOlduqG3atGzR70gHVNjTQF/WRlkTD2yO/oQ5gw356d+lkCaQ0RcFNBda9ShS1/xZ+AHgaejdoK9L9Cpok3qGuCiQTzUw43YFxvFCX9AIkpOWV7+tqFZMRFFsPeaEuRAUhLncEYr3PKCMZdG9Y0b/2UeRplfb37Hq/XgXwGVgNfJfLx8fd0WqRNE+KMSHMzypjJqmUDvmqsAbybSSlojgCZU0V/e61j2Mb1/0BQXfLwV467PpBpwVC6C3q+pC7LRE7AwyWMTYF3no9YtM+fVmTLeaz5Iz434olp7jTOmJYmRNlSn3Y5u57fHWD8MQemEB4NEjuggI+uhTQfRTX18gmtejw0NODfDE7vaP446pn5Ubd4Q1bUVrZGlgjVKcDxenVq8rOhmYKQ92k1+H8qimFjdchn+zFqFL2Rl81JTj7DTS/QhdHlFUYz9CJykBO04SfSqFqlp2ki3NaJSiKpC+nW/+sKTJ+gZCBdQSrILvM/aMY3yqOB1hqcc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 09:48:53AM +0530, Brahmajit Das wrote:
> From: Brahmajit Das <bdas@suse.de>
> 
> syzbot reported an assertion failure in wait_subpage_spinlock():
> 
>   assertion failed: folio_test_private(folio) && folio_get_private(folio),
>   in fs/btrfs/inode.c:7616
>   kernel BUG at fs/btrfs/inode.c:7616!
>   Call Trace:
>    btrfs_invalidate_folio+0x26e/0xc50
>    extent_writepage fs/btrfs/extent_io.c:2058 [inline]
>    extent_write_cache_pages fs/btrfs/extent_io.c:2843 [inline]
>    btrfs_writepages+0x129f/0x28c0
>    do_writepages+0x338/0x560
>    filemap_fdatawrite_range+0x1ef/0x2f0
>    btrfs_start_ordered_extent_nowriteback+0x305/0x6e0
>    btrfs_page_mkwrite+0x856/0x1a40
>    ...
>    __gup_longterm_locked+0x1032/0x15c0
>    ...
>    blkdev_direct_IO+0x121d/0x17b0
>    aio_read+0x33a/0x4d0
> 
> The program does an O_DIRECT read into a MAP_SHARED mapping of a btrfs
> file, while the same file is being truncated.
> 
> A dirty folio of a btrfs data inode is expected to have folio::private,
> but a folio can lose it while it stays in the page cache and is pinned
> by an in-flight O_DIRECT read, e.g.:
> 
>   truncate_inode_partial_folio()
>     folio_invalidate(folio, offset, length)
>       btrfs_invalidate_folio()
>         btrfs_release_folio()          /* folio is clean */
>           __btrfs_release_folio()
>             clear_folio_extent_mapped()
>     folio_split_or_unmap()
>       folio_split()                    /* fails, the folio is pinned */
> 
> or from any failed large folio split, as __folio_freeze_split_file()
> calls filemap_release_folio() before folio_ref_freeze().
> 
> When the read completes, the folio is re-dirtied without notifying the
> fs:
> 
>   bio_release_pages()
>     folio_mark_dirty()
>       btrfs_data_dirty_folio()
>         filemap_dirty_folio()

FWIW, this sounds like a variant of
https://lore.kernel.org/linux-mm/20261119-gup-dirty-what-v1-0-236d69f25c24@suse.de/.
(which I will respin soon)

> 
> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
> touch any btrfs state, and the next writeback calls folio_invalidate()
> on a folio without private, triggering the above ASSERT() in the

? why is writeback calling folio_invalidate()?

> bs < folio size case.  If the folio straddles EOF,
> btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
> instead.
> 
> Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
> if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.

NAK to this approach. I need to think about folio_invalidate() and its
interaction with GUP a little harder.

-- 
Pedro

