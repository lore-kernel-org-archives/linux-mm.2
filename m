Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD698606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 07:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI23y3oH
Received: by kanga.kvack.org (Postfix)
	id D9C4B6B05B2; Tue,  8 Dec 2026 02:44:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D50076B05B3; Tue,  8 Dec 2026 02:44:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BED366B05B4; Tue,  8 Dec 2026 02:44:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6EA656B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:44:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 20F29120BBD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:44:12 +0000 (UTC)
X-FDA: 85520027544.07.7C02D26
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 6FF7B1C000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:44:10 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QI23y3oH;
	spf=pass (imf18.hostedemail.com: domain of xiang@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=xiang@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796715850;
	b=8nMkQ9IQ2dyVKpL7zDmGhxMBllzoWu4EshsuyxzvD6aF2oT2OGQnu6Xn8kT5H4LDD2j4Tw
	pz16tB7jXkryXeEfu7bvFOV12952kdHYIss6SN2aLeMgNbcK56J2TPqxZU7RzcnDvSjMjF
	jOB8l2LKf7ZvsqJ0ScSUJW3zW/QtOdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796715850;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fds9q1AT2I/k+dwvpoM24++exz356B2+RYGgsXA5EvE=;
	b=qt7LDS05XI4Fv9386v4t2qi73cF7pOF2GdtAvcd9hMNaaGBacD/9toowlA0iW/Itoq2b4W
	OESuoVHa8uwMS3ulsMuoGhwZenZFAR0D2eRQmzFB3lGq8eRNlcXEcWnRPgnCNOFTTRxx1A
	QOzd3eg2gw/k0Ax8PN22Z6B2SWadj78=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QI23y3oH;
	spf=pass (imf18.hostedemail.com: domain of xiang@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=xiang@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9797E41622;
	Tue,  8 Dec 2026 07:44:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE021F00A04;
	Tue,  8 Dec 2026 07:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715849;
	bh=Fds9q1AT2I/k+dwvpoM24++exz356B2+RYGgsXA5EvE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QI23y3oH65n4cgUfXE/Swu419Fi2nQTExYS/HGv5UJlx8s/qXxra4Zd4FnPu6biFD
	 anB9+OTIQ2jT2L+baGH1Rt0uvEVr3gA06Pnsja49ieUJdfdmHsxkZ4jWb1pDkt+qdC
	 DJ5UvwTaW2UTzxBTTQT4czvIiygRfY1zso+Az2PD7/K56Q7FIOs2RDhFDNWDwlnhcz
	 ko0kyRNpHOHSFJw2qL0RLpDsyFuI72jzt6PeTjfYxi0zfQGQwpnP9bAOrsJamwhAJX
	 eYoR07VAJbdcUwB5OkGg4KhlaOMtstwyfI/ti/rVp1pF7i8Tpr89oV+opUA7EeE6Ev
	 bgfRSwAHHbyNg==
Date: Tue, 8 Dec 2026 08:43:49 +0100
From: Gao Xiang <xiang@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>,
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
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
Message-ID: <axe1NAT1WHz_c6xT@XiangdeMacBook-Pro.local>
Mail-Followup-To: Michal Wilczynski <m.wilczynski@samsung.com>,
	Juhyung Park <qkrwngud825@gmail.com>,
	Yann Collet <yann.collet.73@gmail.com>,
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
 <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
 <93b6c492-cfa7-49dc-8ae8-8053945c5ef6@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <93b6c492-cfa7-49dc-8ae8-8053945c5ef6@samsung.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 6FF7B1C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: n13p9up5fid5qiwm1jcy9of1szkrkeue
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796715850-716906
X-HE-Meta: U2FsdGVkX1+OFP4UOzt32JdoRlGtaeKnTggvrxgooAsbasr+iW/5wQqzzIO4148kA5vca9uoUDw1pDTZwOZlVSr5utZFI+kzGidSkCv55Tq0C9E0bGxXnCw5D4Qhj9NXNHrUKEUmauPi6N2FzMdFGcBVVzII0OCkCjBVQvIBgiElqzOWCLLAwV5cQQ9yDDrT8Yxd2IGoD9NR+1/6daurSv+y8gFt9rTFLgHNlXR3GRu5UKuIyXapEcWutHOgbKq1xl1VMfNOb4SN5c6d3v+hdghzs5ILaR0OCxNDm2ryAGuerqU5hUF232S/4dcHa3cBfVu4gd6D+RNc2lVLHMepfIUpyC72VmTCop7MPV0sduso1s6+ljdrCndAUSuy2AYtI9AUCpdnXIDgHPB7QC5ho6wBVLo/AtYyFRpvf8T3dzRZ7B8CbTtfKldN5nwiZBxL6XiyZ+ugm6neQ/mfgfjgx+b5KMkSFDjsdoC9f5LBA0MdzCu7Y6CNKOmz8isZyk8se65zqGmswOJG4+O6q45eJ5gTC9GAwBWCTFP4ZVpt8jPVrOU6W4ypjgWQtyDLnt0Zor7raSaFZ7WOj0UjhiSqBQBKd8GPj0S+l7AeLZasMToMxI9JUGFoNQ9hJjrMoznV6kWzpaReqBYiWcL2FkHeBHODK68tAbb+n8qonskIWX3DLWfnmrLiUoSWj9ci0CYDYcJb7Vly7CO0pJK62T6koycC9QEHL32f5xlbjk86Bsy81BskOFTOK9BUF1UFVnpVcY47VIy1uNXcvzxEdjcLIOG5lRkFh2jEwzX877002xnJy6kCbgEic+MbkqKfn5JLK2bGGfmpUQKWeA5qa4Ew8GnBAx1FaX9Jkd1ss6ATam/IsWqOC6u7bG04U8BdfTU5VsGtC17tjta58hWYm43GFVPTvvcD7cvWMdK7Kv4jToCtHn+zHfTPhs+yUccCQhWppVx2/LLc9nWTrEHLvlh
 iem6SVX1
 u5QwLFFFCCLKqUI2ifF4WznZFVIpScG+2x2dRnyNayQmcVSvD0g7tAbGoBQEHc+Z3+7oSYlM7MuzbgoSaXp+UIL9uPPhPPFmt5VOBtcQyO414uTuT4okzyLoKgmywETcnZlTJ9zl7/nm6Mh4JJc4OFdXOArEAUKjY2diHwtoOItNJ2TfLpByh7bQlfm7dvaGyrOZYPPMMYl4teD9Uy35h2TKXvBp7X/cHRVyU8QGM3sQZa5I7W0iWuEQXftq6gMyZqpe7l7XmGNd9kyKPx46lEIpB2j5VMIp+5Pd3+1sImEuXWDviXMCTIqn+v7e5QFDkyFX63H4OKWveZZxmRCY5jkfFNCijBbbBy12GSv/KDW486kL6XuhLI3RZZr/GBTgJfnll1nBiee6dIV+50ymNVbEWe3/LSZKLSVyyuMW8Nyhr3G/e7pzFMo2zA5Z6lzG47siwreoF/PqHqM/Q36dgyN1Arg10OunXvwkBfiXl720S+3u6/UTaHly1NhgMwep1yZW/xG8AmijFKvpPAFexZIpgK6OEud1V7GAVBR/F8TmHeIVCg12RsxfOsbh5iVGWz0OjuBBJCTRAtbZ5zMQ4TRytklTInTFalvK/gy70mw6d5zrmGy1VvNhHVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michal,

On Mon, Dec 07, 2026 at 07:44:55PM +0100, Michal Wilczynski wrote:
> 
> 
> On 12/7/26 11:11, Gao Xiang wrote:
> > Hi Juhyung,
> > 
> > On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
> >> FYI,
> >>
> >> 1. The 'current' macro rename is merged upstream:
> >> https://protect2.fireeye.com/v1/url?k=ba6d4c94-dbe659a2-ba6cc7db-74fe485cbff1-25b24f9b970be76c&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2112
> >>
> >> 2. Latest LZ4 tag causes EROFS decompression corruption.
> >> I've been personally running latest LZ4 and encountered this recently while
> >> working on Android.
> >>
> >> This was fixed upstream via https://protect2.fireeye.com/v1/url?k=412bb13f-20a0a409-412a3a70-74fe485cbff1-d3e4a4bb5a70934d&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2102
> >> but not released as a tag yet.
> >>
> >> Once other merge concerns are resolved, might wanna ask Yann to drop a
> >> stable release. I'm sure he'll cooperate if it's for kernel merge.
> > 
> > Yes, thanks for catching this.
> > 
> > LZ4 v1.11.1 codebase is now broken, it should be fixed before
> > this series lands into the kernel:
> >   either this patchset merges the inplace LZ4 fix or
> >   wait for another new LZ4 release tag.
> > 
> > Thanks,
> > Gao Xiang
> > 
> >>
> >> Thanks,
> > 
> 
> Hi Gao, Juhyung,                                                                                                                                                                                                               
> Thanks for looking. v3 already carries that fix as patch 11 sets
> LZ4_DECOMPRESS_INPLACE_MARGIN() to upstream's new + 65 lz4 PR #2104.
> 
> Agreed it is cleaner to take it from upstream though. #2104, #2112 and
> #2230 are all merged, so v4 will pick those upstream commits and drop
> the override. I've also asked Yann for a release with them in previously
> closed #2230 PR thread [1].

Thanks, but that is not a blocker for this series.

> 
> Gao, could you have a look at patch 11?
> 
> [1] - https://github.com/lz4/lz4/pull/2230#issuecomment-7492288313

Thanks for the explanation, yeah, I checked it,
that is fine.

It looks okay to me now.

Thanks,
Gao Xiang

> 
> Best regards,
> -- 
> Michal Wilczynski <m.wilczynski@samsung.com>
> 

