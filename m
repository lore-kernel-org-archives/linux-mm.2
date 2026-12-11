Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6567606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BuzivS0u
Received: by kanga.kvack.org (Postfix)
	id 884C36B05B0; Thu, 10 Dec 2026 22:09:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 835616B05B1; Thu, 10 Dec 2026 22:09:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74B686B05B2; Thu, 10 Dec 2026 22:09:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 50AEC6B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:09:34 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C6A611A089E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:33 +0000 (UTC)
X-FDA: 85530221826.13.24A42D9
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0F68C12000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:29 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=BuzivS0u;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf29.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958572;
	b=gH66VLl2Ox30GAGW0+A5Af6wn6Wto8z4xN5szLSExrXQcTl9P0ac4DHUX2IjVZ29TRuwaN
	yxp26wlPJsYNhzSD5iFynUA6/VFTOOEnm1r3tWouHgK+g3XXPev5QzT7Gy/76YHEPbTIwv
	N4buRPOfRZyQy2x2RRhvpHF9ic/1ZrQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=eRYHKUXiLoAfabHmMgvqitwJ/dnVXmJkqI6vN822Uyc=;
	b=giL3gaf5iGgR6EXzdiKRDwVY4o01nQN5woHesNTDPpS45AfAk2et65QtT6JRQhkRGNhcQT
	+XYzweY7gv4MWAOcIOawu1hZt3dwp8EYLz4GmXdqU02fOjYb31ZUKfiwNhyZiRZ9hIydyq
	M4gkM0mebqUHz/Wl3HO1B+3hbCg5+qc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=BuzivS0u;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf29.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=eR
	YHKUXiLoAfabHmMgvqitwJ/dnVXmJkqI6vN822Uyc=; b=BuzivS0uqvdev3+HEp
	Kr3HzaIsFEf9Yn/JGScGPg4WmLWPxdPskVQ5dMthhtNaOYiU8HQdLol7jUMo2yPF
	ToGinlKO9tF0U2L6yly1HLQsgTBAVGPY/Tvl4HY5QSHv9lAWs7FwvZaB3G1L95OJ
	xvirJWDsjtwYlUrMLuNaUsGQo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S2;
	Fri, 11 Dec 2026 11:09:17 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Fri, 11 Dec 2026 11:09:09 +0800
Message-Id: <20261211030914.2026084-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy7KFW7Aw18WFWDur4Durg_yoW8GFW5pF
	Z3Kw13Kr4DJr13XrWSvay7ZFn8tF93Ja1rWFZxKrWrtFn0qanruFW0gw1FkasrCry7tryI
	vr1DJ347ua9Fg3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jozuXUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5x4TJmsbaV7irwAA3G
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: x1bca4higqu81abaho3zgsztjk7xen6h
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0F68C12000A
X-HE-Tag: 1796958569-46714
X-HE-Meta: U2FsdGVkX1/LfutQO97C674Ro3OCPM78s5hB1m25OzF5L3TxvLdybhTkfusW/PKkpPU5go8NWxPltOISRXR3PeHV19sxrbvh/DIbWfZzvSB/HdeQED5sNm7EJE0Mp+WV8FWB2S303vD5A9zHnhH9fFj4deGuDILtbBF4c9GzkXUKdcPd4Oyy9pLE0gDC3jKY/nkAPjvmwyWr3V75iAI2k4GEck0M0mdJdZLXWGLZ+jXz1Rcpb4XjDAvrdMby9hbbUumPAoJSel/0Uzf50u9YrZLJ/LR4RbT3p502HsnwIVYGvTgR9ZJemJPsfOvORHjifdfnUs0aSv3fKWAevqDH2aPrEq7ZIdUg0q5ll0LE3PirKdBZxwgqzWD15Sb7qDHBlD/aw68Efy3bfMGuf6VQDqC/boWsgfuv+ARWxiJf1NRN8c9uwb2DV+ZB9HUorFPLPUrMozOvFWx/KJg2qoFGO4m7H39acHkS3Lemje0ucNxYsy7tHocizZYRtcNhY8JTxcf+JwPenbjUKCffTiutbwCSs/3sNNeW+ZO0iH7T1XBS7OsBzwIca7wyGaoOabHiwTPdcas2vyKITDO5hPSVAdU038Tg1Rb5IGqweV7HGlE4vdE100ggtUnOI/xxmhtVDNcI60ulhkEcXK7nMJGiLRExvi2TWUezFEoMNIPAUZABNo4fpmktWTBdZTJ0jx70nSZMlJqyi+C/TyBZ5GDfzojOXbAv3B4+jAHcgRUiu1j82toyB0MiDpXqXI//Koy5hAb9iGfCtbPwIqwMLabHeehiPuE7iOoH+t9g+jk7DcZjm+JI62sk+QKFrnyURXxsZCPk9YLZwaoBPtooyk1KNnMSkOhtJECRTwkLr7ZZ0qNTFEMEFw91/YIlPEBfb5b3whncP0Lw89S15U34ca3ywU6s6ozBSx81UsRmQkMUigYFqzZENt/RoTU9WVm4EVIUzS0gv4SbeW8krBOuY/q
 Ib2Sbf5P
 u2XnjPkgeoKOqcS3rmgXwbHOLCI+5Tka8Pvz8n5M7zYIs1V6e2DH3VKy+E9QrUvsx17xTq2LRZqbh0OWUmeqgtWGvhkVOuyj+vtmQF4P22Yst8gmGzfJc6mc+3qRLUu5k9dw+wRojG/b1tqQYk1azaDfnNG59+YZf06jyR7cKvOKK16UcC4C1ly11cVXYRCXnHsarBH13gWsV9slC8nVt+197MHA65fY15lU2Np6iho8FNP8ZTxJmnI7ue1vz//6qOzS2N8BnpC0aLbYilUhepNn2Fx/RCGt85b0Ie+AVkT9VHzKr3TdqkZAm/g38l9huN+uObS0wdsVmDMNRbFjjhKkmQl6F35I3TjCWhNX8B5OWnwDtw1W/+lnIVV09r/E9dX62qO5bUHE61tus4xTnJRAsrbrhQiU6mdKpO4xVoJbJbh1JFONauMk28+ZSGU31YAiUQP5/Acr3V7bt11QlOuAXFFCvVw3UOOnxEoQyKwWUlX60Fes4IwCFLPqS5lq5a6gm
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
overflow.  The divisions use div_u64() and div64_u64() to keep the
products in 64 bits on both 32-bit and 64-bit builds.

liujinlong (5):
  mm/damon/core: fix 32-bit overflow in age conversion
  mm/damon/core: fix 32-bit overflow in intervals score
  mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
  mm/damon/core: fix 32-bit overflow in age weighted average
  mm/damon/core: fix 32-bit overflow in probe_hits weighted average

 mm/damon/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

---

Changes in v3:
- Rebase onto the latest mm-new, as Enze Li and SeongJae Park asked.  The
  region merge patch now follows the damon_for_each_probe() loop.
- Split the series into one patch per overflow.
- Use div64_u64() instead of mul_u64_u64_div_u64(), which can raise a
  #DE on x86_64, as Sashiko reported.

v2: https://lore.kernel.org/all/20261210024934.1501204-1-liujinlong176@163.com/

-- 
2.25.1


