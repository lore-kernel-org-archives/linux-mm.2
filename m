Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFAE6606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGWw0mWm
Received: by kanga.kvack.org (Postfix)
	id AE7206B05DF; Thu, 17 Dec 2026 15:58:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABE386B05E0; Thu, 17 Dec 2026 15:58:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ADA36B05E1; Thu, 17 Dec 2026 15:58:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 685736B05DF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:50 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C6A49804B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:49 +0000 (UTC)
X-FDA: 85554689178.10.D049B07
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf07.hostedemail.com (Postfix) with ESMTP id 17A3240015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:58:47 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IGWw0mWm;
	spf=pass (imf07.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541128;
	b=J9pDYlV8hGuiddazbDnQJaUsZDFzMt7YJvGd+ljb7PxfvhPgW+wkGaNuKjNWlbnFlBy51j
	TFylZ3iE6Ek1HVB67TRGuFc63Kqc8idRZvuZqBdH95+bhYoEZ3/ggA9naB0+lTFklwa8ux
	EgsnHoUTH7gHkr8JCNoRX0M4MhPJR0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
	b=uYNaCgQG3yCmpSk2ne1zFyqzG7yyjJEbwpeNhxQ5EAHRRcEjCJCLGGQmGjzA0sP/Ea4MGD
	JpqD7HXtX62eNhKYqP0TQvzzzLpmsAcxX1IvAShuT+fqiyqbu6musFgcAEUEhhC6iMLBpb
	9AtTPAX+Wwu9dsEwXIn9l9lTJuJi0BE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IGWw0mWm;
	spf=pass (imf07.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d1c50fddso2582447b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541127; x=1798145927; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
        b=IGWw0mWmR9ni+RyMbwlUOIgSne/qbqCU5OMCODgbAnJjoSvT3gG3jQlvDJgpavIQ2/
         ytzmtPiHi3KiV5E0Z0gGf/qoTf+KXeuqBBCuhZg1TqMRbHzOAcNYt7DL9+vttHq+Jkqp
         JeE5+PE3LIXy25uY89bheY7c7maKgSrVelaYrrRnoBU395FzA+AeFlN6ByApbWbIkdFb
         690i+Fi8emsr2hj6JA545+EbSZOmn3NC6TrmnMB574WtegCvPlU8iU2J36EUuHFcYcJu
         tNdgE9LeGm8OPogz+1dJiiXFRyvLUvMz8Bl1vYxtWQxaLDmVTcuyQn7g7bMIWImrx91K
         AyJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541127; x=1798145927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
        b=l8/+VPeRuvV7CyNXwG6uoR8Vn3QzEaPWw4YldQzqCdJNcSK0rCegW4Z+xuPcvEW91u
         UXNzsQ1nVs0dmGxxHuRJcf1FbomJMWj0EGms6yifKIkElajMmVsfw0Dx62r70Q93wc6C
         +y5dZlny6UQBSJqEfqjq9VafoowN9QX1ewLUKbmlOQg5JLrjF2ee8YZ5KtR5HGEr5EDo
         FePw7v18rrMnxz/zqeC9Y1IuvUxjyNWi1jT3gX7oQ2KYVUztLjAvWScMj9KFx96V/UyS
         qjK2Z2YGk4rGEkCyOZMxwV0XjjJ1rV5stuUfKiE6Rj2YK+VbkKgFr3Jru1Z4ZKHcL8nu
         u3ug==
X-Forwarded-Encrypted: i=1; AL+hErE1pjft7Xsf18qyzWCy6bOqXUCb1trNJm3qhPCCJr9PRfF6r3vZjbhPKrLddnVFunL4VNxkUrzqHg==@kvack.org
X-Gm-Message-State: AB4q+uFQX/oT2JjyHV+ZLcEQKo1ipH/b0JaRuQy8nSRM2gCjwK8vnqwY
	3iBoQQbIB3VKcWsKARxZSui0kSlBhCaoDDoW0xTxy4v9zpQAoLwUI/E=
X-Gm-Gg: AZFdTZdSuu2NQYhRvCuMei+vzIeoQK8fgS4HSDSRvVJlF6KWUMVswDH2LwmUi6MBlpO
	NrjtNs76Ssu36C6yTfppolBXF3H7LrASj0kCkzVaxLl/DN3TPpat+IG5zfR50pSuXDO4UDvoaId
	uQv5zJ6gJzAeWxsLmhaLsfHkOkojOVXFvqdD95FlispUdWdcsTdOSYZgTI7jCvGoqFDlxQHRg25
	r/D+5k7E6SO8mM3UCWT9B7Y6eU9okJwBtEhPhbAyfTh8Eap6iOMrCoINSig04T/4+66uQvdqAZW
	XUstAE0BlTlfYlU2GO25xyvcjk9Gq4aS76rXwXRuGeOqhWTuUcvxooUnuGLZbaBo+OYh+AjEnID
	RCF3Ple5Wv9AKRPpDBcdbfovEEaboDsajV8rGmm+bUS9k3WbSHli5tp4B4qvntlZbtFs3lmM3uh
	GOHMqMDYvHBer6d+Wk9A1zHRa8UIDVmn3UL9RcdHW7gfsfbIIKxu6IalQJQoP8y9/2VTjUNlqol
	89GVZLcwsphcUKTICID7MnwppBBpjv0SXvMsr+Iwr0IDjuUb/m+RxumU9oVs9ihcsd+jwm5lpsv
	J5ov3DSkmjj/f75lwlTM7D9JkMP93MfmTxSpG14S/AA5BrALLNE48zzTI0cKgBVLHz16mf3Pbzd
	d4q7VPKVrA8tCV4kugPI=
X-Received: by 2002:a05:690e:13cf:b0:67d:a7fe:a90a with SMTP id 956f58d0204a3-680bd5b708emr1681682d50.79.1797541127174;
        Thu, 17 Dec 2026 12:58:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:46 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 0/4] mm/damon: harden report queue validation, accounting, and tests
Date: Thu, 17 Dec 2026 12:58:41 -0800
Message-ID: <20261217205845.42772-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ah7cz7tcw7uzf45sa38mh9oi7akaib3a
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 17A3240015
X-Rspamd-Server: rspam01
X-HE-Tag: 1797541127-864394
X-HE-Meta: U2FsdGVkX1856JbE6iM1aE91wtuBdTeK4f6O61633OFFERr40mtS94EX/LbFlvvBpjMHLa1fxn/hRLsDJqjCMjfh8+PhcJ0Mr7qLjEvK6GzP39ncJckKgy49D66dyofD41orQqkEGYhjH3TlQ8SjTGcexk5/rKC8wh4PC8K/GutI0cQqfGv4QgnZxnINwXXSkKdHnlljX+JrsODLH7xp7oAQbR5js+5QJrnqrHDgVy7D+S7fVOehfVMxhv0+b/ShaWezSMyK9zkxujdOFxuL+I5kntvy1LzsdEN/Z5mLfhjYXW7ELmxF6Jy5+E5XcfmeUXtGHnrz3CNfTHZWMgMDlG9EUxoM0M7f2wJtueICudLliQwiZa8Ui8RLhL7kEscPKCsJ9gjoOunetOXarI+ki+PkqN+hX+aLedatIe28XRVZDJhRd83qY5nWa6Rp19WMOp8vjMVDbhJcXIE0GjtvyD0FKuXYxzPz9xpja4hI/ZKUF9qZvjc+5J71KWjljDWGRq9pQGG+LXUCn6IctMDAltrCE6S59tIaOgOd6cAMNp9AL63RfXCQEcQDGd8NUoGL0yGx492go5GxlEOAZx/EfoSl9fO/w2UJgU3JP9FUNpUJ4VZPMj7r7zBRkf05PKCyXR7ICtXV+7SyIH12s6AhfRypc5GptXugcQ5NdwNgXohgVwfWznIAPboYtuFaSmtmj5Bf+ldRs5w6Gyw2/aPDZwwXZlCyRiAabcrECk+kr3VO/jb3FAWY4Q/4wSI1l1pvHF7bzKqdtW5iMsBtrUuz3DACsxOLD+oq0ySRMthjn1waKjWfgaG6JQPLUIqtx92b6EVMJQTm30EFGCk4VOdDKhY6N0/pFUTU2Nov2EeesYlTlFimMumCq/BaIeoC0ZFYh1nPAszDOtl0thHYjKFB7N6MVtGEv2G4wZSDg8zDkA7gTtx9nnsP9xCCHvQgHoyDszJI07UTGwEJ696pt1r
 DU9kr/tr
 fiRC83AUL7L6/vJNzXk3NRamwbvL796GYK4fcZx4T01+N8p65dBC6veqjUiNxc7rXMc/tOxpNgYVGi4iMhMcRmtMk9TUTELnukq5F4CpQqHjO7YyyR3zrI+Mwmcs9HWn56L+pYRT3nWm0k0/KiTLj2jaPzmu3b45qZ0ze+AiUxbszr2I1sGI7HfJVVnwvZI6cGUX7rTHG+86xt0MC0n0mzP7+bt4AJgioPM4Zc/jAeIDGILUpDZp4FcOWDk6FV0EFO1JqGC33jd3FE6F/K/gWRrApybLgHWLJK4fuBftIRUi70jlg0qD6aC+PkrN+RmrLnwZF+coTdr9skkxi3k3nRk5OB9OUz5pOek5GjnaSk3egbg75T0ln6TEChUxx2fSTGL7Y9kETVXu8eDso7EMwCVrqERx/XXnjDRES7OdKrb9lEVGR3/XblLbE9eHBZxg4BIkXNtr9pjBUV7rVvj6cD91aOQyy1PadIcRsXV/G3zQildrzQFx789UIAFOemzMwTuydpmVon5+s14+TVQBv8AodfZYOOv1hcNQfahzO1hlgdgFU4BsG1HZloEFISQYwh92NVKyYFMshkFu4pa7F+8Ic748cofAZn8rxiVkACluwH+ExkDf1m1BU6Tn9Jq7ri0dH1Dn4TxWzWsGSk7oWh16foL3x+J5sbxn4lGAYX1K6chIXcAYcXVOU0PdvSU0fFX2AIhwXeKXBztMRh1BRfOSMdVFKMQ35GkI8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMON's global report queue currently has three gaps: busy submission
rejections (-EBUSY) are invisible from user space, empty or inverted
address ranges are accepted, and there is no KUnit coverage for report
submission or queue behavior.

- Patch 1 counts -EBUSY submissions and exposes them owner-read-only
  (0400) at /sys/kernel/mm/damon/admin/reports/nr_dropped with ABI,
  usage docs, and sysfs selftest coverage.
- Patch 2 rejects reports with end <= start with -EINVAL before
  timestamping or locking (without incrementing nr_dropped) and updates
  tools/testing/selftests/damon/sysfs.sh for empty, inverted, and valid
  ranges.
- Patch 3 is a preparatory refactor for patch 4.  Submission and
  lookup currently hard-code the global damon_report_queue, so tests
  of ordering, wraparound, or busy accounting would disturb active
  producers.  Extract static damon_report_queue_submit() and
  damon_report_queue_exist() helpers taking an explicit
  struct damon_report_queue *queue argument, so KUnit can pass a
  private queue instance.  damon_submit_report() and
  damon_report_exist() remain wrappers passing &damon_report_queue,
  so production behavior is unchanged.
- Patch 4 adds KUnit tests for public range rejection and private-queue
  timestamp cutoffs, ring-wrap replacement, and -EBUSY drop accounting.

Verification (on mm-new 14b95caa9960, x86_64):
tools/testing/selftests/damon/sysfs.sh passed in QEMU.  Concurrent
NMI contention was not exercised by the selftest or the KUnit test;
instead, KUnit deterministically models a held queue lock on its
private queue to check -EBUSY accounting.  That is a coverage limit
only: submission remains NMI-callable as before.

Ravi Jonnalagadda (4):
  mm/damon: expose busy report submission count
  mm/damon: reject empty and inverted report ranges
  mm/damon: factor report queue helpers behind an explicit queue argument
  mm/damon: add KUnit tests for report rejection and queue behavior

 .../ABI/testing/sysfs-kernel-mm-damon         | 10 +++
 Documentation/admin-guide/mm/damon/usage.rst  | 13 ++++
 include/linux/damon.h                         |  1 +
 mm/damon/core.c                               | 71 ++++++++++++------
 mm/damon/sysfs.c                              | 10 +++
 mm/damon/tests/core-kunit.h                   | 72 +++++++++++++++++++
 tools/testing/selftests/damon/sysfs.sh        | 15 +++-
 7 files changed, 169 insertions(+), 23 deletions(-)

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1

