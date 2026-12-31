Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB09B606A687
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 13:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=PrW0HZtT
Received: by kanga.kvack.org (Postfix)
	id 115916B05B1; Thu, 31 Dec 2026 08:17:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C6B26B05B2; Thu, 31 Dec 2026 08:17:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1E646B05B3; Thu, 31 Dec 2026 08:17:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D90806B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:17:45 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 662AB1A02D6
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:17:45 +0000 (UTC)
X-FDA: 85604330490.19.9FDB713
Received: from out28-66.mail.aliyun.com (out28-66.mail.aliyun.com [115.124.28.66])
	by imf24.hostedemail.com (Postfix) with ESMTP id 43CFA180014
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:17:41 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=PrW0HZtT;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.66 as permitted sender) smtp.mailfrom=ck@hitmux.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798723063;
	b=Jg7Am4BLldbFPkHf17MJDApqQFBWwZRFFxxXFUEY9P2cjXZBKMEvlWYdDQFhBoTM50VbGP
	NBCMVjQJi09Y7Qj4eDkNyPIjie2EiLtUMPthQigbFgRllHHGuSIxfIbQvwfjnsSk9NR2+G
	mF0Oo7G3l1KSX5Foch870b7wWM7UUtc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798723063;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0EX/PVQT/W0rs2LdIqUObo3eQm0/hPPpkYn2Y8Eb8PY=;
	b=lteuy067zinLGnY6JT4qFa8nHoBPXi8iJoBX3uQJw5lkPZr0mHNZlIoxcyBsZg1DsADhZf
	2um4F6nJdmkdigNPcTpBB2ACHxmrMDyZdJe0JI8EcSjx4VxaoKvUWEDohOpEx3wBIz+kWF
	ufZq3V7+0N4iDdh94Aceovl6mjySrGM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=PrW0HZtT;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.66 as permitted sender) smtp.mailfrom=ck@hitmux.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723059; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0EX/PVQT/W0rs2LdIqUObo3eQm0/hPPpkYn2Y8Eb8PY=;
	b=PrW0HZtTDRk20POeyO6wgowyii0JWoapM8BFMbxNKPwYV4gQ5z+6gisv8LZ48rhDWtHncgn0v8DgbdMZ/jaP7jYd/YC+pm64aJzzTBSQGYw36xoLOjB2xYh0q77V7pi0jrnfn7GZI/FQAMnbLYqo9NTVnH1UVF5ao6cN9xnzSAssnABHArS0b6sAtEJGM5PAJjfGpV0pfKgk7F3ixqJ7PApbiuo8DCGueM6pG1DjHcfpDUdMV8JoJtLUeVH3y3hshULuI8x+bZrBOffcVFGVuX6WPQaEqC6+ck/AiOS9sGgK9VK0Z9besEHyxzucffZnM1rxb2FJLCswL0zpjcqKkw==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08949784|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0317064-0.00122583-0.967068;FP=975587907385539198|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaY.id1_1798723052;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaY.id1_1798723052 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:17:36 +0800
