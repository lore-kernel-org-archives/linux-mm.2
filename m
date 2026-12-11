Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25B75606A336
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:00:12 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 327746B05D4; Fri, 11 Dec 2026 02:00:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B0F66B05D5; Fri, 11 Dec 2026 02:00:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 19FC56B05D6; Fri, 11 Dec 2026 02:00:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5D7A6B05D4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:00:10 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4716EA869A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:00:10 +0000 (UTC)
X-FDA: 85530802980.26.9917114
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf11.hostedemail.com (Postfix) with ESMTP id 796544000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:00:08 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796972408;
	b=K0J6XSMdCIjMDh+6zOEjW/NCy0VdYKahAY5e+3H4XCxFwTJceN0qDYijTlFqULozgvTaHS
	Cn8dOSFaiTxwFv0FRo9PPoEOh1E9e29Qmw/ljISlOCt2c7HXc7mdr7mFaOwxI9KUtHFZbg
	m5xvQZQmMOVZJebg6vs5h33ouV+LUj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972408;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OqiEYKsFz7qjhzyJtW83cqkhsGHwBpohGHeTacGcUIc=;
	b=LjQwg92A9ODdCfM09HXJRKvJ4JUjCR/XJHJ4DrMMLXRgiZRc5e1tZbHZEoUx//1pV4Oxuy
	kyf5kB4+SLoWuptLh1fkXjjK+Oo23xE7/r8tGb9q6xj8cdYvHwwSeB20OQrn75r56Rjz+1
	DWA48WwRxJD0VCYOtZthf+FzhLbc0tw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B47F868D0E; Fri, 11 Dec 2026 08:00:01 +0100 (CET)
Date: Fri, 11 Dec 2026 08:00:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>, Mike Rapoport <rppt@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>,
	David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/2] xfs: don't retry aligned dio after submitting data
Message-ID: <20261211070000.GB27134@lst.de>
References: <20261210190441.31702-1-mason@kernel.org> <20261210190441.31702-3-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210190441.31702-3-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: bmu93m5p7egeuyxm6jbpgnp8w85ptgwf
X-Rspamd-Queue-Id: 796544000D
X-HE-Tag: 1796972408-978100
X-HE-Meta: U2FsdGVkX19KO4R3ewD7sCNUHRDxRjLM/BwQ0P3qhw20XxubplIutOOFbfq+wgMzkgS7Rl+BBAoIa9yt38BBXi2qmcdXcqi50k66pSChJWExuHEWlaiG4mPACbLlftei3IwV52wJQrW4KhC+MdH2fe1nz/QoZGTzoR7+TMG7J6JFzPS6Zw6wBp0RykSZOjJIOnot5zMg0a6DTIdCojiov+lapncRmJkgTmRCiqVrup8oXEUq+wn1cnJXmibFXJZ2slnoCWC24Qp3HeJ/Tsy3OiOa58WzdyfgstJJWHRml6x2LD2yhLUxA37Fc2xYWwvVbaPy+qBzuwS5rMPKxq5CSfx6Ln8YJyg/oc/RKUdkPpXXwc9iArPeW4qAnEfw/M1dOk88l8E8q/Uzg6f3cSd6md7csYmmbr+YFO9wf0Z79+zy3r8WP0119Gsp/KokOer6Atc0Gqev1b/HKRRWAi7LFv5KAXkNmIqtZ1gTGeCkYCvq1jQCuKSi0vv0sxbSWWWRb/ITNFI8tCHppL+Mkgj/c+ztvG83bnxK0zUUAts/5pW4TEIqW2YEvY1zExfb5ojb6QECfeRmvQDWLx5cJsafc1XovOlrVFu4ngOwXqDPbbw6VTLs04OYuxSV+nnIfSzFCfhfnEBwEAdUkGb7y/KNoBXX0JuybyxYKMOxxBpEu3ZZkHkFac1FvpDy1ACiQ1c63lS9jgMmMkdzhIIAj8/ZxY7DvpCK51EJK27kv9dtk5qVKB5I8HOsBLONY7Toz4bSHBRE8Hvucr71hDNI3gTEID8xbxVOSPiuwc382hrJM/pDqIZ7f7/PFxcQaQeSOWl1dw5nyltHRLuBwKcEC1kPB9Sbi7yO6id8t5Xs+KVoFaDKKr6ZslbGe0WKWtCFURm6LTbW3/oOx1B40pBYB8erzkLetpYmuqlx8arz/rVLnSZI+YQ4v02cOCZfNJbcLmRgcHQkDO0L1D2cpPFcGaB
 iMy0biKV
 Cpx1y4FTzygc18hMWHT/Ui13iv6ov5uhMEvzdHNz0bF72gc52m6CugeE4ZlrWLELQswk4NiMLY0ml4r+MZGZiPfPGWtCeK1NUHPpbJ4lXDt9Bc4zGHccm9nHZAcHurfD08jm8yfUxM/7K2YJosigPtb2dXQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:19:23PM -0500, Chris Mason wrote:
