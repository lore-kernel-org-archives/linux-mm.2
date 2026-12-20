Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3718D606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duq3Yh7g
Received: by kanga.kvack.org (Postfix)
	id A5CD36B05B7; Sun, 20 Dec 2026 14:37:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0C996B05B8; Sun, 20 Dec 2026 14:37:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D5A16B05B9; Sun, 20 Dec 2026 14:37:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 55DA76B05B7
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B6B1581218
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:39 +0000 (UTC)
X-FDA: 85565371038.07.0B978A1
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf21.hostedemail.com (Postfix) with ESMTP id E6F2E1C0017
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=duq3Yh7g;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795458;
	b=VYEY3I7G93kmHB4I0XeNmcPnT33UshDWNVE4crQJ36nyzFXCBKQi1gIXixTAGBt+i/4C9o
	a1XYfv4KFDqaRhQD92T6I/f2EqWf74Nzi8SARJvrpJ4Xp8oNlD8E7i1O4VAqJ7o+rzex0C
	PVmxBU0UPfoe8/FHzceE3bURKxslRuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795458;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CvWtG0MPkDdEnFs1gzb6yYrQTe6rf2+M+iPLrP3l6lM=;
	b=dT+FfeM3ErAYeFLNsquNWB7NRs5VHnEAlKR822mWwFy3a9n3JZEPRU9UarjqaLYDy2hTbB
	N0FWBmc0J5iFGPkVM4bCKbN8GQp4xRA8L7RPbsurmh/A9vk/exOdP6KCaX0B/33EnJw7jE
	pH3XzK4rr604yx5gXlczGmimYptTE8k=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=duq3Yh7g;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso501515d50.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795457; x=1798400257; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CvWtG0MPkDdEnFs1gzb6yYrQTe6rf2+M+iPLrP3l6lM=;
        b=duq3Yh7gTLwXD5VK8mTmlstFescQGesny2nCoo1jBYUbQIL8Pr+aVCCmsnwz1VxxKR
         mk50jJDxZlhHiSEas9K2iA7vaDYjNtdXZg7WFF/ewicaAMpyhj6ywQZA3xf/c6xe+fHD
         Y7//DkGAwhWxK6IWJqmIBZ2/xBFeEgHgY42hKo3aQQdu85jJygVzx4QqHUq6a4DAGxxG
         /heffL6ur0fapDlgLsYMAQ9yoN0ZfSg5FOB2QN+fUOYKiy0IiRzDGAbXuqSYm27ay1qU
         jDKfr/8WlxtKKKdiyIWW+vtrrHHICapBW3RHcMHLTTG8aF7I4EYgTntc7SLHdsqQqiu3
         KzmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795457; x=1798400257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CvWtG0MPkDdEnFs1gzb6yYrQTe6rf2+M+iPLrP3l6lM=;
        b=inNjE7fY9E1ZWzj8mD101vVfGkN66PyC17r8WFUhwdfMSR5cKv1wyygPdczK5opwOb
         DWyILMhvJIaT6WTsmDOIr0Bex9+VItubbKkR9U2UC5IFKULwj1rshfjDxZj3rU8N9EZ+
         fcI/3D+mM1h1HwtBBG2G7NqJS4F8B+hZwM/tpa7yntIRXBT3GvI9W4xr3BoXE6PB4Hfs
         Scv4KD4MHuqxrBVsOV7Bc+qb+vJDRn380sn4ujl5liENnwEq7X1aWJ7U9GSiHBwD+jmt
         sz+hqWFUmfgjzJTSAwBckhq5u2povSMms+qVu7/5AZTPge/9TxFDInC1y3+Uv5A0mO7U
         dEKQ==
X-Forwarded-Encrypted: i=1; AL+hErFK/6ApEnuCMx62UzS2frcfxH/AihyjzVeeYhmQQbG8LzgdOcL4H0X2g8a18D0St1dq88RZGQ/WOw==@kvack.org
X-Gm-Message-State: AB4q+uHj0t1xZyGAmgCQpuTruQEvGbcPm7sSS1xUAae987RvSTZyjW1l
	3T5Rc3Aomfd5IDSRmXHHbLVbtqieia7wz3ST1xyCVBinmgq8TR0au8w=
