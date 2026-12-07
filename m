Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 510A0606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 00:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCCNY5L4
Received: by kanga.kvack.org (Postfix)
	id 3D4B26B05B0; Sun,  6 Dec 2026 19:29:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3859F6B05B1; Sun,  6 Dec 2026 19:29:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2752F6B05B3; Sun,  6 Dec 2026 19:29:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 03E6F6B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 19:29:17 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 82FD61A07C9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:29:16 +0000 (UTC)
X-FDA: 85515302712.05.BC539A6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id E41E4A000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:29:14 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dCCNY5L4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796603355;
	b=f8UnhQRI8AuMw68RwpfEqghB1FYrzUcHT/OwifJyQW2poIm0Mj/urLw+IczZPqzt7DQikB
	oLm3ezT9N/H7A063ry/DVcXZUD4Xq21sePwW4zfyyL9B+Krjm+8S/ZfKpYwbKw5adXGRz5
	QV0ap4oRQQAANBqVj8LDbXVBD+B+kgk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796603355;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l6G0I+pIjhX69d/OFhNWtziY5lxpHfAbMI1ImxpnDqk=;
	b=KG8sElswyIAE6FEJQUtmhBldvTspvFDhIzJEMJri3mc5p7MDeGTenC8V/9m44c6LfkFsb2
	Lg68UneKPDlvLHq7UbdQiLM+Yk7HRAcbc807xtLBCIeEQrx07EfgjTF8d6GGXCQSRd7BlI
	RdbQpsMbUnP3Rv35WTAfw7jyPTRyNaE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dCCNY5L4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A31CD60AB4;
	Mon,  7 Dec 2026 00:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43CA61F00936;
	Mon,  7 Dec 2026 00:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603353;
	bh=l6G0I+pIjhX69d/OFhNWtziY5lxpHfAbMI1ImxpnDqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dCCNY5L48BdXr8xzhBjT20mhmS/3Hj7oeKKsZkdnl8053jLTDW6dkpUAqMSvQG/M2
	 jvPg95A2/b6bRt3r6mtckVfHxSRtkIf1tNkM9WE3z2+RqtoJ/GvXf/37a1JxfqJ5Nk
	 fwWQe5cPmIpxC6yDstpZw9xGd69qZQYiXeTyDcbtkUebF+58dHlLquKEsiQ8FXtgSh
	 9929+KJXp3eH2Jpm8R7NhpdGEjccGBaZd0xk5gPD7OcNOwcedv4Ct+AYHLzKzUfIxZ
	 EJ+ZHTgS8qVadb5XwybsNrXPq2UDeRkZaZDG922QS8ep8GbEDAghajMfTClwgkr1oM
	 cEvjFNVij7HDw==
From: Sasha Levin <sashal@kernel.org>
To: Matthew Wilcox <willy@infradead.org>
Cc: Stafford Horne <shorne@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Jonas Bonn <jonas@southpole.se>,
	Mark Brown <broonie@kernel.org>,
	kernel test robot <lkp@intel.com>,
	linux-mm@kvack.org,
	linux-openrisc@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: [PATCH 1/1] openrisc: include asm/page.h before folded pgtable headers
Date: Sun,  6 Dec 2026 19:29:10 -0500
Message-ID: <20261207002910.2387473-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aucp6NrW64B30tO0@casper.infradead.org>
References: <7e6799e4a26d4c87b28bfe1d0bab7d54.1@linux-foundation.org> <aubrobg1lV24DH4h@antec> <aucp6NrW64B30tO0@casper.infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zepaa8fwoowhapfgqfkojwyno7fa5zix
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E41E4A000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1796603354-800445
X-HE-Meta: U2FsdGVkX1+UF+QVnGALhZ+r0y88bJ8MBoN9evj2KDQyTyerf8QRqSY3FPkUVT1PXD9oR5eIfNJUIw/KOFgTx4cH0f6BMDRycS0o/MvZqremeLb86sbpxdXV3k4W/LAOOmC6rv6ebGygsmeWtRRys7glkRj+v5ZiSGiEf0UWQ7Gcy3LU40z4Re+zkk3EjmYiE8ACuT5DRXyilz2ypQ3/1T3ujpsJiie1mr4vG2Y8i+ZcRy22TtHTsDI/IVRRwRNLYoJwHnqRo2mAif5DXWJZOYr3LDgK6KOTEPTpIFb8UwDLXcqdPc5ju42DN7slS1SqCIGH8/ISJtgztbCpCkVxzSk0A3We/49Kw3lhUBwmqVpcydZ7plLBeZcIBe4zbYgUzuxqncM7WJXo35sgfP0sejas5Ed9MIW+4zvMv6AQzbFqiJjW338D+PShBVvfJM6R/a+KgD5xIJjRAGwk429qhXRUG8kYuK4upW/w5mv8jCuL2pz3zccWcxb5VZZefGp5b/NtW16LGmEnH+gUAO2E0vTdg1/o4KtUdLzCCG9TD5eUiO2oiTWbZPOC4ZMc/Mniu5WwaHqtxRGfuKYtpG8Ykw2iWiZPzEKGd36tCvybHAgisdk2qWqpMr1f3gOhYJ9pmFp9pmpBih6+SEIgoiN/ykR+JU/V76QqORcYskzRWEQvZ1CF9iSNL8Baglt40iNxIozCtVnknwKU1WpuYaGdeA5IevrN+k5CWvzeEqlAIyklIpGYg5NO3aMIxFAoJCH7Lpsg8RtLqrwMrf15MBRHQOTmROoaCMf2HG5BHyNG3V+Yh3Cc53d+orejpYtT2sIZCdUZOtVDSNTCqh8gXrROQCY/pU/0y1JyN7eYjysUCdgIWMsx7rMEKCF2ME3yDjEu6zmwD8vB62eqB+OKMlJObLDNtYyN+kEAUaEDnc97UTkSk6zIO8dV8xDFhkibhg24QJnQp9aY5mpolrOju1F
 fRX7pfzV
 lEzsR9OkYSnT5JFogSZhhnIDA83WoW+hTOrKWDBr8jFbg8fWJNM8RSflL4mkmzi0KW/edWEaWH68T3238W888i90rnx7G9A+q7Qr+tbwoQGJdabIv3N+FDwVKpfIahAdqUBre7JLmI0i2oXlu3TzTr6DQm/GQxEJv7QQFSdbJzhokkzoQ7xWjFiOblzGPzCA+Ha4THZpXMLmsQnqveZ13vXwZMjjBVIKxm7ewY2p7o9EudExzq9nfEXIU98PmvUzMU3stEHvG7kJg8MmGcIlpfWJvXr82ra/kMrM5ktsdmg6bbsQDWMgaqy/r92yNSWOlbCtpi9EAhOMEOCpuGAmkSmP6kQP2HHl/FkkDT8kdYb7EU+CHmopqIYhvx0FJOllaSlc0EDpsH/qdienZLhb+18SMSMN7UU+kNwe0sX/iEO3lM9jq/uhZ/14w17k/Us+PtSU4jyUqLoLzulkIywbJqj95WTAbxPY0MlNG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 01, 2026 at 12:00:40PM +0000, Matthew Wilcox wrote:
> On Sun, Nov 01, 2026 at 07:34:57AM +0000, Stafford Horne wrote:
> > Thanks for this I will queue this.
>
> No, I'll take it.

I don't think this ended up happening :)

Getting some reports from bots:

  https://lore.kernel.org/r/20261206040641.Nb47kTrh-lkp@intel.com/

The patch seems to still apply and solve the issue.

-- 
Thanks,
Sasha

