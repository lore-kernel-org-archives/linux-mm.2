Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8490A606A32D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9DFLM4c8;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9DFLM4c8
Received: by kanga.kvack.org (Postfix)
	id A70646B00EF; Wed, 16 Dec 2026 10:30:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A20986B05B1; Wed, 16 Dec 2026 10:30:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90EA46B05B2; Wed, 16 Dec 2026 10:30:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2A6656B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:30:21 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AEBF880A6A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:30:20 +0000 (UTC)
X-FDA: 85550232600.16.9D4728D
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5E38912000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:30:18 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9DFLM4c8;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9DFLM4c8;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797435018;
	b=bXMx45BVJ6ln1kWUGnZr+qJIqLaDDCI6P76cw3hk4pkufa3NBrsk8XlIzWJpqxjk7ab4w5
	HAxCLehF3enHTr/fpHZQ/34+D1lH34EDsrqEY12ZPla4Y84SlFP/klc/PE9YObbC5d9PuQ
	Lb987hei62IJAve/0r1ohNVw/liejHM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797435018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=bwa4pdcQCadMXy4+cwIPXDaF/18bvbu9XZMbckdjqgd8DO/lqYb1uKs2+8O1gIDaOv/JZ0
	P5xK8lA6NTH+sL/3TxwqCcu8iavY2PtpeeiZICCDFAxZnLN0qNTl4Lrha8wGZvwS/U22Vr
	a+4VBfxtN0M5+gdGETVCkij+EWxYQoc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9DFLM4c8;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9DFLM4c8;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6DE6322593;
	Wed, 16 Dec 2026 15:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435016; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=2PiF3BZK+toRR1KH/RPS5yLr3ttug+wY7jNda2AVP995d1XtZkKAsEyNjUAvNfMHiTdtDg
	0ut/v3uoc6uBes5KiVq0xnJkZ3mnPkijDx9yRGnFLb3HHiOD3H3h5pZRYkVAOh+1VRecAv
	wuCKNy8Ieaywn+W1qdrC7DhZRg+ksEg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435016;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=9DFLM4c87zx42H9fjtK//2uGaYTkk/pce+whUywR79mB4hCLtvHuJ83cGLPyBRaO/lbZg2
	ISlr5i2xKfUTVoDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435016; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=2PiF3BZK+toRR1KH/RPS5yLr3ttug+wY7jNda2AVP995d1XtZkKAsEyNjUAvNfMHiTdtDg
	0ut/v3uoc6uBes5KiVq0xnJkZ3mnPkijDx9yRGnFLb3HHiOD3H3h5pZRYkVAOh+1VRecAv
	wuCKNy8Ieaywn+W1qdrC7DhZRg+ksEg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435016;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=9DFLM4c87zx42H9fjtK//2uGaYTkk/pce+whUywR79mB4hCLtvHuJ83cGLPyBRaO/lbZg2
	ISlr5i2xKfUTVoDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 504AB13408;
	Wed, 16 Dec 2026 15:30:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 87meEoeuIms5YwAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:30:15 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id EC8D513D9D0; Wed, 16 Dec 2026 16:30:14 +0100 (CET)