X-Gm-Gg: AZFdTZdNzXRX+9+g6bYXhr4kNlSMhHoYqtQMQO7jdVkSehbaaEIvNHy26JAOcCUoUZv
	voNCZbrfGz9vT9O+rzZpmwS2O0vDMEG4Y7rWjn6/0sZM9ScEVccByy+Vtq4FS4pg8HrXu9V1VJe
	6Z3LAbchLzPQdBZudbBlz8TfmpSzEtVUWkNoE6R0XWDqtmgyjDurqIdbwHpbGO7enTNbHj2HY5p
	L1nO3hB1mFne17VRLcBvhPlq0r5AoMsxex73QWy5DID+CpZmOqZAm90Luvb9RcUDPxP8ffze6x1
	NkayFqBFwWWJj4CgkNMa/55dA3CeX9gMOwvnwZ2ELBMptOhJ9Zy7zRkjNcErg+AXgqaAS1TrGkD
	qW5FIyTri8MhX2AdOUQHXuuyrvTHEH+j0BXALL1BufzLd3hcb7fURKQuAW/gNRmUwlQsgzPwlPK
	Ap8YwUwQ51yEsC2D2W0Gn2pLOzazzUwAPm8ikd51YbF2s8ovEdzuw9ZKkcVUKmOB0X6svLe6Y2w
	Q9AsmPvO9UwUysakX4nJUC0GCQlMh7OGm3Cava81eH6s012+1RPrVPWuKfwzy991bjfoVZYJqWY
	1tKPKIAuYgayceBCyy/OAQR0p4vEGdBJXUmMrcrbGiq0g4a/OKuBGLEfLIg6icia2dQr7rJXhmH
	WmK3oXrDbceof1oYTlA==
X-Received: by 2002:a05:690e:b85:b0:681:fae8:c93d with SMTP id 956f58d0204a3-681fae8cb0amr25097d50.117.1797795457024;
        Sun, 20 Dec 2026 11:37:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:36 -0800 (PST)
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
Subject: [RFC PATCH v6 0/9] mm/damon: PMU-agnostic hardware-sampled producer
Date: Sun, 20 Dec 2026 11:37:24 -0800
Message-ID: <20261220193733.65292-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4fhefx6wtnfhnn3sub37qyyxdk6ufk5p
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E6F2E1C0017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797795457-416950
X-HE-Meta: U2FsdGVkX19YHfbV0jPeeiY443OLjFPRbmgl73PaT04kcdsQHnQh42e11oslg5yzPaGlGjFLlIOfS1su3A0cgjJRsAH1AUnRz1Lucsn6bQI3oUg7fEalCjF0yrBqSQZ/irz0f9iQzAxzFjvedstDPUX2utnLayIggMjCYjxH3bYW/Q09nwJY+lgsbIYKgTE57Dz0F65qlbdkZk72Z7o4bFQYSEG6KYXsvNFah2r0EWI3APylRW7zY+ZPsRRobWgHJBobI3oDCGFFZgc0kD7OgNWwsgtsauEoLIHazkHtyUiRbyB3OufDmWLBRdOABlPSGdFOF/Py9Y7YzNpElSXDg1L/NrRGz4bL+Qs2U0gNmAYc8m8FvDxt+AfwLM+VVa9PmHxAX9bJlpr8EdTP0H8kWbPJ9ik02ojYPbBb3aDYgkxpaeXhRaC15v9ekb2r2wyBWULPddQyv+u9jMRPXZZgflM/9gPcjabe8WSPAwauQs26YB4GipIjQPJKZo3Th0JjvUgllfQ+0eg8R6faa7bW0i3LfHRJie1QkJ12xPzfVTBEbYrZxa8oQU844m/p06GwA6d/EMxRxyNlhgH1epWGRsXsfMa/38c2lLGiJpw/czEDi03kyxVDGpvZp+owu6ctGirdvrPko5TfWXkDEIFsOEY6/gn/jHCwedbQhyHHHf5/y44ose8e/ZC5vZKpXEB0mXZNuBUlNzSwt99bOoQBdqp2CXg02/6d/cbPzADrVOn8Yxd+fnJyDqGwW5ePTW1YGcDMv4b1YqXdFMtgvbYa3hW47w+NzvoIrapI3M5gQs8E5izzAd/3Ao4YZ1Ce4KPjOjmBr8aYjJ8ATgNWAcVGPwg4GHPciFwhsgHdAxOTiqMghpX0hjrcreplnx84cWHlRjPOdtV7YNSVFekf2Z6yNwgTV9Kkhv0L83CvUEPqSjZVae2UHuYiVqUhOgVJfHealm8C9aFmvDSh+fLeALQ
 4i6P7/7c
 DTNRBpaYZGxwrtxub76Iue6Yn+mia0uplzZDUtIniYMqzWfB/G/jEPIb9nVIANJlPAg2I4DO35tieOw62L7V41iXNPdlX+8SDk6DCHmKVjv5AQ01PeAr5Zl8l/wCNBiN/5PmalrTx9sFEpGmDCXYJELArtCPxgM9FTpJbCMSWlnibo+/bc+F0eSeGdDaTwwfgrCpwU5FsDWuzfgcMtr37g8HUPpy5YLLBDFOVj01+ZLsYkjC+GKAhCK7wQ6AxQ5eBW/zXENgyHMzYd+AMbU6GeLoqUJd44RUcArsP/NPWNsat7V2i63ZW1qf0Nr1ZguLLiYMX+HpWu7nCTTmytPTzC7BrjtBPByWOnw8hO7T0uTTM8v3CkPyom8hE5xOO2jOhJ/FQwGMlZ/pX62kkRbSjrHX4C+y+npO0CahV8T4anskiyH6AangFvSXGYHwkY5DuQlyq39L1n7PFJu5uAT8rx4Ah0RoF4e79D5Pb9ZqYNP9xWdLISBsFZy9LhdFDNd4r3vObJNmkaWuVcL8yVnJU6JlqZlBNrhY0ATdCL3zPSxweu0EGTe5W2ZZoz75QVNKTQgjcB1s/oJosepPccPw/4h+S7Wj7ABwe60U+Xax55pFDiNq9S32KlYSoK6lq7IOErU11zFpRijuTU1AmLYChn+QvLYx/gEHK2nug13uNtsAmmUnvm+OYOKEXYPDi9b9sUv98cFEb58MBzqA3vgFU2jYESGpe/fz3xhia
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC lets DAMON consume hardware-sampled physical memory
accesses. Samples enter DAMON's report queue. Physical-address
probes and DAMOS schemes can then use them.

