Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEE85606A68E
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 02:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jn5Xcfav
Received: by kanga.kvack.org (Postfix)
	id 03B096B05B0; Thu, 24 Dec 2026 21:27:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2CE46B05B2; Thu, 24 Dec 2026 21:26:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E43356B05B3; Thu, 24 Dec 2026 21:26:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C4D566B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 21:26:59 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2233540C6D
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:26:59 +0000 (UTC)
X-FDA: 85580917758.27.DEC1EDE
Received: from out-30.mta0.migadu.com (out-30.mta0.migadu.com [91.218.175.30])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0C2AB180006
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:26:56 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Jn5Xcfav;
	spf=pass (imf24.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.30 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798165617;
	b=IKi2b/MTylSjnDJGDH0CL98uTRrzYDS2652LKOkK3KhRcHOMlu3bjUq2LypR/Be/e9zUcN
	OU47ZHlyhlT7tYMJtYw/Z1UGcXve4N6Nn1k9QmOMLPRuqwC94EJHLc2Bn6h6gBYxzjb9DF
	H34eCK1M0rYEq8NCpq8M9AceB6qtfZI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798165617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xn0n4BZbehI+YERr43kp1REN0PsICt5RnkxnjdiB8r0=;
	b=HOqwtjzmoui8sTNa4/eX9cHjLxPRP0dn0nXgCjGfPaivvsgSI0vjx0mYuJ4HnwG95vBQRJ
	qxOW62Q8ibz2GKTSZ3HS8U5qlDP2W+FreKnuFHdJYV0nsSY1T9pnuWLmXE6KKaxizlDSor
	HkEzAB6QLltHCjH8GVa6JjvyZV6As/E=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Jn5Xcfav;
	spf=pass (imf24.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.30 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=E0LsBnmKwPH5Jy3PGKPlAabNhWEom4eS/2sPs8vvLq0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798165615; v=1; x=1798770415;
 b=Jn5XcfavdXGOSDBjsGeMjg9/Og0Y7/czE9W8n2MFNe15wOSdUjpNgLIA9hMNJ9M59PhmRxXK
 lBamHwPpfK1ZePX2Pzicw7jyXBpIp34iGZ/sDdZA5zc0FmfOgwSfsl2E0cjh89kUrhWVs3vl4cO
 4VYQ2g5yr06fo1Jog1nIChbg=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 6de97f0624a1d8cd;
	Fri, 25 Dec 2026 02:26:55 +0000
X-Mizu-Trace-ID: 6de97f0624a1d8cd
X-Migadu-Flow: FLOW_OUT
Date: Fri, 25 Dec 2026 10:26:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, pratyush@kernel.org
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Message-ID: <ay3UZn6kCuMpu5o8@fedora>
References: <20261222195745.1699770-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0C2AB180006
X-Rspam-User:
X-Stat-Signature: o7spjwi1jh8gdyp634y74n58oftbpft3
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798165616-135533
X-HE-Meta: U2FsdGVkX184GkjpM4MpTS4zvbHKaBVJavuQiXaCqlB9QYpEvmw4T2Kjryy5wTeOhiuTqVMLoLNOck6eW8ZUyEl9hGY3fN34/Ot7yvOAYXGwxkgMCf5x4jIg9n5FF/Wt7YDsfRinaKNhwiO0lwN0s5xe0YRimK3GWg2w2Bz92zadvAT3RlFZ0TkplPW0GkT0X1sJZv+PZVYf1X/S2V9tY9KT6mZWGT2xvsyq2mhZwGRoGdKRRP98gq2mBERG66cNvGYt7v6nuFxVQ1/L4z0HlQodRMZFy1W7z+9ZRoIDKG3xiwkJem2+wKWzU23qpz+xeUMNfrc3AfZc4CTfy7n3KETn1pjHd6eNR3rMrT3qzBuVugyUFcht/YwlbFEe8p/pwAGFeNoi90Q1CAs1kyZ33BujfiNhZJKZLm4CpdJmqtXtFS0jJ/3QjtKs80NEsIfHXtO1IbL28IOBqz+eBSCOPg97R1kDYNoOssTKfgbZMEHMxznjpXCqHPaemG0KaHHZAop3MpW/0VVl0E6FRT5LF2YmlqyWeWEpdWDLC49qPju0gjCiG34OyH4bqeEJ5yyn0P8T2QnQw91cb4fi/lVEtvzjvoZYzmgJNJJi5j74hYXRSu0XdRs/bEodBiyIt8czQ/Vrs2TPT0TKpn6ZtNCEnL8ychOGo83nE64eViDWWT59KEcceSqP7NXVt0njTu6yRyTodvpDMq4wz83VAOra3GIXy93HySxXAV/EtTn8U312+pZ1T2I8j/ot3d3lI5DMMFtMSog8+fKrrTXQ6EC/E/EtTC6vdzi2GEAMISHHv41f+D9TpZDJpz6f9SohOZh/v1Xw7+LXbrwqyJY3TJz+g/ajM6GVK/KJWGoOQejVV62sgUDF9kkplNkOpP2YXHeBDTYL6MK3hQstCkLwWgxOX4kul4lYDaijdd//7jjbfUmXrBJILHDn0rai2uOw0d/fQVU+2mNLu7mcHRYO3cq
 PNSEljsd
 jCXibFL1DnLgTjUOOBmGO6x/jby0LQZxXL1MWyP68RqnoNLq5I5B6fVC9xz9z+DBLc4Fom5wYtTERhS+EnGUyjjM66dgE96AoOMazVIF96z37GjvNTG214katugpxcvciotpoHZs2+lakviTk5EdF7bwWFMV42D4p6fKvf/ADuK8NGLi3JT0fJxESSKyiCyDiXs3DJXH1d6RH/t69QCC2Q7K1eDMV80QFrY/rwemNethfSM2Be5p157rIiXK9K5JpObhwC4OwLZqUJohoxZO1BNVqGZdok0V/vps1yNRFAKpSfMknT5RQRl1npjSYW64EAMfx94TPoqlpOmYSO+CSOntTh7nGkuurQSXRKanzbAWhlUgklbX8h1stBmZLBAwIyvs3ah1IeogDVoxXX0gI2o/AKMLxiftc09uZH7t9DqZpptVD1FLhh17vXxHC7CafIJx1ERjwcutTNfG9PqOm3RwN7Gr9zA6/IxKN6Jh4PWctmVsefA5m2zyaMszTaiUay9k6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 at 02:57pm, Pasha Tatashin wrote:
> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.

Thanks a lot for helping maintain kexec/kdump all these years, Andrew.
I have learned a lot from you, thanks again.

Acked-by: Baoquan He <baoquan.he@linux.dev>

> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..bec10df2bb02 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14423,7 +14423,6 @@ F:	lib/Kconfig.kcsan
>  F:	scripts/Makefile.kcsan
>  
>  KDUMP
> -M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Baoquan He <baoquan.he@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	Pasha Tatashin <tatashin@kernel.org>
> @@ -14772,7 +14771,6 @@ F:	include/linux/kernfs.h
>  F:	tools/testing/selftests/filesystems/kernfs_test.c
>  
>  KEXEC
> -M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Baoquan He <baoquan.he@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	Pasha Tatashin <tatashin@kernel.org>
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 

