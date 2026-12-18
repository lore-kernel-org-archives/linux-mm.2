Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 641B6606A338
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PiNdPTQE;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PiNdPTQE
Received: by kanga.kvack.org (Postfix)
	id 65CC36B0634; Fri, 18 Dec 2026 13:47:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 634956B0635; Fri, 18 Dec 2026 13:47:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54A4F6B0636; Fri, 18 Dec 2026 13:47:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DB7506B0634
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:47:46 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5E8EFC0990
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:47:46 +0000 (UTC)
X-FDA: 85557987732.02.F9D08D1
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf03.hostedemail.com (Postfix) with ESMTP id 17A8720005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:47:43 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=PiNdPTQE;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=PiNdPTQE;
	spf=pass (imf03.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797619664;
	b=6DV2I254gsEfO2SfhMlthFEYlNhWcvtiC7lLoFxggnVWZr0g3GkChYOi5hvmPjR40NdCrD
	f0CH0OX4ckvVH3wL2BL4hKiwX0R6kfLqP0yhL8aDBy3dq27jTokZqjZUc6YW6P6dfCdBng
	+e1j61CSsvuTsFNPev97XwYBdxjJmZ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797619664;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=RV9kFiZKnMEN0XLVnB1z5Vl/9a3m1OKx8EIX1668gXHg0yTVuFncksZy/3HzXx39FDbytV
	SxPKsGXGbHwS4ZdQjZ0owJaGWg59d2F6cEqaV+V7zE+Am6S40L6S7+eHhQ7ttKGDRmczlr
	kTTp+PtIC3jG3FDLeg1V/SqY/ldUg+8=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=PiNdPTQE;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=oHMQA5LM;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=PiNdPTQE;
	spf=pass (imf03.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 403401F74B;
	Fri, 18 Dec 2026 18:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619662; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=oHMQA5LMepHwzybD8iI6UHaiWw0104V9TDII8KKgYn2rbRFiXtYT/6fwWy7vzINrdiBO62
	0cs+M+HWyga0C8U2bPS7NelLhpbwsa4dwpr8wXF+6pc/S4KFsea3KpxXCRbZrxc9hz/SPc
	bygrbJi+gRh+chpeNPrEB9p5S+ME/1o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619662;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=PiNdPTQESXXn10ppFmhvCSu3Me32GLH0LJJNFbFRDGX0j01dlYdADw4n2AmmlsnhOWERn7
	SYgY+RxPXaP9X6Dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619662; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=oHMQA5LMepHwzybD8iI6UHaiWw0104V9TDII8KKgYn2rbRFiXtYT/6fwWy7vzINrdiBO62
	0cs+M+HWyga0C8U2bPS7NelLhpbwsa4dwpr8wXF+6pc/S4KFsea3KpxXCRbZrxc9hz/SPc
	bygrbJi+gRh+chpeNPrEB9p5S+ME/1o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619662;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VXJ/QqiRuNhAWs5aeqi9/e9hCkvZyGIN+yy77Xv1tvY=;
	b=PiNdPTQESXXn10ppFmhvCSu3Me32GLH0LJJNFbFRDGX0j01dlYdADw4n2AmmlsnhOWERn7
	SYgY+RxPXaP9X6Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1B971134F4;
	Fri, 18 Dec 2026 18:47:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id P5PTA85/JWsceQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 18:47:42 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9C44A19246D; Fri, 18 Dec 2026 19:47:41 +0100 (CET)
Date: Fri, 18 Dec 2026 19:47:41 +0100
From: Jan Kara <jack@suse.cz>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	Matthew Wilcox <willy@infradead.org>, linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 4/6] ext2: reject directory growth beyond 32-bit size
 limit
Message-ID: <bgyy35oc5sjwlmhpwcqxfscfjbrwl2a6summzkdllqr5z5ceyv@5ickhijfd66g>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-5-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218180946.77-5-ndokutovich@gmail.com>
X-Rspamd-Action: no action
X-Spam-Level: 
X-Spam-Score: -11.51
X-Stat-Signature: wqcjjtc4kd4dm7ea14tijxo8ncewyarc
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 17A8720005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797619663-408059
X-HE-Meta: U2FsdGVkX18Ok7w5h8Ch3O4UXtNUTil0Vo9AFC1O5ZZGYCgcHv8TZsWuI0qlH5aG7bq+muR74XZ8b/Ggo4DeFrXpsa6lgmLqNsHiSGqDYfwbwAohOKYZ2wDZ1rdSVA+scYObz/bklX3e3WLdd6OpHj/a95/AAa3BGnPGZAra1YruvwSCK1Z8DZkXvGiRdzneCYvvYiIYupHkFsL6NHXl7UckFgEFGpj+dewb1rY6528bQ4vPD3ruS7MUwWxB8Y81y7bpLQpEA5hoUADiMjqTr90yNgUD0r8YikOFwu7RlO2UA7thTkt4GAWe8ebYpUxHRhcvu+f53TL0BZZ+HuxSOKmQRSk833LIA0l70nfqZy/f3mNQclyzoFa86KZTipgLY6MCRNV/qDYjGv2XUphKzbGGADEHxDb7/fQFDB0DUHfOIRDVzbRxxJRKqqYo2MC7b+btn57CujE0+yUGGDhfYEjrQRJMw0AwO9UFczoI65ScsnsNgF8Asf7TUYPtWJh56KO1L8BjuhIjIQqY5YxFh+Txmf18kTBni+fibaEFlgiveaP0Lt2VsIuXyrdmCY1I6qqLVNQup6Sdx9PtvwHPJnNF7Ja/mC3g8hYSzj7wEd5W5N87zIacnPBv+Vg3CqZiqyWii5f+QctNTHC1WqSqlioX3DUqrOW8X8iOZ7Zhtg+KQKETW3Kpdlae0iOZkQQn2y5dM3uZkKa7+o6NWSbCIGm02tyAyM/SEnSjfva0oticllqhIGPvsM3+ImUhge61M/UJWxi4VST7+69Mc8jbQh1peHuXQGzBIsmsCKTjJWmjK822wnAZINNtAYsqhDy8v+Uf4Kqc1mLglG1S80EFEOj/BwYN61QbtEVu11bqli74z37cIn7h9VvXtDl0N018BO0taFMJxckz1t97mK1Jb2/eGHVZifsYWfXtFS+JhrVQF7ixQMWYLygYSeRA1kAtaasYqwdEWt7oepOkBEv
 XbGXj4gk
 Cz8Re9MCpHk6ikLrVoq4Coo8OWNNrPMoIYVBJgsMYHSeZgxLvqduljuLh73HWWXaYwddPw+0hwuq2PvAnDxN8a5DTSOMhS1FWNEXOahxYIL9NHmlpYYyiaggwOfkXIJ6MzTrti5K5zL24GsGx5JmE0Eeq/afKE/qMWjJI34yBCkxwD3MYl6NzRqkgh9arbskisjv5dPeA9b9stNZ6XDiOOS20qaxHHHHM8CleCirdAQumFSK09cvRA/bVEEOGdBp7R4rpyY2pS84ivSed6q3WYlOX7ctE4T8Ydgh6PD5pdxDtt9ST4tfaH6VzPw1b5puHVnzB8KkBMy9PRJcuNW/CSNckm6QPCN1kX0NFk3HkOuSYMvWo0xF2NouCojFZvuRBhHRC/XeV89B9P9ttsIo3b6jOhfgaTpk3n3JEW98AVKgDiLA8imFySwEeQ4tUDlkekm49EfvFHb4h9cpLBchPp+W8pmjgYozajuOiZyR0InDtUUzaeCVmZzoG0FV5b495PdCnbE/rqVOJ6fZp4rxliqyBFJDz721If+LIBqkDxZyhrQkIarPjp1gGY4o6Z30KdW5B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri 18-12-26 21:09:44, Nikolai Dokutovich wrote:
> ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
> field; the high 32 bits (i_size_high) are only used for regular files.
> Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
> writing the inode back stores zero and the directory appears empty after
> eviction or remount.
> 
> This is already reachable on 64-bit kernels, and on 32-bit kernels with
> page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
> kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
> append a new chunk when it would make the directory size exceed U32_MAX
> and return -ENOSPC.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org

No need to CC stable. This is purely theoretical problem.

> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Otherwise looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext2/dir.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 7bb97035a895..a20522ade0b3 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -511,6 +511,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
>  		kaddr += folio_size(folio) - reclen;
>  		while ((char *)de <= kaddr) {
>  			if ((char *)de == dir_end) {
> +				if (dir->i_size + chunk_size > U32_MAX) {
> +					err = -ENOSPC;
> +					goto out_unlock;
> +				}
>  				/* We hit i_size */
>  				name_len = 0;
>  				rec_len = chunk_size;
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

