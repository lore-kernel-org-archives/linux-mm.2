Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6740C606A33A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KlYl0kIE
Received: by kanga.kvack.org (Postfix)
	id BFC236B05B0; Wed,  9 Dec 2026 01:46:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD2F66B05B1; Wed,  9 Dec 2026 01:46:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC19A6B05B2; Wed,  9 Dec 2026 01:46:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F00AD6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:46:13 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 719471202F2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:13 +0000 (UTC)
X-FDA: 85523510226.09.41FAB8E
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8D10614000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=KlYl0kIE;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.52 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798771;
	b=vfO5ggnuyR0gxkZN7h+M8G8bdT5jckmEzwFW4XdkMWSgfwc6hpr3lqzKyRR65fJozs+zq9
	AhyEA55uPeDRiqdrC7WSybvUq3lrUD3+FYGHANLrnV6ViG8tRRdJfJBmXLle0Zi+tbeyNz
	BTuldmJM2p+ET0xI7defk2IvfAVHoog=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798771;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
	b=lbIV9s2p8Vaooy8v8uz65a7S/6NtAHT9hmJ3t7VoNHV3Js+4cZcj7sDqv6ysuBhfyNtMKh
	qY8p3ZBWmfzU4eIOQQxhHQC9KyORQVzG4yZ5c9w4D++CbRzXlqJ47YeL4Bmw5sMWd2nO80
	g47xCc1tvoOpmItOcGDDdYIXHK7w/tQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=KlYl0kIE;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.52 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so559884a91.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 22:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798770; x=1797403570; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
        b=KlYl0kIE/qotfz2WCmBfh+MB8S9goVd5yfdZX8QaznQGcu731Xv58Vztt5WAkP+pmj
         JuTFy6OczDQkgW8wjVMAwwObYTsZoFb8Ve2USrrZKtR2+vduHx3xG/RUulu4VrrQq7p0
         i93Q4sQn0uScAWc8cc6tgeEPCLa6KIYi0Z784=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798770; x=1797403570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
        b=fmp1Y8ZS05i+dtFnwZb9mgtNS9zN1CSHMu2oKnYquNnturRei+eoO159WEba520FM3
         GcNt/WXcYHkZUeTAkm6d889UT+p414YuYCNvUqK/J9S5eYO2aW8XMg4e8Y7ev2TYwI4D
         G6X4euyAI/UVNJeXzTNtlq8Lco/K2dzvKwZQeF+1q9GHUQObbUWBFD4zZb07h+J/RuVm
         wQYtnqEs5h7G6Fnt9xupnYIyeHWgrXFYTo+gRGnpcaAze+1rCMXVsTJkOnyDQu2YGU9+
         YLT9kZh/JPE9qvvB4iyfw5e9zuC7zzsynHzYq4YU8DQJDCWhCNoh+lvH1YyGvTqRoNBA
         CcPw==
X-Forwarded-Encrypted: i=1; AL+hErHs80S54WVZVLMRZB3Hum92ppXrFQVWYa9ZZSJ7RGE0Va17UOXothEpNIeP009JSc/AIocgLL3tiQ==@kvack.org
X-Gm-Message-State: AB4q+uHnOjpYuIovnr2OWLnEzt3RUDAYyCt/PTDbunLgG9YN/CCx94dj
	hVwUYcl6z4FnhcDlAUGEyJpXdzlN8Wxf9MCXeIbul/9i0hnEMytcL2m1RNXn/Wu/tg==
X-Gm-Gg: AZFdTZclVNN7k2z34pJH9LxkyzdmnJlOlMzLj8LbVT43steDgMTRCtGU+uanHn2YB7a
	fyNT25uN4YkmpbW4gDTng5mASMWKafLGHvLIIXkFPDRJKjF1XvyyFV7E3ErkKtdXe/cUqVZegYm
	MX6Tt5xbAUCGnZxgUtYZL2B56D9qilohWqUut61Sobxh3eEitWX5AJXtZLiAFMV9DhXM9xmW1WK
	XwjzUcPyUj/mQuoKqHAfocx7P+Kcy8rQmd2QdqjL9ZKMxn/KZ/luLanlV/baDlToPpjBFFvv8co
	Sh8cIZfiw3A8rzBJYQI0e94vIIzE7Z7vohxElchn4CulaMviqbXbC+oePkyLf68KgIJoWSVDHcV
	QXv5vPenH70yk+VS5yNb388BmKfiOl9JMDVUOoGv4eGHS0mbZu755onCIOk/sv8T1JEKyxzx0Oz
	izp63SbO1V8b4w6ynIGXfwOXaDlzha4LFoJ9iJM7d/IsMiRFbIJX/7L4+DyeOSH5UE5RwOnMte9
	u87sMAQa7jjw/1bMNTTU0WP/ZDCcWxzb6Z3a4DB+x1itHN/UxgqR9gZYnkq7jVIux+r/athHz11
	7Ir8vJiJHZ5IQs6gpLrYUZd2CMRZnFZRLGSUPZ39as60NhS2x6KBFcMPCm8nk2dqhOJW+v/BxLl
	7m7NInas05C7A9xsI
