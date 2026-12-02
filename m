Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E340606A680
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Xs0Cvu+;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Xs0Cvu+
Received: by kanga.kvack.org (Postfix)
	id 98D8E6B0640; Wed,  2 Dec 2026 07:09:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 965CF6B0641; Wed,  2 Dec 2026 07:09:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87BD56B0642; Wed,  2 Dec 2026 07:09:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 658D66B0640
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:09:14 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E14BE802C3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:09:13 +0000 (UTC)
X-FDA: 85498922586.08.4B979FB
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6BE0220007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:09:10 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=5Xs0Cvu+;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=5Xs0Cvu+;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796213351;
	b=d1CCUBqrngsTf8+ZV/N+sDq+loJfvMMH2OSIDLK1gUyrZrbEs2T2YsWAiVmT0B6Q3nuG7P
	Tq9w68MKq6KyahCEo5gptpbUBaFb8x0nZTN+iqzW2t/W8TbNfBFpmpbnuV8bfDxYij+xDB
	wZBOxsXKvga+Jow8eFJUis5LxcXFAVE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796213351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=xgBX2mKxVNa3DzBIU5+PE5/Q9phD+FiRN7t2STylIkTnRG78YA+rROYmueyRZz6tmrW3u4
	SLfStSEe+jx5d1J36fSIsqKselZbEQ6kwJPzXbfhQq1DJPJoE60yaX5+POE57q5v4PfYkA
	+az2pO6pbV3Gr4Xx/4eUZQ7ncX6bH2g=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=5Xs0Cvu+;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=IwX7tCrK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=5Xs0Cvu+;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 34128222DC;
	Wed,  2 Dec 2026 12:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796213348; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=IwX7tCrKZ6tuYDWsgKuls1eVKZhUNcGqML1sWAhKdJgmiglMQW+G9pIwJeyhOiGM/ZqSTX
	VPB4aw+xKJjtnbltavjY7jKCjKfuSNlBvRRuhhaCCwppumLWH+AcP1jMmtj3qjT+cGWfyt
	Ywsqv+4kTzoV7IFWCdYXUlUqD92hjD0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796213348;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=5Xs0Cvu+yr0DFJqTN7Vmsim04tju42T0NGZTZ8QiwOBTIi4lKV5+8QX7tbG+c30Jwz+Et6
	wp5htUuwxUhCZoBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796213348; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=IwX7tCrKZ6tuYDWsgKuls1eVKZhUNcGqML1sWAhKdJgmiglMQW+G9pIwJeyhOiGM/ZqSTX
	VPB4aw+xKJjtnbltavjY7jKCjKfuSNlBvRRuhhaCCwppumLWH+AcP1jMmtj3qjT+cGWfyt
	Ywsqv+4kTzoV7IFWCdYXUlUqD92hjD0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796213348;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/l18tW5RyjbAieiM5hHP/Ih/TiQrHrHDhdS9IRn5/8I=;
	b=5Xs0Cvu+yr0DFJqTN7Vmsim04tju42T0NGZTZ8QiwOBTIi4lKV5+8QX7tbG+c30Jwz+Et6
	wp5htUuwxUhCZoBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0F0A01348F;
	Wed,  2 Dec 2026 12:09:08 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 9IhBOWMKEGt/UQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 12:09:08 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 98BE18D374; Wed, 02 Dec 2026 13:09:07 +0100 (CET)
Date: Wed, 2 Dec 2026 13:09:07 +0100
From: Jan Kara <jack@suse.cz>
To: Carol L Soto <csoto@nvidia.com>
Cc: willy@infradead.org, jack@suse.cz, akpm@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	John Hubbard <jhubbard@nvidia.com>
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks
 below EOF are uptodate
