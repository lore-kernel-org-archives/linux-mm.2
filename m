Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41481606A684
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1UFNrFgN;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1UFNrFgN
Received: by kanga.kvack.org (Postfix)
	id 3EF826B0626; Fri, 18 Dec 2026 13:49:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A0C46B0627; Fri, 18 Dec 2026 13:49:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28F0A6B0628; Fri, 18 Dec 2026 13:49:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 06B366B0626
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:49:42 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 83D68A08D0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:49:42 +0000 (UTC)
X-FDA: 85557992604.04.5BC05C8
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf23.hostedemail.com (Postfix) with ESMTP id 1348E140010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:49:39 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=1UFNrFgN;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=1UFNrFgN;
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797619780;
	b=qNo5BbTlrf3zQgBI8jvav876g0FZ+WrSiJtOJcsa5nHHk/NAtUsgleg2H+puCENck8SZRt
	sXmM81YwqQ1F8lO2cah4YU2Np5MO/xm9QjLcE8uSktSZoN3YWVynq16z7oWXSsB4cLvg6u
	BdMk+8M79uRcVPP9hGu97Dma2exrCGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797619780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=GMHReRYEceVfstV/CrF0NkMM+soX8ojWHeSU2VoI4ZLukDgvrmwHnAg+voCpjZ1k3vqEPg
	xzGvr/I2SfexvCvWbDnaBCXagM+LoYPSY4a7sRo2HFXpVq/b/qD+OZSwxu1a7h+PzByg5j
	CEhyyzlGDLptSPvGmaOpdkfp37qkdxk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=1UFNrFgN;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=vMrTfVnw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=1UFNrFgN;
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 56C9E1F7CA;
	Fri, 18 Dec 2026 18:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619778; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=vMrTfVnwXMBz68ON+dsYKjAstUrWMaUSMkEAJhniCeTsw7Ck2PPZC87uannVTToaPkGri5
	J7xsONdNcd3wwzJ1lRWLlunu9oRekpR8gSYL2HCNy4WQ6rLEQlbrWWKb+ln67SGEXn3hqK
	CqC1caaNgAqyvXW17yV9Cgjd998pHwA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619778;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=1UFNrFgNc1arP3kXPv7M0S27xWJskr1dTAUUIkj9v+353smO2GetWcKMI8CuG8kqIdzRJI
	Pdjj+7R+e/rrexCw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797619778; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=vMrTfVnwXMBz68ON+dsYKjAstUrWMaUSMkEAJhniCeTsw7Ck2PPZC87uannVTToaPkGri5
	J7xsONdNcd3wwzJ1lRWLlunu9oRekpR8gSYL2HCNy4WQ6rLEQlbrWWKb+ln67SGEXn3hqK
	CqC1caaNgAqyvXW17yV9Cgjd998pHwA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797619778;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9KbRo6Wm65NWfy7vlZrtUAd2s4/84KOHYiJtpE9Ejn0=;
	b=1UFNrFgNc1arP3kXPv7M0S27xWJskr1dTAUUIkj9v+353smO2GetWcKMI8CuG8kqIdzRJI
	Pdjj+7R+e/rrexCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 42EF6134F4;
	Fri, 18 Dec 2026 18:49:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qt7lDUKAJWsLewAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 18:49:38 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id CE9B3192470; Fri, 18 Dec 2026 19:49:37 +0100 (CET)
Date: Fri, 18 Dec 2026 19:49:37 +0100
From: Jan Kara <jack@suse.cz>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jan Kara <jack@suse.cz>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>, 
	Matthew Wilcox <willy@infradead.org>, linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Message-ID: <epdb3vfjp2tuxvyjcu75fwkomf67lkmpex2fi4mw6qgpkkplv4@af4qhwvwa5ar>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-7-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218180946.77-7-ndokutovich@gmail.com>
