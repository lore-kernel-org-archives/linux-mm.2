Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CEEF606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZw8EII3
Received: by kanga.kvack.org (Postfix)
	id 8B3D46B08C5; Thu, 10 Dec 2026 11:43:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 864896B08C7; Thu, 10 Dec 2026 11:43:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77DAC6B08C8; Thu, 10 Dec 2026 11:43:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 57C506B08C5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:43:35 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DA59012078E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:43:34 +0000 (UTC)
X-FDA: 85528644348.07.F93A862
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1972A1A001B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:43:32 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cZw8EII3;
	spf=pass (imf19.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796921013;
	b=BSgEaXLS9z7VSvCq8+glmJYOBLtchqOX87JRKFsZuklHXp/sNrJTkDrUFQgLrOcetGdIv0
	cks88VljSdT802OWKPDZrMHWZr7VintUzbch1ksiiGN0sG6qpyRGIc7/fs/sJWuBJQRDUa
	6nwZ/ezXlL1AkvTqi1/UPnVHYGNVC2A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921013;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=QBKHfedhJhpUkGZ5Y9rICRMkvo3EjYQveLBAbHxPQDw=;
	b=CBLZMT+LKimRDYKs1n/vTDWxUGmQdpLmGl8BppR92BYMyYGKBe5TtoI30aCrjVQtJrKknj
	+gtQyLVtlMtCI/mFckIv0RXJIrUqLN34n+f43ZQIMivVvVfUcOFS0P/Uj8BUThqfmgSffL
	Y17fhYMAmDC8ifFrMqUWilDAQ68ErTA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cZw8EII3;
	spf=pass (imf19.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83690442D2;
	Thu, 10 Dec 2026 16:43:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F8D1F00936;
	Thu, 10 Dec 2026 16:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921011;
	bh=QBKHfedhJhpUkGZ5Y9rICRMkvo3EjYQveLBAbHxPQDw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=cZw8EII3ViDXMdJCYbCLCcQYRL39tfBfrxWqXOzFHcyrCgx5jMcrKOeEPWXZnCphg
	 91HSnwGTqaso/MjIlK24vZdLlmwheyo8wh5Bxi0y0PcJOxwHQ2Jc8G014ha5Cu6U2b
	 WnAkAKtSWvmWPmhPX+DSyjXKdJTM3aZFV0QerWa942gKoJqgNA4GuAXO0DVY9/i5QL
	 ySAPOroeqRxHZSiKOjm3uz9jUEaZRLh7Y/fduJISpfnFKDQldAJBX2vHSK91gONoCe
	 dfiNXAjmuTCBfF4ayRnglSQ1lruI+k6l9Fy4TcCIrqtOlSkegZIZmABeP6nT9u/jfE
	 Hft6QVzh0vEVQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B6438068C5;
	Thu, 10 Dec 2026 16:43:31 +0000 (UTC)
Subject: Re: [GIT PULL] Core MM fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261210160022.498085-1-david@kernel.org>
References: <20261210160022.498085-1-david@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261210160022.498085-1-david@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git tags/mm-core-7.4-rc7
X-PR-Tracked-Commit-Id: 40e0fcedf9c39c3a4a0100323c101506b4206394
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ecdd76e78d56d51bf195362dadf8860d861b0a35
Message-Id: <179692100987.3254094.1510811929174687105.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 16:43:29 +0000
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Stat-Signature: is7iu96ueat7qms1q8gqjk5f4hap8q63
X-Rspam-User:
X-Rspamd-Queue-Id: 1972A1A001B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796921012-758626
X-HE-Meta: U2FsdGVkX19IdMVdCk4YQF6wN5GkucgNEBvZd/jdno5VyrboY4az9GUd0jsL7BBFJF8IJcFp18mtKRN3ILVcWFwWhSOT8sLEUHeUQQykk7JkPYQCFyAp1igCUPr6532Hy98zCIKVfM6BQwpbK5OrzfE5U1uEiEB9WaudTpxO3kS86kaHpA4DSmRW1XypebhiidFjK19f0fj+e4zTwMpsRRZzy/DIn9PzvGLuaWGviWjeKwsHSCSebf27DeTUKnPWzKnRVwWKIMK4ARz7JWkNg++SEm6j0qPnglQYd0gAaJsIfhtDf6YONGmraPxIxA2DgZeFzp7EkcZusePpEA2vDquQCnTnLOTH7jnpEutYYc/OB1OPt36fno72yqk2glgnau1EErErVxrrF6fHoXPOK0npi9Uag7c+8w/bUE2sDi/ciTU4AWB4lsARKihhBVoWk1bn9ES3INYwVjAzrt2ZnDyZzBu61IfuzEOej4y+y4ROERxZIGOPFMZbnSD8WoNUSUq1W7K5kmkBodLM+SQWMYDmUG5vqSjeRtpZZcxY2y7LWtXEZaXwmJP4i2eGl3H5nVCdtVbfL7h0rXSDmzBzDcpDkl1EABhPgEXooUh1SQlNFX4jE1GXJ5HdJM/OqASP96QEUNRrPw73/qQWBs0mjYE35WGVoglROG7LFhN5fqA09ydtuV1avV/5NK/yGhxqbCDWDwEYCso9at8/xuYfh2x3Vkid0KyCu4+scN7VklfLSyrKkQTlNnWRZrSR9V79xyrApKrO6US9buF3SdwWQ8Qazmkdup3T3O4QC4lehtXaFwFQACb6jkqcEDRP2TqzA3Gx5xrqECPucrvTIyLeOJVaPkbrJiUMA43Ta2rgrblfdXlECfaLGu38voHBb5bXfYpwxLbFgCGHpwqyB7v1IdlmU3uoQucMvuqxF3bXN6uWXa4xHFvwi1NQcH9Xy6VvRm8Y5p0HzZvwdSeeiVp
 r+Ro9EF3
 dGlO6GyrsR9+dQhQXoeSjyRAoc8H/l2FejgRwC5ZgGb2PWReazBJA/bXdeRVFrsLM30E/HtctieYXbtwWOnxuFWM9CUzZ7yidLKDQ0wh1mgLxHJRkOHpE2zz9OVMg0yG7RWWlAqKfwlKhdD+qgjxk7CS1Zibe4f1WL81DCYhVQwSN29B0h3ez9v5FTmSI82FdgZ9U9TmYK7iKTqyCmZe07ncb6njxJxIZfdtdi2i/6DjWPo2jf11sjhFnlTKuX9BnJL+clqPSPkhnlXmbQXvN4S77l1jxJwQwBsojRTebDh+KtOqKguh+diPqmoBKNSMIuiiDnqb/yMClqCUmJQ30bVzOFLbiYxbjbI276pxXgxGxYfqLe4CtzPrSR6kkUMV4fPXCu2q5Z6g/5XZUXWIJHOHrYnAfwIIndun9ptKt/yWb9mWHRoTfDio18im/1/a22rskSOGuu0diDYfnV49eey4gEatB4I30arF18U+LoaG9iTmSAzOX5AvmkfVz2FmIy/qqDb7UDuOUifrORsTdzQbAElc6fHfKJFf4ThcGuLpnyCfrVKvecqnyRgQqsbDdkd3o1/wi1RZJTV5GPKPkRMhy6qFcwUnj5iewoP8V5eTLE2cWzoGBffvqNEfjzcj9QKDvqNwV7d97+hy3uQcTWlvV6NaMihUbE8XcSeGH5S5r6wzHNNYKvPxmGDqblCXoVLNDrSY0IpCdmB8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Thu, 10 Dec 2026 17:00:20 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git tags/mm-core-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ecdd76e78d56d51bf195362dadf8860d861b0a35

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

