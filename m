Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAAAB606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 06:58:13 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 740BC6B05CF; Fri, 11 Dec 2026 01:58:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F1A66B05D2; Fri, 11 Dec 2026 01:58:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62E636B05D3; Fri, 11 Dec 2026 01:58:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3F3786B05CF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:58:11 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 85E1AA09D9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:58:11 +0000 (UTC)
X-FDA: 85530797982.20.945DF26
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf31.hostedemail.com (Postfix) with ESMTP id A7EA720005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:58:09 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf31.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796972290;
	b=lVagB9baSILMYdjHhuUJC7pb0/PNYK3trCsOV+/QK0UYwqz+rIVs7wbCWl/cgIqsba0EUa
	ye8zIy3r+ofbkKNDL0U8JCHNBu1zDCQ4Sgg7nMi1vSaw0DfoehwiySnVjlSMR+C3rXdwqQ
	4+ajtkAYQxKqUP7pdpDks8lViSLKz+E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972290;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PDS+BDAvVONwN1iOzvMFpy0ia/7w1KnwT1YtmIKVcDQ=;
	b=xINjw5j/9LhHrIa1x8Sytrxh5nsu7MYtCTK2N1qtyC/21H76tkNHOc3nL2FqUoIlo3UZqr
	mB2Gt7kflRwHIyIoHfBpLQMAd3PmRo1oNzShzjnXq99a6fXUCdqreyzv39AKlTYxyzYLqs
	5yFA7DDx1LcWsJ2k45ZT9fbs7jC+Pc8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf31.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 212BC68BEB; Fri, 11 Dec 2026 07:58:04 +0100 (CET)
Date: Fri, 11 Dec 2026 07:58:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>, Mike Rapoport <rppt@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>,
	David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Message-ID: <20261211065803.GA27134@lst.de>
References: <20261210190441.31702-1-mason@kernel.org> <20261210190441.31702-2-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210190441.31702-2-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qegbm1qq88ydmurwnw1kuf58hkbk8w3w
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A7EA720005
X-HE-Tag: 1796972289-490049
X-HE-Meta: U2FsdGVkX18Rsx0m7JwVAid5aVYv9LzWJiqtVd5zVpP2aZU2PSCcVoE57HE5VGiHWW/zYwdGLvmwJs70XGyVoAJxLLeHQrXFWwMxqMmGhq57sjDxAT8cbMq3y9dOmGuo8SyaBFbS080Bays0aOLPnB5wO3T5xS0u+CNnfbfmL4nAv7YNGvt0ocDfxPLikZHmAemql8WYFgqSv5+fbJK/kOLk4KhZzGmqTDo3rKej/TLgFQtWN21v48Ki9LXKfCw65KzANslwXn5cy2f5VLIaGExH84OKqm97P6uasaAoqZ34QOnBw9ADERDjG0a21DLNFnuzI7HNro8xiE8KtV+EgQVaQNqcHAr1797Azv+HTJJs7JV8kWjY2hYsVIF3YGSZShtv8Msi+/qrrU35weHGFMcPPo6r3pPwttVdt2mE3tqPz39mOeCnnr/WGDBPJHm7tTMQisvGSeDMbqRCYB4y0d+/DvL3f9myhZOKRU619FgGG3n1k1NmAltLoeYlY3QYMzRHxazhNzSdyrZ3bjX9ThTR+iG0dqxEPAplpXCSzigrDWAS8S2uF06Az1CY8KeNsIhaHHz9AfvEEM3vsCEwxE0per9rvSi0WjDeWBG7xzC97Jt624LK9PqdHdDc2NEXAvGBno7U04mfzTF/EpGy4SY6sB8dSQxJLfZGMsZkckrA7aMBHjZ/50jgYweh2QHjyNCi7eeRukr9zcX+NJdFwrjVVArThbsZ9YWR+C4HNVkCrIZo/599CUdJrLt4ooRgJD8IM2/o2OksVRLGtEisysm+Of4tXn9mJlCATDJuLXqvoKEl9E/qgOZSAQMv4iQvxoCPPPn93YyFKmqcFbU5cExvXuqJjL6B2iseEc4uF9iIhhvN/L5OWfY3uTWCj0Dyz9tKwmzzWU/uK6WXacVU5Ok/l8M/wM6PZkNPsHEqhQ26uLCNCCsG4ZeUi25DpkQpAIOoe7jw0lzeuRwYyCF
 pThMUfXD
 ci6s2gI9gqmpgr9LXjLSbtIo5arg+cKMUGiQB8sxmPDXoAn1FpgIjBrcs4IX31VD8BZ1ARhifCOvF/GQ0TwiOVFSsXMdFtDlokJvarLPT5Jj9qydfq5823GiJgjRLdPFR/s/0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f7e474161c224..1f30aa923d4a4 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -920,19 +920,31 @@ xfs_file_dio_write_unaligned(
>  	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
>  		flags |= IOMAP_DIO_BOUNCE;
>  
> +	/* xfs_file_write_checks() can shorten the write. */
> +	count = iov_iter_count(from);
> +
>  	trace_xfs_file_direct_write(iocb, from);
>  	ret = iomap_dio_rw(iocb, from, xfs_direct_write_iomap_next,
>  			   &xfs_dio_write_ops, flags, NULL, 0);
>  
>  	/*
>  	 * Retry unaligned I/O with exclusive blocking semantics if the DIO
> -	 * layer rejected it for mapping or locking reasons. If we are doing
> +	 * layer rejected it for mapping or locking reasons.  It only rejects
> +	 * IOMAP_DIO_OVERWRITE_ONLY I/O, and that can only start over if it has
> +	 * not used any data yet.
> +	 *
> +	 * Any other -EAGAIN is an error.  For example, GUP can return it if the
> +	 * task is being killed.  Return -EIO instead, because io_uring can
> +	 * repeat a write for as long as it gets -EAGAIN.  If we are doing
>  	 * nonblocking user I/O, propagate the error.

The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
but gup randomly returning -EGAIN and propagating it up looks like
a real problem.  A killed task should not cause -EAGAIN and this probably
create problems for tons of callers.

Can we please revisit that design decision in the core gup code?

AFAICS the real issue here is:

b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")

not that commit touches the unaligned xfs direct I/O code.

