Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83FA3606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NcdIl9x4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FpqplyWc;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2szUzmy4;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WVaiGnQH
Received: by kanga.kvack.org (Postfix)
	id 9B37D6B05BA; Wed, 16 Dec 2026 10:15:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 963EE6B05BB; Wed, 16 Dec 2026 10:15:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 852A36B05BC; Wed, 16 Dec 2026 10:15:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 25FE06B05BA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:15:53 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A11311C4430
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:15:52 +0000 (UTC)
X-FDA: 85550196144.28.F3001A9
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4D4EC180003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:15:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=NcdIl9x4;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=FpqplyWc;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=2szUzmy4;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=WVaiGnQH;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797434150;
	b=5K6YZ0Dt5G4zPiz/RoJuQydRyhKpr63og+ek9nJ88H8GJuZVqgiHBK5XxDi4LDi9xstiAq
	aZXzlw5mOLcNhloX3ECS6gA1iB/wF1q+I4TFTb6kIwemBzCA7USKgAr2oWBm3qiZXkGsqU
	3IOFa3RCkaWXBB59TGR+5Tag3DZ5ikI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797434150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=IgYSL1Pa70vXdVO3qGC9e2CJ8JjUa4UKi/YRI4IcXAaawRizXI3F7m4EvVI/1r9dy1oB9u
	aBP3t7hiGo0QOpdNTkBNMv/5zADYA2Rt5/1GY//ECawiBn8pc+0PH1wkqlHxUIc1N+RxVc
	RFXWVF+vBOHEJbV2ebZeSaqF3qoC9UU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=NcdIl9x4;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=FpqplyWc;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=2szUzmy4;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=WVaiGnQH;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2B05C220E1;
	Wed, 16 Dec 2026 15:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797434148; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=NcdIl9x4MXdoIheT1p9KdIoeSWQjnSzOnWgvH2iZoJ4nYuwYt3cpvQkrZ3mz1kuBL1RBhX
	TrcdhtRFdBUtAeHDN5FzQ3kxKfgqDLFPHUqlgZAdPtK2UxaGVbk0Je/Kea5+y5GLhBhq6i
	ZE+XEwj1UPUgnR7Rq2yy8iwE+pwr+8c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797434148;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=FpqplyWcOqkwY9diIRmY9lqiQVqLDn3bS13v7I5H4/OJ1FuDnv54144EjfpmrPvJEr3hsn
	NYi7OzLsz+Y+24Cg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797434147; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=2szUzmy42yuROKgUhblvFm+J9XEOVVsK+YMD4XT2RhgH0xSLGCNWAjESYLalvV5J0NNMUG
	/KmdOpLHv0tJFmTHzOZRllhaD1mUgQ1zG7gxtjv1YDC6z7Zbt5JLII/eA0tOSX+C7ZxHPt
	Xvl73tZAFvFeHBSjGQ1aAOCb1BKMbeU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797434147;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=WVaiGnQH6aNfZz2Wb/ZKL7Spb+bVSdGmOD4U2CclPmgh1hidFQu2I4VG9wRa0TWp4ujPKO
	sNeMT0pkZCiPmICw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CB80513408;
	Wed, 16 Dec 2026 15:15:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id plkyLyKrIms7VQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:15:46 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7491F13D9C8; Wed, 16 Dec 2026 16:15:46 +0100 (CET)