Date: Wed, 16 Dec 2026 16:30:14 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 2/6] nfs: don't use FMODE_EXEC
Message-ID: <b6vouxlllbg3ggmqymcjtza3u73pdarj3iycdpaatuivydmf4c@22mnwq5c3rkg>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-2-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-2-5ca8e0129dc6@kernel.org>
X-Rspamd-Action: no action
X-Spam-Level: 
X-Spam-Score: -13.01
X-Stat-Signature: yeu1g57h8omm11acgdhc5btezyhanamr
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5E38912000E
X-HE-Tag: 1797435018-163549
X-HE-Meta: U2FsdGVkX1+JbNgKpeVF0FsYzkKzCUDMO8PP6dmmdHGmTRg72pshyaFeeRP1KaBuEzRYRwPBNEv13imeMGe5rJLkQh397MOdXGCADpmnTRTPRg+MqUS+FnxxoIw1M/5P4tEkiimm0epQ5bpcHxc6Nw91UWIKiFIaazcPgAzWp/RlikyqMEx1aZa3Eghdx+95vdy7XF/G78lnUCBt7JPOcBmFNd4Zm/tseqLnB4bDKF95tRKZ1ukFT/4krJNKppkryIric0vrNXWgmU7FPsLdSz2ZesFFEweZxbKqQnFQt1nOcf41fTuITZBPYFNCsiKACSKwSNlWKFewrCJxjGj3+2ZJ0dpbGUxCnw370GKhuOArlIHErTb3Mi592+Tg02kTR5FImV6z5HKPux14rYlf9wha4RbJbhYgQ+ATIHFpSthFqwXKYFc5zKZIny5RuPA1Bbuds0d0H7cKt80hCMHc8OwGWbLh9Z/txo9kxAxmSoBNpforWFDdp29R9q9VnEtk/UhLZLfzxpgsB/L0hXx6mEEjF/Hxyo0i3usM2o8jsyYd5z6ASnG5id2BStFb68zJIcMHKUkN5J8yPBE+Q1uK2AnD/rfZiT/txbNTnyM2Vijr0srlSI53obfBusPyf9PDLhWjqpjyLjfXknZiQVY1PZbrv4nsI+YGAQAQEnX4N8HEsge6shhHZVz0BnRX6UXgN0sum0DLQjw0FxtuHxqtxzDRD5+OOIyktp+j/htkpg32aJGhhK8nMMHT7exxGcdFYwHvis9jMozb9GlfGtGUdegsywwo6S818Uv3lBwoYDPFLZFAbzAogJ+g82rxisi9OZrPVQK0GhciZHDRg8xuYGg7KTFjTJyV3On8+qtWAMd7pXbP9hqUXK6n0Hdt270arYPbb4Sbm6TLvOplD/yoOxFWxNLGW1IHprFjuxw6ctLHw2OE0GEHEanRMV0s2JxwuZrVLTzbN/gFULjAyhQ
 iudBmf64
 BQ3EkyMbsUBirW35h+EVallYKD00ygS8DmF0PshJrnt1j+Wanav0EGsTSsDkiM61lwhf9UzGFeYfo2LbSVAqiZP7fW57bIp5+SlZ1owQUGf8MlsEDF77Ug53Q+iW/nNty+RpoDBj+SDmv/zMZxoA8AW/ATvBTR4ifSxayj3zMCnLlKPWmV6kT2wMvMQO3zAUofL2blAeMaxDPU96sNP4RiDddan6XTm/nwFheNNakHFsJayufNEzimqu9lLyzV9VUdM3JbzmJBoqOCyBB9rgj9rc8SMav74jUHfuXUD+FPaFLnN0+QmdaHErDby3vS3NlpYIY/H8OOudWV9RgoYS7Ta7vil2hnAaDNlzx1FzPsObNhFUwo+06ZOs7c5D2FoAjodbkDCnqHkRvMxOjKSMUAu/4Wh9vqilGPRpfVHlSAMinHiRENK/4+XijPQIp5Td2hVIT286hCYuth+LSRZOqiZHqEaUqjnbE4/TVe/YCiIJV6zj1Vecws4vwGxHXtFVmdliJTidrBJhhpSsvmUwuyrrPvpxHHdPdNcB3wsg3wU2g0wI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 14-12-26 23:56:06, Christian Brauner wrote:
> FMODE_EXEC is never set in file->f_mode. The only place the bit is ever
> raised is in the open flags as __FMODE_EXEC. NFS copies it from the open
> flags into nfs_open_context->mode and tests it there. So NFS is the only
> user of FMODE_EXEC as an fmode_t value and we can't reuse the bit for
> something else as long as it does that.
> 
> Add NFS_FMODE_EXEC for nfs_open_context->mode. It uses the same value as
> FMODE_EXEC so nothing changes. That includes the trace output. The trace
> events that print nfs_open_context->mode use a new NFS specific helper
> that knows about NFS_FMODE_EXEC and the generic helper doesn't print the
> exec bit anymore as it's never set in f_mode.
> 
> No functional changes.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
...
> --- a/include/linux/nfs_fs.h
> +++ b/include/linux/nfs_fs.h
> @@ -103,6 +103,8 @@ struct nfs_open_context {
>  	struct rpc_cred __rcu *ll_cred;	/* low-level cred - use to check for expiry */
>  	struct nfs4_state *state;
>  	fmode_t mode;
> +/* Opened by execve(); private to NFS, never set in file->f_mode */
> +#define NFS_FMODE_EXEC		((__force fmode_t)(1 << 5))

What if we just used __FMODE_EXEC here? Because that's what fs/exec.c uses
and what we have to match... Otherwise the patch looks good so feel free to
add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

