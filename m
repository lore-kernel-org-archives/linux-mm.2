Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22CEA606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iiKEOw5U
Received: by kanga.kvack.org (Postfix)
	id 401966B090D; Thu, 10 Dec 2026 12:57:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D8926B090F; Thu, 10 Dec 2026 12:57:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EDA26B0910; Thu, 10 Dec 2026 12:57:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0FAD56B090D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:57:07 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 85AEEC07FB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:57:06 +0000 (UTC)
X-FDA: 85528829652.02.CD575DF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id AC8FBA0018
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:57:04 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=iiKEOw5U;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925425;
	b=AGZPVPXCYiV7JwcwLdE0MkGBUtKeaIWCg4YH8B0s8joY2h32kUyg66+8YKCtlFInodNNvB
	SG/BOsYpKKXzBJ7EzwUB1+FY/cjnG1ErBgdEaKDEhkm21D1suLpxU743t+q/s4Nt1zY/gx
	fmcLPy8fHIykx0FahhXK6zhkjDU+E2w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925425;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L4vGMixSTX/WECAH41MbDo9yEwavA149wQnqFCgt57s=;
	b=TTzIxhlZXfqOC9Cdf7/fonV8SBOIDCzmqayyFlIwy9FLaRwIxGEkwUOJjZSiyaxTV6SpHo
	yVhnrzAy6ZjqliCjPb5ZPGFy30OIPAC21NbRo921TKi1gtSi2AVxQgKfVLVBATFdPo/AF3
	EVO5VX4tpWwRfEv23trkQKsnaKhdyK8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=iiKEOw5U;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1DA843C1D;
	Thu, 10 Dec 2026 17:57:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DFB1F0092B;
	Thu, 10 Dec 2026 17:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796925423;
	bh=L4vGMixSTX/WECAH41MbDo9yEwavA149wQnqFCgt57s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iiKEOw5Ug23DRlTbnsJDtDB2YA9drotDy8aoPoOVJYd9W/yymt8S2nMNYVOxng15E
	 HmnZI41Qcg6uWPKgBBkFRnkpx0zsHuS1DVMp7q6seVF4nu5Oqalw+70lJVDLqgihPX
	 1Lbk2CfYb/KW3NJSE77jPiSTBfxSLllXIl+zEyAM=
Date: Thu, 10 Dec 2026 09:57:02 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Vernon Yang <vernon2gm@gmail.com>
Cc: david@kernel.org, muchun.song@linux.dev, osalvador@suse.de,
 manfred@colorfullife.com, dave@stgolabs.net, nao.horiguchi@gmail.com,
 hannes@cmpxchg.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Vernon Yang <yanglincheng@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Message-Id: <20261210095702.786fee8469b00edb451c45e6@linux-foundation.org>