Message-ID: <mw5nwobi2nqdpmescw4tt77pysmiypbsefft2uxzorqgm7kaqz@lr4spdzfpu2h>
References: <20261201212140.1168851-1-csoto@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201212140.1168851-1-csoto@nvidia.com>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -13.01
X-Stat-Signature: dbzp9wwg7x1wx8n4pk1oizzestjuys1x
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 6BE0220007
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796213350-557868
X-HE-Meta: U2FsdGVkX190RiMo0OVdE1HXNwXvIe06FVt+C3/ClfviKL1U5OS1uMUGRToR+203MHVE70D7rmtCdIurdIHEpCGoAQKILGHND5SnsLep6X7ox9pBY5c+Zglzl3RcE+j+pC6js6N3PIR3AFsnbw2SP/Y08yTwKIKg5hVG+aiijJSsps7WG+GGIzLs41Kb9ORInsFfo0VcieB1EGsvnwXtKhU9GtvDrdlATWQefg0X8FNvUxx7qGVy4zBGGSnUinxIOx8zkHs6bao2m8kj42sIz3zZhrIk7qHzOHHgGBGH/Xbi+iPyoa3TOz2IlObpQvNCLhTfK61zp8AFuDUPseqj04L38l1PbuTg0f7UPwOPaj6gIFTdiOAWKv8vZ6ICJZn495uiauOft2jYC9KbJVPmqlryhtSIC07cNSUeI73Mz36r4kdlymz6lZGINQzuLMn27IVMcxJ4Ro/cMjo/sya6AvPt/xLMrMvh+34At0cK2CBSu9CwaSqMiukAjeS4gO1siYfC33lCcaPAuh7+xNcf+YmR1+ztXjugfmWepM20iCHuXbPDt1fE5dViPo9V0TBGF/Dh8Tp+k8DcoOGJ3iBU+9vF+UVkkl4aPlgQDvMlaUka9Ztsc54f5p2h1i2Ne0lMB4fD+oHPegMS3AECEhwMvD7io1qasGJCRs6HXaCxX+iDuDQ0GccuUHCAd4O7YOHdNFpHTaNa/Xhh2m3XMikHAkVy2gK1RxZ6FJ1yIndeuK+U6McqwfNRynlIRRP3vp2DY4XvIIgt+yiPhXELV7MCS8GmemwcCkMckg/6W1F88r54hdTpnImu/3WTnrLctkWZQdiQN7Iz3Ql7gSaNBazew0XDjfru6ubMb+A7Da7G0FrWb9YOUQNFVfPVLP/53eMbXPnXM7dj7ILoKIhpuYPXJmcwMxBh5aWMSrsPRaffQvIZo574q591HD4AABD5+hV/RNjN3z1p32pB5pC6bdE
 yvmzdHgm
 1VrZwW/AbQQv9fZ242K4dQ+OBbHj2alJ15YsxaqoNkvd2WJwoIboXhU6MPcr/sNeo35rkjrLuKwzjlrt1GI4VYLNJf2V8dB3ACWbZK8xLIcCp1iKZE1L+fLPpMCBf91lU5V+CGbT+t9CiNcPVWOnbaaVyhHaRw4o9qlOmW1NGljLtuNSw95wa4KaK38cR5J0AYzfJmr5jOHCmjuD2Pdi2oGpsNMiOx1e3KQGLb9zGLM2EnBhwaOiEX8ehmoWA3/eKMoJDAa+av6z1gP720Wl8N9+HWtuFgIPsuOmzfcvNA5jTx4c1TCN0BS6kV9LeMmxKOMR7uCeK416Wvi9GqrCncxknaBI7LMlUn1RHjCSEGs5yQTuecaqCFUZhgjie23fcbsErhkZpKGFv4JxnWMaJbzmX5TUTtfxs4NGKT6j0iU1fMKzbU9ikGWsMhqUtm3VBSarHLTwwKsCYKes+8wny+PNEmzWuhhMdr0ZYg+8kbn0RR3Jpq3xSLNKk7g4N3EHSwnIEkS4VEeLQ/PVJVIOHzsTGMGgpRoGFo4unbfc85JUuLsOf30KjhLPm4MH1HViJ7+Qi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 01-12-26 13:21:40, Carol L Soto wrote:
