Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6130C606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rnYWcbAo;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rnYWcbAo
Received: by kanga.kvack.org (Postfix)
	id 7AFAB6B05B4; Mon, 14 Dec 2026 07:53:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 760356B05B5; Mon, 14 Dec 2026 07:53:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64F256B05B6; Mon, 14 Dec 2026 07:53:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3D1AD6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:53:36 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C3ACF140361
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:53:35 +0000 (UTC)
X-FDA: 85542579990.04.C4A35E9
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf09.hostedemail.com (Postfix) with ESMTP id 6EA58140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:53:33 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=rnYWcbAo;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=rnYWcbAo;
	spf=pass (imf09.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797252813;
	b=2Vh+Slk1kQBDU8zsrlHZ2tj+lBz2dXGemOPlXDYXnNjLRULFMVPeiIEJ9WzBBiPVYyXz8G
	sXadskdV4256kV2iagiDIojrL+LredtMRnSe4B9TrWJEFr5hW9THoldybRUMbAUJuuAphc
	XzIdW4TVgfIuR+l7UBdoa8vFKgacSow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797252813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=x+aadl/WIhP1RA+GXEhe7B8+KmsK0VzRo87vG5vRBLx7yRDzSwVmMPoWBsMb5Kw8cJMmua
	dk3c7zAa/1vMdihMJ946akWNp+8RP13Ffj8pykVfpljgUb5zLnkTJLdrBEG8h9wBG54GR5
	YRi1qbkqD09bHKZOYIidftQ+9Ywi4R0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=rnYWcbAo;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DSr4JE7S;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=rnYWcbAo;
	spf=pass (imf09.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id BCD691F78A;
	Mon, 14 Dec 2026 12:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797252811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=DSr4JE7SmOKTRLzTJcwb02Zy3rUeum2GWZW/aTjthh3IpSOBXGhwo37Ymg5jysWUMHEd01
	5WVQ0idYeJsCmCcvlk6JM8pg94r/TiSLCtHRyaeYrG1kjfCSsLjhG48bmca3A/BilXTqNH
	RDIxrOFTunw/BNMfWvs7ig7vMUNbh+o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797252811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=rnYWcbAolvYve1JpgeUcHwBa/84tdVTaV8bvo+GesOcAHXDGlfhr55CRoPojQQp+4KftcI
	P/11XBP3odbnxmCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797252811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=DSr4JE7SmOKTRLzTJcwb02Zy3rUeum2GWZW/aTjthh3IpSOBXGhwo37Ymg5jysWUMHEd01
	5WVQ0idYeJsCmCcvlk6JM8pg94r/TiSLCtHRyaeYrG1kjfCSsLjhG48bmca3A/BilXTqNH
	RDIxrOFTunw/BNMfWvs7ig7vMUNbh+o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797252811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3vHPpwbLSV0xv8MRz+zNiGGGz3E71e62Y71+X8a7wxs=;
	b=rnYWcbAolvYve1JpgeUcHwBa/84tdVTaV8bvo+GesOcAHXDGlfhr55CRoPojQQp+4KftcI
	P/11XBP3odbnxmCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8CC5613353;
	Mon, 14 Dec 2026 12:53:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id patHGcvmH2tuVwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 12:53:31 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 133AFFEF06; Mon, 14 Dec 2026 13:53:31 +0100 (CET)
Date: Mon, 14 Dec 2026 13:53:31 +0100
From: Jan Kara <jack@suse.cz>
To: Jingyi Sun <1045704958@qq.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>, 
	Matthew Wilcox <willy@infradead.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/page-writeback: avoid 32-bit overflow in
 node_dirty_limit()
Message-ID: <q2x2m4rzlchayhfbxhhuixg6yipjsylj6kfooxcs2qerqhgewv@znc5ymc2yov5>
References: <tencent_66672DB6A7D1EE57BA0D15B642CFF0456808@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_66672DB6A7D1EE57BA0D15B642CFF0456808@qq.com>
X-Rspamd-Action: no action
X-Spam-Score: -13.01
X-Spam-Level: 
X-Stat-Signature: add8sqohdhj7b5r7his43wcynp648cew
X-Rspam-User:
X-Rspamd-Queue-Id: 6EA58140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797252813-204479
X-HE-Meta: U2FsdGVkX18KilWOGXbEdshWepBCZnPc1P4b+X9gZ5XSIcqEmXlEfcdksPG77QcCVLAXRIifw/iuwHQCBYaX0d7IIXC2jKoFf+3Z4if90/flf6TQeVP75UbN/WkrXnKzN5xz37mqAk+CF0KyKVqZzziiWklBBCtjmDInsqxkZF3X6bJ4WzKyRfnbeeIyz2opvkruwZrPb9QCKDLQqlq8US9slS6zchTqVNTjVs/HZicSpIswmh9r+cM29flNmuhWgaASj0h+ejiWPBGDcBXIAYOX0g0Zs1VUAS2hWdeHZN6WrCq5iprT/FBy2OGy+pMQgGKRIRNnTCdLS3nqEQ5OWGN85dh85ru+9OV6OAAtpyHWkzNRUq7VMHlb3wsLvDMzl6NfV7OpFUVk6W++EHprjfGsbVurNbnwnnjveJOyF7Ab3XkdbGTJphY33GyJ66nb5x+ktiTZsD1NG6CTyCvIpAeyiBChATcTqLW0iWX26q8v5eUvv5jg8vrsZYVPkgCrLbfZ2uzc+y6zQkfjZq9e5pRmzm86587TQyi92NjWDYrhAuBUamM8yvt0Y04ziFVvsSoG7jcLtdTBizQc5kOxSthtEG+qP7tBRuuQ9VI4N8KuqmVR4xg3bYUvQOslokjsQD3Miez6oKCxV0VRejO4UsXeNiuITayCkaDjqejDIxwL1+Rome+qCAGWTtyHQ6RpXYgTsFsZJrlDQp/gr7zne6n/9si7hU2kT4JVA9i4st++0Tk8JMXijpSpfDUooO6dBlS6izII7c2h0jdRdYEsc6qrPjo55/kB0gi/Zgaw/2OaZW1bMtZ9e9rAy3aex2YOTHYRoX/7eIOXujVKCOru6VoQNvcVQFBnUPa4XnipBouZA548pVVKC9wOZjnjn11DLLReEu3xI6Ublk9ay9iP6AzX7GANUqfjZ2wA8iduDtkjhn3Fw6mDmkg3Oae1tSWngSmeY4004IqMbWHmV0T
 2SWc4no8
 1EAxOzFZJHYjPsWFTQrK7QhuwoAa+RZgWdXGb9FTd5vScMwLFDShOs2NtxwUPjIuKu1wqzVKLEnx4omdFLNaGHHDk9wjO63A63nqZkAFDXIO6qbrxeBnxKX/S2ofy6k2xYxW5/vxoE7bv7q73Wa5Yucr74zY1rJJk0ui6XDb2H6kIq7gND5LTDFMLOgEvfBYy1pAcdgfd6TM1spdhi4+vtVDi9CaDDioqP0TCun0N+qVXmQf2ETynB9IDxZ7QRg3NlFEYLEDSu9DeD/KUMPgDdLWG0ObBAWZuoGCD9tyHpXDLzDs0rQhuO656Aia0DjDn3ovannIGNA9JM8RKrfX9kspPfX/tJ2zrw0eD/o397R4qNYw4ajz+Nd4zYeEzqunLwQg3ojiUm0fGIndqOTg65JsD5++xx6qi2WeSclyO/6qTTUTO0W5SDEMyYI+qAi6BUe329gjUogAB5vlc3Jea5bnAbofg7wF7B/cll3nzvppDGyzu0QnuqTxJ6ck8pzfbK8OBR0gDvLW/cbVvRAFPL54rWjzDxpmIewXT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 14-12-26 18:14:26, Jingyi Sun wrote:
> In node_dirty_limit(), when vm_dirty_bytes is set, the expression
> DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) * node_memory /
> global_dirtyable_memory() multiplies two page counts in unsigned long
> arithmetic before dividing.
> 
> On 32-bit systems (including single-node UMA machines, since
> node_dirty_ok() is called from get_page_from_freelist()), even modest
> configurations overflow 32-bit unsigned long. For example, with
> 200,000 dirtyable pages (~800 MiB) and vm.dirty_bytes = 100 MiB
> (25,600 pages), 25,600 * 200,000 wraps modulo 2^32 and yields 4,125
> pages (~16 MiB) instead of 25,600 pages (and can collapse to 0 when
> the product is near a multiple of 2^32).
> 
> Use mul_u64_u64_div_u64() to avoid intermediate multiplication
> overflow on both 32-bit and 64-bit architectures.
> 
> Fixes: a756cf590853 ("mm: try to distribute dirty pages fairly across zones")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

OK, as I've checked the cost of this should be acceptable if the product is
< 2^64 so feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  mm/page-writeback.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 0694ec4098f6..e2ee17f18f81 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -441,8 +441,8 @@ static unsigned long node_dirty_limit(struct pglist_data *pgdat)
>  	unsigned long dirty;
>  
>  	if (vm_dirty_bytes)
> -		dirty = DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) *
> -			node_memory / global_dirtyable_memory();
> +		dirty = mul_u64_u64_div_u64(DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE),
> +					    node_memory, global_dirtyable_memory());
>  	else
>  		dirty = vm_dirty_ratio * node_memory / 100;
>  
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

