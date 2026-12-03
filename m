Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88498606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=o66O9JSs
Received: by kanga.kvack.org (Postfix)
	id 9668B6B05CD; Thu,  3 Dec 2026 09:26:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93DDA6B05CE; Thu,  3 Dec 2026 09:26:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 853CB6B05CF; Thu,  3 Dec 2026 09:26:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 65EE16B05CD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:26:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 066F9C0751
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:26:01 +0000 (UTC)
X-FDA: 85502896122.03.2FF6603
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf11.hostedemail.com (Postfix) with ESMTP id 35E2A40004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:25:58 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=o66O9JSs;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf11.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307959;
	b=V0hxwUQC9+5R6KS/SwfGrIh5gENcGf8kX9Sz1QWAcL/jgebLEsMa+Rz9oY3oA7hR1x1xuB
	m6iMOAtqGEqpnsyA1L/pSdVvSzlwIspfUdWHGHvKKxucDZhm0xesHV4rMJCJwYZAHgj1Z6
	9LNxgZTzSOq+hIS35GAFTgYEgsEvBGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307959;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=;
	b=qgdzmkpf2kPqIHRIAaPC7JUSIQPPkdEGz0HYssGYb+WdXglUGQA19glXTaVZn9kG6/p4aI
	gwaDqw7wVrDW5nWo3aURgQAtZYVnizm75eGr/nzbXQALCju0m+oeGE9hCIqGQdN1tKS08Z
	AwcfgapsWHB+qPce2VbxyrO1JmVvbag=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=o66O9JSs;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf11.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261203142556euoutp01841db8d75f2f93d7ec0b5b9cdfdc12e6~txJGZGlUk1212212122euoutp01j;
	Thu,  3 Dec 2026 14:25:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261203142556euoutp01841db8d75f2f93d7ec0b5b9cdfdc12e6~txJGZGlUk1212212122euoutp01j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796307956;
	bh=xpVZ11790A2UXPMOGjW0YfSLVhZmx51Em8TR4XMl9dc=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=o66O9JSs8/pvGChhQclnOqP/j0tEZenzrvb0iKRMFHX2yIcRBJFCERXR1cJjt98jd
	 pw1pNeTgP97e2DuEMULr/WvDlmHHoqkNCKINwQBhAzwBPmGtcyu4PQYrKG9pByeI0/
	 uF1y8XxRq2wgzNvABvHlX6YwO7dKkGrv7Nd13mog=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203142555eucas1p29fc674201e7bcd1f0d7f3b81e61637aa~txJGD4BY12761327613eucas1p2E;
	Thu,  3 Dec 2026 14:25:55 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261203142553eusmtip29d5c347e7eb1409f08b4c9cce401b1f5~txJEIx-Wb3180631806eusmtip2h;
	Thu,  3 Dec 2026 14:25:53 +0000 (GMT)
Message-ID: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
Date: Thu, 3 Dec 2026 15:25:53 +0100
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
In-Reply-To: <axDTLreo7yRoRPrp@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261203142555eucas1p29fc674201e7bcd1f0d7f3b81e61637aa
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
X-EPHeader: CA
X-CMS-RootMailID: 20261202173411eucas1p14d1249acc61409955248334d8cb8e96a
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
	<20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
	<axDTLreo7yRoRPrp@google.com>
