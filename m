Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEDC5606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=QEfI2K7x
Received: by kanga.kvack.org (Postfix)
	id BACE86B05B4; Thu,  3 Dec 2026 13:12:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B36C86B05B5; Thu,  3 Dec 2026 13:12:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4E3B6B05B6; Thu,  3 Dec 2026 13:12:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 822686B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:12:13 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 22BCE406D7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:12:13 +0000 (UTC)
X-FDA: 85503466146.10.020C89D
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	by imf06.hostedemail.com (Postfix) with ESMTP id 063C618000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:12:10 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=proton.me header.s=protonmail2 header.b=QEfI2K7x;
	spf=pass (imf06.hostedemail.com: domain of dockseed@proton.me designates 109.224.244.16 as permitted sender) smtp.mailfrom=dockseed@proton.me;
	dmarc=pass (policy=quarantine) header.from=proton.me
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321531;
	b=8Z0sZL21z4BDaOhvyl1RuKQrSCfQukpw4sw5xXEYOOInnua2/ZIPjmt/UmXheU+Fafawp1
	4aTs1a3K8MD15wECqNml3w4GxYy6H5H5wYneBq84Joq3ESMuc2oUBTef7rieLwvsn2bNzl
	1zzd7rttFSYlxJwBUEvV+tG8kscOGOg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321531;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kxatHbqi4VA3jPmonTDV53C72xwBVZ4X+0rY+oOec6g=;
	b=r7YyPD7vGwicR92PxdTVOPERFVABVKyCL9r1H6EEugN3dl3SnXmgVQbxnHNVLYNzOZSGjy
	6WXqCq3SkzdO/7f+j5TihfD1xYMzYYP7jvxp8zKQDPImM4Rdnbfg+4lvBoIuvRrJPI1wMG
	OW3zOjmwG/afwIwzpbZN9i7VEgSAGP8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=proton.me header.s=protonmail2 header.b=QEfI2K7x;
	spf=pass (imf06.hostedemail.com: domain of dockseed@proton.me designates 109.224.244.16 as permitted sender) smtp.mailfrom=dockseed@proton.me;
	dmarc=pass (policy=quarantine) header.from=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796321528; x=1796580728;
	bh=kxatHbqi4VA3jPmonTDV53C72xwBVZ4X+0rY+oOec6g=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QEfI2K7xnP8vFLy886sYOgQSvfRNm9ttot2/Y3hp4+MxbT3GPMFYSSqEP0IKtWdD5
	 bwAvz8OrTKJPOYmi3NWClKf8rIazgdyEX7XOBERSq9qTBA8vHC6XXU9oU46DVjAzQ2
	 dMeDL6U82hS8/C50ITdc17HcFGGM9YM2s9d2JzYOqw41OZxuOBCdQf6YSL/znyWlBk
	 FgPzm4DJhj6yaBPykok8io0J227iBysI3TiePk8TvrMA1V6R/ugGvS+mb1hGn+wEIP
	 4Mc5foaaK5ZugnPxRHuk8mIaJTR2P0hUyd1KPjO6Gqy7m3oxdf2EuGzvjHdx4n4fMO
	 5z5tpAoEZbNcg==
