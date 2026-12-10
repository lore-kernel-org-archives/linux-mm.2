Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEBE2606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wxS32Cfx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zcp1ofH6;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aylX/QbZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ogzs4ZSk
Received: by kanga.kvack.org (Postfix)
	id 8C4146B0860; Thu, 10 Dec 2026 09:32:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 874DE6B0861; Thu, 10 Dec 2026 09:32:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78AED6B0862; Thu, 10 Dec 2026 09:32:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 49AFE6B0860
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:32:49 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C362D160730
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:32:48 +0000 (UTC)
X-FDA: 85528314816.08.BCDADE9
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf07.hostedemail.com (Postfix) with ESMTP id 78BA84001A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:32:46 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=wxS32Cfx;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=zcp1ofH6;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="aylX/QbZ";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Ogzs4ZSk;
	dmarc=none;
	spf=pass (imf07.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913166;
	b=JHOBmIrOqqWqMM3KpJh8bwJhaG247JgtIUe/1DiUpKVoBoEXbNwYdt3SMWfayUIWVdVDdg
	pH0dL+iJlkqpLYlJjixlLIgled4VG5U9G/ay3t1VkoFoLJ5kAGLH0MTlNkJ23CWgI4dxOm
	0QfaNbafGyEBgw5L6ACMS4O7zy6uqGE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913166;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=mfBKJ8YEqiX/JnQ3JU9XNnzyPwKxEvaMtAQQslUTOBsyeMJQ4aMDl3lPGLjKkz0kvbed8J
	3C7PyLsJOF6SrsnDu/Jx5VCRjBBqor+eaWZa/IXYIwwxkuAd1bJV7u6wFW8zP1dXRPNV1O
	Mg0fzYfg1i+JukqUHFAylsl4BR6ZkNI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=wxS32Cfx;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=zcp1ofH6;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="aylX/QbZ";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Ogzs4ZSk;
	dmarc=none;
	spf=pass (imf07.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id F2A251FAC0;
	Thu, 10 Dec 2026 14:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796913164; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=wxS32Cfxb++i5B5wKwyvNcmmy2lukPGmWs1HOww2Qh66MiqwqYHItGcaT71NAfX26hfi69
	Nd7ZUL5PV5fPk+ixNVX8U0LlSWOBiTcLKefGdR3OLKUVYq0291DHJsOce/3QQEJKjogG4D
	gOFcAlVG2x1uVGi5iOTL6XNAxwTo32Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796913164;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=zcp1ofH6HhMxy9VSiW+h1JUK+1HZeNXtfXAiAe0GCpEIv6ah5qG8bYxrQuMJXFj1stl85F
	JOH+kB8u4oMLtXCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796913163; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=aylX/QbZceRTGm6Md8RP586Y0tuNi2GlBjoPvfaNqTUZO919fVn1gzbS5hyrBXe8fGNO3c
	SC9CAIbrxcBGXI4cW0jZQpCuZpYOHEtbNMSgDpFc0H8knZOWTiUN7f+uXUbzD1iCOYol8e
	kDSB2zuvt64y0t0YDuXshmBRrPoNDTo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796913163;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=Ogzs4ZSk2KCzzsaLbllrC68nf6ZcJ3IU97wlYdBPgEH1qrwZdb1OPZQUUeLsj6TE19ZjgR
	A3z1O7xXZvLsVfAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A8DB613682;
	Thu, 10 Dec 2026 14:32:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xepAHwq4GmshdgAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 10 Dec 2026 14:32:42 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 316B2CA0D8; Thu, 10 Dec 2026 15:32:42 +0100 (CET)
Date: Thu, 10 Dec 2026 15:32:42 +0100
From: Jan Kara <jack@suse.cz>
To: Mike Snitzer <snitzer@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH 4/5] fs: let a DONTCACHE writer that syncs the range
 itself skip the kick
Message-ID: <tu32a3dokqru22jiktqtpofmntb7btzq46p6pphtqgsozcmfyn@fayqaujkwuvi>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <20261208040551.94273-5-snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208040551.94273-5-snitzer@kernel.org>
X-Rspamd-Action: no action
X-Spam-Score: -13.01
X-Spam-Level: 
X-Stat-Signature: sgzu6ui38ctgbnfa5iqts846sduda6pc
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 78BA84001A
X-HE-Tag: 1796913166-173226
X-HE-Meta: U2FsdGVkX19W+cLeZY9CS4bJnAOWuHGRY7jJIzrQvmxodeHkPOiv5GCcmlxtAYUeaVSEAJnn4Oo+OnPmN3KgmESyrdJTN0Us2ZI/qu/WwvLMjGWDkll3K7PXjHcyZ6PbV88KY8uib7FeS+wr+FWbnoInPlNKTAe4WFsgTxqhP58L5mGvesempW0x63ugyDSsbs+SRPFCXBOW5fLuo06Q9AeYQpfT2tPetjZYGzOcO+8wWaHMj6o0x6gmFm48Y9oWDJiK3QRpj76PKnTlSpH5vEy9dPa4R5efevF44d1OrDdGxH+WeKscAvYnWZ15fE9kA21K3y3juIlQji8Jna4aXp7pTxqi9+b8k0GGzlJq+po+zrB1pA+jTlWhA8w85AzBVdYDAqw5ERvgDEaJP2OcSeGJgjDttqYBJ3ue/XMvJ889yWNVu5F1gvAMwWrZ2cm65k9pJAunVl9Xx4chL8SOBo9hvBOrs6rfqySga3Oj6FB1OzL/dihsDxGwBfWvPyhPRXs93kUDZn5jjZuYB1B9OUzmfSvDEmR03QaYxTRrAfIKUzfZiQFciTYpiMDO7aKLCO+xyqUNFcZrXZtGJXhkupBo18XQevD9HCTqfvvy2Diyk0zC3hA2T/Pm8c0kM9skSvTttWiZXPaQDkyCZX5T/Sa5ip4ipWx3KK5yCXAAs9B8G16akqTbHKX9zdtysefO8Rkt7ShqcBm3+tvTIpvw9NmC3UyJGCliIPlRqa9DlLoCEGbmCENQOChWNDtZV8lAee/QqzVCt5AJRXyRDo2hJnW7hgcTUWuSihUUVxb4ji7R0HJsXN3IvCg5LWICq9wf4iKvncykpcbLGYK1tSgwhqWgjY8NKydPSLKKD4ORFpMA19YBdfyk/6PrTJAvWzGJwTgfgZp8tG8j6e1EluwKGkmnhHrQ42kqP9O6MOsvM6vnwFPc138OmG8176v1ZYVZA22Q7j+ohJWAyjPdloK
 3FPZFG+y
 RKLj37WQwVfW4z/dLVCQyvr8V/05Soy91O51KeQw4E61LXDP+KqrR0s1NGAY13saLAg9kUKaZme5784v5pVWg/JfjcRFaNjSQtXJRruy3tb9q4WJUXZFegZCYWoA48yjH6sueXw9k435hTRxWGlQSxEEM2FxMcxU9dD2YDKFoHJDw5lS0A0MiRGsuJnZUD0AyTBIKUF6QGqHeWICFoZ6B1z1BkBzbsHH7wjC6WARIcopcr4btDo2/gluIa+XFQNZlLszAh9NFH/YDnYtHmqhtq92EZxe8MVQdeLFDCmou4gz+QUMLHNrrDj2xJxwBqo02NfKkifZnWASj2RWLZmrfEQgmtQYpFnrX3N61ZPMtrZ/2ffa6oDUeOUdE7cEeGf1Bw2/vYH2tq09/ZJZ3jsBcGz2X0QSdanmvrYKO4Ad8oZGP7YKyc+p15CIuMP3gMqjsMqJfV1G9KHx5vSJ3LVLC0uFcRnLGc6RVHCs14e1TSD+m9AEEaFT9s2T90jBO8vToaOU6/pcm/oIvvWcpD6Q1l8j1FO+k9rvMfCKAaJ8pb/igKOAU7C/k01MInju8ZfSLZXWv8nOxHsC+LdQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 07-12-26 23:05:45, Mike Snitzer wrote:
> generic_write_sync() kicks DONTCACHE writeback after every
> IOCB_DONTCACHE write that is not IOCB_DSYNC.  Some callers sync once,
> after writing several segments.  NFSD does this for a WRITE that the
> client sends as FILE_SYNC or DATA_SYNC.  NFSD splits such a WRITE into a
> direct middle and buffered DONTCACHE start and end segments.  It takes
> IOCB_DSYNC off each segment and runs one vfs_fsync_range() over the
> whole WRITE.  Each buffered segment then kicks writeback for folios that
> the caller's own sync is about to write.
> 
> Add IOCB_DONTCACHE_NOKICK.  The caller sets it with IOCB_DONTCACHE when
> it writes the range back itself.  generic_write_sync() then does not
> kick DONTCACHE writeback for that write.  Nothing else changes: the
> folios are marked as before, and the caller's sync drops them.  NFSD
> sets it in a later commit.
> 
> Signed-off-by: Mike Snitzer <snitzer@kernel.org>

Looks simple enough. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  include/linux/fs.h | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 016eeea5da5bf..62a1a9859c2a1 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -358,6 +358,8 @@ struct readahead_control;
>  /* kiocb is a read or write operation submitted by fs/aio.c. */
>  #define IOCB_AIO_RW		(1 << 22)
>  #define IOCB_HAS_METADATA	(1 << 23)
> +/* With IOCB_DONTCACHE: the caller writes the range back itself, no kick */
> +#define IOCB_DONTCACHE_NOKICK	(1 << 24)
>  
>  /* for use in trace events */
>  #define TRACE_IOCB_STRINGS \
> @@ -375,7 +377,8 @@ struct readahead_control;
>  	{ IOCB_NOIO,		"NOIO" }, \
>  	{ IOCB_ALLOC_CACHE,	"ALLOC_CACHE" }, \
>  	{ IOCB_AIO_RW,		"AIO_RW" }, \
> -	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }
> +	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }, \
> +	{ IOCB_DONTCACHE_NOKICK, "DONTCACHE_NOKICK" }
>  
>  struct kiocb {
>  	struct file		*ki_filp;
> @@ -2702,7 +2705,8 @@ static inline ssize_t generic_write_sync(struct kiocb *iocb, ssize_t count)
>  				(iocb->ki_flags & IOCB_SYNC) ? 0 : 1);
>  		if (ret)
>  			return ret;
> -	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
> +	} else if ((iocb->ki_flags & (IOCB_DONTCACHE | IOCB_DONTCACHE_NOKICK)) ==
> +		   IOCB_DONTCACHE) {
>  		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
>  	}
>  
> -- 
> 2.52.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

