Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFAAF606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+SWB4Lc
Received: by kanga.kvack.org (Postfix)
	id 9FF916B05B2; Mon,  7 Dec 2026 05:11:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B05D6B05B3; Mon,  7 Dec 2026 05:11:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8785A6B05B4; Mon,  7 Dec 2026 05:11:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4894B6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:11:48 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7E7F114086A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:11:47 +0000 (UTC)
X-FDA: 85516770654.30.522DDDD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id C3A4BC0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:11:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V+SWB4Lc;
	spf=pass (imf22.hostedemail.com: domain of xiang@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=xiang@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796638305;
	b=7xOhO2gVg/5xr0cOsLmBTg+sGSKas6eG12BMrUzRIbYPDd5m+XntQpWmAadfGa622HZuBu
	tCf55lWywYPyGwQo9vStUqq723PHppvPVtApp/pMlSFG67hucmwiVrT9r0qbB/7uZm6Mob
	+nrlY8CzWV+3aRS08696l51e52OQzrU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796638305;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=;
	b=RRdFhLNqw6fvLiwV/OX4V0gUxt9G2eCQJySzoX64ZmvybLMSlhf0ztlsm4aE09xKkbits3
	SvG2wDIrx2d6FIADWuJIjoNRlTXtsUbMWqJMt9slrE8ADFDqwGs6cM5YkHiYzYCwbiEyOA
	tec7i4GTLR5j5/wvW7P88p2zbXvtduU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V+SWB4Lc;
	spf=pass (imf22.hostedemail.com: domain of xiang@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=xiang@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 935EB4397A;
	Mon,  7 Dec 2026 10:11:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787671F00936;
	Mon,  7 Dec 2026 10:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638304;
	bh=GI0qfV9Ld6HmLeEica6V3ADkzInI4K9/3Mwd1A5Q274=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V+SWB4LcodFi53b0zkERZq2k3bqMGoeT/X8DkbZIIXBN1jDHYM58tB7xtI1O6IRVY
	 mayUWmdS5Ahagkr/Q0bdJVVxCABSxI8vgBY8FEfvojQ5qGb6TKLVMoT5TQWsz79CYu
	 9Hd5NwDbEhjpU7LCqocSoQChwBEZlNEDDrApI9SiAcUAXPfzi+u22IKV1r6GYZx13w
	 DCgb4lrga7iHcCd5lApNwyogKz0DQbmk6BpfapvYdNW3b4XDt9qWc0fM3ZUbL7nVYP
	 RO46ask1FjkITw8SACQX/aRl1bYKWNvbBa9D5x3QVxHT4kTOUeTuR4dQM7cpbFI90a
	 D4vH83WsBKvxw==
Date: Mon, 7 Dec 2026 11:11:25 +0100
From: Gao Xiang <xiang@kernel.org>
To: Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-doc@vger.kernel.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Sungguk <sungguk.na@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-s390@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Corbet <corbet@lwn.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Yann Collet <yann.collet.73@gmail.com>,
	Gao Xiang <xiang@kernel.org>,
	"S. Biplab Raut" <Biplab.Raut@amd.com>, linux-block@vger.kernel.org,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Nick Terrell <terrelln@meta.com>, linux-parisc@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
	linux-crypto@vger.kernel.org, linux-alpha@vger.kernel.org,
	linux-erofs@lists.ozlabs.org
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
Message-ID: <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
Mail-Followup-To: Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-doc@vger.kernel.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Sungguk <sungguk.na@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-s390@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Corbet <corbet@lwn.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>, Gao Xiang <xiang@kernel.org>,
	"S. Biplab Raut" <Biplab.Raut@amd.com>, linux-block@vger.kernel.org,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Nick Terrell <terrelln@meta.com>, linux-parisc@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
	linux-crypto@vger.kernel.org, linux-alpha@vger.kernel.org,
	linux-erofs@lists.ozlabs.org
References: <CGME20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
X-Stat-Signature: suq4t57noekh53d4ebbeycm36q946ea8
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C3A4BC0002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796638305-822755
X-HE-Meta: U2FsdGVkX189k1mjhoSi+fietcxizRyIdZqmGZnpiv8LycnhR0a5rfgeCK7M9De0W3fFyn1LZ7ucd/0lJ7HJYjf6D3hfQKBhfBNNxJcVn+lSqrsfFiT7iD9jbiWLTJBZsaH55k724azT9c1/K6+oN2dTTSeGB4JlWAMpX9qeQr1H62EhWen8uwehYblaftt9DEkYHtSMhqS0sf8d39tGHreUwXLjSluvOO4ksPUjVkcW35SOkCCf8LSaMWkI1tuBg+wCPkYFFZwpTn3ryKcF69c7OCfg/fIMvadVrSqiyQfmxfAw1PJjLWjoFgXY48dES95Ag+8z7aF3hqK71GAVeHjuRtCCJr5YI7SHunvGz6U512BtQaObP20kXP8vMKbaMmph7nmSWqHiP7wvK5orayedtbiSWh++xv25vxXmXhZMB4CbSzZibQTfT+I0oW/VGhCaFpdNQPTJ50cg55ngwjnmGtvgpEZT81WtRDQFQ9eYrA0w6Vy3R/UYdH9zBRz1aZU9gRTCgbQ/0fvvteo0ii5p8cLQBhu2mQdJx0hAuiF9UV5eZXe/haNnOuw/b9SFvKeDDT29eAy+qiBJTWhAHi6tTKSAEZAdhwaZDIajIEOJEJ3BMMZnBhoqPHPKXeYhklYky5v9d7clEE8Hkxf1L/2DLQlGndZOt7Oc/CrOgyqpf48KUAz9UZ05DHHcnxZ5MpDszpJGw6i63bxaBEQWSswls2wmJoMHjif8zxhu71sN48wwJDB59VaagFHkMd4zPq5bTnoyngolFE4i3IFSWixeRcj/hYWVDPtgV6zdhRHM6qq9aCTl8TiSuxMRbD3bvDQsdhgZJIKLqKNVFXA+1DCgm2txzz8NYNhbRY0CDNNOU4jrryckPJoV2cJfz7hd1R0oRS54vaVADufuHGFn2SEnEzno72oWqALbTxkULDWePXkxFBIuX7rEJDD49ZNLShSvjE99IAks/kWZd5B
 0AHovhUz
 K+ySuaakf2TBXP3MFakUxgcq89KYGYMKJi3H4a7QO0gcDUtkJ5+K/2FFELCPaxKXkJgLjF2k0jIDaQ9nvuqUuv58WClAn32TyniptIWOTHakiNPs4zFTQ1xfc1SfC9XRiX1pbcVYoi7ZkwfhuEdOB2v0cveIdIZdVIwYulscZlguMvQRzXqdBfYCprpwBxJbxkS3V8C2w0kOcgSwuHMuSgjWuwuLvIFRL4URo64fl/Hxe3oR4QiTCC+S9B/j5Cv0e7Fh5MpB6N02NW8oinMRipDt1cG1WSevijbZsGiH7Oy+3KMkhTylcyiblZchmcLLH9aPKdH7VHj3FzPzfzhPu0oK7q8W9MhgzINPfjFfH4Z0P5tKwUjqIMlM8U9U8Q7q9KQybx1KLYKfEsiwGMkwMlqs+XB9ycsqRUOhE0UUpsmXUYRzckbaDZJ4NaP82pubXh40z8KDIDvcBe8Mxb3cOnOEnj++ckIujiaTcvW21TqG52GvFFTojFdvJ2mNlADscy1ws04Dz6aSmQtLXP0FEItRVcEHnBoEd8s8vVB9ImEZ4Mqga6DUieMrlnX+aHXdJEUxm2av8bWokNCA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Juhyung,

On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
> FYI,
> 
> 1. The 'current' macro rename is merged upstream:
> https://github.com/lz4/lz4/pull/2112
> 
> 2. Latest LZ4 tag causes EROFS decompression corruption.
> I've been personally running latest LZ4 and encountered this recently while
> working on Android.
> 
> This was fixed upstream via https://github.com/lz4/lz4/pull/2102
> but not released as a tag yet.
> 
> Once other merge concerns are resolved, might wanna ask Yann to drop a
> stable release. I'm sure he'll cooperate if it's for kernel merge.

Yes, thanks for catching this.

LZ4 v1.11.1 codebase is now broken, it should be fixed before
this series lands into the kernel:
  either this patchset merges the inplace LZ4 fix or
  wait for another new LZ4 release tag.

Thanks,
Gao Xiang

> 
> Thanks,

