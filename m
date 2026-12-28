Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62C81606A68D
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 11:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgRnzJfa
Received: by kanga.kvack.org (Postfix)
	id 152576B00EF; Mon, 28 Dec 2026 06:23:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D9906B05B4; Mon, 28 Dec 2026 06:23:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F32946B00EF; Mon, 28 Dec 2026 06:23:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CE1A76B05B2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 06:23:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 529E01A04E0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:23:41 +0000 (UTC)
X-FDA: 85593156642.26.051A5B0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 97A4780009
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:23:39 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OgRnzJfa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798457019;
	b=G9UbGtBoTRnfFhs4kC22a+yVmy8OEJfUu/qbVsSGoE3/vA1h/4bJUauqj/Rs8dqN0Dd5jQ
	wY9YMKEtRaraUlOgVhPUUwdQZyIVLvAvXJN7fTWGkWPqexDeDKRaLSZ7MhVAa8RWgwr3yE
	9z7coaaK4+TvM5wOt4hbwA4yMVoyxAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798457019;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g9jbubqgCtjJlXMGOqSqoZTE/dW61fv4KjFJVukgl/s=;
	b=kZXrJfzr9eP2YIKn562B36tpKTnomKLUkgDDm+ZMyLjwFDBOYEKpy5qePEjLUVb450jHJ9
	1KvtFdf+nPUS0ULgQABjUc4PrC11ezUk4ZSA+nC71Z0osODwn1qXxmUiR8jOO6FqdYeahu
	92x0S0U33q3isUOvRjwsQlVazXpSn3w=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OgRnzJfa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B4FA60E30;
	Mon, 28 Dec 2026 11:23:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE6A1F000D9;
	Mon, 28 Dec 2026 11:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457018;
	bh=g9jbubqgCtjJlXMGOqSqoZTE/dW61fv4KjFJVukgl/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OgRnzJfa+JfQqpH24SZM7VM7vKHVBJkzEH3BrJ0UohfKFXHzs+NwbxamCB4KOR+BL
	 5LN5m6796/9lf6HkExnL4HpE6Zduoe26CYHHtSNxuEWVXyPrcjlE+tNiMtqzoUzw3L
	 zS6SC/oi1LoXA6wqdqMz/bZ47sRP/pToG7aqRWVYWucTEiZez3MUY0Y1CjGJ9Cxq2l
	 wNaL6LhMECLb8qC0OXME1/MwvkA47s8ttu3IHHK/vBy65vSDgAYTAO8rjW8wglHzWo
	 Jg/9xRuVekKYsoMSTi0izSVs7iu+JZaAYfIOpMXzgYsS7TvvcWPdGak/0DLXwYYiZi
	 H6vqr25h3f6GQ==
Message-ID: <sashiko-outbox-290300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/10] crypto: acomp - Define a unit_size in struct
 acomp_req to enable batching mm: zswap: Set the unit size for zswap's
 compression request to PAGE_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261227112225.32140-7-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
 <20261227112225.32140-7-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:23:37 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 97A4780009
