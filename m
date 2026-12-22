Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB318606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Al5cR3sg
Received: by kanga.kvack.org (Postfix)
	id 7A32D6B05B7; Tue, 22 Dec 2026 16:00:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 753106B05B8; Tue, 22 Dec 2026 16:00:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 693436B05B9; Tue, 22 Dec 2026 16:00:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E81126B05B7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:00:19 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5D0851C4CA5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:00:19 +0000 (UTC)
X-FDA: 85572836958.16.6BB8165
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 8864680019
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:00:17 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Al5cR3sg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797973217;
	b=xcydycznkHh8OSiJbrFPcCILSD2SzjPwU42pXLI6LaVxvpeHwqAWCihPcQfHbJ8fgUmUhw
	+wyrevVCBXL8ZGtMGd1eh2XGM2j/qFoEVkr+nDce6S+Ey62B0JWTAI9fArstH9zeAerOx1
	/fsr9wfseFvmia+d6HJalVBKdxkdA2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797973217;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=eesnVsNPhGZUkFfX21CPt+zlJ/GLbRjy7IotK0K5vRg=;
	b=151kfGBE8K4Ifps+2XSQs2KfYK1kZOS+aEX4xR90nXjP8b70CB01t4luO0EwsRnhLidKxR
	1qJo/Jug5hc0ZgQef2Fdften22GdcpZNmSYn/cUseKRqTYVcq8VRk6ulgi0O+mI0zq1aM7
	CqZ5kAdiFoXHwrptgGKXMgTPuqgmghw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Al5cR3sg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D40D144D92;
	Tue, 22 Dec 2026 21:00:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9FEB1F00AE9;
	Tue, 22 Dec 2026 21:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973216;
	bh=eesnVsNPhGZUkFfX21CPt+zlJ/GLbRjy7IotK0K5vRg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Al5cR3sgblKwKmarkMoTgm7evBTPvkR72TemlZ7MfY6GoSZ04Ea3DhlQ4JHovPV6j
	 S+60Bt4JDJg2Y6gqR98+0MusgujneWwrueJyjkq8yKTVR6upCwMUUv/5E6/sZc8INU
	 hTxULSca+uW8zVo8TyAD42BDOXMb1HzhKqGtWsQ3HDRkx1kJ+EZ9sAq1CDdEqluK0R
	 byvERSpX5ENbVGT72ay4QzA0K0enDpMSHG0tQqLkTG2qBMwboYk7Y1HyJTiaYLKN0Q
	 Kx6rSXMFBg+bW+WPI6GMAf7y5MIqjhs2Pj0pB+OePrBZy7d1ui8nVk7g6q4NRAKJbB
	 AIJVLVsjwIMiQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ADD433808236;
	Tue, 22 Dec 2026 21:00:16 +0000 (UTC)
