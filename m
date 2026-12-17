Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45199606A334
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KT7HzGcD
Received: by kanga.kvack.org (Postfix)
	id 6305F6B0626; Thu, 17 Dec 2026 16:00:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 605EE6B0627; Thu, 17 Dec 2026 16:00:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51C636B0628; Thu, 17 Dec 2026 16:00:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 271E86B0626
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:00:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A2AE7C04AC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:08 +0000 (UTC)
X-FDA: 85554692496.19.3C058BA
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf17.hostedemail.com (Postfix) with ESMTP id BB38440019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:06 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KT7HzGcD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541206;
	b=AfJoev9RH3XXc2wEO0KidM3V1dOf1ZWod5+lx7Yyvepv3QYCwIBB2elKNEnOCMlzEe4Quf
	NIQXmUJAgwCJPq0cXxO0xgIUDDFmJSjoHPNq5BsEFMtOEsBqZ9dhGMK91qFy0XzYqaMis9
	PH+drRhqJgrIezgUQUOmiHmQVFqwols=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541206;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
	b=HnSA9XV0YxC9JYXhMo+jY+nrWUxJSL20rENqCNhlGzeFEAESbsO4rKVMgUnqKJYs3a1ldG
	Vv3+BsyAyo60b/FywZ54yPOvPBXPLCVJHiuSKlbGT1F0r3She8zBqhB+GjGfL+9o5Ru86a
	7gR+YIK+CQuw3EpneEhttLw3/Vph6iI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KT7HzGcD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d1c50fddso2590087b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541206; x=1798146006; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
        b=KT7HzGcDi/0vZY1X6WJFU/A+6C8Z2CrgEPuHEzHa763BaORLS1j3+SMCeLJHMKq0il
         e98wEKTmJQPN7YOm1c/sM9EkYf7nfX/+OVZM4jC6oY1NL2oUqKWgQkTYDTr/1LGyxmwj
         TIPP+Hu13hs3xkJefdScvK80c7BB6VsimM7GvX+yxn2dkLpTHQyKzZ+6KSJ5c1r1X/Hg
         GNRVDa0HaiB2ZAmZBE4ugd4X9JaxnTO9TotDDlF7ZX2cxy1AKY2AeDi8HiluomR+aGYn
         DRGXX8/rMBNuMYg3pvmuSV8XGdP+Tvtd0HxD8qnj0Mp97lY+j+UoPu5bxiIXmjzCYHtV
         Es/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541206; x=1798146006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nJv/yxpBHkakdRgN+DPS3TFRFwIGQY3NfMylFaFdhY=;
        b=XDrk6YpH38HOG0Xq91fpkqIIycR5KJLxReq1TiNfdm35EMbAdJhdRTJiZCRMvHQNLN
         mNWt9YzcA8PVJ9lUw71ajLsvrznVnkN2Uzu3KiYPnA1aFYDso3HqTcjnupYLhrSsOx2b
         6x3Kh3dpmOKr0//TT+BKXm8Owm/STQWFF2Qq86RNeS3bnngSr7BGDZ61hQGj1C1z6i5L
         4JWuuyCL0t3qdvcYoPwYoCf3+3kyZ8EtE5/QLQbOehL0lqadxxtqILzJpF/u/BVk7z15
         EX13UR537yBBYl4NDyb/xVPdYfc2CIhD9Ry8a85+5ERDzKGkgYzckh944zBWKgxlZyr7
         wCvg==
X-Forwarded-Encrypted: i=1; AL+hErEZik19SGoaT6rAakhGlMd6lzPMcHSCF7pwtfxXNuw5c9H9+mLgokerUYs5JkWWkwY6iZGAuC25/g==@kvack.org
X-Gm-Message-State: AB4q+uFCldO4iTtsrxbTV03l5zOkCXi7+QZf0TEUI1xeqT1iHUxKuqzs
	Se7oHBlwVSixvdUYrFsVoHaV7oghrF3av0UxdOOOmR2Gry1fys3p9VM=
