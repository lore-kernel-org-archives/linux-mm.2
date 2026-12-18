Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0897B606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9LHXVPNA;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9LHXVPNA
Received: by kanga.kvack.org (Postfix)
	id 0FD376B0630; Fri, 18 Dec 2026 13:44:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AE116B0631; Fri, 18 Dec 2026 13:44:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDE5A6B0632; Fri, 18 Dec 2026 13:44:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C30E56B0630
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:44:06 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 325471C41BC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:44:06 +0000 (UTC)
X-FDA: 85557978492.13.05308DD
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf19.hostedemail.com (Postfix) with ESMTP id C684A1A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:44:03 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9LHXVPNA;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9LHXVPNA;
	spf=pass (imf19.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797619444;
	b=RvP4yTXAXiRkue987hCqLTiq+/OcjU060vyWgMV7SMFzP9KAn8emg/c7MAS25wEKRxJlAa
	mlBfzkKNogK9LLG3CqRNwyFjkfqBcHjMm0mhflS3mDY/NVdSCDImciKHJANRR5C0LDKXpc
	4oNGclKG4pea8wbwEQW1H92Ej/HKRyc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797619444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=00m5LEMvmCH6FMUmL+kQ6IJpwjMfAztU+OTTRo09fa5r7cJmy1d4QxCOqRT5/wuoxUzssa
	6lTHwDC4SIThTsIpjC4R1HzhGPrvT/dNRJy1KSAOgsVrd7PlDdrPn+EfZ1JzfPrQ2XJZ/3
	kmhoqHZMjsKEInxyQR2qHpx2NhmQhEs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9LHXVPNA;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=yo9kFZWn;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9LHXVPNA;
	spf=pass (imf19.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 203B41F390;
	Fri, 18 Dec 2026 18:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619442; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=yo9kFZWn0OX7JolC+sy1DNnlkNsLo9KnWjToMxai526f6z4X21A2cs6kwUYgG7oIa2MK+1
	y0XDw3jlJgicxiGGGLfmV4JjwJt32KQlpV7X3C1SiSbfsZWbEDlPmQh1uos+UlL8s5l+pt
	skBcxPCLvfo9B1xzyRi3wL75/CnnRdc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619442;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=9LHXVPNASLjJ7lnfY5tazdf5z2XttklM/hAxzwbN7xUj4Wgd0V6SwIHo2vHzD68+YNDoVh
	ERZ6f3H0ieNbDZAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619442; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=yo9kFZWn0OX7JolC+sy1DNnlkNsLo9KnWjToMxai526f6z4X21A2cs6kwUYgG7oIa2MK+1
	y0XDw3jlJgicxiGGGLfmV4JjwJt32KQlpV7X3C1SiSbfsZWbEDlPmQh1uos+UlL8s5l+pt
	skBcxPCLvfo9B1xzyRi3wL75/CnnRdc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619442;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ovJvi+oRHE73rybIvAp1XiePVqQkr5hW05ng3Oi+a3Y=;
	b=9LHXVPNASLjJ7lnfY5tazdf5z2XttklM/hAxzwbN7xUj4Wgd0V6SwIHo2vHzD68+YNDoVh
	ERZ6f3H0ieNbDZAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0191C134F4;
	Fri, 18 Dec 2026 18:44:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NM2LN/F+JWsPdgAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 18:44:02 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 84B5019246B; Fri, 18 Dec 2026 19:43:57 +0100 (CET)
Date: Fri, 18 Dec 2026 19:43:57 +0100
From: Jan Kara <jack@suse.cz>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	Matthew Wilcox <willy@infradead.org>, linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Message-ID: <qv3n7jgpfl7h2ezehku6jgcnorydcnxbep5rh6xc3dbifgrhit@wv24euy6fo5a>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-4-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218180946.77-4-ndokutovich@gmail.com>
X-Rspamd-Action: no action
X-Spam-Level: 
X-Spam-Score: -11.51
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C684A1A000B
X-Rspam-User:
X-Stat-Signature: nwijsp1uorb7nbdq779m81gxd5xrdoim
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797619443-575290
X-HE-Meta: U2FsdGVkX18BysuwG9iaCqVG1Y5plevedv2MCqYb5uxUL+NZayzf+wb2Pp+i95MXNhJAc1jq8+13gG+vEs9JPhSWNFRWGrUzTxbzInTeanWLT1fqnYdUpA5ZsFO24LkkzJG5LlsD4eJ0KRVBNwzsNlMSm4zjR4BRs5xz/Yw/HK277XTHEvqqCmy534LEDVVdfDwElOJ7CTtl6uIPmglRzzgGwm9UkF3/qjXWCkybGsMXqE4PjyCXDrXbdINSBNXwVJkQr+MdjyihoXiuJJHzlEA6Cgtw014wJlkcQjMA3fAy0eU1Qp5RJDy45pJVIeUc96JXPT1JNW8DaalN5TvmpaCT5z1qYy5WaRAVB3LDmn+iNUF9BqOsF6F1bGiU+3kVUSOQAUSXqwj+L8s1kQ18WQn6fBalr/F+n/im4P30yjrXlqTiAEddMFW6yhBbGVmPFPf413QKj0LO57S93vEVS4+Q6ghsiV/4PMBn71mN93VJ2uNmi91Xw81SBVFwNjOmFjG1eb1dec2a9VPfmrEhs66K7o+HQpRS3TSpejqKJSYN0iPBi0zc2Yu+M9Jrg3RYxiWO4V+pCzw1GG/zRA6zel1Tg3lSbMLmryokr4fpB5wf/gsPMx6iHUKUax+Bx9mUoX3sfIQq5Inh2hb8yDtWCinxR6393MbZlfH78PMMAepjccn7cq4XV/zHwn7VmQzz/5bUP1nScMwy2CmGlHUvJUZWeYp0dtOnaj0ulOXsL/Y4IDDYGnQuNJS443lYhQosnSEckC8H9l36IWR9lD0Q2eMnHo+uDcx55MgTBDSDU6hneejbWinLFPRTS65yHyUIcN47UNjy4xma46pR3/SZGDFMUabMmx4vC2U1IKMeZZOIxs04TIE/5Cjx58G0kdYrCAgU1QBsPxvCYnPqjcRY6HvYtpacO/pR0CXvFyko4rB3FhE5q+9JwfGuHr0+DsYcUyhRqtyAjk7ifIsZVEK
 OWfH1KsY
 y87yNgufmTj1lt1ZKUrJh3pID7lZh+1KqeixIFXPcmnGrc5LTNab+VaqOUDdCtb2i0hmj6JXfV34wTKvPIHOlruAd+b7rWyL94zrX7qzmL1SLuimBo6u9aG4Mv8yWyX36evRVtoYLjDF55xo0u0vYNWktGK3C4ch26hDrXwHp2qYFu6MoAM+4GnCHdazeFiASVPTU1BPPjljQhDcJdrYPEPvU1dZZfPADQUugtuLUsARBPV8Ub7ud0X1k5v2jWtX2yC5eheacFtisgD5m2CL6nl4SXm2lGZl4mP3S6GqadYKnn2iQgqw8Fixu/+zmApMZ590iZj6Cmb6HfFi4aSi2w+HeklJHH4Qx+iHu+hYJLfD4s4bg8oOqxNfhvBdULNNmtjiZidFUBYNIm0C4WsPMXsVBsIuGcYc6SlQG/easGRh3XxJmL36QSLpd5lDVtgcpPDfuTDPLvIA/b1xHA6n8rYXAafsMVv4UshjG9rgyBItF/frt0WAQp+lo8aua0amzdogTLv4p1FIKpFV1We6XxOKXKpGHCOntjxgWlD/CPq1NqRrn+JWIJVU/xXH1seMXy62z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri 18-12-26 21:09:43, Nikolai Dokutovich wrote:
> ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
> page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
> at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
> (n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
> page indices at or above 2^(32 - PAGE_SHIFT).
> 
> Use loff_t for the last-byte calculation with a 64-bit page offset and
> use folio_pos(folio) + offset for the readdir position.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  fs/ext2/dir.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 5de32c221a83..7bb97035a895 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
>  static unsigned
>  ext2_last_byte(struct inode *inode, unsigned long page_nr)
>  {
> -	unsigned last_byte = inode->i_size;
> +	loff_t last_byte = inode->i_size;
>  
> -	last_byte -= page_nr << PAGE_SHIFT;
> +	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
> +	if (last_byte <= 0)
> +		return 0;

How could last_byte be < 0 here?

>  	if (last_byte > PAGE_SIZE)
>  		last_byte = PAGE_SIZE;
>  	return last_byte;
> @@ -289,7 +291,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
>  		if (unlikely(need_revalidate)) {
>  			if (offset) {
>  				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
> -				ctx->pos = (n<<PAGE_SHIFT) + offset;
> +				ctx->pos = folio_pos(folio) + offset;

folio_pos() looks really awkward here. Please just use ((loff_t)n <<
PAGE_SHIFT.

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

