Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D10E606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=j6Phc9ld;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hKlKhec4;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ns65GQRc;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=u4v691iw
Received: by kanga.kvack.org (Postfix)
	id 6DE4F6B05B2; Mon, 30 Nov 2026 08:55:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68DBE6B05B3; Mon, 30 Nov 2026 08:55:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 555396B05B4; Mon, 30 Nov 2026 08:55:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 279F96B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:55:47 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ABDEA16036B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:55:46 +0000 (UTC)
X-FDA: 85491933492.10.4DA869D
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7B025C0003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:55:44 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=j6Phc9ld;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=hKlKhec4;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ns65GQRc;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=u4v691iw;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796046944;
	b=f25W5DDfnhHOgv+iXCRPjDr3UO2ff7hHeBJsHRm968XkWFdB5mBLjE8kMPp9Jgx98H7t4+
	delmvqb67CO1vTwSYvT3zpTnPVolK73ozXTwQSRKKmxmu9b8D3P7/cWUwyKbU1c7Ep1Dg7
	6Io02sj0r4FoXZVbefwUUx9+FpjeD7E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796046944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=7qzgkFdrlZd8VACEE3bvZu9PAAUvQuf0ABttKRVqHDnT/LbqjEafZPHj35zBSsLtjcfn7m
	en2FmOG5j7acggqkHgqELwFFWBUrTZNAZy2s/ZAg/cn8Uj+I0IUOA3TZgjRa112ULMVGj/
	DxRhvv8jYuNcgECTGPinPZPXJMdxLZ0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=j6Phc9ld;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=hKlKhec4;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ns65GQRc;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=u4v691iw;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D036C22856;
	Mon, 30 Nov 2026 13:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046943; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=j6Phc9ldfy1hHNOO3qZXkSA0XPf/KqOUvKnDcCptPNOH4m4e826WAHJofVfMPr5EtGH4ez
	ooCC0zljzzxjoiSUl81ocJGiCoqrXNvXK+EKzr5k8VmXbsm1pM27/84UbFSq/xiBUFQUPe
	OPg8vJ9ZMxNh8O3YkXubfvzi3NrWNP8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046943;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=hKlKhec4udbNVrC5aryc4a6FxbULQ5aR5/rnDH1sSZk5TMeYqgdv9nosRUqfC/KyDktz9P
	gCGyqxMw8kfZcwCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796046941; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=ns65GQRcLFyWuX8qrEzSauh5wkBOcFu1/kJyihLPLcSQYgXG9AdcmxVbzhDIhEXu8meJzP
	G7WYw1qTAnwC3g4rjoBJMoxFs2aiBrpIs2pVAsSOGAILjCLeOpHkOLCHdCw387U8hoEdw9
	8+l52C2nYTTdIVlCRRbZGxIYujRhrqc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796046941;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fODRESsbZGee00Fnn6L9iXTxJbVxXKT+PM136+LX5Cw=;
	b=u4v691iwICChY2u6UAKv1tPXle8Ant4gFDhxoTFzOVyX+S2SsFsXoWF7mj2zMWEXnkTvLj
	Zd0yu62md2RjWaAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 64FA513408;
	Mon, 30 Nov 2026 13:55:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id d09UD12ADWvRbgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:55:41 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 67D345138C; Mon, 30 Nov 2026 14:55:40 +0100 (CET)
