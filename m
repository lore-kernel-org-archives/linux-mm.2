Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD027606A68D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsBjnYoe
Received: by kanga.kvack.org (Postfix)
	id E7E7E6B05B6; Fri,  4 Dec 2026 12:14:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E55C26B05B7; Fri,  4 Dec 2026 12:14:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D93056B05B8; Fri,  4 Dec 2026 12:14:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B828C6B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:14:12 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5396B1A0442
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:14:08 +0000 (UTC)
X-FDA: 85506948576.28.838925E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 7514114000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:14:06 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NsBjnYoe;
	spf=pass (imf09.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796404446;
	b=0jVT8aTtqnHf62a8ggWRQcqwDpEU5HeYcCencLSz64QMY6SZ3iAnkCPSmDhgiGx7gw7gdW
	fbJYIczMOKPVkMv0VuFlDHF/hKGXGHNN/NfFhpjeLR/UPjumpYxwWrmDLRYWufsBfEadp4
	ZXvgDxOR225KLAVEynX1uX04vnfaQNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796404446;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=fTIJ9YF8Aj3A20Hu5mG39Et83lwhYWzeTPI2SkObrfQ=;
	b=0vZkWK0ZGS6SFniA1ARK7QIMXiiKl7lm67EonlsFRYttQLgFCvNRRQk5ccHaxCXQYzZmP1
	LJshADFPLYqV6NQp0qQsE4udRDySuWErgllVkjviwVm6CWk4OiWcdtCnpiCigHdumN1ZCN
	3kCamVcYi2N/Z0i8Mj4V7xy1Kz4F97s=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NsBjnYoe;
	spf=pass (imf09.hostedemail.com: domain of pr-tracker-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pr-tracker-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCE65409D7;
	Fri,  4 Dec 2026 17:14:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05451F0093B;
	Fri,  4 Dec 2026 17:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404445;
	bh=fTIJ9YF8Aj3A20Hu5mG39Et83lwhYWzeTPI2SkObrfQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=NsBjnYoekVJELpAHnrAZGj1kZOVPKVrTnOMwMptGJNI0UYcM2qTCslQNTQ5/Af6fB
	 YgVA1OGy3PFG3yHrCDWkHMFRAQfA0GpNJiBXfU6WOKiUxIL0e+LXPSTKbym8cI/4N8
	 UqgQLBmj2p69nrIOTw3YqMaw5edDcCd5RClBHwCuoLzYcvF/h/MZWBs2zi7Aij/997
	 Hs3jyZXTcCNfSQxbyPyVpsMpzoRGZZqkJ+ZBJAnxkIPQrxNHOMlE1wj/WpKHhxKlgK
	 W+k+0BhpJTcPjA04zlih9bXaBPirpQg3mpvMbFx+3lRFbKzy1zpzEMrcKxZBJFeyZx
	 dsUDEnEfnHKMQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A363808236;
	Fri,  4 Dec 2026 17:14:05 +0000 (UTC)
Subject: Re: [GIT PULL] Non-MM hotfixes for 74-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261203140529.b8e4969ca2250a3dbce3f49f@linux-foundation.org>
References: <20261203140529.b8e4969ca2250a3dbce3f49f@linux-foundation.org>
X-PR-Tracked-List-Id: <mm-commits.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261203140529.b8e4969ca2250a3dbce3f49f@linux-foundation.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-nonmm-hotfixes-stable-2026-12-03-14-02
X-PR-Tracked-Commit-Id: d9472b052944503f2d43787ffdf52fc822b98c5e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0d72e70dfd66108a44c9b6a8bb7f04b3e9b07ae1
Message-Id: <179640444424.1284963.7957488673780209529.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 17:14:04 +0000
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-mm@kvack.org, mm-commits@vger.kernel.org, linux-kernel@vger.kernel.org
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7514114000C
X-Rspam-User:
X-Stat-Signature: pqft16kxos6bm37fqzarurrnza9in8q8
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796404446-953991
X-HE-Meta: U2FsdGVkX18vPf19YyS8GiMB8/YAqNmSe+kjEdEOqCJ8cnFdHgY52R33c3fMC3sK6U90x/EGXBgM7wMC2I0z1NTOzDKfYtyTyEbPns1aT9RvCj1wTO0d/fOntmn2ST5H9QAxAIRHINiSppyx0le6NJyOp0HJFrtoOTBIjNJC1v0CWI6/zyzmoqrdQB8Yqxn50Kx79IqlgUJTZKnehVGj71wMJfuVApEahIFX6myhyjsR5xBR96OCr1TnYISzs+3CRIffVNjKCTSOwptGWr0EqSoD5lAelgQBqjZClZSMwhI48W+36aONsN40B+1BKACxYoJDVjQuD6x+GbdLbL000I77N+aW7n8tG9vLZVi47jgkGe/FrmaDdozABIj2tWezBq8U7sCNSRrFvajxZ4JrMtNbpJYrptm3HFw/T/lWrmys+GCHXENGApakUhLEjw3UmTDbunPZC9/vLNaKo/5XojGOoOJLwIxBJ/wBwXQal63BpFBX2bh/McuBsVi0h42ZEBPSSBwnh8XxE1e1gZC0LpMqdhjTbMMPgC6cXlHR8XSBlGQCCYo3TXtf07tlDR8rgQB+5vZE1f9XxWEsQgxBiSyN3qHKeWniw+CTZ4IH5Tv6sH9YLGopIjXfLgJCU10cxcoLwAMBxAiUX+oscricJ5Pn3VKRMXl/BZnifzFmi09QOpErUbLpdmbHoW1RYKuz39ZceG8MVean9Yi8TZsvwKuZJtDZMoKmnQzBi+B6yGbAj+bwantSF3bvhllBsrGMP9qs8mjIS5Yw09DxZpYOwNgsNsnuXGD14IWbO/zkT2SP7/aDRAtKoeFhgjkNriJcjHJt00jrmD3Vc8TtiKgaLMRyS/OAKKN98kh6EwAI++ORDzOncInwv16K1//Uuxlhdo2L7sVfKb2mldqNsf2qf5Be3TGQ6R0IgkSg9hjqZlZMnOM9Lol8Cnl4Hu2ZckM9fJ9Rrw+g9Lp+zQn8Kj5
 6jX6A72b
 iShxwnueLpdZ6Ur98QRfUYBwwKQV5VPTny3TdPUX/fWVoL/5xee9obHHJuT9VK+76U5F73C/xJUM1t9XntyY94sp99GB4SbIMVNe2H6ArhcNkiCPclAF/dr4YmFWpjj0aWyxJILFP7HKqfp35+zucy8ICRXWmTXU8V+pOFEnIlD5vIK1Nnakc7JUAVnatcFeYeTwOSJBvzfrUlOS+0PJRJKlOxBY8Vk1LxEcFKX0FMbjKhm5VvjaiT3gBikO+65LFDPDhuUx4uMl591PCN5/baqo1TlDCKLO10h4vf1edNfcanIjlium2OUdR3GSdFHoR8r25UIqZkf+WED+AJlBw6PCtDNvC8YmvcYz1VxLjQOfb3613Sj+tt5GoRmyEtHYp5lOrIP6cRMN4U5Vz+K8ABu1pQ4MSdWdxcV+gb41qpW1pedgxYbvLEsOIZemvAfrqrfE8wj+St22IqMnKdfOOMruUosL4nCx2ZO/5/qFmA/q+0kRSh1+3v+WDyYAb2ErjhTsqU0umoQ9zPIOGJYggDG4czlZFwPxZM6pu3sxEBxf9jSLZ1zXpOip4aw48yXR4bxpCM5o6DUsMWIQZ84KjikKugjaHbqFtbfEY4svSUnNVNQdt1SHvJjKjnxMb3/hzT3M1n4BzLlVgx9z0XeLEQ27//to44sTANqiWj/NJ+xCH+ChbeL4ZCCzwp0taS5AWartCT28KAIuRG6M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Thu, 3 Dec 2026 14:05:29 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-nonmm-hotfixes-stable-2026-12-03-14-02

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0d72e70dfd66108a44c9b6a8bb7f04b3e9b07ae1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