Subject: Re: [GIT PULL] non-MM updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221000001.af53a0c70bd8c25dc0da3f4a@linux-foundation.org>
References: <20261221000001.af53a0c70bd8c25dc0da3f4a@linux-foundation.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261221000001.af53a0c70bd8c25dc0da3f4a@linux-foundation.org>
X-PR-Tracked-Remote: https://lore.kernel.org/axle5mNgU8mC1Tn4@sirena.org.uk/ Thanks.
X-PR-Tracked-Commit-Id: a96e503e1ea8fb1f6cfce089fe1d4ea76dad4470
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 453cf5ed1430f5943f319719d9e0136dddd0f75a
Message-Id: <179797321566.1264424.14678946597506148178.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:15 +0000
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, mm-commits@vger.kernel.org, linux-mm@kvack.org
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xuae7irejd3auqhx3rcd4jsomp38wxg1
X-Rspamd-Queue-Id: 8864680019
X-HE-Tag: 1797973217-235477
X-HE-Meta: U2FsdGVkX19SThAfwyzWRh70Yf9smnNUVEMCFw8hQqBuQVVjwjqrRvYBWYF+w7bNOp8T5pAF4Y8dgstid3FfyOQnL16SdHa+Y6OYMRX2sv+xxl+rfFDeyootJmV3emhTVMEIMC8U9aTXgRwVqQlnh5gCZPJkT35U6sbSaaH4i40JePNH0ssT9EJzHuXxlKME9EJVgZl+KbwFWTJsSDzsUQ8+PtbU+sjt1A8FYZb55O149aj/A4LJWyxmJwjGIuC3us8SttueNtV6aCrDwqngD5T3yXlriSrQ7XUu2fzG0fZzrrcMSwYmfK5BkkvAXx6ccPEobzLgUjPeAepksgv0UXoCIJfwTaEosPdW8ns0eViv3hdWZeief1B1l8r5oN2BFd7F11eYpLTc5QTYIRdzq3bA88JpWWKuHf9zJMhwlzCAj3Nmn6zw8w7QRayhvPM0dA95mp/T6bLiTJSNdYR1ZIpsPFuNbh5Xeahk/tfdR9zUGZZ49En7XWXKQhWVnkbcRWJNxLk3vxBcwS4EUvFUaF9r06+F4rE468hDPcHFYN8PgM7oqQFZnpQYXmqKpZBSG094tc3nHv7inKuB3W5PPme+JvqZnpT5EXYDUUpky0ehzDotOtg/h9XWdn3lA47lPsZNJ9xabneaWYkFDF1GBFEI7Mr49E9/rNCrjo7i3yn+KDrmrsn7dh9AYR5eXM02fXIoVndHfunUlnFFwH9mlFaAVP99OSCMfd1gbi3C/ak3Id0XjyBaBTX2cJFjy0jKv8mGt+p49XW2qFhluEmToGmEKlCitfUj8TmpoeGa8EePrpMmcN0ponLcbCephu++Y6g8rfN+uE8wDjSxgHo/+vgCNO/jc/ANXV9BxAavt9gbArcs3+AKflMTgvH8CPEmMu2Yo4wBrzL0jPcD4NZMO02w505R49qeDiKuCfGd3bngEweJLJLZ4chQOuID5F5RyEkehXwgFR1yY6aSn6C
 rWJGWA2K
 rvN8SXneDUnNyRYvyoYUBv9nTtbEq5P9gdBhbGmvUT+7HSwA9xQKWJrf8y0YyqRxiVVVH63vbyB3sDyUk0y7Bblmjh6j/qsicBIbioNCF2NHGP6/WrXD+r4xfdQntLGyAZrcsKw09pjzxS3s01c6L/bJVAodbjeqKcyk6q5i2Xxva/XyVMyX1Y03q+WPHCd7pSZhQsBewPDHTCdyVFQvauxzuR2CXzFPB2W8cK20FUXOWO50hmISMJbdgfZT5zmVqJR7ltUD100u8C9ZpNY3PkzMvuCeVO9o+HbzJdlUHTU1y/5b+2m5dFIDhqpPOj6+FlZ6gUAwanfWwOaijHYdeLzXZ7ox44IxoqdssU8aIIquzb7NZF3+g2PvmVcRmDPXFC7eUxQvF5iyck8IAH+JQMnsspXwizHeoVKnTTNVzXKiWLUO9zz9gcxsnXNkJm9zxsOd8d1SLIK1RUbSskQH0d12vLQXNOoSY9d8HbFOMVkQK6OAcPvy41VYhIN+9mO7ax36EvPHPjkN95JYzdaiOlHxW5X6a4+3TXqUXpcfTeL4WqL1o4Jp2EgF29NYdOba+v1DmszBRtdGnmNCbAgT+qkLVdm2z56Om8y13
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Mon, 21 Dec 2026 00:00:01 -0800:

> https://lore.kernel.org/axle5mNgU8mC1Tn4@sirena.org.uk/ Thanks.

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/453cf5ed1430f5943f319719d9e0136dddd0f75a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

