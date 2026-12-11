Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C342606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjrR9mSg
Received: by kanga.kvack.org (Postfix)
	id 28EC36B05DB; Fri, 11 Dec 2026 11:05:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 266B76B05DD; Fri, 11 Dec 2026 11:05:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A4DA6B05DE; Fri, 11 Dec 2026 11:05:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EFD756B05DB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:05:29 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 95F9A1A0A59
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:05:29 +0000 (UTC)
X-FDA: 85532177178.21.9D4CD57
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id F2151140006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:05:27 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gjrR9mSg;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005128;
	b=xpKxhb50f56fQ43nLO3Mz+cCOhPdhB8IZFAG8qada0N5jIfJ5Zj7kUhzhiub6cjb4CKPpM
	OhwKHuyP8iU+7KGp6UCk9+LMLaZrusXZRABy0aMTcjoIJWYLEoaBlLYxWFdIxg0iHANZTc
	1OEZzYiXNLC23vom2uzIwyTjgY2dcbo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3ImZICvqviwFTSAHWBxB+wHcT+iDnGddOOhpip/nG8U=;
	b=V/J/Rrf7HQOXrRkYPABGLIOoJdqiJnkeyhfoomv3NzXOBGNztKazAnBX3FmCXqoqsJ+SQc
	UhghoeaQhGN6Az7Crl8bBfdpVOuRceyDl7/2/NUBkudcrjx/VzbUJIYR+65byyYftu/+1V
	KcqBxTZS0YbTUf0LLVTI/oCBMJMTR2c=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gjrR9mSg;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7CA596014A;
	Fri, 11 Dec 2026 16:05:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17C71F01564;
	Fri, 11 Dec 2026 16:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005127;
	bh=3ImZICvqviwFTSAHWBxB+wHcT+iDnGddOOhpip/nG8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjrR9mSgUVCVaRvjEHEu8YV0BsFx3hkTs6SR7qfT5cNfpj7p7sNB8X47fpfH8bUp/
	 gwj+NCOqNkgBDpYy4RUq8uod7IoIx4zGGFKlEGKywaAkDP6H5j+01ue3/pCEKnvydj
	 H5K2+NYkynFtGtYjzR74vZm2UDSjcdHIofn7T/FI1EO9NZVG6aoc61QQEvvyMUXUmU
	 OytvZRXtQxjVzLOHYJ93tlDdvE3Tpr1Sgvw/azoNmydI8bQqj8dnRAo4jmPblXTBm6
	 4Rl3A99Oyfl2ieY8jbIztij/4bSyoI+kHRPqM+QVpa4rjX63NdYCNLpNRrQXpKgxd1
	 zD4LZ5WEnXkRQ==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Fri, 11 Dec 2026 08:05:19 -0800