Date: Mon, 30 Nov 2026 14:55:40 +0100
From: Jan Kara <jack@suse.cz>
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
Message-ID: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130012354.1894611-4-souravpanda@google.com>
X-Spam-Level: 
X-Spam-Score: -11.30
X-Rspam-User:
X-Stat-Signature: keco17ugn4rtn53rcooqw5mfhijf5nbj
X-Rspamd-Queue-Id: 7B025C0003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796046944-602162
X-HE-Meta: U2FsdGVkX19vwp/cj1TFMse7dMDwUymdZED3OegOqhUf9FlhBYp/1nPQHHGwruXC2z516tJTaWekfhEXCHTLHk43x4amETsfz2iiIsZDK+gc4Bo3Asrr8nAcxBx+2gJVV+f5Y1yYQYVH61Qkz2f/UqqlB5F2Nb0QTjTlVLTYAvqc8nRn6jlLkTsUKUr2dTLL3raM+OyS9e4cnFCZAZFJNaYZlOC7nD0RIf7TZ6wOMtRCigeE7RtFIE9jp1UL6dQg1YdpcugqJaGnNjRFnGsQh/92WLOe+4s+S9aimro9vx+H/UJS267Iwa0d2qV3h0oJ6aX91E5MXjENX4If+CMjCqCJ3SrmIlLGx6O7KUSSFN2Va303Zr487nwUakj3Tqx9Kk27uneq8J9WbbHs1v4nAUpsv+ws7DIJDiFj7Hx2o0Vyzrc5YgWT/eOisk3RuhkxNs9ixwYJZxrJkmm0/haANoV97TAmr6CXIJ+g5a+HzwPbwk6hQA+//9v4HJEDKMPPVE9ILuY5CaHRCKQRZZnTuR17v0YaUrPKmCh5ZhtB9/jo+toASyhkXFpupO8BDjYij8u13vQrxeW8c91m/nfvciagj0h4KqDiPxeAb0o8E1DG4OYXDm/E17Ff9GQhca3skhBV2GeTGbK00gBLcvNHJfMMa8YpkX00oytJpoC+gZcslNYDlcCSNp7MpkZ4Igbo8aVjYIZLok5nqfO7PslZBTbtnBG3KKhjz6YkFkQaLzOZAk4IFJOqIjW7abwMLAtW5sbwNx9UiCBMwPCvACQzek5uY4zuWE/wzUceFrBHX9MudjHLMnd736Rr/JV8qNoHn+5ysKe2nvKHF3+d3GObOyaEp5RJT7rb04BKOvflmOb4W9i17vd+EWZyLTwzkrf0aNLmGKYmV35rZL9S4O4zjJMkjpcUJEHoJ5vLcjqUlRZGSHjDnhmxqsDF8D6NUabEZl7ip/Tf8i/UMjShLpD
 bhwEISUB
 4a+9M0fIxT3aUY3lo/SlcaAHtnK+pybNqHXjvn4fvGGdF5sU6Gr2Eu3il6hN58XsDftWK41HmIEzUS+GiwMjWzaaBNDPCa1oQm+Ktpc7W/17KgBRmSCkzcASZywqRw0Kg/orqMrRKIHqTrIhtTd5WDzTRCJt8JOa5x2c7mj/G8QBmj0u7HjoN3vRuvHmzAgsN5q7G7ENyOohrz7KG+O5MUOz2diuaXB7uQIRPZoypWjRuaoOHfGH1ye59fahtzbwtNf0jv+b2PWT7WqEtUtmkpxrladwVl/6Ns0O8v0SCbv+g0yZBDP9p7fBeGr0SR+Wp4kVRmyglLFm2naDv8kexDZieVS73ct3vvLN5rZn5SMpQbPL25GW8L9OMjY9ZZP7GOwsFheT9hCn6LHo3q6fESEEReRGb63NAOFgvV3NICsY5nXfiwDDZvzpUnubWNT2ZEViWuJn/SCRDaAumbYirbjRZecgDjI8D96K3C9Uq5PvdyAcCRRI46nyBhNHIPrI/sy7jCpten3+33hGVQfZqj15Xf2zsLzgxh5eGcqeV+1Ok1+E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let a character
> device through when its driver implements ->fallocate().  All other
> character devices keep returning -ENODEV, and since no character device
> in the tree implements ->fallocate() today, nothing changes for existing
> drivers.
> 
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
> 
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
> 
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..0f31caf9e7597 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
>  	if (S_ISDIR(inode->i_mode))
>  		return -EISDIR;
>  
> -	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +	/*
> +	 * Character devices that implement ->fallocate() (device-dax uses it
> +	 * for discard, see drivers/dax/device.c) are allowed through; all other
> +	 * character devices keep -ENODEV.
> +	 */
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +	    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
we'll return EOPNOTSUPP a few conditions below. Yes, the error would change
from ENODEV to EOPNOTSUPP but I don't think that really matters and if
we're going to support fallocate() for char devices, then better keep it
consistent with e.g. block devices.

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

