Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BD68606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=h0Rk6ln1
Received: by kanga.kvack.org (Postfix)
	id 923686B05B0; Mon,  7 Dec 2026 13:22:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D3A76B05B2; Mon,  7 Dec 2026 13:22:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C4216B05B4; Mon,  7 Dec 2026 13:22:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4CE056B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:22:31 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D606A1409A4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:22:30 +0000 (UTC)
X-FDA: 85518007260.23.FCBDD7E
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf17.hostedemail.com (Postfix) with ESMTP id 47D0640014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:22:28 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=h0Rk6ln1;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf17.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667748;
	b=bN/khOBCL9FVUsFpdjL8x9hrCkVvz8mjXQwmzUO/PPkLLf8jcgJj+4cM9v9/f3785XBVrj
	iSPzjrtZzjJ7RN2aGyioF1eOchjQD6ACFFTNi6iP2ULFEUdRHA7OyI7Hg4UeL+uO0fL84x
	V+fkin1qAvXwBja0gUWyDmvxk+SfgFo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667748;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=;
	b=oh42jbokogYJVy/AT3aa5cwaboX8i0Kvci/RLA0eNhOFbeGFjnsh0u+1mNTrzZjb1KL+In
	l5qimYdIa7VfK9NrM1/pqWhWSidKPPWriy1ZfzJLB0AbQAP72dp58vhwNrZ6uEyENzMUUw
	9e894H8wqYP9+sc4r0MIlHADar6eEiU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=h0Rk6ln1;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf17.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261207182224euoutp02ab7b9c6106456e6b49917dcc2072d5cb~vC8tabt7X0684006840euoutp027;
	Mon,  7 Dec 2026 18:22:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261207182224euoutp02ab7b9c6106456e6b49917dcc2072d5cb~vC8tabt7X0684006840euoutp027
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796667744;
	bh=0wm+2SeVF9k80PQm3mNhUWa6z1tmGrcYwzMe3ArRAgc=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=h0Rk6ln19s80kwcezpd3wl6zDMTTNYa7eb4kfnzNfkb5qWadcZuKHKWangcMcksbH
	 VH39eXJuwp68O/lt7OZR2D6d1On56TjsoLv+oyJBTvInAHdjkp83vI1JKCxa1mAfZ3
	 mj9ln/9YlfKpK+OZkoOwAbhuw69o3AO+A03ANLWs=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261207182224eucas1p1b7586d4bf92053aee53ef12b4d9d223c~vC8tKtd_z1164611646eucas1p1G;
	Mon,  7 Dec 2026 18:22:24 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261207182222eusmtip15a8acf0127ba68b74a827892d5bd1447~vC8rOi5Mm2962829628eusmtip1a;
	Mon,  7 Dec 2026 18:22:21 +0000 (GMT)
Message-ID: <b4d2a4cb-50c0-45ec-9228-5cda23e21fae@samsung.com>
Date: Mon, 7 Dec 2026 19:22:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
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
In-Reply-To: <axYg7RGyOhgTTheN@google.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261207182224eucas1p1b7586d4bf92053aee53ef12b4d9d223c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
X-EPHeader: CA
X-CMS-RootMailID: 20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
	<20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
	<axYgcgKnVdGxkv2M@google.com> <axYg7RGyOhgTTheN@google.com>