X-Rspamd-Queue-Id: 35E2A40004
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 5twg5q414trmz9kstqju6cayfwqbncfs
X-HE-Tag: 1796307958-355957
X-HE-Meta: U2FsdGVkX1/kUxhcn+xsuXJ0sWf8lh/eXjIWQzG9jssmFUxd/3zlVqZlo5J/BDPpFIYxpoUL233W7GXmVTTUNUh0zFxXh+mU8hWE9Wj63eaF318WNbcBHfA3wQIY2392it4OYwnstqeYIHuizFsNdjNpftEtWMkAUKKgXfwbTSPCL43XzoIsT3rxp9Xx4vQPKmRh4YE0UhPhTVzMyoKPz2i85FrEC6lV7cAeVScH5RVgGI8h5glx2PqMdrL/YIlOwv4TI+mboCpFwG5gnpROiys94/mVAli08YBwqfI3d9jVCHDdjFfGmKf0Iidx6Xek6OybwsesofmSsiCJ6YZjSoiEVSz5Hfkakeo63zPNyXn/jrqpTXJmnL4/ptofufxLb35i6O/BV9aaH41+FHLrXyVxuCIZnVwG3PlfK+saj3alk4Ae/nn5T55uf/WkBl0VyqIs8bLX0LJCJIBh9lm3N4V5aDdVzsqIWb3kizqmo8+eaNlTVPHET/L2gOjsFY7JNQh6YEyO1khCTL45Z86cv8W8fNXC7CPBrIV/+pFaL1UGIDq4xFdBKi5NqDR8DkhESPmJev7szwKFp3G0MkGk5ldfqY8oIQacOOqHCt4jaYhL78wgO14597Srm2MGbEIleR38pq4/E2bOIk+iHHd1JskE1amJvw9niHgopbHFW2mccG3UeNfmAd/vEOwuzu5NAx7bEl+sGyQ6LcWMN1TXEqDsG6NRqtCN4yOwAy+Gh4W2tr93sxqbgJIg7QQxMi1SlnF2P48rgl6qVmfW0PG2TPpk7ASq7mKE+yBYoErtisP2ZItO4q/MFjCjJ6yJxB2INNj8GYqyxtkEocY15bYcltd6ioHLSf3fRs77P0Tos/Rm0lcWWq0cTy+IGK+O8aCvAHhV0ep7hzP0Q+04hbNAsyBI1Euj36N67jJhS3jdCDjvKobF1xmAcuivVE/ACHeKLhUUH87XvgIHSxZG5iP
 B9Zjhc7z
 CSpwlrljf3UP8CaVjSLIB5N8XaSeldZKGwJ/dmd4qKZDPOv2erjMsPDSIWcW6ECxT9dg9kbICQUrFJTPGiTqaDUGLes/ojO2RxIW2lvTIZJ7empDKelOxhjMovCcWTGZC+iJxkbObbsy5ORYjI4zkqtUufbnAgVfH95M/ySimTg9hiuOb9uXg9hvTlJSRTtZf6AtRrTwQDbMJ6tvLFpDO8IwLpa3k1Wkb0Ua5LSi6a+1819bECOrNdkPBPHcuvwifzXyqPsHKFi7vmpzgJw83/epBOqGnhUrgaCcF5ZDkxRwcjo82bkbtr/2GIjdcLQMzkMJfKFL9hnG5JmYyDTOFCcsixpOo2AH5FFHqGDAVPcKD77w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 03:26, Sergey Senozhatsky wrote:
> On (26/12/02 18:32), Michal Wilczynski wrote:
> [..]
>> +++ b/drivers/block/zram/backend_lz4hc.c
>> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>>  		 */
>>  		pr_err("invalid compression level %d\n", params->level);
>>  		return -EINVAL;
>> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
>> +		/*
>> +		 * These levels select LZ4's optimal parser, which on a page
>> +		 * compresses 2-5 times slower than level 9 for well under
>> +		 * 1% smaller output.  It suits data compressed once and
>> +		 * read many times, not swap.
>> +		 */
>> +		pr_info("level %d compresses as level %d\n", params->level,
>> +			LZ4HC_OPT_MIN_CLEVEL - 1);
>> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>>  	}
> 
> My preference would be to just return an error.  We should not correct
> "bad" user input.
> 

Levels 10 - 12 aren't bad input today. Zram accepts them and they compress
within 0.05% of level 9. With the vendored lz4 they select the optimal
parser, which on 4K pages makes the output at most ~0.25% smaller
while compressing 2-4x slower.

The clamp is there to keep existing settings as fast as they are now.
-EINVAL would instead break them on a kernel update.

If you're fine with that, I'll return -EINVAL in v4.  Or I can drop the
patch and pass the levels through unchanged.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

