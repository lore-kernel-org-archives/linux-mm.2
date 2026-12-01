Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EDE6606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b/oOydx1
Received: by kanga.kvack.org (Postfix)
	id 160F36B00EF; Tue,  1 Dec 2026 01:09:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1120E6B05B1; Tue,  1 Dec 2026 01:09:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0272D6B05B2; Tue,  1 Dec 2026 01:09:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7DDD66B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:09:31 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EE393120D7B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:09:30 +0000 (UTC)
X-FDA: 85494387300.20.BD6AF53
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	by imf28.hostedemail.com (Postfix) with ESMTP id ED506C000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:09:27 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="b/oOydx1";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf28.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796105369;
	b=wBUDpZzQvIcyRr8EpcVrJ/5pR+7McR92LLeJhoOxWnjtV9L2Z5a69r1eoHHHveqFttc0WL
	Eok4sQ1VNGBBxOlLcPDczKOB9PbWGVDKpPuzXGKFd48n/S7sfWssivE65QgnCSPZqZuAw5
	hcT2jVRss6XGrK31S1OR11uYuIv9PYM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796105369;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hed9Klg5bi/24/98PM+CUDr+oGCjn44DqJ70Q831Dr0=;
	b=ybtOK//2IBmWqID6e930cP++VDus2i+y5tfhvxD06Hjta69lo1KhjStszHlR6n1hOaXqCs
	UOua8b2qMw8Y19XbM4OjTWc8seUrLdttsgmZSgF6ySOIR7bLwYIzNrk5FITxnyktxUZf9V
	0SfZ8NUTcwRlmxBjvcyonhAhZ49YeEU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="b/oOydx1";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf28.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796105364; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Hed9Klg5bi/24/98PM+CUDr+oGCjn44DqJ70Q831Dr0=;
	b=b/oOydx11pIaoyxl9Ru8N5MaDIjDn/ZFSxz2W8HX5icHj7QLRnrvL/xw3sWW+OeEIIEE9q2zhmeaiqjs7k38YbIh48jVBFwkaGuMaFjxUDsHs8UCPOkFfrzjMj0DzZEZccsCIPzOOkcs5TXl2u8RJ/ERd4+/6u6GLvcYr1QgJwQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XFugUho_1796105362;
Received: from 30.74.144.135(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFugUho_1796105362 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 14:09:23 +0800
Message-ID: <e93cc765-8194-4b5f-848e-738ff935b17e@linux.alibaba.com>
Date: Tue, 1 Dec 2026 14:09:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] shmem: do not inherit FS_CASEFOLD_FL onto
 non-directories
To: Tao Cui <cui.tao@linux.dev>, hughd@google.com, david@kernel.org,
 akpm@linux-foundation.org
Cc: linux-mm@kvack.org, andrealmeid@igalia.com, krisman@suse.de,
 linux-fsdevel@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
 <20261123051629.2547645-2-cui.tao@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261123051629.2547645-2-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: ED506C000F
X-Stat-Signature: fgmedzxztzgeqt4maoss8yf5qgha868k
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796105367-476168
X-HE-Meta: U2FsdGVkX1+R1ib/+iVt6enQDix3ugqIp8M0cCjZe/jTOzns/bU5x9WgLcJO3FVGAwOMuhUHgfGckp/eZpRCxGzf5SjABR1m29432MkwAmh4qzoXBheuYjoMxN5Uc4dPYSwSRXSG+Tchqep4N+qhcAgymfozCHVxhrOed3SV3ij0pDXniwEFHoSsG5N3aIE/41HjZibAZWorZtzgBbyJf/5hGBnvFG8+PwqYcdl60NccFHjBZiLKRWzgcKOKQKZOKgCumW4DF3dG2az+c0z0mtIj/yZnjRydNSsevV/ragQ+b6Bbe5b2NzQbiQXEH8kLYyCL7myXcutODFAeLGBUl18XmJjGCW06wOnEGaNoIse1g+0Iy4GtyNJtrN47GBIm+OgvxR5lyrVml0PXAsa3iFW8H9Vg9gMmZb5dsMy9RWHtifeGHZ60+r2fV1dlxm/VwicUma4Fpz5yDoLo3JUGYvF3nexBTSJCpsNebIkQihLvDJ8kil6QQCzNcYxNZ8iy9MnAEux4/ZPINz0Dy8JnX2f592g7mx+WUTw97AxecHHTlF2A3TciQl+Clna8XcGuUrboxfiUZF66ww7JStdLByYNu2KhfBsVgPbim7KDYJuSItKlm1Q8/D7jgjw3oqmi3GB9gsIhn+k2ru3o8Cxs7r82mBs9FoCWn+yIffBzP+fb7UTdDnGp5wVQ4JtqzV8izJyHu+mCOSFiXTNO6zo+l3uj1FyNeWs7fJgrEGTlh/GmFkrcdpCSZtEU8X481zwQCnHku5IHBbFVbE9bd0YwwmISZiLnpJUyXT67MIAVuyzOcgbGhUNNxqqBwENA3/BmunaGWDUD8IsZNLQxVoUdHUJMaWcQ674+scFcnOfD+mVdjeqwzixqA6q4AQUogresQiVRm95YWs4nZyWl+0l9mjx68RWZbCgqsfQFgOWS7fhWH47N2s84mcclG9//y6+BtDNJHbD8z3g4r1JMXJH
 GbP0I5/7
 /ilb9HAm3Ka+2DIYU+fYN/cPZBngtEjPhJN1ynVXnw0c3XN5vgB5GvzmPtBbesWugDJ74AVWUgiJipnfyAxAedD4R8MjkfvJmapWIaqBvbCEMCpSy+UshPNhZYkxpxDFMk14WQxuvyELrc03Kp5zeHtM+oN8pcDH5lTkbhypY0xXZeSosg5/ctjFHwvbY1CGMgLdBQun5xOAAI6cscg2E1dtantJ9E27chg3g/1mIFD12iVhYM1Fvr7wXqGj+liSDnehkl//XFJME+ZCYWYbnDuFdFYL7z9xVTTXifeMQ3Ic4agTiaBH1bk7WTuWoQt8L1ORR+G8JnApIXq1/FWKOy8NwdVdQ66FT8Jm/9jGER51baXcTsmks1MA/EiRLLsfXCW5XpZFoAHtTA/Om88QreXtBXwDDlqatxASbLHO7Iv/tNC5QBa07tZRdD/xrvy67xH1SXrovL8x5JQQA7s/Dokez3zlVFlzJlgsfnvkAG9bnyF/nGu1UN0mJxGL6pS9rcj5L63+VI0NBMgcCIINZb/MqknM00WkGViUXSS9C0hwhpFhNUaQSJltmJFq1vulmhQtX7ggnCR1jKdw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/23/26 1:16 PM, Tao Cui wrote:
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
> ---

Changes look good to me with one nit.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba>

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

The comment seems verbose and can be simplified as

/* Only directories inherit the casefold flag. */

?

