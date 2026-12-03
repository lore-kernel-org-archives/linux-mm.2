Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DED2606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyLBoKjL
Received: by kanga.kvack.org (Postfix)
	id 8842F6B05E7; Thu,  3 Dec 2026 13:16:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85C016B05E8; Thu,  3 Dec 2026 13:16:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FDA76B05E9; Thu,  3 Dec 2026 13:16:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4AC176B05E7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:16:53 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BA4041407FE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:52 +0000 (UTC)
X-FDA: 85503477864.03.E2C7CF5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id D48361A0014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:16:50 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AyLBoKjL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321811;
	b=6J8Ar0XTlYfnY/YHeeNrto+eoa4ThZ5Z6N+CLHR/56qOmGgz207oujCcIGEzzqmoCmKsca
	EkTOAVcTXh2t1mtrUfs7xLpY7bD+ZFUpyCTuGj0sqxf3sOWoFIzAVUD7sVwPIHlp7xtYEO
	rgvIanpKBvGL0aJZ7mL/pUs9hOMvIKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=MrtUvdQcdfe0Mj254sfmyjOZ4cF44VwdqUqgSH7TRF8=;
	b=XPkxUKULkT4tmeuVEsep3W63Yxi8YeLOpO0kam2LDfRLMFzfet2BwyEJ0PGb5tLd613i4m
	5vY1kUaV4b30a1WttGkjVCBAgY7jDN1uhMGm1wsTyH+aRf5YR7h+ESZF6HGqdeohfiXCPA
	y9G0ATCHyslP+OQAVToE3nahWmqFjdY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AyLBoKjL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 45353605EC;
	Thu,  3 Dec 2026 18:16:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23F61F008A0;
	Thu,  3 Dec 2026 18:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321809;
	bh=MrtUvdQcdfe0Mj254sfmyjOZ4cF44VwdqUqgSH7TRF8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=AyLBoKjL90DLo6iWHh2TMXxzJC5hz2Awk8ekv6ugqbVGeYX5yHNBZU7seUWBn7Ai/
	 FFt6TaDhF9YOFzmmOjGLLslkYkMDuBbYE6IM4/0VSTNzkPs8NxWlhx6lazsO/Nh5H3
	 xHSUCPhypYGrCwThXfst07Gya4kjUfhDYeBNNccg8iFC/1menAlo3ZDGoNs2iKi3wO
	 4Yoqm7InZ6/fjbUSbNpT5I/7Wz1wJEKpdbIEOVcLH5+SPeFJEKDMOjw1Tdw3CQL5mj
	 RR5BRnU2erBusL/bbegxZw6V345hVSpFxIKDQx15QDnFRXWSotK3pPIilQ0zZEyjxE
	 eMjrzpy7r6XmQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AC6380DBFD;
	Thu,  3 Dec 2026 18:16:49 +0000 (UTC)
