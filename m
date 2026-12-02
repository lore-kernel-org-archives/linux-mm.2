Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A992A606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PCp4Eu/p;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aO3gszm5;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PCp4Eu/p;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aO3gszm5
Received: by kanga.kvack.org (Postfix)
	id CE1C76B05B5; Wed,  2 Dec 2026 09:41:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C91D56B0651; Wed,  2 Dec 2026 09:41:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA7FD6B0653; Wed,  2 Dec 2026 09:41:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B7636B05B5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:41:33 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9606E80331
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:41:32 +0000 (UTC)
X-FDA: 85499306424.19.89F119C
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf22.hostedemail.com (Postfix) with ESMTP id 3AAC0C0011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:41:30 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="PCp4Eu/p";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=aO3gszm5;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="PCp4Eu/p";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=aO3gszm5;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796222490;
	b=iKRd4Y0O7knVv4Jf+8BjiVXtHABNrMAeCVLqxKfrrLRg6CMYBIdKAurk57zaYWSLlf8ygT
	gYWIcbips0RRhjqltUjQhRdTzoGVdx5pRKDh8wtA4TAYsQmVToK1EqedmfmBVYA9GAGazd
	xn+fpfM5a3M8zCHKD2JBq0MAO6V7esE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222490;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=MMjwfo9noo0Lo7moRs/2CAlQHNL21zfUItquZnOFzZgSu4cptWcNSZZlmAE0AjOHVLymGF
	ZLiWgEaQ/08ytyQX+SvS22kuLccklqfInqpui8H/oSH2qUefpeg+cZlxRaas3ZAT6c6USH
	hMClh2rklWQUj7FEiUdcT/JJV0Wd2fU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="PCp4Eu/p";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=aO3gszm5;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="PCp4Eu/p";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=aO3gszm5;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3EF112268C;
	Wed,  2 Dec 2026 14:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796222488; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=PCp4Eu/p8B8VuRmqB0+hf6GYSIJy/C7FTQLNhV3n3j9C6O64EPibLwZWjAOtB4rAdHb5+V
	T8HRM8PoZ4Eu/zitX98GZI9WeUncDJwBHuTh+ZDXI23z19/sw6iJgF6n9d2A4FJzk5G0pN
	89VfjU8+hKh6eYxYXh9ZuyBzYRSvp44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796222488;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=aO3gszm5M5gsmFWDGE8BxP0UgYrDS/E/LJg48n8ByJPk6UuCUx+vYHmfk28kRssnFNv7jK
	gIyuYDFxTbLD0ZBA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796222488; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=PCp4Eu/p8B8VuRmqB0+hf6GYSIJy/C7FTQLNhV3n3j9C6O64EPibLwZWjAOtB4rAdHb5+V
	T8HRM8PoZ4Eu/zitX98GZI9WeUncDJwBHuTh+ZDXI23z19/sw6iJgF6n9d2A4FJzk5G0pN
	89VfjU8+hKh6eYxYXh9ZuyBzYRSvp44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796222488;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=aO3gszm5M5gsmFWDGE8BxP0UgYrDS/E/LJg48n8ByJPk6UuCUx+vYHmfk28kRssnFNv7jK
	gIyuYDFxTbLD0ZBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 116D613505;
	Wed,  2 Dec 2026 14:41:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id rMEnORcuEGvPbQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:41:28 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8B4378D3C6; Wed, 02 Dec 2026 15:41:27 +0100 (CET)
Date: Wed, 2 Dec 2026 15:41:27 +0100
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
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
Message-ID: <ecfuivjyi7urb77mv47zor3wjqd2dyszvb6cqw574vi2lyjyr4@cxaok4sywhs7>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -11.51
X-Stat-Signature: d3t3fqid7cxouqxrrrpm5oo1rppggx1k
X-Rspam-User:
X-Rspamd-Queue-Id: 3AAC0C0011
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796222490-840315
X-HE-Meta: U2FsdGVkX1+Rkuk8C/6b851v77pV8ujWBYInmbDQThTeSj6HRCpmWJfhEhpJweQs+OkXTDaO7Vp89At5AOV99kx1ax2lNa5fNrngHRhEx0ZKxP7H+WnvyGtDWegsdc9vkJl/U+LekvBHWtHYJvgv+96Xd6SSy90qOm9vKAi2lPipnDCnS3RMC06HkRr1WALvXXbHkTtj4gJI0chP4taZUQGYsEaRrUjYQOv2j9DHtpHkZxAMke/AJYEaj6x8x86wwzlyoxdgheaci/mMNOdx5gHq+2wA5g+ZKmFqS2A/vK6DDh16uhRk2RPc29TH4TZy6vlolyl9AB01syfrOp0h14hNjoGDGHEpqzejJOFzviub1uAx2AP8udIQLXlsZkh/JX2Zu0bzbie22lWvyI6yp5WHHMjA+c2GhCgSK1sbYLWnnLX/WIYmLn1dUHVHrHVl7Y4bL65Mw+KnLeIsoOV6NSOWsYOrmp14Uq1+G8dpGocjVOG3gTZT/suq3t9cvXYJfwfLH2JTrKtENohhSe4Cn8zUixnRsouqQUlQ4sVmN4aYdAcssqbU2p5MbsAYomcUO8LT2vG8WY4MXyzxAhp2RnI7JvNA83682qBl9rahlUlPmkaRH4IXvbdJh0s8B0Qr54gs9LMyViVKja0b/cV3/ndx6I2TtKhBH9VAz7/Kat15a60zwYlY4qslTld7GRsOo7QPe+0GFW7ymftU5hLBrep8HUfFNoCgnz8SlMgggC+H5Yq5TQnCTb2VCkdl8tNivoGvg03NNqTeFKh9XPyYDQXCQhvbpLVEQRlFTW+34GTQR99haLKU4x1zLkSkVSl+vZCYLajCm/F7dnyKoXu/uPGFHy5j1I4PSwwt62Tdd0IdtOWMvNrb4ZsrIWoNQ+wziJf9fr+8dK3Wrks5sBKGBPMjH7UBC4Pdc1gZSF3Ize/DPY3Jv3Wj7+1dsyEjbf0LqRA70+epJQw7uo2s/mX
 jR3dmCLx
 Z5fPxCE8KrVscDz8nasoYogN6sdlwb1KOGT1Wms94LCpue/LbADDfU1OszTZQglmTjLgOfuc0is2SeclXo98F69Hi6nVNO95/dkRD7Xgn4rh6V0HCYXPbjK+AQ10UjT7TehbRtY4cFxqFBvrntkKH86ayvdiIQUiyVDSzMgzslmgtDBGlTRFMGqvPEao1LwVxGGnoZa2aX+c6/e/SsvYlEYLZ/j/9mHgt1fcwtYezRNOWUaY33GplbhYr8gu+EnOuR/FQ+2xmGi419eoNnJqJcLX6wn9Jt0AXFblV/fm03BMCkztYLwgg4LhkMhPFqzIYOgwqL99V2+wDjHYk3vSXzXA9xexFQUHL5KPx5V1adIULO/u4TWWW8SVRMd+BN5Btky4QmnvH+9/ILmLoU5E/9pO9ICRU+Lh8r3cQq4a9X5oO6pf+Qme9luUIxociPVvz3LdSpsOo8bXVdZU1h0gBP4m3FWOyU4zvj0xQHQMO8cFy98PCa3SNiwFO3elMJBYiehd6GrSH8YRNV7tl+PAVnKhRuYLvjtefydme5RijP6cK8cRKj3rq3mzDkpUnL//dumcDtkHlnHqOyAPK04gDUVldi5VOBtzuZNcr8/tgebgxmINupJifHVJjnrz22PrtZDY6rlb7+MIo0bUilYNAXa3P4huDmZRE63Pt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 06:24:36, Usama Arif wrote:
> Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
> migrated dirty dropbehind folio is cleaned without decrementing
> WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
> kick asks the flusher for that many more pages. Copy the flag along with
> PG_dirty, before the new folio becomes visible.
> 
> With RWF_DONTCACHE writes and compaction running for five minutes, 1313
> to 1709 pages leaked, all of them migrated.
> 
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  mm/migrate.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 96b66a272379f9..81a8e46778610f 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_space *mapping,
>  		folio_clear_dirty(folio);
>  		folio_set_dirty(newfolio);
>  	}
> +	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind */
> +	if (folio_test_dropbehind(folio))
> +		folio_set_dropbehind(newfolio);
>  
>  	if (folio_test_swapcache(folio))
>  		__swap_cache_replace_folio(ci, folio, newfolio);
> -- 
> 2.53.1-Meta
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