In-Reply-To: <20261210150743.613959-1-vernon2gm@gmail.com>
References: <20261210150743.613959-1-vernon2gm@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 87zaarz9ji8prjk946pi5e4axhc5ia3y
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AC8FBA0018
X-HE-Tag: 1796925424-858400
X-HE-Meta: U2FsdGVkX1+mlGAgk1tb0YEBAiApppAGDV9jptPpp+jcaiIU+ollIFkHtDbVasNO9eXSYfotSNPbs0HJqEFMnu32CkbFypOZKAHp8z+/CPB3Xqm9sY0zDttTMAZREJFFx8mJ2i3+uVluwV7Rmj49gKKZHPNBnycrMAYJYxpsmJpWZmKMqVDxN+zoM33HHs3OKKjattG0dM01tkev2VKhUrWNUbS3XF6odkXI05s87lAedDMl/r7JI7qH9D+p6szFl/5wPq3FVfLyBxxknh8nSxfGJtKZMrMYX27KxPzWIqfDCiStLUCN3j4duVM33C/TyURKMXkuTxzuKEHxkkCphIXjBi44RXjrEP49E2haVLFYk3XE4LvTkJrtUek1VXPBU5i+GJkd7i0RHGnoYvkHzzVZHOjangjblHmtOCz/8SYayMdZcVpgDO8tKd1Pf7AGPklKnXwthbruEOe8eBXtTxZ/QbbIT2XKt1d2fuYtU+h3FEMTUV5L8fRK5NPV7ORRWB250KEFoy8oql3IPtm4R+AsSUeswEBcz97oYfSyZAAwArdzA/K52GBFLw94ppaYVIyHhHj/YL5Jg/0vyoFTFGA/jOGYOZGh0we3JMM1asRN5lYgzw9jrpDu3kiAohICpb7S5FG6DGGjMUyhknyOPvzY9scX0T4qQfQw1L7ObgBmUlG7vwXCuf5hs6B3bJstgn+uisMSBUv0Gyz3rjvHUQVfSQVP2eBi3rpyatoiGsM3ch60K7lamQYJ9UMY507EGIR6KUlR+wrjxQoq2cqcarOJEdyfNkxF//MfTBsPR5mqo+5ulgwZEef+mjIOcruEVIhrk/uzezSVAl26IP7QG4IpE4NqsIU6baSDIayaOTqa4FvipyEsH1+xBR7gTiKuhUal1Ar97mRcEvU8hYD5nEJAuboNbu95F2juq4D+UinOu2fMgpwx3mAI3yyN7aGkiU5JqQ0EIMoC3hU5dKQ
 tKxv4RZA
 wnVRH+Yq7S0YCDqfdWxA5Unr6rw33fcjcaOhUkMvuqRynzkqwmCTSuejc8JV+f5YC9FT4xcAjWqXjb8PB+cZqujLI/oieGu8veP9Lw4jT0PtfkkzxtTRzdxL2vru5bANJKrkMLbrRoDqy2675s9CRLOEpF9jIjAPqcBkaIyWHn4hgOCpBCQWk9khoqvNgHHYJwHS31MKuYhN77xMlSBVfs2GszWA5EvraUF5rBxi3G/Cs/PmABYLYDomHPJ6tzhRhZwDsUQHGaL7QLo8cHckhatuND96Xxa7hUTnxKX/0jlS/wr8UfeHKmP4eEfItd9BkSRpdI7HGNV4109KdtR+X9h/pzJpSlQMy72w/HMP86bInioNTNztQ9lpKgEbpk329ejHLEAw+sv8/pz+Npsa+cCM6/A4+AQA2wijN5jY2k3aT0Ejk25jLmTBliSXBSYMc3JEH2m7VQj8vgCEzRmjU4oFZexQYPTCLr7syynF3PwHc6VJ2sj+38LrXaxk8NeLdHnMzB0iLL4XYtL2C0YU5kkU15ZnD9KdKOo6UI8x01r+KhGSHGaBQNl6QACLdwBG2HGTEJOlECEBv0vQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 23:07:43 +0800 Vernon Yang <vernon2gm@gmail.com> wrote:

> From: Vernon Yang <yanglincheng@kylinos.cn>
> 
> Two missing size overflow checks on the SHM_HUGETLB path in newseg()
> allow shmget() to create invalid shared memory segments:
> 
> 1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
>    huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
>    This creates an unattachable segment backed by a 0-byte inode with
>    no reserved hugepages while charging ns->shm_tot.
> 
> 2. hugesize is passed to hugetlb_file_setup() and assigned to signed
>    loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
>    SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
>    succeeds and leaves an inode with a negative i_size.
> 
> So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
> newseg(), returning -EINVAL for both.

lgtm, thanks.  afaict these segments simply can't be attached because
do_mmap() rejects both sizes and creating one needs CAP_IPC_LOCK or
vm.hugetlb_shm_group.  If that's the worst effect then I don't think
this needs -stable.  If there's some worse impact, please tell us and
we'll add that info to the changelog.

Also, a request above LLONG_MAX without SHM_NORESERVE used to fail with
-ENOMEM and now fails with -EINVAL.  I think that's fine - it's what
shmget() without SHM_HUGETLB returns for the same size.


