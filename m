Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56690606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hLU/9Gt+
Received: by kanga.kvack.org (Postfix)
	id 6E44B6B05B8; Mon,  7 Dec 2026 13:45:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 694696B05B9; Mon,  7 Dec 2026 13:45:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D1516B05BA; Mon,  7 Dec 2026 13:45:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F3A936B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:45:03 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 90667C0A82
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:45:03 +0000 (UTC)
X-FDA: 85518064086.21.9E33FD3
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf17.hostedemail.com (Postfix) with ESMTP id C9FC140008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:45:00 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b="hLU/9Gt+";
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf17.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796669101;
	b=Hi8v5lzBsKgliD0qdX88FL1zBJoTHgu7Qru1bZofz9CKmDmcUQd7qGLoSM8S0tXVjJ8Jui
	rOIEsd8hfcwTZwFZffXPU1uVMny18ro3kpiYIPHxILE/lBjaz7EbALl8NgfrI0cLiOt95w
	gg4XzPeRtuR+qGHaYlb1lQnzJW4hnGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796669101;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DdxgNbnu6MCTLQ7PMH6f4vs9iwGrqmAt2RlarjDbgDI=;
	b=oSJGRm0Gk79SzGHE0/YlUijUwRjq9aWwhypb0/3O//etDkOagSKE4BOLa6onPu4/XuHBm3
	Mf/zGkGmASqhH9RkSpWFcxhbRUmGXzZiJVgw3MF65MZ+NJgiYvOYNbywmmi3/PGJcmpuxg
	b0dBtf9Lz028qrcYKCga1L5C6GinkAo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b="hLU/9Gt+";
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf17.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261207184458euoutp01d243e8537625e1f389fdb15156e4c368~vDQarivxZ1201612016euoutp01M;
	Mon,  7 Dec 2026 18:44:58 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261207184458euoutp01d243e8537625e1f389fdb15156e4c368~vDQarivxZ1201612016euoutp01M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796669098;
	bh=DdxgNbnu6MCTLQ7PMH6f4vs9iwGrqmAt2RlarjDbgDI=;
	h=Date:Subject:To:From:In-Reply-To:References:From;
	b=hLU/9Gt+X96NX8QeCa4Z1K/Pc3cyhdGqgD/UN4ugaAyXcRFz1JtCxcNQZ+dyHpK42
	 qye7/AUaFGR1OmqewKwpDPDn5ot28nNx3V+w/B0s+RUQ5ZgawcbtbjvzthWQATTTQi
	 8unVf02Kz5JbeSeqYix1K/gmAjGbFnySJ+bF1bII=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261207184457eucas1p18eff92a6b7dc4d35f377cc41bb1c7051~vDQZurmxb0347303473eucas1p1k;
	Mon,  7 Dec 2026 18:44:57 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261207184455eusmtip294d12ec101bf5394be837ad1cbe736ed~vDQX5aHzA0619806198eusmtip2j;
	Mon,  7 Dec 2026 18:44:55 +0000 (GMT)
