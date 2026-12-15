Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EFE0606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B8wooHKL
Received: by kanga.kvack.org (Postfix)
	id C02C86B05B5; Mon, 14 Dec 2026 20:40:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BABEE6B05B6; Mon, 14 Dec 2026 20:40:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE9216B05C5; Mon, 14 Dec 2026 20:40:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 878B26B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:40:04 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 71C55C01FF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:40:03 +0000 (UTC)
X-FDA: 85544511486.07.005CD17
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	by imf15.hostedemail.com (Postfix) with ESMTP id EADAAA0003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:40:00 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=B8wooHKL;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf15.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797298801;
	b=L91GkJ0d2jjPSLoWICeLml/reWAE4kYvISomJ9wZ1z4qsDgCh+r40C4YeEJyc5nKAF0DGO
	0PaLpVqjAU1o/0trCKr5NmQba3jjQ7TSbUivThZe/MOtCd0d2ywe3THDg/fo4fjH7NUVV6
	TzGa/wx3yCmqjGyCXBS99fDGccvpeJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797298801;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sI1QUicnywPokyoykQhrZ7r4X1wYG/J2n7EG6XVUq/I=;
	b=6uH8+qjOmMMI2TQ2/kQ5ZHbSvcJehV5Ap85assyrj20G/IkLJ9qSCuLirAlvXbaZWFlFjD
	RfNgN6LzBAmk7oxIx+rDFGxlIiZfB2Cewp0mx+7QDw8rKtG5gxR6klOZEJQt51F2pruLiI
	t7RmsHHH2rd+OBJZlCzOP26hIzrzK54=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=B8wooHKL;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf15.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sI
	1QUicnywPokyoykQhrZ7r4X1wYG/J2n7EG6XVUq/I=; b=B8wooHKLp/PxgI76uu
	AVhnzJXsIS+r/E+MK913nZyAQlaxcmwvRMLvhGknqg9xG7p4ax6fxZ+nDmitAlaV
	5dRKhzstrNInx0pOfGLYgDY38qYaiEhxPJLefSlBWh0MNcCzl7bannTK30fwzFYR
	jsyMlHH4iRUYEMsEqZb15uuTg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD33zBkmiBrQpqlPw--.51825S2;
	Tue, 15 Dec 2026 09:39:49 +0800 (CST)
From: liujinlong <liujinlong176@163.com>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>
Subject: Re: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Tue, 15 Dec 2026 09:39:37 +0800
Message-Id: <20261215013937.215619-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214154801.98979-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD33zBkmiBrQpqlPw--.51825S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyUAw43Ww4fuFy7Zr4xZwb_yoW8Xry7pF
	ZYgw1rAw48Jr1fKrn7Zw48Xa4jq3s5G345Xrn0q39xCw15WFyIvr1UKw1j9a4xCrsrtw15
	Kw42qas5Za4UZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UI2N_UUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wWitWsgmmXvKgAA3E