This remains a prototype until the ABIs are explicitly
indicated as frozen.

Questions for review:
- Does reports/producers/<P>/ align with milestone 2 for
  hardware perf samplers, overflow PMUs now and Perf-AUX
  later?
- Should reports carry cpu/write fields for probe filtering?
  The earlier design example [1] had per-CPU write-only
  monitoring. producer_id gives coarse source separation, but
  not arbitrary CPU-group or write-only queries. cpu/write
  filtering can return as milestone 2 evolves.
- How much naming should the kernel do for perf events?
  Named values are limited to the hardware, software and
  raw event types, and the software page-fault events
  (page-faults, minor-faults and major-faults).
  This keeps DAMON from becoming another perf event-name
  parser or duplicating aliases already provided by PMU
  sysfs and perf tool. Everything else is numeric. That
  includes hw_cache, the cache-event type, and its cache,
  operation and result selectors, even though those are
  generic perf concepts. It also includes raw and
  extended/device PMU config values, whose encodings are
  device-specific.
  Is this partial kernel mapping the right direction, or
  should damo maintain the name-to-encoding mapping in
  userspace and write numeric values to the kernel?

Changes from v5 [3]:
- Add usage.rst documentation. Use human-readable type/config
  values for the supported generic names, rename
  sample_period to sample_period_events, and drop
  sample_phys_addr.
- Drop write-only report size/cpu/tid/is_write fields.
  Matching uses range, type, producer and time.
- Fix recursive cpus_read_lock nesting, hybrid/subset PMU
  arming, extended-type PMU filter bypass and software-event
  forwarding. Retain the report slot publication fix from
  v5 patch 1/6 as patch 1/9 of this RFC, and add safe queue
  initialization publication and zero-size handling.
- Use one value per stats file and correct locking claims to
  match the code.

Companion patches, posted separately:
- node eligibility core filters v2
  https://lore.kernel.org/damon/20261220193706.65209-1-ravis.opensrc@gmail.com/
- damos_quota_goal tracepoint v3
  https://lore.kernel.org/damon/20261220193709.65224-1-ravis.opensrc@gmail.com/
