Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C048606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 20:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ja5eOiJL
Received: by kanga.kvack.org (Postfix)
	id 1CFDB6B05B2; Sun, 27 Dec 2026 15:03:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 180DA6B05B3; Sun, 27 Dec 2026 15:03:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 099E46B05B4; Sun, 27 Dec 2026 15:03:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8CD4C6B05B2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 15:03:21 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1093040274
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 20:03:21 +0000 (UTC)
X-FDA: 85590837402.13.758CEB3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 75C7C120018
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 20:03:19 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ja5eOiJL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798401799;
	b=Htsvz95JqCF8vU8+uqAdduAcYOrZQE13q0erXVMrgZv3Nvz+Sl9bNDvYJe66wvcTiwIWx2
	6sI7hNmUeaYYyNF2ADL24wli2wSacWG7FrHQZPYu2+dJbGde9AdPtg0b2hcmYdsMuRBoMv
	/lrPxXHz7hHwHzb78cXI342PjmVXiRo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798401799;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8BxiK3tYy9WSDl/QJsdZQCMm4tWOqjTBQxJlr0mJojE=;
	b=MQv6rhUUWS1G1c9OxwWvZsM2Ll++Y4cQw6k/iIuOlPpodQD7iA0FrFPHdB8n+xGCeYlwiq
	3WpzqSFA66V1iyMEatazpY4JMAoclKePmyq0mlUSm/g/TRxi/PTevD/DrXEzi9IoShfs82
	hda2WrKsnbc9pu+9bv+bHoWd0HKyzDg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ja5eOiJL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DBBC360D4F;
	Sun, 27 Dec 2026 20:03:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C921F000D9;
	Sun, 27 Dec 2026 20:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798401798;
	bh=8BxiK3tYy9WSDl/QJsdZQCMm4tWOqjTBQxJlr0mJojE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ja5eOiJLja35K/6dtLLacn9t8SnTGuFk3kY/ohW0abL5aUWsVIx4lD1UZSx0ai9hv
	 KtxiXoE8CjsIulSwHZIQ5JyWVB4FufH0K3Lkipl3F3E6s7+HW1+DN3k6vfjBTUJgiP
	 8CA76x90LkWtAyKYcpj3F80Ks9ueIj1wcAf002V3IrALwQIcCW7mUAk3CKqLxuD7n2
	 OEv67PDvesiAABMYVBvgwti0gfvMdwqnbDOeh7JmcRiR2r9l5l2oj4VLZ4futAnGoQ
	 9uPAcYyg/r0isZ3TiMv66QG3EGw+sP5T+1VarmsrPKbzFxi4ayOFzn4cNMFNYSDw48
	 0UIZyhc1wSmtA==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon: install _common.py
Date: Sun, 27 Dec 2026 12:03:00 -0800
Message-ID: <20261227200301.1514-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227-selftests-common-py-v1-1-a2bf148ec641@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ch98dj96b159mqojnkbwnxmd6hc7oakx
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 75C7C120018
X-Rspamd-Server: rspam07
X-HE-Tag: 1798401799-178585
X-HE-Meta: U2FsdGVkX1+3wF1PsLqq247WHP/daQq0QbhHDhGsX6e9nsYvUgZRObnpg2TguAP9UrBrisqON0cvVgCj3bFvZWyLIDPftNxKgcUrRVxv42FRfkjnrzuBpvdU+gfB7f35ofUDoOZyeBSwHm4zIvdU9SNFYc8c9pAgnE89FViaJudScMSKKghkFBNaXwUoZlkt8yqrnP8yhJtk1XR7guOGxVycs+kmvO0GowR0B/cKi/ibU0EiDWTIe0JsSugA9eZPU8IY5BDHUGolR5KhJimbiTjt2nWYKpDOynG1gIWtDk2OvQew/O0RZrppSnS8CZ+jvA4KSFFFtESFdKeSMXWCNGx9dlr/2gHxIu0DB4Va5HA6EHpX2gQdjNGD2lAcJs9g1PaijDqb5jihRDGSS2shb4E61ZOGy5LFoMAU/slNRjz9SgCkDvHhs8f0IiCKOqyNZULVooB3gwRuXq3DApO/AtLQBS/N9m1hW6FHWzwR3q4FxVht8WZMZi9sRrDto99wqH1N1hw+Lu4R9ITHLWI3aF2geMwWuGQ6wfkHaspYRvHMGX9tiCTFvnZlWkkUGRz9etGCjAWzYdG7ROG3TTQsVBblC6I5fnFf/hcyp2ikjprFz1V+eLM6AMJZugjyD5sxGr7Ced3iy/A4gfLcIWKmJWb2ICUYYN5dGRaKHjh0QaIfU3OUm0vVeQ3IMdcIl4B6MzQxyRvWtKRpuAJHHZfz8SnEl8LaDTwwbrnEwoUofDn66Gp9jbTIjyjxMEaCU2KBzhlyDpws1oEdnzWzV83RD31vS7ncan2gUI/WkeSg0SP9YGqsUiZMLdYJqqoKPdN62MBZyGEpovumV11OYEo5HlAiswudLEcwPWfCsCxVNj6ShzFdOq6BaJZi2tzc6pPGeGzMIuRJS6m7E7cu4P/yIjtPmRl5YkBNbnnb0n09u/15vI4XyREA7WTBRTKqTGb3YoPwVgJgt03/Tn1Qzvm
 8CTpAQKr
 hyYhhaDNeErXMuXF3D4c4AgmJohHBKgbqTW1OSZLvkCTtxCSP/+SlH4I6CBycBdHUJnlLwNW3xlF/4iEVRg12VID4aDRGpeQxux8MJH19KidEgHGen0loK4jxMuGw4tOSbB/PS75ANG4/V4Q0bM1XF4ueLyz5yOJFNbl/9Odsgd1kH3bUSicHltXnGU7HnRBr2OFtYoNprioz4wA5S3w1iil71Pv5mVl0prAoSpTkZ2oAuzGNgy5Nk+9CYS4hxH3N5Wl1hnuctnXASmPgV5Aq4KnclO+Feao5rVqh6X1Sp2zNesUe600ETbCFgpRj8VkUY0dPCM3QSPcwIXqys38I+PgCkcnHiyxuMYX7yPxtNafZ0gNUOthvyHveIt9dwSxx9SeWROmQVbo9wDZ6jE1lkqQFuvyE/y25KpyuY1mAOFLq3i7PqZd+YHVVcV1ps5oGDvH70gNX7gKUhlW66aVlKL5G6tQiJCfz4FyZdQHBVOgYm7HcUD3uck1hR8YEVng5ICrmQZnhCPCspGnuKb9ZpACDYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Guilherme,

On Sun, 27 Dec 2026 19:59:33 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> Tests that use _common.py fail when those are installed, because _common.py
> is not installed:
> 
>     ModuleNotFoundError: No module named '_common'
> 
> Add it to TEST_FILES.

Thank you for this patch.  I will review this after the holiday season [1],
since this doesn't look like urgent.  Let me know if this is urgent.
Otherwise, happy holidays.  Looking forward to your continued Linux kernel
contributions in the next year. :)

[1] https://lore.kernel.org/20261223072347.65676-1-sj@kernel.org


Thanks,
SJ

[...]