X-Rspamd-Queue-Id: 47D0640014
X-Stat-Signature: kdy8ybcjykmbt9bj1zszghqkwytr1g9o
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796667748-159823
X-HE-Meta: U2FsdGVkX19K2CNWjz1yLZ2Og/rd6/JqhNtzwseaXr8J7AUX9QZo1WOGI1nKCScW7ZPEAZzrvOuuUym2VcUrPcdvzZ1kqZXoZVBc3q5fnxl//uObFulgQiUlX1+FwLTE0/XLZQyAAvUUhplnouNPhXuooEe0BKDUcKDXG7VE0jYlwR7jUx4w/7asbEESZk9CpIrj5Tjv/H9+WwvgjxvJWHkj5pZJ8eHAZ911II6TeVUv9C/ZKCsJLX/58+jPchHqsR+nEk6T8F1wj5WT+HsWqGMotulrXFjFVgXbmZ0rZJvuEEOuel7pR/j6E0ziA1TCm40abbr+YqAzT3oWEvDYA2YpaVQodyvH2AzjFTX93a3AsKQwBLusODQRDAUj97UjKCNF2/wD7CCsQrJLuRH4CfZg01GlCctjzAZIB++JvOfmgsJrbhniE5A3oPP7zRzznJ5u3J7cNTUt0fE3z9QjpI9m2/qnzy3SKsLY7wv9JBy+D/xx2xPsZGTgZ5V/cWiIxcc2nGksUvl96iLblIKJGCm9O9oh8IilmJQv940R6YNRIGwPaGCN2OJW46oS4/BSM0auiiBYYMkjBMfOqsxu1u9U07zg7yVyhGQpd87fCjOUcqtQp8ng+O4j0o9fmzsYMyugGCPTZAmv5F4Gix6er4THGoHlumRmYjffnrl2uKKsEmju7Zw+rK0gkhu4L+MPa/Vms8lcqIYcN+KUj0TCY6i2vcmQApegVbOC7dpq3hJ7Iqg4xfKqpgGzzeQGl8epB9bdepJZ4AtP1ofrDYqBZv2B51d7fxc1dZS93dSFv6TLjE4RZmFGtmNbcbXxHCEVXyvFNo1KRxKKE1kU1XGvigRgCLEa2wtvRatGkDHkdc5chMYhzRGoYlic5Ys3AbPwJTSAeQkWpYKTv26tHpFbAub+gIKaz9qLZfWbUc1dO4b4Y+IX4YSM2QUQQ36kcNA2kw6PUDrw2jtCTyRmwd0
 WghU/yo7
 M/F0ZBKKYLf1cAs/ERGeGV1t0gn07NZnaaf6pmsYfimu89DYVrSP0pbkte/o8m9PHfKaFO3OStnWSmp6wdn34F6XqDs9B3FwVHHTywiY8C1fFELZAglObU87pcTKk8zIXFrMbahhcPfP5ZZKARVGUB3vuSmRWjttK+FaC8BIngUIvaNAtROGYwDqdsWi6tdQqSqf+AQIlZUR8ELCyniJhxfljoFV0EJk9kzOygILZMEPUJOrSBXn4ipxbtt1zEBdCI4twGAygHnnsm0p7uCSeRQi+mQHYQaAUs1GP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 04:01, Sergey Senozhatsky wrote:
> On (26/12/07 11:58), Sergey Senozhatsky wrote:
>> On (26/12/02 18:33), Michal Wilczynski wrote:
>>> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
>>> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
>>> than x86_64 has general-purpose registers, and tests for an external
>>> dictionary on every candidate, even when none is loaded. On the 4K
>>> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
>>> replaces.
>>>
>>> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
>>> up the hash chain search without a dictionary": input without a
>>> dictionary gets its own copy of the search, without the external
>>> dictionary branch, which checks the maximum match length on pointers
>>> it already holds. Output is unchanged.
>>>
>>> The pull request is not merged yet. If upstream changes it, this patch
>>> follows; once a release has it, the next re-sync replaces this patch.
>>> Note the change in lz4_deps.h's description of upstream/.
>>>
>>> Link: https://protect2.fireeye.com/v1/url?k=5b5d5526-3ad64061-5b5cde69-000babff99aa-cc3caba8e94f1042&q=1&e=6caaac6b-409b-47c1-97e5-17a95b024f96&u=https%3A%2F%2Fgithub.com%2Flz4%2Flz4%2Fpull%2F2216
>>
>> Worth noting that this and next PRs are not merged upstream yet,
>> as far as I can tell.  Do we want to wait until they are merged?
> 
> Ah, #2217 was closed in favor of #2230.  It probably makes sense
> to not take any un-merged PRs (now and in the future).
> 

Agreed, the intention is to carry only merged changes, ideally released
ones (#2230 is merged already, just not released yet).

I carried those patches in v3 so as not to regress zram, as explained in
the cover letter. v4 will drop 16-18 and take only what upstream has
merged.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

