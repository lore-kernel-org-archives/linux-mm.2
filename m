Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B92BA606A6A8
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Lt7gRNhZ
Received: by kanga.kvack.org (Postfix)
	id 0DC216B05C0; Mon, 14 Dec 2026 03:17:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08B2A6B05C1; Mon, 14 Dec 2026 03:17:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBBCA6B05C2; Mon, 14 Dec 2026 03:17:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BDBCA6B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:17:00 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3E8FB402C7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:17:00 +0000 (UTC)
X-FDA: 85541883000.09.8C05E25
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf17.hostedemail.com (Postfix) with ESMTP id BF1F14000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:54 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=Lt7gRNhZ;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf17.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236218;
	b=FrtxJvAwUM7ZvrFqAulEVam6IE09Y15A/74TFuoFNTvGgYigZH57TkDIQM8vulda9WxouP
	kkRJJytxhXGE4Z4GusmUusCYT4diLRex5uZ8+dgwSlS00o9FvnM0uW181sDFpsj35zZHFT
	ZIBu46AOphi6fGTp8FKhzmvvAKvO0xU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=R6NDap8U7Eax4vSTnUzuNrCpmCMrvj4wp4mfrfWHeRA=;
	b=oc3G+ZJknZyE04gRa6VzifICScL3z6/Faf6ebLVjJl5BkwH5+1d2eM3X5ZDLU9K22N5KwR
	GCYoxruU4k5JA21YCz79xVLhWbn7FhhkbcCaxDdvQuSvc22PE6ADZzNjUcdGqueW6aB4v9
	NVyvAhlnvYC1tcbZcMO2h140rhHGr0M=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=Lt7gRNhZ;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf17.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=R6
	NDap8U7Eax4vSTnUzuNrCpmCMrvj4wp4mfrfWHeRA=; b=Lt7gRNhZzxlAQv9OdF
	xVJXOmfZ+SzA1cP0DuoGvP8c6uYgDCkU3YJBhlGAxet5TZWentFUjxS6NViXfEwU
	og6np86tcLPYtnxyFq3QcHzNgwf/cWY7l7D9aUijQmSICWo5HbTKzQtMg6gqEIBF
	vAfcnoLeuUMFARkP6oXPhZQ9s=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S2;
	Mon, 14 Dec 2026 16:16:45 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Mon, 14 Dec 2026 16:16:38 +0800