X-Rspamd-Action: no action
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1348E140010
X-Stat-Signature: 5tpkfwm73jhzbmxqqi7xxjonwpbopefw
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797619779-839861
X-HE-Meta: U2FsdGVkX182n9sP695aQ9sc2gLtXyTKd5wV/BJeLq+Uz3AkbSmfiRRfHW/VpRcZV2/3k6EHgif+riydnHZRaj4eerd7T9aP6O4MKQt/m4OVlH/6ZFqA0IX0GuDvo+c3ZCAehOjBL1i8wG5TjeenxbvmnaqjExH4bTDkvLB1bmuJzUf5FbvjjB3+8FwQ3owH6JjGmwZjeF/GBV4Tclbc1UV2ACprB8sNauFZlhlSAqyPlZA7HQEN3opxKbM1vYIgIKryk/FX+R6t/AsWDlzqi4k/Acq+V4wvEazXE5NYb9cbCaA1JFwoAQER7ZgWDbGjyQ3QDLULbxavGus0kaxXiZ4vm1sTp0dSQ3O5vwhRSeUe4wzkefVh/dSt7nQs/UgxoD5OZ/08EzU4dcnhIf3R/1xONor3iz4xZM89g9Vr9LDQyflWIuoRdo7akj+YIx6A+a5UVoK3Ker7ecyaClWwAeJWwCl4LQZVOg/6IP1K7IlZ8bvmoFjmJvclS5uqhUaOX6IOq8yKoSO6a6cKXtk967X5z4FBNhXBF7pwjYl++TMzCExSl36C0c44ofA3u75LYLBr6WlkeKLTpkHYOuHF1IWyDj3nB8kDeZr+UluV6wiScKCyvVrtRn/KQ9D3aQHKgO6xYulMUk1jImOCkrWf8jFe1onKQdp9uKj4i9T3B4zUcKgaPq2iUNtO7GkSbJ+fbH8Kt5kmvpi+8+qpInzOY1+08mNm+Wgt2NPc6neuDFN2h/hhi/YPNa0G28nziQ0EmdyfTu/elssq0AUaCvsSw3VsaGTDHjL6jI+Aw4MI+exixq0Parryowy6tUviAofGzM/izCwOQuPS6+KuXqeeGX/eYFAjGzhX1mfhmIYE2kIRZ/9hwL//Yz2TF5yv7z/hbXwWlDk4IadbUjJyAxPrCb0OP8e5bNCpgr754d3LawXwK7WZ8HY7EpSWqY0wqR5Oqd7VPORJ6SfY42A7LUR
 fnyBSYih
 HHia1gzGjZK3DS3xRo5sYCvB0ZLuWjBqIub7TOXvKrhRFwARCXO6ia2qvyeFSeXy1GGSNbQHR1knWyNcu8GG0Vz5aFWUwMKVV6hAAXYjkgkPRyYhhHPkzcGz+cXXBdUm0RDHNeAF8QUGhxco6VNM97mTnpINKq7suWwtokuxTaO3RXxts5ExmH3V0gRKihHcNmAR3UlPeslgLglP4ccJ/lJd1marf+fMKl1L7Fesdf8KSJw64A7iNwZhYLHUrr6haZoaE9wa8muFJVZOP9xoYGaENz3EB8l3aFJn+/hGtqoMma3rhvKlGE1u3gnSROxSMCi+rDArY/iqYLQhdMNvJDo8yd34cz0kEdry5KYyrITcnzekqjhSMXFuysIGHBAHbCQ/29adhKkBMI6XC9yUN2lyJITtMuhAtqWtRVZdRyyCaA4+Jazgun5MueZXXxFOQdPMB57WWNjzSChwU0G602qdoek+jaIzRDAv1Mv8LWzlldPQQJxHhcGrpnW3R4pEFqnCCCLPlIVlBtWfZO3CG90pZUj+49GDL6/d699OeZzEx9odR5KUD9/X1I+4rk+j9JC/o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri 18-12-26 21:09:46, Nikolai Dokutovich wrote:
> dir_pages() computes the number of pages in a directory as:
> 
>     return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
>                            PAGE_SHIFT;
> 
> The cast to unsigned long is applied before the shift.  On 32-bit
> kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
> directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
> count.  On filesystems supporting large directories this can cause readdir
> and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
> directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
> the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
> ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
> qnx6 last_entry()/qnx6_readdir(), and prevent ext2 directory growth past
> its 32-bit on-disk size, so that those paths are correct end to end when
> dir_pages() starts returning the real page count.  Keep the patches
> together for stable backports so that this patch never exposes those
> shifts.
> 
> At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
> in unsigned long.
> 
> Perform the arithmetic and shift in 64 bits before converting the result
> to unsigned long.
> 
> Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  include/linux/pagemap.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
> index 73af18a37367..76e826cfcbe4 100644
> --- a/include/linux/pagemap.h
> +++ b/include/linux/pagemap.h
> @@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
>  
>  static inline unsigned long dir_pages(const struct inode *inode)
>  {
> -	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
> -			       PAGE_SHIFT;
> +	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
> +			       PAGE_SHIFT);

Let's use DIV_ROUND_UP_POW2 here and that fixes the overflow as well.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

