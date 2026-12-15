Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60D3E606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:08:54 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 865166B05B4; Tue, 15 Dec 2026 03:08:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83B336B05B5; Tue, 15 Dec 2026 03:08:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77B656B05B9; Tue, 15 Dec 2026 03:08:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 51F996B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:08:48 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CCFA1120647
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:08:47 +0000 (UTC)
X-FDA: 85545491094.02.A9C94C1
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf17.hostedemail.com (Postfix) with ESMTP id 229124000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:08:45 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=none;
	spf=pass (imf17.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797322126;
	b=hD03xBP3xI+pOGUOJ+h+2JzgNRaBHr+iJG/PuOJLvygaMWLrdlW/wQTqDXyWU/VSRQ288i
	5wWeWdQT7nLUypYPQkA++Q3KOQp5wj+qVQDGmGnnSMpD/TdaIPKhoZ1QLoqvNPjQDnL2tb
	Cu48mZx8YFb/V8rMDR/+lM+guzO0fHw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322126;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2lukJKDOFyI6/N9QtaL/5gleU6iNE4LO/TSQr5WQFao=;
	b=L+rmXsjhPMzXlF4wjDELonqZSD+gyXIIotY8OPsxaoOh3U6REpjFVBCo6Y1wtDTSPK2uf2
	bUtX8yHSVNhzPZq0U5b7Yj2w1pJK61vGpNCEWroyXwgKNrBIgPhGfDKQ6NtWCtKPI7eO49
	LoVb3X4tXOrdtmnXcfgfy87vGzNVCrs=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=none;
	spf=pass (imf17.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7089668D13; Tue, 15 Dec 2026 09:08:42 +0100 (CET)
Date: Tue, 15 Dec 2026 09:08:42 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 1/6] fs: update outdated struct file comments
Message-ID: <20261215080842.GB27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261214-work-fmode-cleanups-v1-1-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-1-5ca8e0129dc6@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Stat-Signature: zyqectybyotggye3iw43tcpybhe4qhja
X-Rspam-User:
X-Rspamd-Queue-Id: 229124000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797322125-560411
X-HE-Meta: U2FsdGVkX19aFEhIGGOO/MvCZmxORLI9+mHwbcrt3wysB6OiLfxLcBUwanJ6hMO2I+4X2YNkA19gUHvMqM4Zmtwrve4e8nJeiqogYp81DqYOehfnfYAUGkwD5X+bNKBH6u5Bde4Wk8XiMea+MYafio5y5RrEHgOoyzo1bOpige3MGOKZhs7kEGR1vmKoMlsITKch29Za/0lF+BlVXajWyVy8Gx0YiNv/mPH8S/xW4bczdrWYzUDSqTDH0IutqCfHNSB3VCxXchd02DOEUKqp+/BTENDl6PXgSA6DBAbnIZrWf2iqDOkWQ7FnMDVFnycn3Mkv3zPr9QmL6hG4m7i3TaKXVCwZFcweNaJQY5SHjOXh+lWBcxpU0d78uHBjxKFYEBGPYMiBFegOstHhTr+qgO56spkheDSrnLElNQYzHWR69rYNYHpN65EzBBsS03ob6x5VgcgCb7Bm3FpV/a23osUxQ9zX+Pcdda8V00KUiTu0oG8bS9dQtbM9r260xK8GfE9KUPrMh1PqyP/HWYYgR6AgMTjKvsJ0HsG7D3mZgGB0PvjTsX0t2ztlZIWlW2WgdL6i8jMAE1F/gx7hsuMaABfdS1pgDApbcdT7UA1PyHWlKfZBjR1kXTHHA2XGzgYzIDsvwMc2p2NRwXIut6qEIp75ecavVlOyyP30Oi8xckcqR67SrPnQHmny2OkPjd/ItBHiEMghOxJdS4PGqPMwEdXpFuQza5fPNW2LqVag4hLsAeLpXBbZ3eMYpit4QR41zTSwXWvmKBYRmbecFneW7z5vMbOmFWT/ZgY2MQ5lcSS5UZZFmF3Wk5U2hj2xoTWavSuXqwn9raVlONfYtsnzKtCxw8nbF5o/nTne4vipCgbs41kEU32LWz0gJQr04kE4Ez+FcTf0SIbkXRjTR/jsEe5Pd+wGTqTOb2prprzwjSWxDAf4mliuT07bGMMACzj+4/DWKCFN8s3eeKemMKN
 sVLk0js7
 yJiP2vwE3XdplXdZSdP9D+cZLpl9wiK2GMr3wND5472xVzwzw1T1zRKYtxrnd5rwtlLW2H0LmJtL3UUYDxGr5qwY++5eMFH9K/SZMM16K6uHXpr0/bmvNA9goMVH2hEUoLr/3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:56:05PM +0100, Christian Brauner wrote:
>  #ifdef CONFIG_SECURITY
>  	void				*f_security;
>  #endif
> -	/* --- cacheline 2 boundary (128 bytes) --- */
>  	errseq_t			f_wb_err;
>  	errseq_t			f_sb_err;
> +	/* --- cacheline 2 boundary (128 bytes) --- */
>  #ifdef CONFIG_EPOLL
>  	struct hlist_head		*f_ep;
>  #endif
> @@ -1296,7 +1298,7 @@ struct file {
>  		freeptr_t		f_freeptr;
>  	};
>  	file_ref_t			f_ref;
> -	/* --- cacheline 3 boundary (192 bytes) --- */
> +	/* --- 176 bytes, 16 bytes left before cacheline 3 (192 bytes) --- */

I don't think these comments are useful at all.  The layout highly
depends on the kernel config.