X-Rspamd-Queue-Id: EADAAA0003
X-Stat-Signature: rwbin3r5984ncfyc5j3x7hwqy61pw154
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797298800-394251
X-HE-Meta: U2FsdGVkX1/VXB1ZXDwImLVeKdomxsGhQxOGfnKaXA4Phl/w0ECIpeDjk8vGASDoh4WdQaJRXCncG8GO1lWCSG2ApkHC15UXcLSYigMwy1FI0vZoybPosrVkotdRfhpYAullib7kyPO/CEIc8u6q6BP8CwuR6R1ddh6NkmCDLTPjL0TXmO+R9hEpHjO4RjTKfSU7qnRiH7e4u33LueQtsyo3eeGkHj3LoeTKrS357oTzb0H7HR9rjphbzHw94f57W1MxmPzahi4sLGviUtQdicLGKUjLN96XLR/RcTm8UMfXJ3sWp+FgtCzut/BB1DDVjt9pgQ+8/gfq72R7QpkNE+22ieENMLr/czo8Wjw8oOB+9NlFEPGYPRYdUmIBUHNxz6sywtE7iJyc4Tf3WQX3B1/sHeR68KecQAlQreSuqxUp5ObA79+7xeVSuwzluNNmrqPH70tZD608DlqtdRmqf6myDqefA+K/JxVX7ZMNqnWPCbipoqq8yfcJdMNoWqmH3Xejydq9O9TZnF5/ygzq2q4/RfSGlPdBVPBk0YzhhoXfu3dsmMUN6Gqd6TzN2j0khLg3poIWVqAiIXnM/vfXoV6bwWQJzYFAOFmX8GcL3QPNTphGDfR1WX/kPPi9p7wqObF44To3WqjhuHBG1z/LmnXXsIHE6DUx9/FTakgjus6BdQJNOhPEsqpqmf5MHaQfbeYjRDkKLODnHuNpSLdeFwVC+czDKjcAFmLgLso9+Ln2KAsQafixyEud61u6P9d7n97swP07xErSS+8THktf0AZMfmdISsocxD4Z3AFJ4oAxdlM2gZpamxJRK1ojJryK9PUierCjsUI5XTiHjy9ymOz45pgnfCvT71EVMsbtmAvaJW/9zuaXEhkJCKGrUm3CJf0CZlHQm4NhgfQxkURyjgzbYQB6KCPKVObTg6TjbuJpQ5hzmxLexH69SC8oIlWqjuzQNbdfjtkgJfReOnX
 mbWtvxuA
 ZR+zsdB0JmAOd1mYdoardNSahKFg4L9uEZgrax4ogtzpjOj+PESxxCby2DAoknRKGq/ZwiCca0VdHC9gv3FcviX+mBlN0Lql41jsW7tzhuPCiWT8o9R0leaesvqP5H/OttbXwP0oN67yXzxhLfBOEjPUuRJwOw32yaGaKDYB/mjFkaixCNoFQXkcoc9zovELjlTiIj8CHKhofLDlPQ3repn7r+1VTMU/JXTH8n8MlAL5LPgY5YaJ2fI/fQ+t98ZkTKoLbZGxCQYrrrt+w0EE8LTT0dKk3U5L3ZWOr3ODmbio/5iGTYExFW1LnXCF9J+q8YqYIFogfYV+y1yVWmDBV3bvKY5lsh2xw95zT7CatE0JBqr4jofCOV6Hlqsn/CvuU7rbCqWdz19Jqin+cbqBkYw1RFL2sVvoqc6EW9grkb+nRekpCm+/bK8k74aKm48QKcFC+wP+HdAXeK0I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SJ,

Thank you for your review and for picking up this series.

I sincerely apologize for not replying to your comments on v3 and for
ignoring your reposting sequence suggestion from v2.  I did carefully
read your comments and incorporated them into the patches, but I failed
to reply to them point by point before sending the new version.  I
wrongly assumed that addressing the comments in the code was sufficient
and did not give you the opportunity to review my responses first.

This was entirely my mistake.  Going forward, I will reply to every
review comment before sending a new revision, and strictly follow the
reposting sequence you described, to give you proper time to review.
I apologize again for the inconvenience this has caused.

For reference, your v2 and v3 comments were all addressed in v4 --
patches split one bug per fix, rebased onto latest mm-new, mult_frac()-
style calculation restored for the intervals score, and complete
changelogs added.  I should have replied to each one explicitly rather
than silently incorporating the changes.

Regarding the Sashiko finding on damon_get_intervals_score() (overflow
when target_access_events is 1 and score * 10000 wraps), I agree with
your assessment that it is not a blocker for this patch.  I will send a
follow-up patch that returns 20000 early once score >= 2, as you and
Sashiko suggested.

Thank you again for your time, guidance, and patience.  I truly
appreciate it.

Best regards,
liujinlong


