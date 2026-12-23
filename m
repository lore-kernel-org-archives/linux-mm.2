Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DCE0606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A87CZBJN
Received: by kanga.kvack.org (Postfix)
	id AEF1C6B00EF; Tue, 22 Dec 2026 20:43:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9F416B05B0; Tue, 22 Dec 2026 20:43:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B5946B05B2; Tue, 22 Dec 2026 20:43:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 75C8C6B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:43:18 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D27EE1C476F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:43:17 +0000 (UTC)
X-FDA: 85573550034.02.B412287
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 3D921140016
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:43:16 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A87CZBJN;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797990196;
	b=V9C28vb0mp63oViHVCXKJo5wnBT10IllCeXq5M/NT56hCI1veksp8PN4R+VCaYCXN0dw85
	ILO/9OERXQu3INvHNasDcSZhz9ofaeQ0rBFTjzQChS+pMOZRKtZiG3Ljd6zzmudGW61dZ/
	kwHXnTNJzVHfTiL/8Q1lIAOayglyGzw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797990196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gXUUIDX9ZyrIdVUFZXM3qA/PJdJpv3jiKYqbFU0FnZQ=;
	b=3MucnYiz2X/JZcBgUy9Vc60AAS8QgugJMqV+r75lrFszjcEinRvlkGLHyQBBZv1XRBZkV7
	aEhJmpHDAzjMP2id17pSV4izztXRs0RqjAhoExpz+CQhzVL8sOoq6goJm69KwU5kU4gG6M
	7Gv6cvjhVb6MPOAAGigXQbyoolypo/M=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A87CZBJN;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ADF6D601CA;
	Wed, 23 Dec 2026 01:43:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBCF1F000D9;
	Wed, 23 Dec 2026 01:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990195;
	bh=gXUUIDX9ZyrIdVUFZXM3qA/PJdJpv3jiKYqbFU0FnZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A87CZBJNzfcMo9GhDKBXANcKuQaufBi2wU+4Wos8RsoBqE3grKvPBrAi+3k+d9kf6
	 TUoguaboBS/7Ymm4RRnvBvCpqt/8PD5zGU94EIDT7D3H5kxq4hasEvvm/VnOORSKob
	 hhH8o7iyY/epI67kL7PNx+pOlPTlnzpztY3j+C2UbywAmROQYjbEz46SyvFuvZijav
	 wHVAIDqCr1bLY7Y3M2Ci3qdJuf9z+F+N4XyFwvTi1nsdGIsIlp2QfW3isjJp+oczjj
	 lJZ1I8Y0TkNONEdwxt9t6mAMYreS2vGlYT73WcuBkU//KdVzaxowYX8VLfBWuPxITL
	 4FzLBabEBBzcw==
