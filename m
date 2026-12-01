Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E547606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=o1+cpIoJ
Received: by kanga.kvack.org (Postfix)
	id ADE526B05D9; Tue,  1 Dec 2026 09:37:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A90166B05DA; Tue,  1 Dec 2026 09:37:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97E5C6B05DB; Tue,  1 Dec 2026 09:37:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 72C516B05D9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:37:02 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 10DF61A0DE8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:37:02 +0000 (UTC)
X-FDA: 85495666284.27.70D2DF2
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf17.hostedemail.com (Postfix) with ESMTP id 05CBC4000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:36:59 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=o1+cpIoJ;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf17.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135820;
	b=V/PRwwJRKgWedp00IAj4FmpAnWbpifDoMCD6aXhzKrLtrpOghWmd/xOpk8Sa60uZYRr5Lh
	TWJP4FfnanhKyDeGiGVyN7RGxdquVXgyQ8BTUfXR+15pBMwvkTcEY/SPFDBuMbzityQv1t
	VqFzsX5nAPG7mLkgWznNYhjhILuyDFo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135820;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tLuiuFZQoq6aVhLMw55TFoQp6D4RCmabi9q/3Ik0Nyg=;
	b=LAVLq/oDNEGls4WGi2DxgTyqxmZ3YiHXZqqfumASaWTkVbejVMZr1G6Z636d0n944omCLg
	qfTsZ7fcoqLV7FnZLVGSMJsxpUWbA512L2F0+G4uSTbopGAbZLDW8fBMk3nljyH5a7Wb/H
	P+ieIoAkadCvh6wDgIFTfc2eEWIu0RI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=o1+cpIoJ;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf17.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=tLuiuFZQoq6aVhLMw55TFoQp6D4RCmabi9q/3Ik0Nyg=; t=1796135819; x=2111495819; 
	b=o1+cpIoJRNVj1l9PRRjO7eC8DmpYKziTu6GKNqkkKiTxJucs7F4KIyBr9xetyj8t0zOCBc8OD0l
	YdbDf0VKdx43mZ9gmKUubFlQfuot1/rw6iclwGoz9n+D58p2ifDJ0q2o/FpD35GK5iRmUNlq+H9kA
	9L6Fr6P60wp4Ju+rWlzf+fI08EfZIrPIF3wW+epcckJGx892dzKbuxMl0ENUV9Htpcy0J40i7J4dS
	xQCSS4tR+TfhU6wgGYJXgAFcNDsHUwrlgmNMli0amekDqHyJ2Iitk1rpGvYMAXbm/TXF4OORpYGrB
	4SheqyL4iLWzpJJQc+sFGQyzlCvpLVOM0znQ==;
Received: from [177.172.123.95] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1xYOyY-00000000h0u-0YdK;
	Tue, 01 Dec 2026 15:36:58 +0100
Message-ID: <c10affd6-2006-4f9b-a699-8e8c03eb5d63@igalia.com>
Date: Tue, 1 Dec 2026 11:37:06 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] shmem: do not inherit FS_CASEFOLD_FL onto
 non-directories
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org,
 baolin.wang@linux.alibaba.com, krisman@suse.de,
 linux-fsdevel@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>,
 hughd@google.com, david@kernel.org, Christian Brauner <brauner@kernel.org>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
 <20261123051629.2547645-2-cui.tao@linux.dev>