Subject: Re: [GIT PULL] slab fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261203134945.222052-1-harry@kernel.org>
References: <20261203134945.222052-1-harry@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261203134945.222052-1-harry@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.4-rc6
X-PR-Tracked-Commit-Id: 0983f88e2d6d734dc35cd9ba4f4c3b4082555024
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b51cf74eaf619ad60b5334d112c12e40eb6eb664
Message-Id: <179632180829.109876.14579175801673692123.pr-tracker-bot@kernel.org>
Date: Thu, 03 Dec 2026 18:16:48 +0000
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kernel-team@meta.com, Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Uladzislau Rezki <urezki@gmail.com>
X-Rspamd-Queue-Id: D48361A0014
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: b91gj68spsjdepaskhywwcf8ny68pjny
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796321810-162732
X-HE-Meta: U2FsdGVkX197jrtBmDBblTNV6au0mWloTzoR/NypqK3loiMC+sLPEsOpVgAbwPHpDG0CFaoCyyywBBBXAux+CrZ9qp+kP3UsN/7QX6VIz8KYLo2ECfV7qluWy+e1vojQABDju68hjfmEBs7xlBsWBQjU+rpqmyy01W2Z8aj7xXNDRtHwV6umo+4ZHVOt3Ff1+hGHrYIUUmB1NjqevdMDaoGEmfC9KIBNQsSSFd8NcKgIrwMyTPK4BmlSHIN2QPeI83r0o0J8pV+12sjxxpKKDaxc/JrF7PCRyWhIfCpkWE49EZPXaYtOBAmaS4Ul+epQ4bVXxO1GikLUxctncpcm8y1ori5VUrthRJ5QKxTLYxrw0YPDXY1Ig4rxMIuItavlF3JO8LOyYLFT+kiPd8ToeLKHhLYnJvFonD+6RsfQNNGTNbaLj6fhHbDk7XecCJPO1A7xzru73hz2JWooSAOYSMXwrNGT92lfkTzKrHq1IqUJ/QYDUZa2jxgZeR5LCszHyv1BoXWqemQPWJ01RAvzrFLJncWvIt9HTa4qggbLI/asQN9WGRH5h0X75ppE/4ptZ1tzVwnFyRGHP+9tdX+219xQwqQd3sX/3rhvERJuVPiQfMxQWm9sydqlRawwHbc9kGZVDpv/M+4z/02cbdsQL3HsSVF922Lm40f/SqvySRgDsqybRrvwQ1K1o2OXPgfRXaRSmUSg27XQY87O5vVsjx9lUfnRk+aaoUq5rFYxdJH4sDuouucGR2/XzHP2S3pmp9dgBAG/8/aZYIzmsVowp2FxwdoAsZyflpLmUCgOe5j+WIPmkGbfQVqss+0L32MZ1Uou6LrbzWdSWhFuM/gIv7F25Q7/HAp8CXOklIVEEDVEQuz0F+kHciY97+68WukKzzQMqlrf6cGxXfiNXnYtx2uQdkjl+dYwVFF5l8ujhsrUQV23dKw7yqyeArH8bH6L9zfzG6YZcC81/3gh+w+
 +yncQK2M
 6Hl21gLRGBg6B6nB393sWytH3ENzhg7oYBefqRHPfp19GId0Q4lOA6giQAYbihSvO2fG9DNBERjE0bx4iYo0tJQokJjoelkcT2V2vhK2jVeGLFV3o+lcY4vE6joMCeyOrMxRTqmQcdy5Iz7gR/lqICWioQh70J1trEjFYcWvy+iNC6nUmF9ACMoGvgYG4ZbHVDCJthu0qICQsQ6j96VIuhEpA2p57RhSlunhOUEfjwuJ8+av57tAgs2/+CuKj93nCXAwyABIRS7wMhDRQdwId97dWd0XuVQHuu4/heWQr0ojHYm0ki7xewVAhMYpZglGQn7n3aUXthrkHChVD44NNWnf2ATSjmbJpHvwHxMYcKoqx8XqGbMuhpgSbNTKZfCzHkJLYqfTd7H7dGd/nhp1XMZtjU2NKbrJ0U1fC2l7VpI4Of4eAH0cVM1iGnuPwi3VfbPEBG+q2IuDBgiYi3KPmJY0GXK/RmK5ZSb+lUQKPspGZ2n+YkAdxfL/q2URTUTFArYb5xX3gy7x8s+CuC21GPP6hTD212Dq0XACS9VYX5m+GLQyYLxU47KBuNucfmZjatK9VOCuTgR7tqC1BNVzpWZT1dDdipJWd9+TvpgK40qmFG5CjAG3qgB9dHM8R5evmSg01v4iAbLGRUz+62xl6Du8e7bmHvFRBVQgC//SH/WJB1+ARxwNBfA3RhN3pT4X/57UJNqc7eRtH/Hc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Thu,  3 Dec 2026 13:49:41 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b51cf74eaf619ad60b5334d112c12e40eb6eb664

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

