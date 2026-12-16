Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13A84606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kBRRkkc8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bjoaRii9;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tDZyWbDm;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FZg/4knV
Received: by kanga.kvack.org (Postfix)
	id 3B7CB6B05B7; Wed, 16 Dec 2026 10:12:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38F836B05B8; Wed, 16 Dec 2026 10:12:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27E306B05B9; Wed, 16 Dec 2026 10:12:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0BAAF6B05B7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:12:06 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 989821609FE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:12:05 +0000 (UTC)
X-FDA: 85550186610.10.1B04886
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf22.hostedemail.com (Postfix) with ESMTP id 908F5C0015
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:12:02 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=kBRRkkc8;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=bjoaRii9;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=tDZyWbDm;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="FZg/4knV";
	spf=pass (imf22.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797433923;
	b=LtLF34/ah/HIHS7WoVtuO7R8MTF8ysvvqu36iTF1JlQ5QVU8peDMvYWTyzyrojdgz+Ieex
	rMaias/3fFtNH6dlsx1reUSFApdGwbeP8F2mc5WrILNqgGrySJYjyceldYYzZmh8zEmHm8
	1wYurZa1TfHFrHvMcgbHAUD0J/DFTlM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797433923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=OQ6DtG81/j04J/loSdnx+b8txJnqPZmY1ASNy2uiuP+CHnP1rjDOwd//gfpKv7BEwRc4rq
	RWtrc0C4asThpWwY0qlLsklIaCXruvPlX4MMMyD1QTSHRt2+lHbNm2IVHhGvFTC2O/mDkl
	DP2WCl5zIN6gfCQvP3OAxr3v9PImbho=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=kBRRkkc8;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=bjoaRii9;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=tDZyWbDm;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="FZg/4knV";
	spf=pass (imf22.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1B17B22BED;
	Wed, 16 Dec 2026 15:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797433910; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=kBRRkkc8m0q7wTWN0LyQ6LUh9q2bKBtIId2Q5R/Q9sJUnFvuULVI+R8tjkS9c6X1evgNFS
	XsXs8CQ8ejP7E/+Bt0C83COm8ZYnD3tqDNc34IxnLAt3GZ/jzZXNtwWRxD/tO3KLYiSsu5
	R7Vbi+7Hag1uLw+vRYPdeUxt/KVEpnU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797433910;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=bjoaRii98IjxddusXAS4sCO8x7hTY0qGGXtu/YiBMjSTdF3r+hhR5OVgOL+fHDp+8IuJlF
	0tlXU30kykBXiTCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797433909; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=tDZyWbDmsw415i5lVnSRSTZfj8fafKTILmN760KhzatF/rnZSb3N2DIYq+sPR8PnzOALm2
	lgxWycgzl9C1mqXffF9IIE99LVMJ4/CHOamTU2Y+D/FxtOEJ/u/5uDdRDx3qOpCN+SWoE6
	LIR6QHSqfXfZSDqzzv7n9vRROLqRg2M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797433909;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=FZg/4knV1LnwJsKK0eU/H786xuF5lTtzFeKAYxaDy2/oTsJO5NypwLsUQu3hq6aFp9/Gc/
	gjei5nth6NSPQvDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7E75813408;
	Wed, 16 Dec 2026 15:11:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id b23fHTOqImviUAAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:11:47 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 2C3F813D9C1; Wed, 16 Dec 2026 16:11:47 +0100 (CET)
Date: Wed, 16 Dec 2026 16:11:47 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 5/6] docs/vfs: document where flags of an open file go
Message-ID: <v36yubiv5jvnlddhqyh27awdl4eppiaa7eecfrohlrzhvxtvww@z2kf3etipxto>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-5-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-5-5ca8e0129dc6@kernel.org>
X-Rspamd-Action: no action
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 908F5C0015
X-Rspam-User:
X-Stat-Signature: kio98xdap99dgy4t636smjxbpa5e956u
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797433922-568153
X-HE-Meta: U2FsdGVkX1+5YJ0LZT+nEq/hs62R9rZqK78vGXLRQk9stvSrlAKeBMTz/yyb9Z+1/bJdY3nC2zxSBgHbJgA4orfcMReDO3DQgx8G5uWxfPMf1pqfmabhhRbW4CyQNAW39Nv6hsAaRkNQ/Al3TnNDZr9yF21BEmg5Bs4UNmAgHQ23/Dc/utmP2TeAArOR5Z36SIVKtBc9ymdwWXgupZ9a/aPRK/z6ReyNkEkolehzRAnH/LZt8wLunpF1q2hl3//mG18imbxlfXou8slsD2p3ARLEZBGCwOvheLLsdpFmT8T5Pm7pZoMlgJ90JZmj5iXATe8qp0jZ2O6jxQUbmBrDwNEQ7zod/ZmmUsm9k3WiiX3yvK/A6SsCYxSvdSm7EdtM1isFMZoiEQvvRqhVVHZWu+rbe0sT5OoHbJXxT9RzENdoFl6xqnrcIgkEGQ0aM8IOoYmMrXyTmjeuZ0lfawNZKkkXXE5VgE8DDg6uijwDroWoUYwSOQxYMOAEVTtcQsAVv4Ix9WPz0LRqP/vI2ct1xaE9vZGjZ7OwDJsWL93zxGTZS6592DzJ2NPHPsPHYvXr4Y2EjoUyIOpme6Af+yJmXBu8M9Zu98o/l9/jlH5Cl1UPMkH0B4HqrvrWb7wCLMX4NFHHG1/xzYIYNUi1VADSfbdf5bNQV+0nSEI0R5LmKBl0xOqc6tIJXoUt5ZX7DO7vLNp6jg+4D18f5xnm3526Xg/LhnO+7dIZzZMy5YF7tEy9JfF//VixqeQEKhhJLkWlvmVYmYPlpwjgknVSK3JMKa6ZokjZB+flPyvQhh7OlJuGFW79bjFSCR3wTq26FcesAiRrBtoSRTmDtjSlxcYJNLKfOszPtwID3+1b1aLJukjoRPpTG1rUgo8qDAb4PF2A2XQtpcCP/5FKuMnl7qGFg4VC8gWqXwn6ilyn81YBcfWFsrCLRaIpoA9TpshCLK+5Popp6YpMF9dM/sup3r8
 98HaKTkd
 nQdAgY2pHTKa1GbuKg3IO5wVxX5WmF2B3iU8MfxJ8nD6herizNs5JrkLtLUPOu/VdxSi4YKtj/f4kfTj5DXdSGRkwz/BWXPdf7FNmnMQ2P9cIXv448/oyAKy6cFwg+fWDszV41L9PIcPg4T4ZsZly14DRrs8Q4ZK9dIkmL9omTBJkRSpBHL7HZdVDE9QWl5+qTzeiKuekGNwPgm2d/psdKekroaLE8U7KqpuNk7qyNLwmqGIhuYGq4wGm8uJaZLWHLJDSs5YCOBKH/Uw58/ptadmW+z8Qt96qT2he9tOZ/Pos7NUxWuCI+i28Zmrd2cyN2ZK9QIdc6RHAjm4YeW+EHGtgrRR6mp6NB2xXgj4SBoZF8dT1N+15IAQqSEycYbYLGqMwswMvGXYMxm5rCM9ct6EPzKelI22l0j2vnlm4Jok2PMap7CD28UPetqRxjPJXqVOZ9b3hQawwX9BaV+Y+oRsHGksJJ+gmagwA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 14-12-26 23:56:09, Christian Brauner wrote:
> We keep getting requests for new FMODE_* bits for flags that have a
> better home. Let's document where a new flag for an open file should go
> so that FOP_* flags, internal open flags, inode and mapping flags and
> private_data are considered first.
> 
> The examples are the requests we got this year: keeping the mappings
> of a file out of the reverse mapping, telling ->atomic_open() about the
> intent of an open, marking files that support dma-buf I/O, and the
> directory EOF handling that ended up as FOP_DIR_EOF.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Two formulation changes below.

> diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
> index 9ab182dbbd73..5c5df3e74cd6 100644
> --- a/Documentation/filesystems/vfs.rst
> +++ b/Documentation/filesystems/vfs.rst
> @@ -1201,6 +1201,54 @@ in the filesystem eventually ends up calling the device driver open()
>  method.
>  
>  
> +Flags of an open file
> +---------------------
> +
> +There are several places to keep a flag for an open file and they serve
> +different purposes.  ``f_mode`` is a single 32 bit field that the VFS
> +tests in hot paths and we're short of FMODE_* bits.  So before adding a
> +new one go through these questions in order:
> +
> +1. Is the flag the same for every file that uses a given struct
> +   file_operations?  Then it belongs in ``fop_flags`` as a FOP_* flag.
> +   For example, FOP_DIR_EOF tells the VFS that a directory can be
> +   parked at a fixed position once it was read to its end.  Whether a
> +   file supports a feature at all can also be expressed by the
> +   presence of a method, the way ``->init_dma_buf_io_ctx()`` does for
> +   dma-buf I/O.  Anything that can change after the file was opened
> +   (O_DIRECT, the layout of the file, ...) has to be checked for each
> +   I/O anyway.
> +
> +2. Is the flag only needed while the file is opened, e.g., to tell
					     ^^^ "is being opened" to
stress this means "during the time of open(2)".

> +   ``->atomic_open()`` about the intent of the open?  Then pass it down
> +   with the open as a kernel internal open flag like __O_REGULAR and
> +   don't keep it around for the lifetime of the file.  The internal
> +   open flags share their bits with the O_* flags of all architectures
> +   so we're short of them as well.
> +
> +3. Is the flag a property of the inode or of the mapping rather than of
> +   the open file?  Then it belongs in the inode flags or in the flags
> +   of the address_space.  For example, keeping the mappings of a file
> +   out of the reverse mapping is a property of the mapping no matter
> +   which file it was opened through.
> +
> +4. Is the flag private to the code that provides the file operations?
> +   Then keep it in ``private_data``.
> +
> +5. Is the flag per open file and set or tested by the VFS?  Only then
> +   does it belong in ``f_mode``.
> +
> +That leaves flags that are per open file and passed between other
> +subsystems without the VFS ever looking at them, e.g., set by a
> +filesystem and tested by io_uring.  None of the above fits those.
> +Bring them up on linux-fsdevel before taking an FMODE_* bit for them.
> +
> +Flags that aren't open flags never go into ``f_flags``.  fcntl(F_GETFL)
                     ^^^ maybe "open(2)" to stress you mean flags of that
syscall?

> +returns ``f_flags`` to userspace, the values of the O_* flags are uapi
> +and differ between architectures, and fcntl(F_SETFL) changes some of
> +the bits.
> +
> +

Otherwise this looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