From: Cao Kai <ck@hitmux.com>
To: Dev Jain <dev.jain@arm.com>
Cc: Cao Kai <ck@hitmux.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	Hui Zhu <hui.zhu@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock
Date: Thu, 31 Dec 2026 21:17:22 +0800
Message-ID: <20261231131723.567048-2-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0c622c58-3e17-4e30-9890-5b4665dd8cbc@arm.com>
References: <20261230123826.288731-1-ck@hitmux.com> <20261230123826.288731-3-ck@hitmux.com> <0c622c58-3e17-4e30-9890-5b4665dd8cbc@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: w8ewkge4bwcirnzfw5ympbncjbc7yd7s
X-Rspamd-Queue-Id: 43CFA180014
X-HE-Tag: 1798723061-233280
X-HE-Meta: U2FsdGVkX1+W/IwJznMDxlwWcSGD1DGblp+Kiy20LqUqGR9/zmcR/IZLGPmWaEj9FDEPvVn7AQWgFxj5bQ7RF9kHM4VfgmYOwpBwGjhdYCRnXkX10bBMuIEYZNOJUb6rBHTYnHSMIefygdRlgb28sCi3ESuOW3bfyH/2DOGIvt7Gawp3ZY4Vy3iwDzPpR02nGIoZHk+IHaavm9mFwVQwR8Qu4spkjq1I5hy6TqWKBIpCd/3EivnREIHVvTB/DSYE8pNUToQrVPZqsbPhJX8WY9vKgq+qLWQIN9SBhLrqLQqILZ2VJy6fXfPyTFU/5xVHxySk7HjvfUpFkw58oRAnsW3Hcn57gek85MLSoa3jIN4fkLD1+D7+VJW3KagyHi2EaclPxmnPrdnzsJN3hS/m26597CNJIguaqBgG5qOIC4fe7yjLvqZtQgRW2iYrAeZS9Ei0Q4gphHF0AVHUvBDJFXIGjjUKRLwH9X8COID9RmPG74kMjHaW9I9liiXB3ok8bdZNwF84oCfH6cl7Yhx0D1B1IZfpYXWb5/qcbBAKSYxxh2xVhZz8skiUtfDhXA+Qo6WeATenDfSpUvA8kWqXO0IpGzu+GorPZptELI+8+wjL/X4mkhTVUNQWK04mqKth7EhFsUAG7YuWt9Hi+RzjALoYm4oqa5kBHNuFs5l0HIEUNVwxLt1GAVfGMAd1ybzi2M/v1+qhpa7O709SGIEkDtnDNAqFBYpzhrSmwhRN26eZi8uQwJCduUzWTGOY/gaY1KMUAzJk+uLlM+TmIcgJ2MrN5ZjboSv32j6+Ylgrmy1MaFbb6Uol9XCtUx5LBZnwaW6w/5Tgwew2QyXmR7wBaDe5CyBOocu+IXKwfT5g7GRNQr7i4uzKT9LF5jVBqWIS70IVMNm3RxsFyj5WZ8pLV2ovfDYab3ahUXB2Boyb2ah5mnWv+e698b59Xn3FhxmXazz43YmyPWgDamHoNUP
 ZrQFbl1Y
 dmtbQvX1ABlm3MiwYxAEMNPhgRVvDP9GYMVqftM0QboHxdTE40wCulyjS5YeMw8rhH+cxqbuC4bJ4NyXSIK7A+UaMWpBwKb8nsHSQMUYM2UUtUGKhBnyDHBpf+jMEiOGaNoEOTRFbTAIyQfHuHlTC2tPsEHyVmPYkM0TuOBix+Mf5d6d4N/8XFyLnBrFqLjzKdMiL5fkLKxvaK28yd8smRP00zHmoh5aZtMysCH5TZjp3GZPHdTilu/GUrpqiRg8CMxOTSgsHMwND7OTB3yFwpFMJNsqlutKctBXbqssPcQSQ3LpkvIdKaSuZ9uBwSS8tKjKqdFaRDPbvFSuvcWYbM4kgSPew5L8kY6z30kgsVy7tGMS9JZJKUvMBs6AemBOgO81TZXmddSzorbEyIHBz9lQRpMsDOeyoNpC5jTlz0JjZEWDKM8S9NUsLV9EF+lZr7TLJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dev,

Thanks for reviewing!

On 31/12/26, Dev Jain wrote:
> These numbers are unreadable, what do you mean by 720 MB frag?
> What is 5x 1T? What is 4.5%? Please explain these.
>
> Otherwise patch looks good to me.

Sorry for the terse shorthand in the commit message. To clarify:
- "720 MB frag" meant allocating 720 MiB of anonymous MADV_NOHUGEPAGE
  memory in a 1 GiB VM and punching alternating 4 KiB MADV_DONTNEED
  holes to drain high-order MIGRATE_MOVABLE blocks while keeping
  MIGRATE_UNMOVABLE/MIGRATE_RECLAIMABLE freelists populated via
  tmpfs/pipe allocations.
- "5x 1T + 5x 4T" meant 5 runs with 1 THP-allocating thread plus 5 runs
  with 4 concurrent THP-allocating threads.
- The percentage (e.g. 4.5% = 471 / 10,464) is the fraction of lockless
  pre-checks where area->nr_free != 0 (so baseline acquires zone->lock)
  yet MIGRATE_MOVABLE is empty (so the patched kernel skips taking
  zone->lock).

In v2 I will rewrite the changelog with plain, self-contained
descriptions of the workload setup and exact ratio definitions (and
include the 16-vCPU single-zone data requested by Hui Zhu).

Best regards,
Cao Kai