Message-ID: <20261211160519.95102-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5dnuofna3hg781tt9944potnx9645nuy
X-Rspam-User:
X-Rspamd-Queue-Id: F2151140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797005127-988508
X-HE-Meta: U2FsdGVkX1/QpijqnCp2y+kQxORnlvSz5C9QrTWB8X7tibk08+j2rolhOwdETcjG3RW6D5YJig7hiudCIllbrDrjwcz5yoJQ14dYqHyrJocI1iXmZHmKsFVVPOlSgvH2oERvzLfMYneF9NAmz5yud4HXEl6QDB8voL+kxYKFxQ5bCNZmFUlxjUWbogTibTSGNfXyKKJv4w9y0sZl+0Pk57MlpsKUylbtC5TIrRYuw7+ygqR7hW4IoKOERtYm1q5JsAiuyCcUMOYlYdXyd7hEkemWFNteM3zmTTRslqSl5nqeaJpj4ji4rF0Q/jjMSxABR0/1bvUPDljKbrpkC1EeTutvBrqFRIXcX6DlhzjlANk1VLK0fg6U0z014nPcYcVGUswfHA7how7jhZhYBqEDQoOCDx2auZDT/eav4THWGDd7eEvjJLAeEamsQ+aCtaclAZpLLVJryXukC2CHXL2mTv6hcVKjadfyPYlW6zOtufYWu+gmhRLU2FG5NcK8rb10iV93PfPzKZfID8jX5yrGTNsKFnTIpU2SbciSPeoTyDGhlR/dX90NU2nnhwnt+FEzWsT+tK+8PKm3zO4dliBksorxO6Vj76KqQXflclbOz2t2u1WAEbuF+GnH0Rlx8urrkNQjbNqW2bB2CaZy1UwFqx0Ovt/SBy+foGMC7NMlAM5HLLsFwY5Rz16O327LBzSqxMkzbehsxZNmsYefzVEksy0OecARlaJl7sR8l7taUFFikY4Xw2OqByGyC118XEZwoxX1/70ddqfQhxCVf/EJuPw3itV8Zz5VAqdeAdqqG/jCYmYErjR9h1SBJEj5HC0FGoGnDgfwqk1sS1wfIJdRmqIDCfXmjFFo2/mcIZBOYdIFOly3meSQtA7cO4YPD0KSHqAudFsZ9VbuL7NJ7Igw2oW+axSoZm2wFpnjFFTZZu+ib/nd8HmwmwCMAxZyRdm+CtsfSMbBQfdSW+CPSf4
 oZ5gw13x
 5iBBixXtNzpIP8hzTOvtib7vukr8W0htwELxUPny8Hcki2Wd8ksr2U6lKSPO3L+X9KXDtN2LzfVo1ON4jJXIFsXlEL3YpDQ9CVkeHj4JADnAQNWyZ1BhL886uX9NCPgK50r0NQhsEvqxYBWTh7cKe//P00tZ/8Q3l/2UXa0TW22nITdrsuWUEY5lGSJq6uc3ArFT2kQUVkUEq4wys+Zsakp9PNTTSqn1ezxAZCfuEBJSjszrD+eVkDK9lbqdmrAqv9qhxrjAuN94B+4HSeYd79vnvXX1aPvZb1lf9mFpFLhMRtqOSiwCYTAxmRqsTkECClg20iv39sNlwPqjdOdokDujTN6zCTBS/fe5j4o7UVV1mxlJ5kM3kzTgKhjfcvpYIYN9/yvbXNXwYnvrF/l9/pGdT5FZ77Y0ZhXIKGHEE1Q447s2Lkf3X9KnEpUGpmoT5FHehJQUh3i2MUWcm+CHcKXzx1c6SE0yoHQKd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Liujinjong,

On Fri, 11 Dec 2026 11:09:09 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> Several monitoring calculations in mm/damon/core.c multiply values in
> unsigned long, which is 32 bits on 32-bit architectures.  The products
> overflow with the default parameters, producing incorrect results for
> region age tracking, interval auto-tuning, and the weighted averages
> computed when merging regions.
> 
> The five fixes are independent, but address the same class of 32-bit
> overflow.  The divisions use div_u64() and div64_u64() to keep the
> products in 64 bits on both 32-bit and 64-bit builds.
> 
> liujinlong (5):
>   mm/damon/core: fix 32-bit overflow in age conversion
>   mm/damon/core: fix 32-bit overflow in intervals score
>   mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
>   mm/damon/core: fix 32-bit overflow in age weighted average
>   mm/damon/core: fix 32-bit overflow in probe_hits weighted average
> 
>  mm/damon/core.c | 27 +++++++++++++++------------
>  1 file changed, 15 insertions(+), 12 deletions(-)

Thank you for this series.  Looks good overall, except patch 2.  Please check
my comment on it.

> 
> ---
> 
> Changes in v3:
> - Rebase onto the latest mm-new, as Enze Li and SeongJae Park asked.  The
>   region merge patch now follows the damon_for_each_probe() loop.
> - Split the series into one patch per overflow.
> - Use div64_u64() instead of mul_u64_u64_div_u64(), which can raise a
>   #DE on x86_64, as Sashiko reported.
> 
> v2: https://lore.kernel.org/all/20261210024934.1501204-1-liujinlong176@163.com/

Please add complete changelog for all previous revisions.  Also, please read
and follow my comment about re-posting timing that I replied to v2.


Thanks,
SJ

[...]