Content-Language: en-US
From: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
In-Reply-To: <20261123051629.2547645-2-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eemb1xqwonbqpbkg5p5yzewsrm5mw4e5
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 05CBC4000A
X-HE-Tag: 1796135819-590189
X-HE-Meta: U2FsdGVkX1/7HMW3pUnUkQHzwrhu4qop41l4Gvk6crEORKRL27sddrtClvKnAv4v0jVeRz/UG0N24PNf9CqVNEMgpmIrsI0no1iGjNbMnv9jZNtp05N88w3HDn9Fr95wcyOPkC0GkyUf2cB83nbFMrNQkFYVhWwd91snxcjW1UVA84q63Lns84NcpS0F+naeIzAK23RCBgN9q5VtDsj5+oSttWgWVwufBnMsfCFFJzynFCb3XsIlUbWqaeRHK+plmOCSZdnpHwUA6lMgkVHSU08T6WAC/ywmxA5Q2vra9kC2OIdS2C/D86ZziY0Gku/dBfmhX7l/jo1l3z3KgiWel2s4i0pXefymN1/DCC7c5gGS5SWU+myytq00y1+1Rgy/aAFXpMBr6eIvMi7yGusGn/XAN1qp03xh/QRFdI/Sm5FSFQLbbk1IW+Lvr3pu70rhyRyUxHQ/fpAK8O7SCFiY3LseeWWv2xwum00qHGVSPhMfybh31cky1DBpRXjT+2oxqgx8PmiE0d9YIanHhcZ2NmeBN5ee7+r8/msa90/pEYmK9kfhpVETbxmdTMmkl+iillNp0noqU4M8vKCdWGZFrWOhhP7+D/wVSLExGsr0hiokaxXx9p4HFNc0lP9mJ6LYL4BR+t9nxjhei6ZwIBYBwm5OMHPeJWxxc2ZwE9HqQmKFEXcVz+VYm+QHMSdSmUoOFkCnrELsRqvFZfbCKeyyfKrf+1lCNEUqiz1Kkb5qj4JGJaNasocvedgTyEU2O4rzii8WFEwPKX7vki7YdkFxD0qX0yDhnXiQrTDPQ7Q00pFqtsJUR5WC6YIV08T3oV0tX/FW7n8ZGkvvMieJ4l8G2YILZDRW5hKYFEux547za9QWfZgzDiOQAABK/b1Al+OeLVM9IeiorlHYk/JzhaBOfwk+ZgRKwCJR5Xkkc3/HpkipdfdWT9dol1azXs1xDhczRXglNUt4sxOFzAYyTF9
 RDmXWYPd
 YxlDbRbkBaFXOERGNBTCncVb01EGhBQbvmc3TiSfVrJRS3BIaTN3c4KWMdOn4lgW3crEV2T+BANa+pngI9a7AYqOiI0NwopgaC2AmHLc4vEWcIDTNwrxIphtG2PD/6PPJJs5Od/JK1yARVVfbACnXjsn1sNE4xVJCAuDUP4m82rXWDSOn1J/PoJP9WlfHca7q6fuyoa+rpnuFpTpbejArU+8dGVlnVHKD01HJcywqYbu+XQT2JWNtaGTvG+YJ6lAfxZkCAKFfkwqIkmnlzPqzb0bWWt3Z1LwgkP6rRN8w579uR5/f9LzEAqpgTUgZuh8V4pmziOpRXBKJYNaWtTnLpoDYYVgpW0Ys9eONqxKIP+u6YY8A1HpmxeRQ73LSA0QTZq0DrHBbGSJby3L0fOFj5xhqXKjs3QCmjCWEr0eRV2k/47DZYJr2XJz1bvPH/6swQqmEzLVqWrVQfa32n7b/NQyxH8u5aZAMBE9UHQcg+NNkHj3phEwGt3x5jcaQePKxO+knHKqbZAHhaMk5h06U8P94mZ+hEvWr8nvspVPgcJ4CDwPo2zo7hH0WNWLP49H03C5R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Em 23/11/2026 02:16, Tao Cui escreveu:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> __shmem_get_inode() copies the parent's SHMEM_FL_INHERITED flags,
> which include FS_CASEFOLD_FL, onto every new inode and ignores the
> -ENOTDIR that shmem_set_inode_flags() returns for non-directories.
> A regular file created in a casefold directory therefore reports a
> phantom F flag via FS_IOC_GETFLAGS, and chattr, which writes the
> full reported set back, then fails with ENOTDIR on every flag
> change while dropping NOATIME/NODUMP from the same request.
> 
> ext4 and f2fs mask inherited flags by file type; mask
> FS_CASEFOLD_FL for non-directory inodes here too.
> 
> Fixes: 5cd9aecbc72c ("tmpfs: Add flag FS_CASEFOLD_FL support for tmpfs dirs")
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>

Reviewed-by: André Almeida <andrealmeid@igalia.com>

> ---
>   mm/shmem.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/mm/shmem.c b/mm/shmem.c
> index 1ecda28178e3..46e30b1f5ab8 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -3321,6 +3321,13 @@ static struct inode *__shmem_get_inode(const struct mnt_idmap *idmap,
>   	info->i_crtime = inode_get_mtime(inode);
>   	info->fsflags = (dir == NULL) ? 0 :
>   		SHMEM_I(dir)->fsflags & SHMEM_FL_INHERITED;
> +	/*
> +	 * FS_CASEFOLD_FL is directory-only; mask it for non-directories
> +	 * like ext4_mask_flags()/f2fs_mask_flags() do, or the
> +	 * shmem_set_inode_flags() call below fails with -ENOTDIR.
> +	 */
I agree with Baolin that this comment could be shorter.

