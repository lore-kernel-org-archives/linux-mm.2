Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69778606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MDNWPqYx
Received: by kanga.kvack.org (Postfix)
	id 8B2EF6B05CE; Mon,  7 Dec 2026 21:54:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88A846B05CF; Mon,  7 Dec 2026 21:54:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C77B6B05D0; Mon,  7 Dec 2026 21:54:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 598916B05CE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:54:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D2AF51C446E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:54:53 +0000 (UTC)
X-FDA: 85519298466.19.5A03EDF
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf12.hostedemail.com (Postfix) with ESMTP id D6DF64000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:54:49 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=MDNWPqYx;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf12.hostedemail.com: domain of joseph.qi@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=joseph.qi@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698491;
	b=OfDTX/PZXqUCnGPByamus16CRGmI1DBje3XZ0bCcnrJ2GKXrwN71C2aNvButCRg2e8Watn
	mkC4HFN2Ui6SDPDaDUWhwotkj3mpiT6IAAenoIEzRzrSaPSCPGwuGKSqM1oXbPL6ZlYz2p
	G+7d/+aRzZezpC44UifJjgfNkBjXi00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698491;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SZqeUxQOPb1xRS5kKy6xgqGQ6vsdvNVDXuXW1R+cTOg=;
	b=Gb2Ihi3kHc4wLNBzYkAwhggY8Z/bux9WFM98zPClVXS3oCM+BTEV5I0Z6iAcIcRq+aE8Dj
	A7UyHVilNZd+Jxj79bk1BuDDeb29tQbUgH6iptdvVZf31eS24yY0IyuVF2mpyLvj7krNJA
	jOJMIDdl7GQ2wKjPMV6stKsuE7z7mzo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=MDNWPqYx;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf12.hostedemail.com: domain of joseph.qi@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=joseph.qi@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796698486; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=SZqeUxQOPb1xRS5kKy6xgqGQ6vsdvNVDXuXW1R+cTOg=;
	b=MDNWPqYxCeWsGuBODMYGjoEqaEgNQ/a2USj2fP6j5+BlklJBhUbqb3bcCkjmm2bBGxwcbexEJVSHWaMOH4n8KEncagFI9Snl2PHuyzf90VbCAQ//Dq2mTjCwccoW4QSRuNgS+HodjOrWKr5gZmG12xCSNwps/5Xa665mYdb/TNU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGejSH-_1796698484;
