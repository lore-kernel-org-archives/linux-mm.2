Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1765C606A6AD
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PSDy7OvM
Received: by kanga.kvack.org (Postfix)
	id CC9E26B0600; Mon,  7 Dec 2026 12:11:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA1946B0601; Mon,  7 Dec 2026 12:11:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB73E6B0602; Mon,  7 Dec 2026 12:11:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 831CA6B0600
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:11:38 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CBC5A140687
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:11:37 +0000 (UTC)
X-FDA: 85517828634.11.9B10B4D
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf20.hostedemail.com (Postfix) with ESMTP id 115BD1C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:11:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=PSDy7OvM;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf20.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796663495;
	b=RMJ9i1w/Y0Vr7nTetfCPssaFB6zshyCUZguoiw42JeifkFPDfs2jGPWSnz3ZssokvCMXRi
	Gsnqqi3aVKoah2huHIhTS5OzTvvOLQMatDZHQ2cwLxaAHY+YmgrJHXTy5rappuO6gJTkLQ
	Ci6FGRKXhDXbHUtI5zELhLOQUiU/SDk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796663495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xp+qYVKFuTKAIvUEJZSeuvqmGOh8x1ibwdqRhkRAEmw=;
	b=PlYGH0L72ujr+p0DdYwPBBO9gChmeATXuM4QA8YIFRsr1RyfCCMiCqKRAKUQlwAXTwc8LX
	bc1mQud1lgUSWY1l48uDdgFCRSC8oOV2ZiCzDOLnqIMRxxqCUoG3otf/ta905ME7toJ2Ev
	UOIgmIrfDKgB+6SA8ftauq4LEV7OYJ4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=PSDy7OvM;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf20.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261207171132euoutp029658dd8994a2d59799d5d54b30f2fb41~vB_1xoWM22966529665euoutp02D;
	Mon,  7 Dec 2026 17:11:32 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261207171132euoutp029658dd8994a2d59799d5d54b30f2fb41~vB_1xoWM22966529665euoutp02D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796663492;
	bh=Xp+qYVKFuTKAIvUEJZSeuvqmGOh8x1ibwdqRhkRAEmw=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=PSDy7OvMKOpWU8Hntr+sHh+tN3P4jMUgeHU0DTBzza06y4QKnZwXmbQaenu7l6YXe
	 hLK/VB21LjOAU9E18iFwxiRlRY0OesA9TW8H+6QV8r0MjtsF33rMRCjHVpIqI7+64L
	 ssEeQRETEdWKcsie8i1vXLRSzsU6cvw4SBXfz9p0=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261207171132eucas1p2540548ffe3ef7f71beca56bfd2781ed8~vB_1ekfBu3020630206eucas1p2Q;
	Mon,  7 Dec 2026 17:11:32 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261207171130eusmtip2d8ae82f6f6f97cbeaf2852f9edcc85ed~vB_zoa7jL1885318853eusmtip2j;
	Mon,  7 Dec 2026 17:11:30 +0000 (GMT)
Message-ID: <db05d3a3-1452-4dd7-9f49-1f5a144a2f80@samsung.com>
Date: Mon, 7 Dec 2026 18:11:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level
 9
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers
	<ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt
	<justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer
	<tsbogend@alpha.franken.de>, "James E.J. Bottomley"
	<James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko
	Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander
	Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>, Jens
	Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang
	<xiang@kernel.org>, Chao Yu <chao@kernel.org>, Jaegeuk Kim
	<jaegeuk@kernel.org>, Eric Biggers <ebiggers@kernel.org>, Herbert Xu
	<herbert@gondor.apana.org.au>, David Laight <david.laight.linux@gmail.com>,
	Sungguk <sungguk.na@samsung.com>, Jaehoon Chung <jh80.chung@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org, Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <axYIOrW13VTnj8D3@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261207171132eucas1p2540548ffe3ef7f71beca56bfd2781ed8
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
	<20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
	<axDTLreo7yRoRPrp@google.com>
	<2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
	<axYIOrW13VTnj8D3@google.com>
X-Stat-Signature: h8i9jjkgb5t8uf1egcybr6i9cjp6mq5m
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 115BD1C0004
X-HE-Tag: 1796663494-857337
X-HE-Meta: U2FsdGVkX1+ZyKwFL0lKZfDqcY8pG0gvqhF0X0tXll09Rqiov/X4mXJ4vvgBSY6htp69RAHTsFsf+eC6ccTQAmyWRPBrxCCYXuvrtPmSYaZcIbLyNRAzisPauckQxhDwSFowmyiBV3hENfvegbJ5yVFzJhbtmvUxK2GngzLe8sARiGt4qvtZuWb/Gm9tmBNvIM8jtOTY96Ubb8dh0di8FPEQsk7alF21reHnq5pLpLwWpgVx/7YLI25V3/HKrTBtkc0ugRTEoqVlMy6tkZlF96NjQ/sd62UKWa6T6dXM+aiXcK+R39Uyqn0QB51wgibWeKShpdvoQ2lVOf/8P+BN8bZTw5RxWHMkH+zVQgwSh9hdMsh3Nw+V+j9BsJJm2wSmkoj+XdMKxW+MpUP3CBv9Hg/fvQbPYG3pI7iinZaE6f0h2BIV8yql4D+IbdDLzZaqDodsyF5IRXmItIRw7VTdTNpsw/NhBAbaCOILzXICYyZ+tBPFBefChYkjOQwZNAAn5s1l652BGMgoWMXwo7aoOGvUk/s6ZD1rNyhYRsw//XPpw2aCj/Dd2TGbAhYdsPAhNQqvDpKnlk1UvcjV+ciRMHlY98dmnbPUgYn1+idFrrZa1wWgFmVUz0Dh21sj65uztaEolssknSc7wrkzmt0N3QuRHI4/ipMOHjmsgqnOV93kPGHRJkqfMK7GZrEVGFeX9YvwRglEskbj3QHcF7TolL9mmgQrlO5OpNwMDvVHiDlBfDcSYjGuZOI7rtERVuqxkkB8j7I0wc1Hr04AtE/AZf+I6NoNxxH7elDZmNHhTI4+BB2GSvUs7BzKatRH2SMm/3oW81AK9VgGcOI1UlAyyb50z4fnS3TOLgEsqHL64J+Xub9ixzkDmfC9vF0WqKLytHM9rtokojwk9H0ANkUJsqAcT0HwWqwSmzkAEm2EF4B6b3cR5mT7CS0wwlPRLfBvQclDecjvhTLfi8Yrctr
 Y7wQx3Ce
 8PwgsqqgraSJnKQLd/0LUWx9dFfgngN9eDBK+GZHifBScmJWiWDrraH9UpL6Fd1WTN/uS0CSNxLx9ARV9dd+F9fRpjVHR6pe8cVq7G4TUZkPrpxu62VpCBfVKNbt7DbdRBegWn4Gbeqo7LMdZl0RQ5Vs4EBYk22VMJU8zNn9VIjlfO8RRBwBFRtuQ08qi51R7AFAybYEKRP/2vyFTrfajpMSxrCj3Iwqu0R9b+k++fDkhyl+qU7YPXjnTzKD2ll/hTUe20sJuWnvDQnFCKkdMq2oi3PS08wqsEIiS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 02:14, Sergey Senozhatsky wrote:
> Hello Michal,
> 
> On (26/12/03 15:25), Michal Wilczynski wrote:
> [..]
>> Or I can drop the patch and pass the levels through unchanged.
> 
> Let's do that?
> 

Sure, v4 will drop it

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