X-Gm-Gg: AZFdTZcp2pNlK4LfaCa/ByUONDrdb9VGj4Hozvs7Tz9vpDGABapSMvvHwfC4ln7nAoK
	DAwkbSUrJBKXJ/l8Z1JorYZBENutN5CBLu6tncIEkphUEkeFULhUmFAlAir1wbZaJNVpY0Xy8T5
	KZ9Y+tA5xDVdTIy4rmkMEalnsKN3OFTXZXOV63cBj+E0pToOlUSG6XYG/jhlzbfUICP7i/UTXO3
	ddV5S8NejKk1eXiOLBuzjv/yx3S8wPGqWcIplu4RgYggX/MDf6H9zs1Ubbly34jUfae+yHxKldg
	H8If0FFgM7wj5etWW8tUXcrvwHBEAK14N04WusHDdbYgoJRDHq1zxT0uG8WXY2BcaIHKGVcQet3
	TOz+7Lrh8s2bQH3VP/Hb4CYWf04UegbRMg0DN7Pnda4I5bZ/owzXIV6ZU4ihYdon33HBrncy8Me
	irOG/2XxYq5luiR/RsFGbuBZzPqOqUv1RjAXdW/q3FGJwo9tTEgBVVOqk9lbLyyO42RqEZrPhmW
	1D+BpthfnYnGUMj5Sity0Nolvt5zUKM5sId8u1Qj5yTbB36vOLYfBg8oHRdr9fUiNI/KFKj7iH4
	sCp82a6UQ8Rg2+vsmMfgQL2zGTTcXQA/QEIDfHp6JcFJ6JOl0bFtp40BYFr8ShSJ8l3/JbToW2e
	idDQMi2kcjrxabkTy5Q==
X-Received: by 2002:a05:690c:a844:10b0:8b7:84cb:c0d7 with SMTP id 00721157ae682-8b7d8a1e56bmr10434467b3.48.1797541205610;
        Thu, 17 Dec 2026 13:00:05 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:04 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled producer