- report queue helpers/tests v3
  https://lore.kernel.org/damon/20261220193713.65239-1-ravis.opensrc@gmail.com/

The report queue helpers/tests series should be applied
first. This RFC is based on it and extends its explicit-queue
helpers with producer matching, so the two series do not
duplicate the queue factoring.

Reference configuration, software minor-faults, on a fresh
setup. This needs CONFIG_DAMON_PERF_SOURCE and perf
permission for per-CPU kernel sampling. A CPU rejecting
the event with a skip error (-ENOENT, -ENODEV, -EINVAL
or -EOPNOTSUPP) is skipped, so coverage can be partial;
any other error aborts arming. Arming succeeds only if at
least one CPU accepts the event; otherwise it fails with
the rejection error. cpus_armed counts attached armed
events:
  echo 1 > /sys/kernel/mm/damon/admin/reports/producers/nr_producers
  echo hw_sample > /sys/kernel/mm/damon/admin/reports/producers/0/report_type
  echo software > /sys/kernel/mm/damon/admin/reports/producers/0/perf_event/type
  echo minor-faults > /sys/kernel/mm/damon/admin/reports/producers/0/perf_event/config
  echo 1009 > /sys/kernel/mm/damon/admin/reports/producers/0/perf_event/sample_period_events
  echo on > /sys/kernel/mm/damon/admin/reports/producers/0/producer_state

For report_made probes, setting filter_producer_id to
zero matches reports from all producers of the selected
report type. Setting it to a specific producer_id matches
only that producer. Two matching, allow filters in one
probe match reports from either producer; separate probes
match their producers independently.

Verification was done in a QEMU x86_64 guest on the
combined RFC and companion-patch tree. Hot pages moved
directionally with each target change using
node_eligible_mem_bp with the perf-based hotness source.
Isolation and E2E checks passed, with no ring drops. The
test harness is in the damon-perf-sources repo [2].

Automatic-tiering references will follow once the interface
shape is frozen.

Earlier versions: v4 [4], whose cover records the changes
from v3.

[1] https://lore.kernel.org/damon/20261017195747.89961-1-sj@kernel.org/
[2] https://github.com/ravis-opensrc/damon-perf-sources
[3] https://lore.kernel.org/damon/20261217210002.42911-1-ravis.opensrc@gmail.com/
[4] https://lore.kernel.org/linux-mm/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/

Ravi Jonnalagadda (9):
  mm/damon/core: publish report queue slot before advancing tail
  mm/damon: add hardware-sampled memory access reports
  perf/core: add a kernel counter for physical address sampling
  mm/damon: add perf physical address sample producer
  mm/damon/sysfs: add monotonic producer_id to report producers
  mm/damon/sysfs: add report_made filter_producer_id
  mm/damon/sysfs: expose perf_event config and stats under producers
  mm/damon/sysfs: arm and disarm hw_sample perf producers
  Docs/mm/damon: describe perf sampling in the usage guide

 .../ABI/testing/sysfs-kernel-mm-damon         | 234 ++++++-
 Documentation/admin-guide/mm/damon/usage.rst  | 259 ++++++-
 Documentation/mm/damon/design.rst             |   9 +-
 include/linux/damon.h                         | 122 +++-
 include/linux/perf_event.h                    |   4 +
 kernel/events/core.c                          | 171 ++++-
 mm/damon/Kconfig                              |  21 +
 mm/damon/Makefile                             |   1 +
 mm/damon/core.c                               | 118 ++--
 mm/damon/paddr.c                              |  47 +-
 mm/damon/perf_producer.c                      | 657 ++++++++++++++++++
 mm/damon/perf_producer.h                      |  50 ++
 mm/damon/sysfs.c                              | 568 ++++++++++++++-
 mm/damon/tests/.kunitconfig                   |   5 +
 mm/damon/tests/core-kunit.h                   |  63 +-
 mm/damon/tests/paddr-kunit.h                  |  27 +
 mm/damon/tests/perf-producer-kunit.h          | 149 ++++
 mm/damon/tests/sysfs-kunit.h                  | 281 ++++++++
 mm/damon/vaddr.c                              |   8 +-
 19 files changed, 2675 insertions(+), 119 deletions(-)
 create mode 100644 mm/damon/perf_producer.c
 create mode 100644 mm/damon/perf_producer.h
 create mode 100644 mm/damon/tests/perf-producer-kunit.h