> When a filesystem block is smaller than a folio, a write that ends
> before the last block of a new folio leaves the folio partially
> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
> file is such a write.
> 
> A read of that folio takes the folio lock and checks the blocks in the
> range that the caller asked for. If one of those blocks is not uptodate,
> the read calls ->read_folio(), which brings the whole folio uptodate.
> If, on the other hand, all of those blocks are uptodate, then the read
> copies its data and leaves PG_uptodate clear. For the 1280-byte file, an
> 8 KiB request is the first case and a 1280-byte request is the second.
> 
> A reader whose requests are all in the second case never brings the
> folio uptodate, so every one of its reads takes the folio lock.
> Concurrent readers of a small, newly written file therefore end up being
> serialized on the folio lock.
> 
> Fix this by making a blocking read bring the folio uptodate in the
> second case as well. If every block of the folio below EOF is uptodate,
> the read calls ->read_folio(), as in the first case. The call does not
> issue any I/O for the blocks below EOF, because they are already
> uptodate. The filesystem zeroes each block beyond EOF, or reads a block
> that holds fsverity metadata, and sets PG_uptodate. Every later read
> then finds PG_uptodate set, so it does not take the folio lock.
> 
> The read path calls ->read_folio() and does not zero the folio itself,
> because only the filesystem knows whether a block beyond EOF is zero.
> The filesystem also keeps an uptodate state for each block, and iomap
> requires that state to agree with PG_uptodate.
> 
> A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
> start I/O and wait for it to complete. A ->read_folio() call may do
> both, so the read path never makes that call for such a read. The fix
> keeps that rule, so such a read still takes the folio lock, as before.
> 
> The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
> workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
> 64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
> workers each served the file over HTTPS to 16 wrk threads per instance.
> Each figure is the median of three 90-second runs, in million requests
> per second:
> 
>     How the file was created                Before    After
>     1280-byte write                          1.255    5.417
>     1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
>     64 KiB write, truncate to 1280 bytes     5.369    4.949
> 
> In the last two rows, the reads never find a partially uptodate folio,
> so the fix does not apply.
> 
> Co-developed-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Carol L Soto <csoto@nvidia.com>
> ---
> Changes since v1:
> - Simplify the EOF-folio completion comment as suggested in review.
> - Separate the can_read declaration and assignment as suggested in review.
> - No functional changes; retain the v7.4-rc1 measurements.
> 
> v1: https://lore.kernel.org/all/20261130181703.836051-1-csoto@nvidia.com/
> 
>  mm/filemap.c | 22 +++++++++++++++++++---
>  1 file changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/filemap.c b/mm/filemap.c
> index b74bc1e..b0d93a6 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2553,8 +2553,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
>  
>  static bool filemap_range_uptodate(struct address_space *mapping,
>  		loff_t pos, size_t count, struct folio *folio,
> -		bool need_uptodate)
> +		bool need_uptodate, bool can_read)
>  {
> +	loff_t isize;
> +
>  	if (folio_test_uptodate(folio))
>  		return true;
>  	/* pipes can't handle partially uptodate pages */
> @@ -2575,6 +2577,17 @@ static bool filemap_range_uptodate(struct address_space *mapping,
>  	if (pos == 0 && count >= folio_size(folio))
>  		return false;
>  
> +	/*
> +	 * If all blocks below i_size are uptodate, complete the folio now
> +	 * so later reads need not take the folio lock.
> +	 */
> +	isize = i_size_read(mapping->host);
> +	if (can_read && isize > folio_pos(folio) &&
> +	    isize < folio_next_pos(folio) &&
> +	    mapping->a_ops->is_partially_uptodate(folio, 0,
> +						  isize - folio_pos(folio)))
> +		return false;

Hrm, this is the classical dilema. Do we pay higher cost upfront to reduce
future costs (folio locking) or do we go as fast as we can for this request
(current behavior). So I can forsee some heuristics back-and-forth here :)

I can imagine that with e.g. 2M folios there is non-negligible chance some
of the blocks actually is not uptodate and then this would just add
pointless scanning of bitmaps / buffer heads on each read.

A more conservative way to fix your particular case would be to just do:

	uptodate = mapping->a_ops->is_partially_uptodate(folio, pos, count);
	if (can_read && uptodate && pos == 0 && isize <= pos + count)
		return false;
	return uptodate;

This way we don't introduce extra uptodate state scanning but OTOH you
won't make the folio uptodate unless you read the whole tail part of it in
one go (which again is less probable with larger folios, but your
particular benchmark would benefit the same way).

So overall I'm not strongly against this but I'm kind of reluctant with
this change without a practical case we are optimizing the heuristics for.
Because it isn't an obvious win in all the cases...

								Honza

> @@ -2582,8 +2595,11 @@ static int filemap_update_page(struct kiocb *iocb,
>  		struct address_space *mapping, size_t count,
>  		struct folio *folio, bool need_uptodate)
>  {
> +	bool can_read;
>  	int error;
>  
> +	can_read = !(iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
> +
>  	if (iocb->ki_flags & IOCB_NOWAIT) {
>  		if (!filemap_invalidate_trylock_shared(mapping))
>  			return -EAGAIN;
> @@ -2615,11 +2631,11 @@ static int filemap_update_page(struct kiocb *iocb,
>  
>  	error = 0;
>  	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
> -				   need_uptodate))
> +				   need_uptodate, can_read))
>  		goto unlock;
>  
>  	error = -EAGAIN;
> -	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
> +	if (!can_read)
>  		goto unlock;
>  
>  	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,
> -- 
> 2.25.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

