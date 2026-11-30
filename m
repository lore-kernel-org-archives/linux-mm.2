Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4520C606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 06:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBDctZeW
Received: by kanga.kvack.org (Postfix)
	id 6AE716B05B0; Mon, 30 Nov 2026 01:56:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65EFB6B05B1; Mon, 30 Nov 2026 01:56:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59BA76B05B4; Mon, 30 Nov 2026 01:56:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2D57F6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:56:12 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1927E12014E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:56:11 +0000 (UTC)
X-FDA: 85490876142.13.928537F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8229E10000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:56:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iBDctZeW;
	spf=pass (imf14.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796021769;
	b=rvSht4CWljnri5rSkL+v+fMQHxhqCvSsf1lVmaisErlKhqanbbsQfUjIKfpHypuzSdmrsF
	+6iqNinDno7OV8c28AEwhR094EuL064DkDqCi+M0soiigbU06arh0HXTb1U5Bq+vJMcWBy
	wSPrXK/UFmFd4TFtSA6a1ZSmjaMkfaE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796021769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0j217IwFUFotmT/CA4XxIx+FQFLCx8YeCgYRZcYAggo=;
	b=HSR82kue0Fphb82FQviF8YWfe7zyOwkNRGgoSp8WpNLcTUoZL7lD65BwkPx/+F6yWw4b1X
	96KDFcBwzifck9orbjrDDIzxbeJEZcIGMBGm2QrxEg/mYdn3swwhdfFAPi6iWJM7YgkSvd
	0k/dtKrE9iaRxP+6scRLqQqKhAdn+U8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iBDctZeW;
	spf=pass (imf14.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4693960D4D;
	Mon, 30 Nov 2026 06:56:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7931F00897;
	Mon, 30 Nov 2026 06:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796021768;
	bh=0j217IwFUFotmT/CA4XxIx+FQFLCx8YeCgYRZcYAggo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iBDctZeWIa7y53xSPpParl1oxGM8FrSB5B44Uy17kwx6yW6E1Yg4k8SpEuS7gy5DI
	 CUJmIKl+8BwQgLhqmBam9U/6tnSjm7zd5+brSzyQfDZIAkj2LkuSSubEejA3phQLRh
	 n01T1AXDCS7pu7bJtt7859R4DXB1XY0gqFqM2HyT7eCPiWAbPh0/tamNFC33yYI8hs
	 DSshUYXJLvQgZ888CGKqk8vCGVusOXm4cDNSGBu/Kp4/CJTuOkLijotwDIuVjbfPQf
	 wYyXYdJbMTDkRh70zCPDbV94RdToom0TOc27W0m00SUaUWp4SDaCXlZq2RbbrtC9RQ
	 jMk6iTXS8W4bg==
Date: Mon, 30 Nov 2026 08:56:02 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 RESEND] mm/secretmem: Keep locked memory accounting
 until inode eviction
Message-ID: <aw0eAjsIRpOweF2z@kernel.org>
References: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8229E10000F
X-Stat-Signature: 63jizzh7tdyry35prs78is1g9cin81it
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796021769-549365
X-HE-Meta: U2FsdGVkX1+BenRRYzzC5CG67gP+BS1h9bhvSE1QUS/sW4GokEgkKX3O50ytxgzFyJhqaNVtza5L8YZY/vRebf8GfI+SpEXxP9DviJv3FoBUgQvpvejcuqIhAWEx+pqJx4VYGQB35t0F2cRilrWkqQeorucz2OEcUeybCDzNrfC7aajS22m0YH1deLAdGHvP81UZ0z2YmuH7/pTSEc2bS7awCGr/exptL+z711V/nZHH8vaBneaiOfM0Ly2DKFq2Xoh8q4eYq5EeYo5Z8FvmqJ/ExcAvmYtk6tNFW3WXPqYWggqxkCx/X9Dc1XmWivq9roY/00XSOaC9od/FviZMfP8TOBViV+Sy+Wx2KYGfUQeEJMeLFBx3zVIiVIDCB40X74djNtQjqIfEs/RusXZRO0pWobRUcwGfQJQdre4dqofu4PToY/n0Opd1XqDu5jCsWn//RAep082z8JEv7HFx8ornZ6eP6gEyIr2b7k5emF6jfH2hDDr3rKIqv1uxfekBeVKIldbKwgVOsyBOnYZHgc7QqZ9tByvuijT7FnDiQY6syO3cpxdg56L6iMnelMNKwwExyCSsrEDOcx9NXeJ7VHOEqlqHnmu0Lqma3R4WTxIJ5ch/8wmzZbjdnndZJW3Js2WZfsjf0M6g+oyDaoA7sGL29E/77mt5Yd4Ko5weSk8ggJWGhSgAjowEQQRDRtzkh9HkorC3lIlrrUDAW76N+ryxSrfvD6ndHgTuW/ct1XoRBtO41x1urCuOaPoGbyHKEUtrc3B1t5ERWq8AcndcmCnboNWHCdEvjBgrBcLNlGE8ass7WSaYBRUeIleORFHYcijz5JE0UkcKAIbQBoMUsc1++nfgSYKMqjwCi9aqpM4lqbgh68BKhH6VeTU1vLQQ4m0UN9V0XX6Kwmou3lwLBbIPveViH5z1LK2EiCjFbTIcP8WXR/QtU+kmTP/SzLCLwZaiWERCFpWNGsOKzX/
 3KlCTRfe
 UCkaC/8Wu1Pg/Esu8koyyjt22PRJRlFCCukFLEy+JiGzC19vtOU0MgDI5OIBD2HzmlFafiigQlD9PXNGlpkOfFPnstSm/dtJQfztIWdkZj3JsUxP1o1o9O61EYq48jqhHcIZ+C0XCjWPmv+dsW8O04276Z1y8x2O6shvf6xHz9Qqsyr+GcCsphe0pLVLy7R8Axag1SUjwQrnih9rvcPX05IsXDtoj+LhxZi2AKp1epxl1ZGMLmYlxjS1LMQC6y8zcjOc+t12KgcBQfoKP7aohwjuuatbIcgscqW4GugOsVeJm+FDByrYqmoACgKpu/ZtsJUu9AM5Pp8J2CcY3NdoTRq7MUpNvvYPZGIZKwJmJ+VWu8lYe4dI4cUFyXH+XtLOQT2/TChD7/E+Wj34d4p54F7n9qZRDvdmgz3k/N3IO90E86TG1bgdtO35hAcoX7MvaCtUF7rYVgcLJ1ZtWZZJva5QC/ExiqlULUdRE0FF+wVa97WmX9KyHoYxVnNpjJKRKq3FsA+kHIA1JW44=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:20:21PM +0900, Baek Kyu, Kim wrote:
> A secretmem inode can outlive its original file. An O_PATH descriptor
> opened through /proc/self/fd keeps the inode and its unevictable folios
> alive after the mapping and original descriptor are closed. The file
> release path nevertheless drops the locked-memory charge, allowing the
> same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.
> 
> Move private-state and locked-memory accounting cleanup to inode eviction,
> after truncating the page cache. Keep secretmem_users active over the same
> lifetime so the hibernation guard covers retained secret pages.
> 
> Initialize private state after creating the secure inode. The filesystem
> root and an inode evicted before state attachment have no private state,
> so skip private cleanup in those cases. Once state is attached, iput()
> handles file-creation failures and releases the user reference on eviction.
> 
> Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
> Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>

Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>  mm/secretmem.c | 30 +++++++++++++++++-------------
>  1 file changed, 17 insertions(+), 13 deletions(-)

-- 
Sincerely yours,
Mike.