From: SJ Park <sj@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Yosry Ahmed <yosry@kernel.org>,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
Date: Tue, 22 Dec 2026 17:43:05 -0800
Message-ID: <20261223014307.95163-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CACpmpod2KGWfbiVc0vSWunuE4yzVpwMxn0F62MzaQ3hheYHUuQ@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hfmiha4eghgsdperijwhiju98wyjkz3i
X-Rspam-User:
X-Rspamd-Queue-Id: 3D921140016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797990196-813382
X-HE-Meta: U2FsdGVkX1/bMjm/PXIrFQL21VMdL+gMeEd7UwBzYeX+U3rvE3Ld17dtdDirOZhDkvLctS/nzkMuIQwXLzgQq4LtjcR0Oa9y61VGKyFIyTJPfrv4b2eVVstY95S1PFeF2TvCBlO1Gvmf5FDQq8UBOU0XZCqw57dijeMhC5zBX/YYQN64b5frb0LqQasdNnyPZAiKwebAEO48AHgaiQg09Vymsk0SaqE1XAcrkeyGX3ltAKkM2pIwp5WAH0k/oHuaz+0Yx4LPM3Q+Cl+cL/Cql4/v8YG7bh48gn2nfac3wR40H/r9jjPHKid4D7P82I9+g2tlx37cKoJOAyNIdFFfi0YHeDKcb95Hu7m8qDPCW3dfv+nJG0R9Cjk728vGhSTDnNbxjRDRA+f8/Ge9Z/3cG9G0JSGaSLsH8AAneHZBOSxmF/+9VjkmS1lIyzD9ck4n4a5NZpqpy1a9QWx6HHQdhYHhYKQ0j0SJ5l++KcHQ/I8rrxAFfqYTlJJJ9HIq1xFBCPeVv2VQouj3PvEc5N/QggvBp0ZQKK++YQsRZVx+NsSomkRJAZxcK5JszWEplajFeSCbrOHo/QniDIxf/iVhQkQDzoBYPbU3vo2sAGud/UB13p7ebQlfYHoiru8pz1ZOgr/gAV2IF+tmoakbv8ctvjCuxe0sJvp+tO+JWlNm6EFAD+Yt8NRTaKnrcjNDNnFj5f/r40YrEKrV1nvTgcEBBcIG9LnybPPucW1de8eK6r+T0icV/AnjS3CUDV2HteWkuwTKUa6Vgjy8O9ou6FrlNO+BaHAAIqMshd6DJ64X+8MFy+zd/5dVT96tlh5fWbgPYfUCGWguDKE1epNGEScyyceTk8kgkNqcGdHf0cjxmgbijEUTKvWvYz5H7IejghnG2qgD2DpDuPX2eVkd84Qn3VIlAinjlbYc6qS4bW46Mpz4GAU2YiIPA/zWbzmFdE7Af2R0SEramj2EG8l0abS
 QworD6oX
 CsWPENyhZVg6hb2B9I3S3gnJrd7Fq97KLxA55x0BFc7+2f2I9q4VqUC5rseQVrVDpDZSn9qEm378wP09CRVCgwA1pgKwJ4mH7fiR4nLWtexhcGHKCNVAJjiYGthS+g76jYMQdBQ9o9G5FmBbvcQ3Vcs0YGR0qpLQRIvQHfSXzX+YtTogsiew05Ju0pp5qFKc5QzuDpxF0wODFughz8Sba1xVNytgt/Ic/9Hj3s2qNj7I09FqfXtVUYHzx28+VaWcWdLJ/TDN+ESZF+rcVbZ/cRJt2Z0i8kjnYnVueyiN/xOetot2oxWtdcC8PFUFUj1pGKZ7AoP4FCPi4Hz8WMJkYNALKU9h0vrBfikNFLsdZg9i6A5R2nS2wwtZYiM+KNh9RiPipsKguGNg/sNtn30GM6QHm8xIXNR8VtQwSiUKOFeZDMo0tM+aRP9CGlrz4nnHjAmkdfgLFVVxNF7EXHYklpQ06E3/MeKErhY7UqEVAF+YOE/DVdkaae+9/1XBhz6PUINRS7fkbVmtE5DGoITMjVJsvOpp4DXplDOq5Y0gC6LDN251qyRQHcCRdFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 13:58:10 -0800 "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com> wrote:

> On Tue, Dec 22, 2026 at 1:37 PM Yosry Ahmed <yosry@kernel.org> wrote:
[...]
> > I won't discuss this any further. Drop patches 5-8 if you want to make
> > progress here.
[...]
> I would like to get inputs from the other zswap/MM maintainers (Nhat,
> Johannes, Andrew).

Just my two cents.  I'd suggest following Yosry's suggestion: focus on merging
the first four patches for now.  You both agree those four patches are
improving zswap and acceptable.  So I find no reason to  block the first four
patches for the remaining patches.

You could discuss about the remaining patches after that if you still want to.

I hope both of you to have nice holidays.


Thanks,
SJ

[...]