Date: Thu, 03 Dec 2026 18:12:05 +0000
To: Mike Rapoport <rppt@kernel.org>
From: Norman Herms <dockseed@proton.me>
Cc: "linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: mm/memtest: the reserved-region array is reallocated inside the range under test
Message-ID: <ClIV_V3fgmi-5fEYDiyiTc_QLW7mIRaISPxuLHEBeT8M30hPPPO_JEXO5a6RxXe6WVZBiUgfu6wxMjEuVhObjvMzKt8lZYZ7rAtd4B7P3TI=@proton.me>
In-Reply-To: <aw_GtjrB-RI3iZY_@kernel.org>
References: <vMVJLf0yL6RHmJWxcxQ7lNvjqBtYE1RxWk6wBUnmhLH5gDbJc1d_b0q5AA6Nz6VJcnNkIw8gStVV925IyeYEvNYiiIChUiaYhMRao8V8zps=@proton.me> <aw_GtjrB-RI3iZY_@kernel.org>
Feedback-ID: 144388465:user:proton
X-Pm-Message-ID: e473f4c9459f8d67255e7b124d1f37eef5792271
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: qf3zkau58hnbjg3ii9xyqrsetzbgsm7o
X-Rspamd-Queue-Id: 063C618000F
X-Rspam-User:
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796321530-650695
X-HE-Meta: U2FsdGVkX19dGYYLFnSkOzlfaEKGkxxXVnyj965cZ1PHS5+pTmgiTknB7F/WON0XEz5irTPs99LDvikgzXqHk8xrdhnxbHUpr2ct3BtYhR2LXFgghUzptOl2zvMRFAvCX7TWjY/W+YOMjHlSf3dxp+LiIg0UL9XMqQE8iJ/aPz4HNypdExMn6MWRfBW8m0vJ31yVOQg76mYqYPS7gWcdIeDx1kvUg2AUN0Ucui8ECL9DyMzGhJMhcOVU126V+79j6fM+h4pyfs25TF+Ahh1baLVzFBvFS8hrOt1IFNJokre0A3VOkd5ULpfPHyv3dV74QhcOzJPB/oQpZgyHy6WG76UYg6irNrB2soHYnLGsiMIGb2VwxTGUlS8BQS1NYsyEWErq1DrRQcy8cdkWmN7v8PHQP/I/4U74KtILVb0tutqDv9YzgjMB+dwiNZQv6pNNAupiW22T9WMyhwcT43V4JXjgu3VpKNrieusqMfXS/6v1GStetLR0+Ph2CngV5D7VsAeFgOhPy8BUS+pRkkK0NPe24o4IWd+hdpYdQXDDdbFXSfxMFtyq4Tsus3yd5J9kE38W3dpSK7VuWcnmFJ5LMnavFpvsaZsUWaeiUpI16y1l7pIumdCeQuN1QklXHogQZkdqc6VPoUWiexEGuAKqusRcXeaLKixb8aE09BWTkaeWHe4fO+Y4aPcT5nlfEq/DhVy1ClXfdso0ESX2UuZCKziRXZjxmg82CHA5lxJPzKHd1KOdYDuid75xlN2MPiKLuorq9EhgRybPM2QB9kCYv8GzRsuZ9aOZ46KMVpxtnsZUogKHYO9TegkbToPfA0Pz0VceJtkh/r6r+CMvHGbQsIGBobtdGksa9eBpW2HlgZbe449dhqj6S5e9Se239s4xGo0qKT7jPn3s/rvpl567bgk3znE+BmBPRtq0zMpOxNxJ3m6onyfFt9M6be2J8CTBVLEfg/dE7IXQEYiZAqm
 5Vs/+X93
 qPhKzIL+JnK7fU91Uc9OZSJCXfqZIJNAFC6k34M8h3K+msPq0BdsQf4Yo/aOxzs2LcqmN0+yrVOw0piJQ1MTrQJkgtaZop3el3PXOZcgjut+JYt4OQWgBOnlL8WrD+YfOmh9alnLCux8v2Lqy2/KyAG+6WXCqdrDbz6vJSLOFs2xv10meaZ7D9nBenBEYzhWP9fvaPXxXqpKA7YBw1rew2vWz48XJgidL0WCh14btz+igED4ZARGMlnW2QPnfi4fhiyEA8l5riSaDiRkaM1zYRhmnrpgVTTpo52noHhg1s9eT6/adU9IhEHF7QcwKsJZwxOgT7S8Ez87V19/zU7hCJP0e4v1F4/rd96OPH2qB1RqWv6dYbtkvFpaE+0AWumVTVGNORfmScUvtLBPGWI5DP0iAsq0f+ufZXzzUzCLRo2AAYuSv5elfFT2ghhCcdAuazDvzA3CgfpIYJClllPOmkBZ6tBYFwkborGGPydLYQ6AHh4SoIL15KyOjULg7WoyJ/9XQMEX4ELa5VU93UoBkIA4rSWB0+IzCy5EKlGNAPw54uubs19Svdqzjx/lvoi9JnXMyyyw1WFqeeQqiEHcH9IIbvyqJqxAAWvhw7YniTZrF5cg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On Wed, Dec 02, 2026 at 09:20:22AM +0200, Mike Rapoport wrote:
> Unfortunately neither of those solve the general case :(

Agreed. One correction to my report: the extra region reserved as bad
at the top of RAM matches the previous array that
memblock_double_array() freed, not the live one (measured again on
6.18.66 without CONFIG_EFI; our 7.3.7 kernel with EFI, 641 static
entries on arm64, did not double). If you ever want a memtest or
memblock change tested on DRAM that really fails, I can run it.

Measured on my board by AI agents, analysis with an AI assistant.

Norman

