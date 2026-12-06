Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBF1F606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 19:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFG5024c
Received: by kanga.kvack.org (Postfix)
	id 9C9006B05CB; Sun,  6 Dec 2026 14:17:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A0326B05CD; Sun,  6 Dec 2026 14:17:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B5A56B05CE; Sun,  6 Dec 2026 14:17:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2C2706B05CB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:17:25 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AA5B940314
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 19:17:24 +0000 (UTC)
X-FDA: 85514516808.13.8895E91
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 13DB5100007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 19:17:22 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kFG5024c;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796584643;
	b=Y52kyw5GND+upF/4+8p9lwVVaFMJ2r7gA+Ft8g75lYJEnIu6N+K/VBmdrHHaopfIetVxGP
	OnOxXPQCIpJa2NMdGdXsbpXrb0X2ChEttaX1fyosxPM7Y3nkFllendQ6kBhm1CANpR1461
	tUTePBrmo3EDZplsIL+OXBueg2GjxFM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796584643;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nw3dvqIyqEl3J6yUkQr4bXHE592ym3LoKWoSUehwQX0=;
	b=RPhB4A19vR39xYW5Ww4wTH4JkrQkQ+ECam+FJCy3YQ+YNC6c8EHMGOK+iLm8jRz67ks3RZ
	gAI1LK+tmldyYKHYJelvD54f2wa4iO3Lb1ksWtTHGAzJRWBOBmmBYhLjDz8SN26UORkmYO
	KhxrEIfWtChGbMpzs/iEllREs5PKm0g=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kFG5024c;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88CB8609F2;
	Sun,  6 Dec 2026 19:17:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE5F1F0092B;
	Sun,  6 Dec 2026 19:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584642;
	bh=Nw3dvqIyqEl3J6yUkQr4bXHE592ym3LoKWoSUehwQX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kFG5024ceoak+lKipUuBRxGD60iPz6ZPG6lwfy9cyeLFTzpciULTrrLaOOjyUsB2Y
	 NoaBdSMh3co3eKZO1ojXk5Z7wvHKBqXyXYjaOBeHBIzuiZ8ExGcmZ8kxSrGdvkBSKN
	 mCSZ0xd4I5ewRopPJPLhQdv3UnhRPlggMXlfnufTsQnqzTHfpD3N/5SpiHeWozTKZs
	 c38XTBU6bj44v9l9N6OupSuM7LbVnFNFblWt1cEkZ7fK+hP0VoqPGfM7ZHcGTwZtTR
	 oHigR/upDE6+ZoorgaIHy0PGhyDqKNpoq3nuKx8QPQeLZmkX2tMoj7Kt5x55cPq+Ay
	 zHebAvom8Mzqw==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 0/3] mm/damon: fixup intervals auto-tune and selftests
Date: Sun,  6 Dec 2026 11:17:09 -0800
Message-ID: <20261206191710.88397-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 13DB5100007
X-Rspam-User:
X-Stat-Signature: 4j5aesty1ncpzwzo8n68tt3azybzopa5
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796584642-531248
X-HE-Meta: U2FsdGVkX1+sN3gjDLJKLwhdWkj9mmt/5v6RlrlHzfWnhWsZGuA03+2NFrjbDuQ9cINFTOTLcJ57Uh/2lAtTFmxypxaSUrPsNaUXcCoi/pEwQ/cem/BBNlVMBLXtZPA4ykxVOC47QKMW8nlOpbuFCSxSIHZMwYS9tqorUsOY7YwIzLq4bPGUtp9yRbXU+GNGmczy++tkZF8JGfh7tVWVAZ84dLs5Jl/qSIDh3jxitbV5bamCZn+HEzlNGB6aHTTfaNRV5nKLXKoqYcLFhvNq3CXdsYgf/Ku4KyxtBQ41HnnMcjRz3AWLpDEheWX3kW0jWF/YCxRJzRwVdRQxX6uhGM5OvXjEhT7F963AnUYGOtC1d2yJ+IuZZr03XH9eTitvnXOXVNXh5YRor3wyi/F1pMaYzQbj0fgAO/t8aZpqD4KjF2e5+reOtdY81a+z/XIlROffeyX43CyelkastgVGaea33lA5IM8ANb69Uc6y/Sl/JqCbowzUGaJ+yzMZa2SoVlsRlcjRGRh966b4uyUIRSv9phBnXYlB1p4gQd2g2Sw3ClttRkXIgoJ1zZHnGSaEw6Dfm0li9KpfmKt9pPB+i40gtvwsgsa7WMAGAD5NhoL3kOSDHVGpe1lmS6YjqAWjWdqn8BpAzdIwg9I+JSoau46wixky1HQkGL0Yh364xQMC1scvkBGNZVeS7/0hmYiJLWNMl00jIR+Qq11xUFP5fBNsrZ6v1qJ7iBQSxNf2WKdAeqbUgw9gaWWapOSwH/SD0nwGyJNwS6gWQkbHGg6gG98rZ/8loXhlTAb1PFChhHI0VzjP5Hn1h3y1nPgG1oceDM0FLj7bX5T15egs8XNAUwBJF6qkKy0K0xAZbESkixpjg1/CP4JjlM5fAXRnOQeuXq9nXBgwup6QtzO5dcUn+RNzPOEIW8oPIrZarGXLFI2Wm6EztWj7d2P0rkj2zK/4FaVOGBmH5aogz+8n5A7
 wQ8MYNWx
 VPw2nW6F2myqB2ECVG4f1XBXNnkC845aRyh3xpsJsPGHXW3hdnCuYkwee20LkilCZqSyf1ppDQdtjnXN9gSLiraBfXRznxSz0zpxIZotbqlT8/8826h8qlt5P++1kRgfGGZlWGPQ+7mLQ60PcQJmfhW60Odf6jqjIf8F7STivQf0KIpBAQz3YyznH0ORe5H4oq+JWBkWV2dNu9tP2TltOHW9fHotRf1YMtQZUV4yjx3ldIC+hp/KkOc+IOGzckkgTRSqF2ccRpTsg5mM9p9uGR6BI368w0pbEXW834ppqC451A37IS83a5WqZ3UIOLxdZMcuzqwHaVsPPqnmhkvlv0vHyn0uhk7ELIH465cS1AL9rviOakHEx6w/7mb8JimyMg704LCFYjQs/4TGjPoqEVM7oRiB6s+pM8pFyq+1pkoHLNaFLy60YaXL3LX60+ldczQGz6mXe8IRq2fgKTIVH21Ls4uhF5d8f6A1zJ9b/ktlZGlhtKLEJPHA/BllVEPDjgY77KNG3l/Cc8FB13h2pV/YDGhsc2CfGIMWKblv1YoohV/9Ec429qt9Mmg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun,  6 Dec 2026 10:12:11 -0800 SJ Park <sj@kernel.org> wrote:

> Avoid unnecessary operation delays from intervals auto-tuning, via
> patch 1 from Aveline Noir.  Fixup selftest typos and make the tests more
> reliable by disabling THP on access pattern generator, via patches 2
> and 3 from Enze Li.

Andrew, please ignore this series.

Apparently I was rushing.  Patch 2 is from zhaozhengzhuo.  Sashiko also found
issues [1] in patches 2 and 3.  Sashiko's findings are quite trivial, but I
think it is better to be cleaned up.  Nothing really need to be rushed to my
understanding.  I will revise these patches, aiming for 7.6-rc1.

[1] https://lore.kernel.org/sashiko-outbox-252700@kernel.org


Thanks,
SJ

[...]

