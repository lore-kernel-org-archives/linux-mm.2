Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B504606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbiBgYY2
Received: by kanga.kvack.org (Postfix)
	id 655156B05D6; Fri, 11 Dec 2026 11:01:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62E936B05D7; Fri, 11 Dec 2026 11:01:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 569CD6B05D8; Fri, 11 Dec 2026 11:01:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 34FC86B05D6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:01:18 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B73BC160A8D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:01:17 +0000 (UTC)
X-FDA: 85532166594.27.28E3F3B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id E4375C002C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:01:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TbiBgYY2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004876;
	b=hTBtEbuyPJfyWvzy49xsEO72v0lizJJ+GnrTqwxh0cJZ3JP0RbhIaqQH3f5NzZuJgZO+y+
	FhNWxVqF4G85z3ad8H07N9QGfATWA0HqA6ODKfGzvvhJx1YUxxZBToo6k09NSzq1Ucu2Nv
	5RB2xqh2o0vMndJJKdMMJaaskbcV468=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004876;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hfnkcAMeVI1IqFyP9uqQ7waS08gtCPViq+047OiFdvw=;
	b=27PH7dfrgLbXj9Z1rXq0pGyJkUe+7JPGUJDWUx8wJAMz7kVPhgxZBrhPClswEfyHdlamBd
	HmcnYSLc283h4hfaPtmZG92qqQB59uQHNCUybUZCdsMFY3ISEZDNcjTN32Qb7n0FiHdL3U
	6Hrvhh/okGyxZ6LpzhteTierHl+5D70=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TbiBgYY2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8128406BF;
	Fri, 11 Dec 2026 16:01:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90DDB1F01563;
	Fri, 11 Dec 2026 16:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004874;
	bh=hfnkcAMeVI1IqFyP9uqQ7waS08gtCPViq+047OiFdvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TbiBgYY2cpchfiSNbLPDNejckd//Psz/RzmXQ7opYw91/nj0LBcNl+M1b+9TSUgaE
	 YyFHeqRhKyxMpTCIaxdQ4yhOL8ykQ3ldMRQYyVwyw7u8IE6Zz+jR2VnfWqjaleNREf
	 VfT1Sw6BDz/fgQHcfCX4thWHUqjfI/u17+pMXhgSTU5hxIn1LOO7OpkheA+1NigMpK
	 z2wjn+vvyLPJMtb6exgIIEblK1sj+zQz3Mmp9Rk8Y2V2y/S3IgmlG2JeqoRxqwy7kX
	 iWJggYZZb0SUvFVPXg3+EF8DuZAC6hqXfm9dasYmsE7fo+MMuyO5g5YXvqJ3ssKnTT
	 0lut/lgiAbwKQ==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 4/5] mm/damon/core: fix 32-bit overflow in age weighted average
Date: Fri, 11 Dec 2026 08:01:07 -0800
Message-ID: <20261211160107.94770-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-5-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E4375C002C
X-Stat-Signature: t4xfex6gksocpujofczw85z1dpih7ti5
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797004875-960054
X-HE-Meta: U2FsdGVkX1958OcXp1E0ktgNUCu0t+WqP7IQCv6IgJ4uN9MdpmjdGbRkkp8B7JIBodW/wWuTaMp5QZrONgvmjQBB6kEf3AdHMdhuHitnIadBbjaWwgsiCErUd95hUHSRhYEpH+ka8w8zZ9YEUuQMWm3G0+ExOGByLMw3nkZ6nxY9jeXaz0C2web+oFYIUOOBp6P7u4bcAdvXZL2M4ul+jbCOLUerB6XFjyHG3UV2BSTydnYK3C4W7FwOmPi5TBoLthcdy80cZjjexZko5Fo6aNDNqUdnpdWlxPZyLNDzJ06tGqYyPBo64K3bV5mj0weL9fflkfKPeLkgtWXDkvKCd2SsqOef8LbzaYAM2wtNKsvSkRgTqo6CaGpEDFHIiZPyo4DgZQO+Hn0o3Yl16F4GSUqrNx3/ZT60gsOEynRgn/8QVwSJ1eEK0edyhVXvL2dWfFajEQK8O+j9py9qnvxy1XZHDV5waRWf6wIQPDzMYhoLhXrn0QhU03x9ccDxfBhsgG21YLFVCGdT9E76W7y3313g7FgD4S3MLmebpATbsrL1IWP+hencKAmz2Tk3DZoG7DNKKweyZV+BJhCjHMk/s1wrEd2PBAm67WIq9NNQ1IuOUJzW8LqI9wT25oGpmuBxVAZ/zp0CEkYfdCi8zl0JK7NbI4WGZmdrNBtamxO9AKQ/hoQ8HPxS5u6C2tkqfYE45UmwDurWoRk5qpnjwRLPFTYkzQDHIUdwvkTDI9autNCz5439R8LYT1wt5+LTL+pvJKtjbvmpsGpO+JyKse4aJ/JksZflgQiOI+vxz2GXSb2EDuRZ3muBrHwOj49wyYOyyBfalQRYwDR0AJVMqMOPOGDHloAaKHA+gehXZj1dOFSVs8pGEgyMFN7/4H9zR/r66ExX49FzGRYRMJx8tDncchHdpyViQWiIcVglnTtqO1vkF8inI/2lvdNN+0S640F+AEMSXxU7wB5MXhqkjvu
 qMaaJlF7
 8EpdBfK5GkS58uiNCYM5e7Y3CwMJIBYcQKbrC7EIAO7Z1mgGV37FJeZek9NTKxB3RLvOhShhGEwIeNCWE4E51pTjEOgGUIoL9xeMswtssUMdhGK6ABW/9m8AsP02gIdUKkcxKjev/goyQ5Copo2IGfhIZwctOOZ4mJTyTCZrazEPphocy4Z8HnczHRN+/5Duzc6YU6NGAWo4N7KZMa10b3nmMoPB08WjWDU4piEb78U5kEmVx9ZXW5v4UDzd2+y7CIheqTELCxkUHTMx4fdiizmcWHdLkxfVwnD0yujJYSdBoVZv1IqtYRP18Lt9ppibJqwygI39T5HGoFdZ3FQnNPkYPjBLK0uIDtyqPni/yZJYxYwVfOoahFo/q725OjJIi5TjQF5jL7/mY/rXpGB7RuIalW5av3buYQ5FxH97buFgXdZZgUjqC9a1fUOoF+eISa1z4IpQHpSaLayFVaWHtVvH2H0VrIq2aqkdyFN5y1vQcbQboMfpiiEKKU5XDeqoL7Pe2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:09:13 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_merge_two_regions() computes the size-weighted average of the ages
> of the two regions being merged.  The multiplication is done in unsigned
> long, so on 32-bit systems it overflows once age times the region size
> exceeds 2^32.  age grows by one every aggregation interval, so with the
> default 100 ms interval and regions of about 200 MB this takes only a
> few seconds.
> 
> The merged region then gets a wrong age.
> 
> Use div64_u64() with u64 intermediates for the calculation.

Looks good.

> 
> Fixes: fda504fade7f ("mm/damon/core: account age of target regions")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