X-Stat-Signature: 8iqsw5on65w8nqtobbstgms98w1ycheu
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798457019-805785
X-HE-Meta: U2FsdGVkX1+4dHVbKQQDnJDoScqw5k50LFCBToyORSMB7a72SRVlHY31nGGxzHf8QwvC3qeT8WbuSn9B1veKjxTeDuoKYJRkuHkvce86pg5Fa196JX43q6/gx3sskwmDlwxRj8UZG1et7yHDe0RfZRlsMn8HAkHSpXv2F/JFmWKdpa2DsAYFNJSeVwCxKDT2tMXpaJhXtWquk7zuhFgrOnuBfZGXuaxcI5R8B4unlzGIgPpA0J763dhSXUJFaXRoEFruSv3kBn+0vDuDAyaU0d74MoLs+A0p/4XFbnrWy1pOjDtgVJdvADfYkvgZLGs/xbN5pv2WR2D0hshYmrwrbQciwOzeRYFMOgc3p7mH4N1siLeOf1UylElp4ix49QJwJDwdrgy+ecV/j8OuqE5N2irXtqBf//RbUREJo7ZPWE2+osp8tKU6+1q1RqXAXwzklSkOcD4+nTyrT65EsyJfRh8h6H7sfVGYgi5dduM1XkIHrohICnx/gQCemlZKdPblwih1QRWsG9CEFs0Si3Sz9T/uZLS8tNjp5+oxYJgY8AlFiMwzDWEU4ssbFPCRsAqkFEjrTsWsumzIcq6c4vJzyeZGHTZ1KkXFLc2RRo76hGr9JRcFT8EcRU1TUptJ/1fZvKdFo0TPVxU9qiZiOKyE35aJN/owRPZ5WDXbpeFJfB0356sFu3VpDenBaCPt+qhs5UTC7c5cPGgok2o2CF3pjrYoXd0itd4wTfeL/khWnsFyJluD8WdMA/rpc8yJKVa6Eftj3PLPbfSbK0xituhcGOM0wr5FeulRbmcZJQtysoEH9Eyq8g+c2OX2UsaZkFYb73qgrjp88NNtCeFpxUu76W9/pCGxU8602YZo2/sagujN3qsEBmrcjCkBShpcXz6C/Z7qh4k7kYBP8U+ThBhc7TSYYx+RZlrScvnNT0DeanOY1OT65WhUy4KbAMzcX2T/4HO+Z7uL2AX458Ul98Q
 zK1Gd3SF
 V2AVMEEECOE8YU6pU6qrx+qhmZFnZOY3T4L2UQih2M+kQtyE9tdBaOLk0Bra4T14ZlNkWm6q1e41zaf8gUT/ZJ2WJ1K8VSHXTwbmlB8p0VTnc15DUI3dNsnl//QKN86Lo6HIFpiCF6+lAN+AbVfhK0UZtEzyX05sc8Hp4F6wDrvtbS4F4Zvuyay8CJU6EuPtu3U/RbHv79bLgjLpBG3YHWGSbA16VcFGNv23X2pvnhE8x7j6vvEKcInPX46s60gUC4W+YybFrNVjpMQ1Z63h4XnOoygRwIyn9kVJE8u/OkfzlgP1l16+MUdH6B1vSv+y6WGBUiagyUy7ONxzsdWh/qY1ERVvgTbd7boQxkCMLl03K++e6o8J27krcggxv/vS7GjogVbd6NHLRLJfNd8TJz32FuErByokkHwkBwNg+OINzBzI2z2hqJDTr+hrAvonh1YHuQ+/Uii8GrQwU36khyhaCXGk8qvpEqilNfNLsfdaU6gmA1aiZ2BI2H0SnIcktnbdgDYqrtkmiFzEnbWy95ApIIvAB9ERXTTOU4h08T2Taoeqdt4mJIs+4DIMsYoyoEqGLtbiewdd7HXEh1qanpypm5tbsAaz2FM4TsCFSo8UFp0hY4aTdIFqVFz4zjTP8vJSFrTNtHq/vhjK4haOtdFJXeXxUnSXrwWvz17e31KeIyzGIAjuQnYqLvhk7M9u89WtmKB8XIk9q95cc7mfN1IVVWw09WteHNGBJ0VtM4K8Bht6NGQ4TQtfUt06Tg5Zyr68+HBynTBCMq+ffIe27xWXXtXTEuEeI2jZlB49YkZ8tdOXPg8D5+Y6moU++7vXSiDyJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: acomp: commit subject concatenates two separate patch
  titles
--

commit 4f55a841f800c53d5c84ed6869f03902879414b9
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Define a unit_size in struct acomp_req to enable batching m=
m: zswap: Set the unit size for zswap's compression request to PAGE_SIZE

This commit adds a unit_size field and acomp_request_set_unit_size()
helper to struct acomp_req for batching, propagates it in
acomp_fbreq_on_stack_init(), and sets zswap's compression request unit
size to PAGE_SIZE.

> crypto: acomp - Define a unit_size in struct acomp_req to enable batching=
 mm: zswap: Set the unit size for zswap's compression request to PAGE_SIZE

[Severity: Low]
The subject line concatenates two separate commit titles ("crypto: acomp
- ..." and "mm: zswap: ...") into a single 144-character line, likely
from squashing two patches together.  Replacing it with a single concise
subject line would clean up the git history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227112225.3214=
0-1-kanchanapsridhar2026@gmail.com?part=3D6

