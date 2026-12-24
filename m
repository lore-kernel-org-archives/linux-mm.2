Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5DCA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 10:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7CW6e/8
Received: by kanga.kvack.org (Postfix)
	id 696AF6B05B2; Thu, 24 Dec 2026 05:54:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66E4B6B05B3; Thu, 24 Dec 2026 05:54:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AB796B05B4; Thu, 24 Dec 2026 05:54:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 38EA76B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:54:36 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 14C31120ABF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:54:35 +0000 (UTC)
X-FDA: 85578568110.27.6BCE59E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id D6A221C0012
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:54:32 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="i7CW6e/8";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798109673;
	b=Y5a7MjqKw4pwv0mm82rGnsHwZaaT+/i9DahgPAWsmbfm2ChIZqjddXJ5YxeQMy0ExHuhWU
	MZXoqd+u1mVmwl8BihX+rENxAmb/WESq5VlNqLfWMohxuHPR9+BxM6unm7hLhoFnpMbwSd
	yafTDFiXKzOpvXGckEs2D/a3HboczKI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798109673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kldUuKnRlp2j8JmdfwjqliJS/0pRdCTwMnrgT8IquIw=;
	b=IT+3Ga4AIVWi+N15HzNmgc53mtk+uBqZ+TtS8w5eQbMBcbU7CesjDxxknSYgLwL+qsEl4W
	b5P0HEHkrnTIkWB9u2MyCtbKpNo3qcT4oGLUa1lh62vrGvY/0A+Zpg2VDJSElW24gCriyC
	XiqAFYj34+KRLJ28rE8ay2BFGmtbD4Y=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="i7CW6e/8";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E497F403A2;
	Thu, 24 Dec 2026 10:54:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6F11F000D9;
	Thu, 24 Dec 2026 10:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109671;
	bh=kldUuKnRlp2j8JmdfwjqliJS/0pRdCTwMnrgT8IquIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i7CW6e/8M1P0/heQrxCHmGPvs0HePsqxf9v9OHqY4wao+qrXptN9nfXEVw4OI4SrA
	 XV6LH+qOfCwk81kv3sl6ULkZQ3mYTXw4SShMQkBXifARItJRoNpv6zK6si/9KdNzd4
	 Yfmxb6IXyeJzHUP/bOlSFvvmLSnyblqUkAz6oXo3MpbCYE1NzH6u3nRu6roq5Vq33p
	 OSXA5pqR7mSGq63YuQzJVu9M1OyDVzx0rKa+ebdRzIqFtbOq+yVMAbczFIbbWd5bLX
	 xQ8h+QU6CRZC9+I4ASJFSCbxlyBEzSF2txg6+rsVe+ARVFTHxsYqaUJ33Hc7INkeF1
	 BewWBfCrXRx1A==
Date: Thu, 24 Dec 2026 12:54:26 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
	pratyush@kernel.org, baoquan.he@linux.dev
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Message-ID: <ayz54jSAgghuJmc7@kernel.org>
References: <20261222195745.1699770-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D6A221C0012
X-Stat-Signature: yb9s396bjo1iwqczsor1g7jiim378e98
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798109672-116469
X-HE-Meta: U2FsdGVkX1+0t3mz6trJprVbEwbtkPqc3qovldmz6Zvvd/G8/xTPsDj65VYE3rKdbn8FRkRc3WdaEm/aXZdNp9BQe1aupqbWrfF3ww8tqhTDcBdIyr3Qr65k8UpQQQ5GUoLoGRh5M13ZgXuOsOB6x6mxCjALHNrcnewiMC06djYHf5uSAvCoaZiFnc3I+w9D8B+DNSaGRbWxgldXdML1NZmlWy3K+ucWwD/Qi7iigblp8KOjUurQ2ANZIs3xmIZIY1II0HVYQE/ye988Dl2ORDOPFbntx0AVPgz/UGoJMeqrP6ojcJjTr8ldveAOY2XFRshvjS9ZGB2a4DjqIZIIM75oAWMPHxdZ12h5I/968EfW5EToZqfkpg4+ayzqbz/c9Xs285fY8YH9vmu9UaLHFSzI6eACkxwyu/NWbJVLRd7IGv79kyn3ZAXrRR0SFPSFZgTwyPppK0C1fS1ZYkm50MDMhza0ZPCzszB3l+eSEXDA/L1+ejnIYE32lZixkwiAyh2/eGT1bvEd3OKO+z9kRLbDbsiTkxkvAY2qxTV6JfYfbhcde27YAsmOQTfbj3QE6wCXmAOosi/RquqR4hSsaEX1rQjnZF9MXFwTokkeb7239QZx1uDcDJj+EhtVpEctPalcS6NJz18eS2XySNgshgFoxlETlyOF6HkdnKXMx71mW/uWWVKTSqsMTw5KuCPL4EBfS6Bg/fbap037jf2EbMaOjc2D11BjBbu57wxVbX5MaV4YEIBtT5w2XpPktgng/Sz3etC5Cio98QTi33fvnyZWxOx+nnF7qPti0NeJCACCnH7pSeKrdLIUWPZGBGe1Bwetqcod8G9KkujnB+DH11WCddjWUpTFQlDOk812N6q3ldZMZY0xfObpzEdbxgH/xdsF3d6YPpIBF4tlYaeOGQQOZcI5MzA+3lSR7a4azM5V8bJKmJb2pRqQ/Fa+syhOgFIuU752s05qaDnY/+O
 NxlyEdhM
 WuZwxbq2F5dHzpqYlOl/XEsjqD8zZVt0ADNruP7DAwsaryB63kEzY5yJh89tiN5avqusEp3Pdy122/DauYYBsfBdixgu//VJiQf980c9LfaEs4fDg8r5211D/BrK8WMQZHCG0lnR7zS6rh8eVthE0/9yRCZqNRD1oBqf52Ca+73wgYWF0gqJFKPMfBAm6zvgvyGN4Gy4KqhxYMuIc4ku/6CG6S97kTBS2Qck10i//ZP2sfMZKrdga7fyzdH9z1H1DA3bLKh6GYVyNKVEWYXlnT20VvdkWekb+31JJG3z+l2VaRX5rFiNEXaFlDvM9WNPA98ZJVDI1SS9vQkKfnV6IlWBzX+dAgf5FdFhnPljn20i+E00cbXvtk7WK5Ga3Y5meCvcalAgWo9Z+ZKMvKiG6SOHsWa9HyYC6tgKoh7hAsEJ5zFBTDc+Sv1y+y7BpKJ+yd+5npWkvfKUTOI9nHvk5omRKx+F5UIY4SuND2Ky12NDSi6pwwuSx8aEYTQKKLZe/xcgnbsj64+QIsGnFzltQoXplqGrSsTsWH9+6xFrKwErsfW3Ltt65IoBpOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:57:45PM -0500, Pasha Tatashin wrote:
> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.
> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

I'm picking it up for the next cycle, the plan is to send it to Linus in
the first -fixes pull request :)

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

-- 
Sincerely yours,
Mike.