> XFS writes data to the wrong offset if a block-aligned direct write
> hits -EAGAIN part way through.
> 
> xfs_file_dio_write_aligned() returns -EAGAIN if O_APPEND or RLIMIT_FSIZE
> made the write unaligned, so XFS retries a blocking write that fails
> with -EAGAIN. But -EAGAIN can also come from a ublk server, or from GUP
> if the writer is killed while waiting for the mmap_lock:

Same issue with the core GUP code as the last one.   Even if we can't
fix the core GUP code (which I think we really should), iomap needs
to take care of this and not return spurious -EAGAIN with a totally
different meaning to the callers.

> 
>     xfs_file_dio_write()
>       xfs_file_dio_write_aligned()
>         iomap_dio_rw()
>           submits part of the data
>           returns -EAGAIN
>       xfs_file_dio_write_unaligned()  /* iov_iter isn't reverted */
>         iomap_dio_rw()
>           submits the rest at the same ki_pos
> 
> If -EAGAIN comes after all data was submitted, the retry can return 0.
> 
> The fix used here is to treat -EAGAIN as an I/O error if any data was
> submitted.
> 
> Found via code inspection by an LLM, tested with a reproducer written
> by an LLM and also with fstests.
> 
> Fixes: 3779fe1637ab ("xfs: recheck direct write alignment after write checks")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  fs/xfs/xfs_file.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index 1f30aa923d4a4..8a6c7b8f04e0b 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -706,6 +706,7 @@ xfs_file_dio_write_aligned(
>  {
>  	unsigned int		iolock = XFS_IOLOCK_SHARED;
>  	unsigned int		dio_flags = 0;
> +	size_t			count;
>  	ssize_t			ret;
>  
>  	ret = xfs_ilock_iocb_for_write(iocb, &iolock);
> @@ -746,8 +747,18 @@ xfs_file_dio_write_aligned(
>  		dio_flags |= IOMAP_DIO_FSBLOCK_ALIGNED;
>  	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
>  		dio_flags |= IOMAP_DIO_BOUNCE;
> +
> +	count = iov_iter_count(from);
>  	trace_xfs_file_direct_write(iocb, from);
>  	ret = iomap_dio_rw(iocb, from, next, dops, dio_flags, ac, 0);
> +
> +	/*
> +	 * xfs_file_dio_write() starts a blocking write over on -EAGAIN.  That
> +	 * only works if no data has been used yet, so return -EIO otherwise.
> +	 */
> +	if (ret == -EAGAIN && !(iocb->ki_flags & IOCB_NOWAIT) &&
> +	    iov_iter_count(from) != count)
> +		ret = -EIO;
>  out_unlock:
>  	if (iolock)
>  		xfs_iunlock(ip, iolock);
---end quoted text---