Received: from 30.221.145.243(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGejSH-_1796698484 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 10:54:45 +0800
Message-ID: <2fb0400e-0b33-4d6c-b117-b8e77574ef59@linux.alibaba.com>
Date: Tue, 8 Dec 2026 10:54:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ocfs2: use kmemdup() for inode block snapshot
To: akafelixab@gmail.com
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 kernel test robot <lkp@intel.com>
References: <20261208-ocfs2-kmemdup-v1-1-fc7319de03f7@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261208-ocfs2-kmemdup-v1-1-fc7319de03f7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D6DF64000F
X-Stat-Signature: kodjk8i4znj8k48c3454s4zk5ukt4dxx
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796698489-107725
X-HE-Meta: U2FsdGVkX1/J0GFryOOjumDUP0AnzXhXtVhq11E/Hwt3Ba4IDlHfyoA5Is3boqTxGtdf3meVbqiOkHARFMkb7ONMTxs1UT4Dxflh+TS3jBmRqsgNXlTaHvBE0uzeuX6z6Kn/84jlqiIm1WZshmopNnmv4GKhOt3BIfEwk0KgRl1M/MjILrMc7QergfwpaB3Mt47WMpAWXIjQYQONE+MWItfVi9gF3jS7ArbIwrgD6M1/3Fxl4QCh3H4Vt0dR4TTZM3o+HK1UXv3idnLGp7NS99jDt28hCw3DyRGAuNE6NvzcMbTW3YkD6FF/jIvI5k6BvWIhHbQ5sCuUZdSQCuVPVMQ5sMo/UNSywYMhRwzJb5jFonSKeQZ49krxd7EgqkWo9cc7Vli3DedmNicBgoMkqx35XI9hGwETB/ejdXTRMbaf0wE3S4Jw2F9ul6iIdl99jnatZ5qT6KIP/P1g9q19B4kVCQQh3ZeY9QTp2m5LLFqsUCrYGERpu3kp8IKgM+MJhoG+M6ZUvAR2Jdcijr5Lcq48Stn8EHcLefeLtSed0nlbDP4d5vzZJBWUnXEwowrhtAHhRlkqbYZtMu3kGFI8A7QJ6bbo9WP9CrsBwuc2xuLIonAO/au0gRBEeLmQy/aH0elRs8hYh7Cd6fTeDKZMiiCWYUW3QVVOZam0YMnXHN+1mHVMXvEhoknQEBNy8y+SiXf0YGEEbVjDBvDy3A2pVVClr1IEPCULFZokQqSU3AjMdDXgYsSI90/p37gZBhj+BKJu4ICCHApQDnsw2fswmZ9p3DnoOLCHxmainW4xJpVgSwak7zaFlCjjAG4Q6+fVZgPlgyLmDLu5cketBJX7hh+UyO0uQzrh2OjrqUhgSglbqb1maI6ScjeheO5cyRBJ1HuATzNENLRJ2WTdf6G1HWpBH4iGGkIGccrXSmDqaR7vp0ACA8HrSukEEI6iRERlWN18RFu5aiL/zrc6Kn4
 J+RL/2uQ
 lyPRwlQUnGEwS85jsXyNwJl93QK9dH2+uLxEyZ7YB1oT4dwCl/I96mODVK7JUfBxKuC568vBN4Z7ABaqXsQJM85es03EFhbjeZvzyzbcTH0ZuDlTVv157zxkuFl+nWWI1TEgv4SbZ1+j/TBaiR7LLLTV4Vp3ab5BOy6V1OkRDdHvZxloHC3qpgs8HIilmkI2hCLkGw2Wfsf3JniwURjWsd2bITNlfhi7YTFaUucTsNYIXxe34Ne674qccdVN8iOGc5Ep+fXx3X3XuW7x4BsfDrx2ry3Y3DMMlBVPP9Ig1ytBIOXaBJdRhSq+33uJIA6DrsdxvE2QygEeM8GC80IRHwu4i5DnGbFET7fwNzO9j+DTi7cUEDvr4+4Ouwa9M+abxj5nU48EnAStZiPxK9lHRbu4UsNsg8pGXz7DTHsqkvD4+jNFGGtveG3T9vlnqi9PUMh8u4sRJjW/9Q0MghZMhlkYJ/ftqbavuUr7PCg5zA7Q6ZSiWte5eR08pYvl/rggpPMzboNWTEtM9o9zG6TnKwGAgPEyiyEKlOPkVp/tM0rqIK1+RG7lCui/LoJRFV0BVdiQ0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This has already been addressed in:
https://lore.kernel.org/ocfs2-devel/20261207110417.733837-1-joseph.qi@linux.alibaba.com/T/#u

Thanks,
Joseph

On 12/8/26 10:42 AM, Felix Huang via B4 Relay wrote:
> From: Felix Huang <akafelixab@gmail.com>
> 
> Replace kmalloc() followed by memcpy() with kmemdup() when snapshotting
> the inode block before filecheck repair.  This simplifies the code
> without changing the allocation flags, copy size, error handling, or
> snapshot lifetime.
> 
> No functional changes intended.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.com/
> Signed-off-by: Felix Huang <akafelixab@gmail.com>
> ---
> Cleanup for a Coccinelle warning reported by the kernel test robot
> against akpm-mm mm-nonmm-unstable (the commit id in the report,
> 6a1a4080bd91, no longer exists after a rebase).  This patch is based on
> the branch as of d69357a7d8dc.
> 
> Build tested with CONFIG_OCFS2_FS=m and =y.
> ---
>  fs/ocfs2/inode.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
> index bf3b30da86d22638721f8cb9db15be57352e367b..e42e0a06e8840e26916388f6409c6ddc5d924175 100644
> --- a/fs/ocfs2/inode.c
> +++ b/fs/ocfs2/inode.c
> @@ -2291,10 +2291,9 @@ static int ocfs2_filecheck_repair_inode_block(struct super_block *sb,
>  	 * taken afterwards would record that stray flip rather than what was
>  	 * read from disk.  A field by field undo would not restore it either.
>  	 */
> -	orig = kmalloc(sb->s_blocksize, GFP_NOFS);
> +	orig = kmemdup(bh->b_data, sb->s_blocksize, GFP_NOFS);
>  	if (!orig)
>  		return -OCFS2_FILECHECK_ERR_FAILED;
> -	memcpy(orig, bh->b_data, sb->s_blocksize);
>  
>  	rc = ocfs2_filecheck_validate_inode_block(sb, bh);
>  	if (!rc)
> 
> ---
> base-commit: d69357a7d8dcf4c815773d1f8c2f300b5dd19c82
> change-id: 20261208-ocfs2-kmemdup-01a8ad7942aa
> 
> Best regards,