Date: Wed, 16 Dec 2026 16:15:46 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 3/6] fs: free up FMODE_EXEC
Message-ID: <5gjoischotxgtyngl52l7cgpdxhhbsgghhizobd4bs2hwegazm@p6ndk4fkibbg>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-3-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-3-5ca8e0129dc6@kernel.org>
X-Spam-Score: -12.80
X-Spam-Level: 
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tdn5gh9hck7upfjewpkf79hfs1ydsapw
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4D4EC180003
X-HE-Tag: 1797434150-883308
X-HE-Meta: U2FsdGVkX1/rnZtN+fXYUFB4lOrHf0ZpjZBNUWqrhHKNsYxzKYNkPZCgIzXsZv2l9gMTGz40rw6VR+AgkQT3IGxeL1iI4ax363fwlqXq2Wm5gIFWQF80UhLOT81fm+GQT/It7XoaU59IH4+PA4zex/AaelllUM3o7g6h4sahGs8omyxU3r88aElOOsB9VfBFsp0wLUkyX/p/Zs1sphOz4Ta+EZ1242Nqxq8iTjo0YOFOssXnJT4KrXtPvOHJwePOHhbveHhs0P1iL0IAS1pRTbwKnPb9G0GJP8ZWGIJUMv6gIE3jqYP/vqfC9QCgbQBhZ9XQdwl+pTYrz4lgYfAw8pmROR3OPfSB/lDN4593+Jf2OKnArF+ymZyxUFeJoIrTM0qbTX4Xc22Q+3q47hOp5gnih/9Wmp8pC/v/G24k2nBZaegpg363/5nRHrFoYsABsz0fFMyaLQ/6a1qjTV2/5tSufX+hkkjQZHTijz/N+Cc6ZAQba/8bzPxwp29wCgY1b/yG/1TEMZ4XFqxcsyk/Sov56jfpPILRg4ZCuMl+j9dPVQeUXl0dx/DP3tcSD1NN50JyrsOJRJEOrRxmYt44tyzBmaknHzpxznQg4YtctJJCW4yvh+S6OrC1MoBcrjgMxtUSeND2lsUrNi6eQXn7lIw2GZDSCiWoZGGxRUOmgFaYdIpc9ivBUuCwrCF1e1ZhDXhEKO2slsN7fVh9/0nmbmL/v2PQAB/++tvPzm7vezokUgpNc6AehTodJMYGEyMStNrXhK4YTXFhHbuaOjcsHzM9D+x2Ond/zdPsrO1e0l40fNwAGT6dHL01pR+rb7Va11v/tGYOrjnTIXpDPoH5fif5uFWcg5BTzs53hFmQoyhTmFQ2wjQKAdyAR6To2QMm0tDkLKCwAAuKQbXMWbA+I8JnEm4qkEBwg9cR+HdGN5BvlmIOmn3aFw9XdUBjcjPeAnSub0KehrbQZApXjDf
 WF1s/FxD
 sf16ensItcSkhsf6GSTN8huQ7TkBMK4XP3Rkoh5ZC6BYWKdKbhDN9F48dzHQzOo1aHfX1jzrr0fBEocv00RTf2kp2an8vckoiRNwF5vhAXUQ3JKAUkaF08CR5Eqs0fKIO4W3d2S9JipXeQZmeCOta577+CFumXEsl5F3uhnXkwiE3pMIHzlCOQF1tpUwjB7ZeFjfTCNk1fu48vcNzp6tmMNlShDfp5FtbHVzJv4YEw+YFrKNtFUStgiu8buEmsgCjfXfYFHMiLAQ3yO0hpeF0/7zRbnAx5roxuihTwWZutsOQ5f//qKGnLua/pxnvoLaDSujTbqjHKEmURIONnM1e06T3X8zkVTZr6lAc8tn2jPm1RC9HslfSNG1V21v3D5CPaGIFJeSGGjZS8Pj9ADcSVA60O9IE0T9tOiBp0HcEWYC3yzK+d4Cf9P47puz5knxI+nJdPU+1A7rKMgiRf/e/9EnpD86R4FLXvsTwHEXWCbDz+DqeDObUufMk+IG+nnfOZ08XT5AYmgpCdrKKlXi3Rptjw0I5WtvvrmOcVwLeMzi7BIQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 14-12-26 23:56:07, Christian Brauner wrote:
> FMODE_EXEC is never set in file->f_mode. OPEN_FMODE() only keeps the
> access mode of the open flags so the bit never makes it from the open
> flags into f_mode. execve() passes it as __FMODE_EXEC in the open flags
> and that's where the LSMs, fsnotify and NFS test for it, in
> file->f_flags.
> 
> Now that NFS doesn't use FMODE_EXEC anymore define __FMODE_EXEC as a
> kernel internal open flag next to __O_REGULAR and free up FMODE_* bit 5.
> __FMODE_EXEC keeps its value so nothing changes for the open flags and
> fcntl_init() still makes sure that it doesn't alias an open flag.
> 
> No functional changes.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/notify/fanotify/fanotify_user.c |  2 +-
>  include/linux/fcntl.h              | 11 +++++++++++
>  include/linux/fs.h                 |  7 +++----
>  include/uapi/asm-generic/fcntl.h   |  4 ++--
>  security/apparmor/lsm.c            |  2 +-
>  security/tomoyo/tomoyo.c           |  2 +-
>  6 files changed, 19 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
> index 63c9759fc3b0..29be75b8660b 100644
> --- a/fs/notify/fanotify/fanotify_user.c
> +++ b/fs/notify/fanotify/fanotify_user.c
> @@ -200,7 +200,7 @@ static void fanotify_perm_watchdog_group_add(struct fsnotify_group *group)
>   *
>   * Internal and external open flags are stored together in field f_flags of
>   * struct file. Only external open flags shall be allowed in event_f_flags.
> - * Internal flags like FMODE_EXEC shall be excluded.
> + * Internal flags like __FMODE_EXEC shall be excluded.
>   */
>  #define	FANOTIFY_INIT_ALL_EVENT_F_BITS				( \
>  		O_ACCMODE	| O_APPEND	| O_NONBLOCK	| \
> diff --git a/include/linux/fcntl.h b/include/linux/fcntl.h
> index 204e16bbe263..ff0c3e04e1b3 100644
> --- a/include/linux/fcntl.h
> +++ b/include/linux/fcntl.h
> @@ -16,6 +16,17 @@
>  /* List of all valid flags for openat2(2)'s how->flags argument. */
>  #define VALID_OPENAT2_FLAGS	(VALID_OPEN_FLAGS | OPENAT2_REGULAR)
>  
> +/*
> + * Kernel-internal open flag for files opened for execution by execve() and
> + * execveat(), including interpreters and AT_EXECVE_CHECK. It propagates
> + * through op->open_flag into f->f_flags where LSMs and fsnotify test it. It
> + * is never set in f->f_mode.
> + *
> + * Bit 5 is not claimed by any O_* flag on any architecture. fcntl_init()
> + * enforces that it never aliases an open-flag bit.
> + */
> +#define __FMODE_EXEC		(1 << 5)
> +
>  /*
>   * Kernel-internal carrier for OPENAT2_REGULAR. The UAPI bit lives in the
>   * upper 32 bits of open_how::flags so open()/openat() cannot encode it.
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 352fb2c31471..687c609b0086 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -115,8 +115,9 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
>  #define FMODE_PREAD		((__force fmode_t)(1 << 3))
>  /* file can be accessed using pwrite */
>  #define FMODE_PWRITE		((__force fmode_t)(1 << 4))
> -/* File is opened for execution with sys_execve / sys_uselib */
> -#define FMODE_EXEC		((__force fmode_t)(1 << 5))
> +
> +/* FMODE_* bit 5 */
> +
>  /* File writes are restricted (block device specific) */
>  #define FMODE_WRITE_RESTRICTED	((__force fmode_t)(1 << 6))
>  /* File supports atomic writes */
> @@ -3689,8 +3690,6 @@ ssize_t simple_attr_write_signed(struct file *file, const char __user *buf,
>  
>  int __init list_bdev_fs_names(char *buf, size_t size);
>  
> -#define __FMODE_EXEC		((__force int) FMODE_EXEC)
> -
>  #define ACC_MODE(x) ("\004\002\006\006"[(x)&O_ACCMODE])
>  #define OPEN_FMODE(flag) ((__force fmode_t)((flag + 1) & O_ACCMODE))
>  
> diff --git a/include/uapi/asm-generic/fcntl.h b/include/uapi/asm-generic/fcntl.h
> index 883cfd7de2ef..b716764b2914 100644
> --- a/include/uapi/asm-generic/fcntl.h
> +++ b/include/uapi/asm-generic/fcntl.h
> @@ -5,7 +5,7 @@
>  #include <linux/types.h>
>  
>  /*
> - * FMODE_EXEC is 0x20
> + * __FMODE_EXEC is 0x20
>   * These cannot be used by userspace O_* until internal and external open
>   * flags are split.
>   * -Eric Paris
> @@ -22,7 +22,7 @@
>  /* (1 << 2) must not be used -- it collides with flags on alpha, sparc */
>  /* (1 << 3) must not be used -- it collides with flags on alpha, mips, parisc, sparc */
>  /* (1 << 4) must not be used -- it collides with flags on mips */
> -/* (1 << 5) is free */
> +/* (1 << 5) must not be used -- it is the kernel-internal __FMODE_EXEC */
>  #ifndef O_CREAT
>  #define O_CREAT		(1 << 6)	/* not fcntl */
>  #endif
> diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
> index c5f4abc4eab8..b9c526dcd9af 100644
> --- a/security/apparmor/lsm.c
> +++ b/security/apparmor/lsm.c
> @@ -477,7 +477,7 @@ static int apparmor_file_open(struct file *file)
>  	 * implicit read and executable mmap which are required to
>  	 * actually execute the image.
>  	 *
> -	 * Illogically, FMODE_EXEC is in f_flags, not f_mode.
> +	 * Illogically, __FMODE_EXEC is in f_flags, not f_mode.
>  	 */
>  	if (file->f_flags & __FMODE_EXEC) {
>  		fctx->allow = MAY_EXEC | MAY_READ | AA_EXEC_MMAP;
> diff --git a/security/tomoyo/tomoyo.c b/security/tomoyo/tomoyo.c
> index c66e02ed8ee3..6453669bdd7e 100644
> --- a/security/tomoyo/tomoyo.c
> +++ b/security/tomoyo/tomoyo.c
> @@ -328,7 +328,7 @@ static int tomoyo_file_fcntl(struct file *file, unsigned int cmd,
>  static int tomoyo_file_open(struct file *f)
>  {
>  	/* Don't check read permission here if called from execve(). */
> -	/* Illogically, FMODE_EXEC is in f_flags, not f_mode. */
> +	/* Illogically, __FMODE_EXEC is in f_flags, not f_mode. */
>  	if (f->f_flags & __FMODE_EXEC)
>  		return 0;
>  	return tomoyo_check_open_permission(tomoyo_domain(), &f->f_path,
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