X-Received: by 2002:a17:90b:2cc6:b0:3a6:e159:a229 with SMTP id 98e67ed59e1d1-3b84c0c97f7mr4207515a91.49.1796798770428;
        Tue, 08 Dec 2026 22:46:10 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:10 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Wed,  9 Dec 2026 15:45:37 +0900
Message-ID: <20261209064551.1637354-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zcwm9mba73y6jgn4izo1uwwkt1htsorc
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8D10614000F
X-HE-Tag: 1796798771-166419
X-HE-Meta: U2FsdGVkX19c2yOzYpyT1P75IOYKCcV5M7dA4D2OF7sbQHvhKgdAmo9u6cBfv8Tcl4iCXx+0D9qjzz8Vbuats0CEyVtoEARp/2WOmmiNjkPnXIGdVNT+mZqcEJPyzjhu64zBFflGXTrpGLPTmvF2sA9fML6UE9H/ka12AzV80C7CcU9zzF+kfXMcZgn4JgjUMvqVM5YQ2CgLBtw7w6JnZ3b1tjQLC9TCCPdLvMZ/04y8zeVTn7IkFr5m0Wp37wW0AcC9jHz/AOWpwuUOkT8Xy39b/ZvbjxB6BCpNFIp3WiSYSM3Hzh/OUoWdlbNBzSE1rfIC1M0Z806FG/rK9SCrmd4/7qtsK5UWXmqzSEkBrrzJ7J70h2fUCd3mGyffMV6fLctduaq35bJN811NqMKC2NM2KW3gpApb5ftljk/OeYuGszONSDEn1JN93IxATscXYX0puuN1lGTEcD/ntHfjExfP9mEc04A62vC3kftSmW5Ds+ZZiXz+MZpQycOWsO9D5cmyM166DtaJJ/8GZkEdIrn147t+XmALRvki6x+m6DtFul0xvU/AJByjzO7G81n6ozeUEtYfiWd15vNV0RnhwwUjnUsceERTOCcOv1CD14SdmaRnOafHolGEHjOq5FSaxWUa9GRfWBc44Q9D3Yrr5uiQSd5d8aYcoefh/c0kswDI+n/4THO2p2uUdEb5ABKonbMJKLaEAnqb/UT9bwvnIz4fjKgd+gkk/yULJ3AWLi9UdBd54x8bij9m6eOtwixIboo2bCYCPtRzVqAvAyXVF8ERMsZ2X3h/v9Cr3ht24Td2cLXHAq6O2WmUcioW4TfV/znoAPH+cD22jOj3QfoO3sUjM/Inc9PvVf8xApWfYQOuXM4Ww1bDA+pm8xpIvek0UgkycbhuEZgbL8dVtKdDNdWOj5w+KwQdJtt/RIs4J1qUjLVfR5Vo1BSGKArC/3Lk+HhKIIugIVnqsHWl9zz
 v4S7Tb+O
 jhiqFDZ9XK8i8I/hEPMqXaSmihIWEMEkZUjboeWgbLKCEgcJdx06d4xCFkT67MVr0TmIidsyng6xhEdPAcIj0YvYrL6u4nsWeeYBbULtyrgIP9JMulNGoZkdhrJ5EyT5oNHZN+2fr7IkMU68gjPrvbqdqMCNi0Fdr9PmSR0ufz2exT/wSdMjbp4fWj+/i6dceh1AzZghcyOqQntvQdw31oR4wMS0YPgvLVqbupdx2Tn3FMdVONfJnSdtcTbs7CuZ9TQzQGwFjnm5M1pLIstzOPtWspprvVA0fJnszqmIry/q3v3N26wRveglR96mylpwx0I9h2DSwuFHGr5u/aQFdyjgqjRC/hFSsKKbCZ6kvZiPjT3FC5qVZ/oar+wvdryIzYXZ4NmMpaZRsiA89tTKet+apNqvDjnz4q1rpjR4xyD1lsCAlxnl2j13UEf/Bm2FqrU3pIRhvuzad6dbsJV9aNZpXsm9hfT6++XWyaczIIgxYY85REgAvPC3W7dKP9aUM1mXdEdfQnBgLVO88RHX/thlsMjd5I+PsZ7fWiNsK4nq90O9pRRJhQz1XKu+pY3v4cvbJz7Hq1nAxjEpA4RUt754/eRDzh/dWf1ctVnMdKnxoQlKuqPVEZqIFWkNh9VIXyX8tyrud+OExbNzCjIban0a3Qqx1+v2T6rwnY9d6n9fcPt3TicucjkOqzuEer6bCFYQi4kDb7ZBnd2DQwQTSxvi39XjnAl6i+2m0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a follow-up to Chris's shrinker removal patch [1] and Barry's
Pixel 6 fragmentation numbers [2].

Removing the shrinker avoids mid-swap compaction stalls, but without
any automatic compaction we risk regressing memory footprint on systems
that do not run a userspace compaction daemon, and on systems that do
proactive swap-out without hitting memory pressure (no shrinker
triggers).

Replace shrinker callbacks (now removed) with deferred threshold-based
compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
configure or disable it).

Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]

v3 -> v4:
-- addressed Sashiko's review comments
-- what's still under consideration is zsmalloc threshold sysfs knob,
   routing it through zram sysfs knob for the time being

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 +
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  39 +++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 173 +++++++++++++-------
 6 files changed, 172 insertions(+), 55 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog


