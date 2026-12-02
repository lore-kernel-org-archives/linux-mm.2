Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAFAA606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q/taoxMz;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q/taoxMz
Received: by kanga.kvack.org (Postfix)
	id 9003D6B05D3; Wed,  2 Dec 2026 09:51:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B05F6B05CE; Wed,  2 Dec 2026 09:51:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 777BD6B062B; Wed,  2 Dec 2026 09:51:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EC1446B05CE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:51:49 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 83DE6402A1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:51:49 +0000 (UTC)
X-FDA: 85499332338.29.681FD3F
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf06.hostedemail.com (Postfix) with ESMTP id 05A7918000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:51:46 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="Q/taoxMz";
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="Q/taoxMz";
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796223107;
	b=Xm21vTQsMHs6Xle6fbv0y7Xy08irWW0K8S9q4herQOi/0uyMmLOzRnWGxQSE2xKRvIWo3J
	4nnxG33ClzF7o+cEyvhAx+V/DmfUFqlkEEjjZxDd1dMDuB8NZcHzmtJzcTgCSbOF73VKig
	On6BqANjHTyP1MQG2K4JJBcXLLsnjwg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796223107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=DTHtYG+5E3EIbpqC0mQ7BvmIZMNgASIJqVQYzh6KBqRwv4FKugI3qZR0k1KMzPy9EBtuvf
	H4QkfwER/gYX4a2spQJLwxCGKtALNtkt0fGONTxFIJIUcaXvzVtlhO8E/Pi5VDGGvTZqOz
	H0g0Wg+zSckCtV+e1PQvGeTiZF38OhI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="Q/taoxMz";
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=jgcjtk2s;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="Q/taoxMz";
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6BCD622721;
	Wed,  2 Dec 2026 14:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796223105; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=jgcjtk2syjrAhKFlHpjwcL9bSF4wac03XvRHMcRFG1xFffukOq8Nn5zr45s2YV9xgxb1cS
	jo2Um3LsfnMLB/NqV+7y37mtoHxmbmXP5bqbfz3oBFCkxsgzfr0byzvG0lxsKEtmxjS5jN
	qa3ugWRjE6AgDyEeQN/etqZQHwLJWu4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796223105;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=Q/taoxMzOyDge+m/l01/HyEO+C1tlCqtD01s5FKEpHr/qs+vWktDl+It+dDYepQIcAEa9Q
	0hGXd2SOuQeMB+Bg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796223105; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=jgcjtk2syjrAhKFlHpjwcL9bSF4wac03XvRHMcRFG1xFffukOq8Nn5zr45s2YV9xgxb1cS
	jo2Um3LsfnMLB/NqV+7y37mtoHxmbmXP5bqbfz3oBFCkxsgzfr0byzvG0lxsKEtmxjS5jN
	qa3ugWRjE6AgDyEeQN/etqZQHwLJWu4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796223105;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgSv+e+F9nUa/twk+d/+FMD9T2AjYdQY3BVHnNQSoE=;
	b=Q/taoxMzOyDge+m/l01/HyEO+C1tlCqtD01s5FKEpHr/qs+vWktDl+It+dDYepQIcAEa9Q
	0hGXd2SOuQeMB+Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3D28913505;
	Wed,  2 Dec 2026 14:51:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Yy5dBoEwEGsQeQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:51:45 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id C041B8D3CF; Wed, 02 Dec 2026 15:51:44 +0100 (CET)
Date: Wed, 2 Dec 2026 15:51:44 +0100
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
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
Message-ID: <frt76bduwtbjgtqc42erujy7jpll3lvfzd3bypfcnlsgvsr24p@sjvvcz2exys7>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202142513.2951661-4-usama.arif@linux.dev>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -11.51
X-Stat-Signature: 9ikz547m81cm1nu91mupi8qikua73h5g
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 05A7918000F
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796223106-729768
X-HE-Meta: U2FsdGVkX1/h/2yvGE9Diy2Ppcdnjp1PHoRuKKHsvM+77GsiHOG5HrAz+/MwUsKQNeFGjq6evaS/lO4Ra75MlCZidQpHFQJldliV5IkJFGcwGiV9nrEAJJV2Uc+zCdJ1oUvuzlg7UeRfps0e/PIWxZjM9mAzsQmF8ky58OofwxJH7HHuziljq3TwzBmxHfudbp6/HWH4qF3HdstvZfxqTtt2WfNcWMm3XS6zleMhj3e3dHEh50QQ3mi2/0y+VXWV8HK/eZgC3XN45goyBIQLbF9+L2ZRKmxsi1NrfCgZFpNJVmENwanCXH5DrSpO8Btsm11nZxGMHkxqyFwfB5KIcM4c+w/my3lpvTYhiUJvWQfkbTpn5H0P+//IL32OByWsj5uRup4rUVtw5RnEG9s5PL0B1zgze8AQL+pHGg5VsFt0sWdiz83LrgXwuze9utJAGrBLYfW+iMzea8n6vCnVZvaulcGx2NvuSrYp2LA/DEO0nfGlf7tcAYGvURyfpnsOl1qTONrkzroEVhhqN+fkTGbKs/6ST9aU0tGD+qYn0zFHfM9BUCi5jERVuJA+snTOoSxG+qvf5R1GpEBtR1tj5zShreeRJbrutKd2H/rANKQXGwQESrownN2fTqc7/u8FrPp5LlXKWnstwvmt2Nvdpn1/TOwtcp7RrsH1XBmT4bqHuMXT/cICMLTlwJN0vhTHOnqfSuS5EQ0qm81ZiOeLmLOWiZEQxgqau1qHRjuaqsblcux93kvKH53stoz+enoa8+IVeOgcPFem7jUUwdEzjnPOilr5zjflb2GKd/wBRCqg/Gatx0yOxVG/wkgLg2oS0q0PgZTzRwdN3dJ3+t4AdnJjkA3Wb2s6YS06kr6u4JQopxqEsiVZoWqkXRwOMcc9Q4OYPlD5LXGrV7VsKGI9QUbeHAeNACr2MAfdkfIJIJ+2a+R5Csa+3lIZ6T+/bkI9z8QO8NupeId+me5ISS6
 Fpxb5hEi
 mKbzCyBng/VVuuNic/EB5XHMjy71C1gHB8DTSKXsQtn4OR7KzZBQjT8Dzo6vmAxldVeKXw3HcrMcjC2Spa8zqKoDaLvb+WhkGgTjdVc7/cbsfODSWPQ7SLBXr4OMV/yJ4WuxXfncr3t65CJPrCNcW43vLpOjp7Zz+aFpM3MJhkqsGtwSs3fS5WlufxwfTfgqeIzCJf4nxQdWF8MvXnBiSTyn3pGlvQb02Q8FsV3BWMTe7V3RxguwxZ4EfbbdIL5duNvc2yNy20VLY0N8tXclmtXKVEGWQVMbymVJXNTvH/nEi5d0Ov+g0HLoU495MAWnHXuJommt7RxjE7IcQCmbp7CzDtHEQVMxj7c+LPfBju1i9UTPBZDxPuh25C5+lXWOLYvtPxxuS9aAjXSqA7W41X4VusBOLFstBAzq9Oto3MnTH9uzdaEfRbsKMKcnR+qCjG8S7fzFUATQ47Rn4/FeWPAN/LSsvdi3unQwo+d0qulDFKuJP9uplgHBMduiRY3NLChAcGZBDzsIgIs5gYXTCd869aXVJe1t3bMM+mbHkkR/MZbyeKpW6SIS2zo9HDKuzosMPBujThsDeZmZ+GAT6pe95i8pTEie8udSPB9lKL3mAqIlTsc0QT/eCwQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 06:24:38, Usama Arif wrote:
> Forced-threaded interrupt handlers pass the in_task() check in
> folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
> and invalidating the folio turns them back on. ext4 RWF_DONTCACHE
> overwrites hit this with threadirqs until commit 7d7c9c83c822 ("ext4:
> complete dropbehind writeback in task context"), and folios marked
> dropbehind after their writeback was submitted still can.
> 
> Skip the drop when interrupts are disabled. The folio stays cached, as
> it does when the completion runs in hardirq context.
> 
> Fixes: ae21c0c0ac56 ("ext4: support uncached buffered I/O")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Ah, this checking for proper context is so subtle it makes me wanna cry.
Anyway the fix looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  mm/filemap.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/filemap.c b/mm/filemap.c
> index a49cca600f8c3e..6674c4ef8fe036 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1663,9 +1663,10 @@ void folio_end_dropbehind(struct folio *folio)
>  	 * but can happen if normal writeback just happens to find dirty folios
>  	 * that were created as part of uncached writeback, and that writeback
>  	 * would otherwise not need non-IRQ handling. Just skip the
> -	 * invalidation in that case.
> +	 * invalidation in that case, and also when interrupts are disabled,
> +	 * as they are in forced-threaded interrupt handlers.
>  	 */
> -	if (in_task() && folio_trylock(folio)) {
> +	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
>  		filemap_end_dropbehind(folio);
>  		folio_unlock(folio);
>  	}
> -- 
> 2.53.1-Meta
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