Message-Id: <20261214081643.3788770-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy7KFW7Aw18WrWDJw13Arb_yoW8KF48pF
	WfKrn8tr4DJ3W3X39avay7ZF1YyF95Ja1rWFZxK3yrAF4Yv3ZruFWI93WrCasrCr9rtF1S
	qwnrX39ruayqq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j773kUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6A1HWmsfpe2Y0AAA3M
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BF1F14000E
X-Stat-Signature: 1gcdumqmamez8kpq83riwrqwf1jm19re
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797236214-92515
X-HE-Meta: U2FsdGVkX1/AmiX9IozhHMG4bvz+KGXvDnslY4F41Po8CKdyC2j1QOvasm6usIBiSOFw2peUFR9FTpwmx2Bla0Cv3BYm+NyZdjdLB5m6lyxfwiRNLthtroaB9B5LT1h+2VdCBPYztqwcYxfhqCEXlmB7eCfSYXyetzwnkURRD7aVWsb1Mx7p9328GjKTHuh3Mfl58eIoCJbhH8iG9viTyoeNzLmRWupaZXZlHnXBCshVUpvJz4yfbc9uvik4+PPxH8imsvntwYPLmVuv/Sp9ezbe3XyZls9Bg7ds6lbEVtc2mdQhIQx1wpSIiM6skX6kQvwfEPjFvJzahllZrau9L+fxp6gnBHCQAvd971Ekg//B38aDl4W2L0cNKMm91tUKSo+MG3Hte5syJle8P7bYMSISGZc9USXxx8P+SOQC//LLarGb7zKVimYQXnILAozG3tt+/87RvVhtFmEuIEiwE7KmhVlZyYHDQD9jFwBxaS/bDDMRtAGJLWfQqctFaeWmDIzo6WyvFPV+Q5QIo0mPm3v4u/8TL6kX/aVwiU/seHioAc1V+zF3Mb1vlF5rTw5nGQ4fawcr38LopLnz5UYej9aXzQzl/6x4VjFGW2Xcq2ZdBVZLsdfonDAlCAr7ptw7FW2A6cXUw4iTyOHJrost/846WwEvkbF/4gPTlhe0ZxmFnBBfJfKYTeJAateVoXJhuDAZ1XTYmTsjgVdj961v6Q0FUoGLai0uBN/2LkpY+W9ix+a4UB6KxHw1zhoIE1VBcteqHMWqbyzX5JIvVW536hVrwEUepE0kKBZra57frUyGoC+mWo/ZKXSa18keIq73K4m/uuASpmiBXsUvUe/uioVwI1LR9Zw9t8pk2grnOUMASJ5oJjK3KhUkNBHRCVequw2f4G1uXmnFf57BSLY1pEhFhXPMJbGt3JVgYPrSteEDXTqbYw13FNLMakKMqrMKbHcFWcoNNpBHwWLUR1L
 ZUW+S3z7
 F6M1gIKL8cupRNhRsVtGxy1UvleI12t6fTlyzrek0AfBXY8m7uaGvu9Pp/2spQOFgQhr7DG8U5RxkYv9ZKUZhB5BkrIO10iha/xb/0SK6JJ65CNNA8zONoefxgjv2llD/ZJJXst5ulSOQSxsmxaUMQyicW8a5kPvLwlhej+xGcHEtYfPsKcQJJoWSuJcZflhQhpDVGKaF90SwBAXdDC5vT9f22rAvZRZAtAxCOkXAPBFA6vZhpgnFrpLQOybWmAvIjZbLr3vVyNMbqWJ9UKJf80ggb79hQZr3TPmrVf0/ogqp3fEHeMGlnpEm/9Q2FK1Q+qMc2mH53O6mI4Y2FreKCNoZjrdZf78KV7Bki6y9vPljNggnvYU/iAXYwc75iVF+iDKqfDgVMr7/eZ68Hd0NT+zhElEjVaLPTnzdlHEVic8h5WaBuWsagmVD7PyOfnPzaBMnBCKMXEMZGvMJNPzjB9eSgeBMPX1jlYrO5jruwQajuJ09wKS2sox9r0qc2PMw9Zpp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

Several monitoring calculations in mm/damon/core.c multiply values in
unsigned long, which is 32 bits on 32-bit architectures.  The products
overflow with the default parameters, producing incorrect results for
region age tracking, interval auto-tuning, and the weighted averages
computed when merging regions.

The five fixes are independent, but address the same class of 32-bit
overflow.  The divisions use div64_u64() and div64_u64_rem(), which
32-bit builds can link, and the intervals score is calculated in the way
mult_frac() does, so that no intermediate product needs to exceed 64
bits on both 32-bit and 64-bit builds.

liujinlong (5):
  mm/damon/core: fix 32-bit overflow in age conversion
  mm/damon/core: fix 32-bit overflow in intervals score
  mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
  mm/damon/core: fix 32-bit overflow in age weighted average
  mm/damon/core: fix 32-bit overflow in probe_hits weighted average

 mm/damon/core.c | 35 +++++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 12 deletions(-)

---

Changes in v4:
- Fix the two 64-bit overflows in the intervals score that Sashiko and
  Aveline Noir reported.  The target access events and the score are
  calculated in the way mult_frac() does, by splitting the division into
  the quotient and the remainder, so that neither
  max_access_events * goal_bp nor access_events * 10000 is calculated.
- Add the changelogs of all previous revisions.

Changes in v3:
- Rebase onto the latest mm-new, as Enze Li and SeongJae Park asked.  The
  region merge patch now follows the damon_for_each_probe() loop.
- Split the series into one patch per overflow.
- Use div64_u64() instead of mul_u64_u64_div_u64(), which can raise a
  #DE on x86_64, as Sashiko reported.

Changes in v2:
- Use div_u64 and mul_u64_u64_div_u64 in damon_get_intervals_score()
  instead of raw division and mult_frac to avoid 32-bit linking errors.
- Add missing Fixes tag for the age calculation in patch 2.

v3: https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
v2: https://lore.kernel.org/all/20261210024934.1501204-1-liujinlong176@163.com/
v1: https://lore.kernel.org/all/20261210015604.1486685-1-liujinlong176@163.com/

-- 
2.25.1