Date: Thu, 17 Dec 2026 12:59:56 -0800
Message-ID: <20261217210002.42911-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BB38440019
X-Stat-Signature: aege5oq3eozfaanniipda1muxsix5wya
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797541206-676778
X-HE-Meta: U2FsdGVkX184mQ1SzBx+JszoiuPS8lBgz/ejmmIvkEDh9VbJ8ptJDvXp5QaaurjcyD34CRdVbfVsuCsvrJ+m08OgoO1FEbg94EumgSqlYjIBxZt7fx84nSebKhUnRLbkPxoR47WdnPfN/Gaf/Z9N55tTD5Py1KBtiHwC8T0fDq+vI7G0KbA6E0IRULYW/G5afaaza5JFj1EjqQFngwvFOyJ8KvM3yDpy9Y5u6/RLz3nmu0WE2gcf6O6KyQ9w4zga+2hJOe25cB+Tl9EKFNewLuDJRgFtBYZdU6X3plRL2qh9q/zfivKL8/gwATwARmvDLQ/iFNFvIg2R68HWexEV/7y1nTRLvCGTegDkFr1A/lHUvWTdWYiUxf1X7RDlc2dddnBSSFU9OjtD2Ft8vAybzvZfAuBzEHAgz5SY24QaneqAXzu45Ah5QkmfRzgFkqmDFnZpUj48UpMo8JPeRGM0sl8/gE9ApYyePnXWEzMNy2IzF+0k6Bsj6T2mpe96HHpunpxJ2Rrb3Ng+qazGek/Qq0KKpEfoVaOa2WA2UjDP1J5MOkBD1ICLYTx7f1TPxM3hIbULTCNsy5YjAOX0UxsJhjmJZZZVfSj8WaneoBwPsttEFjisQVdDowt/YtanHrGbhuXwKAymzX2qfo56XZ0Lzw20hEo0eoBE1K9hTbUWlRIRjuLe1zPMwOCw1flaI/lDCBr+TWGErdY9PJmkZAFm5Z6uw/GPf34nQOJLkWu0r5othFpQGIM1kkRcaR6yQ6dO/nRShx6u8T55RQm4UzsbjC6Jo78IkguyxdtaWw1wAQxRMHX16n09N08ByybrH/QuUKbytY70QeNTAP8rkNXa0P6JhCA2/pQ33W9oXZgC6KRov7NjwPgNcZYKsl6T/IkJQDXroxbzsN+PvaIMfysFvNHWyOqLGMpS+O/EZieB8inqDTjB7DWnf1jAD8SWBl6UCWie52LrFeHE4avfOO9
 ChQtNpgO
 mgz8B6Udni/uPRahywJMeY+iICo1gUiaL+4mwZ5eXi1nAjqLn09mI0YO63bzW/CRGW1iC5DgmYijWMseR0/E4uFdYAbRGMaB/FxmIT7lto5IoAE9oyJcCumKYRnqGcp8JLIJePoLijhWRV6oXVzj4BTUbsduTDQx14A0yCysEnDjRR/TgPX4zz+tHnIOoZiwGhT0RZFrNxjlMgdhGWqfS208oGbQXBz7jiU7dMCw71DAL7/H/01ZsyfpD3Y9ned4bT4ez8K3IFKwytrCe47QT+2tdK9Cw2GO4vc8W5IeUBiDJ6WGuSmagBL+bp+m/MsLWyKjIyg74hzVKQhR98H2V5UJdH73JNPaai38hKIx9937JGJL1gbK3/KBzTURjmtKrDbeMpyCdpG0eHBk+/lKdaoKmKD2pFWUmxnrqTMvZpu5IXO5d3LQZXDYoPnMmnvF7GHZPiUCKAimr3OM26DKHgTti6EpsK20vAJ/S7+Hni6phUP5k4MF/PQAjJP48gHhAyZ0gitZtjTAIJ3ULvRqg9yizaez0r144WN0udl/L9fwAN0ooct/e/RNTPYc5lX54F+20m+cINaIxetAiBSAe3YDCgBNohBo9F0qPkAvHyYsN/+lL8qfuazLbf+eLNqKcYnifLGF6URA+z95xYVGekXVOiXR6UPXluqVzHdooxG44PCg887j9xxjMEh3GcVovW9zPZrrdUBIGT5pK83/T/kwjc4WkndwPMxmL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC lets DAMON consume hardware-sampled physical memory accesses
via DAMON's report queue and probe interface to drive physical-address
DAMOS schemes.  Following v4 [1] and SeongJae Park's suggestion to
prototype alongside milestone 2 [6], it rebases onto the global report
queue and reports/producers/ [3] on sj/damon/next.  Patches 3, 5, and 6
build on Akinobu Mita's perf probe proposal [2].  Patch 1 fixes a
lock-free publication race in damon_submit_report() and
damon_report_exist() so timestamps follow publication order, readers
start on completed slots, and slot fields are snapshotted inside the
seqcount retry loop.

Questions for reviewers: what blocks this from moving from RFC to
PATCH and merging to mm-new?
- Does reports/producers/<N>/ align with the direction for hardware
  perf samplers in DAMON (overflow producers now, Perf-AUX later)?
- Is any ABI naming or shape change needed before this freezes?

Changes from v4:
- Dropped the per-context ring and VA/write knobs.
- Moved sysfs under reports/producers/<N>/perf_event/.
- Added producer_id filtering, PEBS wakeup_events >= 1 guard,
  NO_INTERRUPT rejection, and KUnit tests.

Overview:
- 1/6: Fix lock-free report queue tail publication and seqcount reads.
- 2/6: HW_SAMPLE report type, producer_id/metadata, paddr overlap match,
  and paddr KUnit tests.