Message-ID: <93b6c492-cfa7-49dc-8ae8-8053945c5ef6@samsung.com>
Date: Mon, 7 Dec 2026 19:44:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
To: Juhyung Park <qkrwngud825@gmail.com>, Yann Collet
	<yann.collet.73@gmail.com>, Nathan Chancellor <nathan@kernel.org>, Nick
	Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Richard Henderson
	<richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, Magnus
	Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, Thomas
	Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>, Helge Deller <deller@gmx.de>, Heiko
	Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander
	Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>, Sergey
	Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, Andrew
	Morton <akpm@linux-foundation.org>, linux-doc@vger.kernel.org,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Sungguk <sungguk.na@samsung.com>, Marek Szyprowski
	<m.szyprowski@samsung.com>, linux-s390@vger.kernel.org, Herbert Xu
	<herbert@gondor.apana.org.au>, Jonathan Corbet <corbet@lwn.net>, David
	Laight <david.laight.linux@gmail.com>, Eric Biggers <ebiggers@kernel.org>,
	Gao Xiang <xiang@kernel.org>, "S. Biplab Raut" <Biplab.Raut@amd.com>,
	linux-block@vger.kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-arm-kernel@lists.infradead.org, Nick Terrell <terrelln@meta.com>,
	linux-parisc@vger.kernel.org, linux-mips@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
	linux-alpha@vger.kernel.org, linux-erofs@lists.ozlabs.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261207184457eucas1p18eff92a6b7dc4d35f377cc41bb1c7051
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65
X-EPHeader: CA
X-CMS-RootMailID: 20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65
References: <CGME20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65@eucas1p2.samsung.com>
	<20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
	<axaGTVRNNjuguDOB@XiangdeMacBook-Pro.local>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jujty5qy8xyjfzyao67a1tdnk5a7zwba
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C9FC140008
X-HE-Tag: 1796669100-581082
X-HE-Meta: U2FsdGVkX1/eRku3B+g+Pxn8Xp24RNJbMqn4UUXWGV+fkqq/HtWB9M22sWf83yGBY020R/FKLZbRs3KCQOFIxRZJC5HeMmIVMZi9l2sxys20WORoUM0YqmDIHu0oUhBQsyz9aBkZF2p0Fyxj7PJoXhwL3xuW5gcDSFyr10S7uwVUR23pE66Tx4xh7melb9HDuAeHjtLG3vuqjAUwHWL2qpXxvW1PrSG7kFpKSvBl6oTzzn8MDgtclKHRaGkq1H/t4lmuHg4Nin4Idz+IuNm886Bf5uYbrtpvmvUPHVRDB0u5FUcGadQdR1Fi5NfvWyk26lqmApMhpJbeojPHt4L+COEuuLqaL2WbHQmoZZOB2GsXSLgcRva16/iTI+tZ1uF/jkDDAwlooK8Ut4y1S/W2zpWh+IEyu+VUDZjvkoycWIYZ+qY7edrAAcRlyz221C0cTWauTlasOxP0AuThrDw/0yv+9od5Uhb56QUCD8bDXQwdB+HKa4Q4bHYXFJtmkqQM6F3zjwXPhJiYq7P0szyA15dViiAIHMfdHZ84S6RcH+U4TVqLKzzmg61ntrHkTIJzGc/BlnyX2mORYTLUz2bUdpMr72koLnaYyImb9IRJkgNWhf+s6sJ0LuQ/MqqF8cWcXTh2lp6AACaccQ7cue1FOb7R/PXJjaxPDuqmIsNVHZ7eWmDyBraFqWat1QSOaf+2ZfmJxGP3ILFVxg6j5fZi9tifC0okzn3IJWSgVRfMdVTaDip/Se8l6b2zVtPKT8PZLC3kBDNmW3Xr3sfXTaqWYMdDqeZH2xUTtNdno+5CjnHWqNgv4aDR4jMvwrgsFZNlKe57XK9LCBHbUOWg4mJcUoWtEN3LGa8Tk6PuiiSoXCU1SORx3VS1a03xfqAY5sqxfqFm8llAshalWn5Ne1aw0GVSEDH4fdA07I5ML5KXSU6M6dS6nOIy+I+laKeId3bYMVFGeTuzTZ/trcjacW7
 FsBKhfID
 cXEjjb7/lJhNZ5r7xDgLDXgZU4H/fS5bL/u/HZDF3IfdXy1GufzUbPDsk/d3eGBhyh5fqx4f1eAU8BkjxAbe96Vthieoo/z4cCaT4xV1sU/PUQZefAON2bEKSQLtjS7x1c4z3cdYIe2GNEKjaEzuR4QwvkI3xiuYfC20L5xK/kzmmIY41wJ5GMhYPc9f06heqXt5osDn7Te3IZ0I++szxl94l7rko0cWkpQm2hsIwKZBhQIsyB13Gb0NTVROpkHtuac/pZxz67uOQQzZHXidnuc8bBRr3vKO5peBuAPDdRY5vQqetpn8d8Le4yK6XVMl9GvYBKf84oowWLpg0WLrS8ZbVNMyLffYKlkAUDyoKjj/WuK4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 11:11, Gao Xiang wrote:
> Hi Juhyung,
> 
> On Mon, Dec 07, 2026 at 04:16:50PM +0900, Juhyung Park wrote:
>> FYI,
>>
>> 1. The 'current' macro rename is merged upstream:
>> https://protect2.fireeye.com/v1/url?k=ba6d4c94-dbe659a2-ba6cc7db-74fe485cbff1-25b24f9b970be76c&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2112
>>
>> 2. Latest LZ4 tag causes EROFS decompression corruption.
>> I've been personally running latest LZ4 and encountered this recently while
>> working on Android.
>>
>> This was fixed upstream via https://protect2.fireeye.com/v1/url?k=412bb13f-20a0a409-412a3a70-74fe485cbff1-d3e4a4bb5a70934d&q=1&e=1e6219f8-122b-43e0-a048-653d4057cb89&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2102
>> but not released as a tag yet.
>>
>> Once other merge concerns are resolved, might wanna ask Yann to drop a
>> stable release. I'm sure he'll cooperate if it's for kernel merge.
> 
> Yes, thanks for catching this.
> 
> LZ4 v1.11.1 codebase is now broken, it should be fixed before
> this series lands into the kernel:
>   either this patchset merges the inplace LZ4 fix or
>   wait for another new LZ4 release tag.
> 
> Thanks,
> Gao Xiang
> 
>>
>> Thanks,
> 

Hi Gao, Juhyung,                                                                                                                                                                                                               
Thanks for looking. v3 already carries that fix as patch 11 sets
LZ4_DECOMPRESS_INPLACE_MARGIN() to upstream's new + 65 lz4 PR #2104.

Agreed it is cleaner to take it from upstream though. #2104, #2112 and
#2230 are all merged, so v4 will pick those upstream commits and drop
the override. I've also asked Yann for a release with them in previously
closed #2230 PR thread [1].

Gao, could you have a look at patch 11?

[1] - https://github.com/lz4/lz4/pull/2230#issuecomment-7492288313

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

