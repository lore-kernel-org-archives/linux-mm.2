Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBE75606A682
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=zNuFmdcF;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KuvIp8ye;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=r6F0wEfu;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QQNFBqHI
Received: by kanga.kvack.org (Postfix)
	id B85BA6B05B0; Mon, 30 Nov 2026 08:46:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5C4C6B05B1; Mon, 30 Nov 2026 08:46:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A72C66B05B2; Mon, 30 Nov 2026 08:46:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3A7396B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:46:56 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CDDF9A6F4D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:46:55 +0000 (UTC)
X-FDA: 85491911190.28.4C12FC8
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4CE5620004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:46:53 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=zNuFmdcF;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=KuvIp8ye;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=r6F0wEfu;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=QQNFBqHI;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796046413;
	b=AIC6GR/MgrwkMWqeik1gHdIOUBA+Q1/1CzqzF4IUHXIDuqpJ15vD6H0+S9JYZy3bupPe6C
	sC8U1TpSHbGsH7duvMdsijhyZtazm1T23ICvl42ycWaPOqr0nj8uYAXbTLdh8nLEGRg7b5
	xP42MAwBveuzhdZYMi+lAc49z4xunFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796046413;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=ubl2SGywLYOVGv5w6Zuq+eXdlFFaVoWv53p49ogGTmV6f6KIgtTQhss2WpAM3yOcofxTWN
	MIZ5WGcg5HNf6gnTNypclpN3tGFmZCNsOfmO3Mn9qHXLnLqmL2teWgniIwbV+/ieGCfc8E
	xMeGhjtDQiW+nIrWxhhjIplf6cwrFwI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=zNuFmdcF;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=KuvIp8ye;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=r6F0wEfu;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=QQNFBqHI;
	dmarc=none;
	spf=pass (imf31.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7496E1F786;
	Mon, 30 Nov 2026 13:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046411; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=zNuFmdcFBpkFi5JqvmqgiZBqgeaVMs75wcnHBiUzr7gvJVuLX7wKKI4QdQSjVN8rUlKSFn
	ZA8ZTwxJkHA4h8Lhg5P0Zsh400CgwL/nIr5MhGSidJC6UpI2AtazzzpTXIq5jFYO5vRK9I
	cjYByHf7a0ENd0uh7Bf/jvaK6qWTr7A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046411;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=KuvIp8yeqnsuTwrDJm6md5N/qxMy1ExJRpiRe+Sc6NnjhyydI2RopWMmBeIo1P7J7l/7+F
	X6KIT6CdsASc9kDQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046410; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=r6F0wEfua35x1oOxJzVKp+vH6O3ougXnpxlYiY/bruilJPiwNFkirYRBjxi1g497YpEwwO
	SGQW/ZCEN2KdzveOjgbLs1F3tldjvLMQblUlum22tDPLPXPmwqwVC5nSc0fT00QSTpl7RV
	dkH92oecKhGQa6e2RPwRWo/+JoXgfkM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046410;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=geK5T5F9WstrZupjs5SbU8bYE9q5RH8s3NfrX7EmPvM=;
	b=QQNFBqHIOc5rupN+DuupyT9UM7S5gOiT/ba4xWTyL5AkwkUVFWnvT6T6JBrdPyIyXwmB86
	p/dKWqNHRyGe8zAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3A0D313408;
	Mon, 30 Nov 2026 13:46:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1MsIBkp+DWv/ZQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:46:50 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id A88C651385; Mon, 30 Nov 2026 14:46:45 +0100 (CET)
Date: Mon, 30 Nov 2026 14:46:45 +0100
From: Jan Kara <jack@suse.cz>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
	Ying Huang <huang.ying.caritas@gmail.com>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	ZhangPeng <zhangpeng362@huawei.com>, Hannes Reinecke <hare@suse.de>, 
	Christian Brauner <brauner@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	John Garry <john.garry@linux.dev>, Zhang Yi <yi.zhang@huawei.com>, Baokun Li <libaokun1@huawei.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Theodore Ts'o <tytso@mit.edu>, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/filemap: update the folio order range atomically
Message-ID: <w6wjmsp36ouwkvre6ma52zsoe6f2vbli72ib6v7iqruwyfx3mv@wwcvaky6o45n>
References: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
 <20261129-filemap_fixes-v1-2-1546675e3c97@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-filemap_fixes-v1-2-1546675e3c97@kernel.org>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -11.51
X-Rspamd-Queue-Id: 4CE5620004
X-Stat-Signature: zouebmzea56ha8hrxsnpzdon4bidcphu
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796046413-290452
X-HE-Meta: U2FsdGVkX1/TKy2XilQi5X2/tEl+THroCFBY7fydQnmSRWg0dDU4fzQQJf+0XQi1jWkpteG3hki5nrbmt7C6skI68C7H+K1Mu/VF9fax3L4rpJcfJZUHfIASANK/vvQRZ5wQgEipe8V2b7BEG74ZBWntLeTl5EgOoGKPAs56xWSvkAdGAFtHKfeimuyj7DlvuaJVJSg//v15u7sLw5hBgShRKr+Be09KJcDxze5QiMRAWSlG8eFXWIUcDw5j00enTYGCDD0Z2z0pSBCH0FcUni0tAJHInFIr33fu24ksSlMC2sm7c9CyuRsnVmtorN+LTHFjmSzcNaN4Qq60Xp87Y/aCndhBrsmyL9hmgbxcln/NlZis8VwCVCy3DC8MeWNX2ZCddOEUXg7NiGdeKd646J2+3pYR1GHKrBNOZD562Cdo3WYIrybXlU7FAivA+zLc+aeJEaPWlDuNQ3Fnc1BmWzWKrGK4cqVPmmxYoyeDEcEQvhs4ggcFZVXOQP9LnyRQkOEHEM7Fqiz0GFKZtH4Pu8M/UXI47JhV7sin2V7aU0GX50UOkbefLDXJj/oGRnR/VK1+q2ibtDpYzOb0XauZSvnj2DbhwVUmabshafUKPHZzPGeleX0N3/83duz5v01qDF+vF1iznuAwZuGoRSbWxfD8N64Pyi3ghi8RNLvSPJNb3BQ6SqaR9Si1EXg3gGHKajjAhEJClA/B0tz9iJL09mVWE6b/lesjISTWen8uy/gBikpW4x+22b45N2h0mkfn6Y0Xb9rOq0xaIc+XvhRe9pZbgPZCrBTbeZvPQV0GZU0ebgrwN2xoL8yhYRLtFX0qb6R3rh2XXwB6dAvxOCQPXbBxWPec04EkN9mgKcH8blk2Eroq4hySDVZBgeyKb+ZfJgl5yF+wHtPAAijFOuROfDdfkO+zAhA/Cn9quW303AXMESUr8xvRupMpLjwvh+0bieRarIWqMMXtTZM0Kda
 E14eWFME
 pCSOeVxNPGVfa+3245dyz+LQWgEk+Ib4HCMWpiEvTBWSxYx2N6gwhQJg/FtZ8nQevJmGiXbLhbE2FBOFsi9+Wjytuhw3Xc4fRnduJ7hzTAkUr4RQX/cxDPxXhkNVLsYFlccWxje+0iv7skSvADovOOV0sJxVXREgyARmX3WjeLd4Gm2pByxh/oHvfTzVBUJbe5NL0iuV/0kgm8HBTiTRqGs3m1v0ashL5KBlItfX+8rnOwhbR2Pe+hOjNrX2DlvPlMCFQeXXFZ+l7L+pk6yBRqtxdXThtN1mf7NN7PNB+tUbxY5C0CkOXZfUgeNDUTxEPPYFjpKiOAN3qUt/PPAuOd/3wyAfqC5zEmlAhqJ2FeZ7gWNvEFqGhWZiNgOzi+dKySdncOApdnpq5MKdv3z+WLSK3oNETkQOrC6neycrgwvVC2y4jQBBZeBW6KVZT5oRDOg6pAowH2Puwc1ENPqcFFK1EINKw93il0/pb7s6Z2fZRqKrsfcQYXGI6IjN7DbSjWqyTxpQjpatvpUeImtwR0V35KV3avdJaR3aYHPMYSa6wA1A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun 29-11-26 10:05:10, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> mapping_set_folio_order_range() updates mapping->flags with a plain load
> and store, assuming that nobody can modify the flags concurrently.
> However, set_blocksize() and ext4_change_inode_journal_flag() call it on
> active inodes, and none of their locks protects from concurrent
> mm_take_all_locks():
> 
>     set_blocksize()               mm_take_all_locks()
>     ===============               ===================
>     load mapping->flags
>                                   test_and_set_bit(AS_MM_ALL_LOCKS)
>                                   down_write(i_mmap_rwsem)
>     store mapping->flags
>                                   mm_drop_all_locks()
>                                     bit is clear, no up_write()
> 
> Consequently, we can lose concurrent setting/clearing of AS_MM_ALL_LOCKS,
> resulting in i_mmap_rwsem staying write-locked forever or being released
> by another task.
> 
> Let's fix it by updating the order bits atomically, and document what
> callers on an active inode still have to ensure.
> 
> This has medium urgency, as an unsuspecting admin can trigger it,
> leaving i_mmap_rwsem locked forever.
> 
> Fixes: 3c20917120ce ("block/bdev: enable large folio support for large logical block sizes")
> Fixes: 58fd191f99f3 ("ext4: make data=journal support large block size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Yeah, I wanted to do this for a while but didn't get to it. Feel free to
add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  include/linux/pagemap.h | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
> index 73af18a373670..0363ce1b1e5ab 100644
> --- a/include/linux/pagemap.h
> +++ b/include/linux/pagemap.h
> @@ -411,8 +411,8 @@ static inline size_t mapping_max_folio_size_supported(void)
>   * something the core cannot know).
>   * Do not tune it based on, eg, i_size.
>   *
> - * Context: This should not be called while the inode is active as it
> - * is non-atomic.
> + * Context: Safe to be called while the inode is active. However, the page
> + * cache must be empty and must be kept empty while setting the order range.
>   */
>  static inline void mapping_set_folio_order_range(struct address_space *mapping,
>  						 unsigned int min,
> @@ -430,8 +430,8 @@ static inline void mapping_set_folio_order_range(struct address_space *mapping,
>  	if (max < min)
>  		max = min;
>  
> -	mapping->flags = (mapping->flags & ~AS_FOLIO_ORDER_MASK) |
> -		(min << AS_FOLIO_ORDER_MIN) | (max << AS_FOLIO_ORDER_MAX);
> +	set_mask_bits(&mapping->flags, AS_FOLIO_ORDER_MASK,
> +		      (min << AS_FOLIO_ORDER_MIN) | (max << AS_FOLIO_ORDER_MAX));
>  }
>  
>  static inline void mapping_set_folio_min_order(struct address_space *mapping,
> @@ -448,8 +448,7 @@ static inline void mapping_set_folio_min_order(struct address_space *mapping,
>   * indicate that the VFS can use large folios to cache the contents of
>   * the file.
>   *
> - * Context: This should not be called while the inode is active as it
> - * is non-atomic.
> + * Context: See mapping_set_folio_order_range().
>   */
>  static inline void mapping_set_large_folios(struct address_space *mapping)
>  {
> 
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