- 3/6: Lock-free per-CPU SPSC perf producer (all possible CPUs in
  single_instance mode), perf_prepare_sample(), PEBS/NO_INTERRUPT guard.
- 4-6/6: producer_id/filter_producer_id, perf_event/ attrs/stats, and
  hw_sample on/off arming with -EBUSY guards.
Companion work: two standalone patches and a report-queue series on
mm-new, and damo [5]:
- node_eligible_mem_bp probe filter [4]:
  https://lore.kernel.org/damon/20261217205833.42732-1-ravis.opensrc@gmail.com/
- damos_quota_goal tracepoint v2:
  https://lore.kernel.org/damon/20261217205838.42752-1-ravis.opensrc@gmail.com/
- report-queue hardening:
  https://lore.kernel.org/damon/20261217205845.42772-1-ravis.opensrc@gmail.com/
Test harness: https://github.com/ravis-opensrc/damon-perf-sources

Reference sysfs configuration (working mode):

  D=/sys/kernel/mm/damon/admin/reports/producers/0
  echo hw_sample > $D/report_type
  echo 1 > $D/perf_event/type
  echo 5 > $D/perf_event/config
  echo 1009 > $D/perf_event/sample_period
  echo 1 > $D/perf_event/sample_phys_addr
  echo on > $D/producer_state

QEMU 2-NUMA run, reference implementation/test harness [7]:

  Sample source              DAMON consumes        Action
  -------------------------  --------------------  ----------------------
  PERF_COUNT_SW_PAGE_        hw_sample reports,    Hot pages migrate to
  FAULTS_MIN (perf PA)       probe_hits_wsum       near node per
                             filter                node_eligible_mem_bp
                                                   target; cold retained
  Wrong filter_producer_id   Reports ignored       Zero migration

Bare-metal hardware PMU runs and live CPU hotplug remain pending.

Once the shape is frozen, we will share references for automatic
tiering built on this producer.

References:
[1] https://lore.kernel.org/linux-mm/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[2] https://lore.kernel.org/damon/20260423004211.7037-1-akinobu.mita@gmail.com/
[3] https://lore.kernel.org/damon/20260525225208.1179-1-sj@kernel.org/
    https://lore.kernel.org/damon/20261115202849.99134-1-sj@kernel.org/
[4] https://lore.kernel.org/damon/20261204234637.93274-4-sj@kernel.org/
[5] https://github.com/damonitor/damo
[6] https://lore.kernel.org/linux-mm/20261209062805.92250-1-sj@kernel.org/
[7] https://github.com/ravis-opensrc/damon-perf-sources

Ravi Jonnalagadda (6):
  mm/damon/core: publish report queue slot before advancing tail
  mm/damon: add hardware-sampled memory access reports
  mm/damon: add perf physical address sample producer
  mm/damon/sysfs: add producer_id and report_made filter_producer_id
  mm/damon/sysfs: expose perf_event config and stats under producers
  mm/damon/sysfs: arm and disarm hw_sample perf producers

 .../ABI/testing/sysfs-kernel-mm-damon         |  55 ++-
 Documentation/mm/damon/design.rst             |   5 +
 include/linux/damon.h                         | 111 ++++-
 mm/damon/Kconfig                              |   9 +
 mm/damon/Makefile                             |   1 +
 mm/damon/core.c                               |  85 +++-
 mm/damon/paddr.c                              |  44 +-
 mm/damon/perf_source.c                        | 408 ++++++++++++++++++
 mm/damon/perf_source.h                        |  50 +++
 mm/damon/sysfs.c                              | 388 ++++++++++++++++-
 mm/damon/tests/paddr-kunit.h                  | 105 +++++
 11 files changed, 1214 insertions(+), 47 deletions(-)
 create mode 100644 mm/damon/perf_source.c
 create mode 100644 mm/damon/perf_source.h

base-commit: 2c6079d3219621d442fabdb7957d2d19d7c70846
-- 
2.56.1

