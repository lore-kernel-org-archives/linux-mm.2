Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01B50606A699
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IIdAXJz1
Received: by kanga.kvack.org (Postfix)
	id 8DCD56B05B2; Thu,  3 Dec 2026 05:14:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BC776B05B4; Thu,  3 Dec 2026 05:14:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F2BD6B05B4; Thu,  3 Dec 2026 05:14:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 09E9A6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:14:22 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9D483405F3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:21 +0000 (UTC)
X-FDA: 85502261922.29.3B10304
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf21.hostedemail.com (Postfix) with ESMTP id D0D251C000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=IIdAXJz1;
	spf=pass (imf21.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.170 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292860;
	b=3XQoT9BxgZynHso51qJYDIwf45wnSiiwf9pRMVCyurho88tWEkurHkd041B0ExXnvwHq6q
	+dEnm8g81MaqFHstmkx61Jyg6NdZim1hrPiian1oxw1W0JR7pqS0QmO1c/lBwcpfS3jJrO
	Qa+OnKpcrhJspQQzFM3uvwbqpWup3k4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292860;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
	b=GM/QEglgBjT+Mf3ahIQLFk4se3uOxX/Zj2zaVoUnPkEiIZkBHSP+EwhjP1PTFgEjk6xyH3
	KsI83DMppQEVa4UhbCBsqZ5lYQZmypwYEUUUEr/p8QN2umnMkPRXEeSVZ+46e6URZn+Q6d
	WdIwJmQdKktQRNXTwmw7CDZD0rz4Vws=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=IIdAXJz1;
	spf=pass (imf21.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.170 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so2440969eec.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292858; x=1796897658; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
        b=IIdAXJz14pAAGDCxenOW6zWBzJA9VviS8RLxNx1drPkgfqRouIUa5zrk46jbUwjPs3
         m3jj2+jAQLuN07TCPX8qpCrcyxBg5BdmDFyAcHUWvTwr1t/cdBoBKQBCfRVYIIvS7axv
         C5VNAfHznvbkvp5RLMYtk3MHN+pS/fR2dC73M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292858; x=1796897658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
        b=E3kLqcD+nQF6SG4DWC004sLiD6PTcyJ8o2LL6g1dlNjHjhDw0qn05kv4I3wLikRak7
         hhwQLpQdO8fPf3WQ12SeEN3XVJUChRLZZCAuGvG2iFdeOu8/6MJDvZt5lg6wQ7r+twAT
         G6kf4z0uJYi8Ud7Dyb+6XhxbJn+C8eLfBjOEf2blOU9L+UoZPP17cxg8BUDV6NpC4+65
         z1BZvloCEuq3/CYeT7IURzeklt2EFT/Vpj8vfLbaPcRH+yJ+SWZVGfP2uQXBmLJ5eWzI
         X8V/0AMG6Tu4VQ/xWsY0SMQEsCYSvs2vkei/eiw/7H1+PelPCjizH180HNDANfLIogkL
         vagA==
X-Forwarded-Encrypted: i=1; AL+hErFkrzgZaKwwa6rElsmLMmBpsMcv7WqYPqDiX6NWJzywYe3sys5NR7TxbU9Eldm0OLzzdkdiUUGrew==@kvack.org
X-Gm-Message-State: APuU4Z9fnXbXKY4Hk9KF/dP/YcVrb/38p2sV9PBfmON+Ysz7rcyZY6hp
	bXE1jjAaOFSMf2Pbx1fi3ru/ksPbXMRUtFJZrVJJ8uFwTxbijooYNrIWs0PNbd1sfQ==
X-Gm-Gg: AZFdTZfsFB3U3MePr/+72LsfEWy8qS0RIzei/GVS9lw7G46pApO/eB8lS5uOQ5sVaQB
	B+sGLlIRk0zGOzjXpBN4DTewAcyrDvPWqNjdhVE+bij+orhV7zYrtRNhdQoxkAyJ34/AqDOLQNa
	EF3j0ou5ilbkYZRKvnV3KZTt17gR7PWeiVxlzFdD1h/PI1LOclxCi8gPq3I4lrnAwqN5uGkSipK
	JDtO5H7CRLBL06lIJK3Z5CK80top878xBkAK41GQdD+jwpV9s7WURfefJO1I65eS4XhLaUJjDWv
	OlaAan8IRJ/F+4mzgzdUfEl2DZYnciYc5Or2nhNisbuD/KGG5r4FGsDZyhwOkD4ZaAE428w9U2H
	fSKA+beIIUg0Oj1eqWPs+G7HmWDkRfHnH/QgrAR8M7ZgWaLtHMXuwSsTzP1Pd9CqtR660luKqIz
	HiFV39GQ3ZF2fm1yxCSRe22jCAdiNIuZD6qvbkksclXzIVdVIwA07hoWN64OwdIc53pQdViUzdf
	L9NDizjzFTNmg9sfa+Msd2/YA/lf6silaty2ljLjUVN6eZU/v6Fz/jkgAK+7znfgwTTL13qjIQp
	4pEW/wPFsNAkjODpCg3bBhbRU0e5Rf7nzG1B1VKOcq3u/423vgiW8QZx6k33Ix6UnP906AAOVTD
	kgYfXWDz9HtsytWhoDYqx//Sj6MwBDFodYgczcVw=
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr35710685eec.37.1796292858600;
        Thu, 03 Dec 2026 02:14:18 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:18 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred compaction
Date: Thu,  3 Dec 2026 19:13:33 +0900
Message-ID: <20261203101411.3609533-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9dct7jz8ke13rjdkja6q7fhrxwioyw7k
X-Rspamd-Queue-Id: D0D251C000B
X-HE-Tag: 1796292859-998259
X-HE-Meta: U2FsdGVkX18v2zEQPxZXv3xk7pM9R7Fy+qP+Lmlvtn8lB4PJqF1eDOzdSP3W+NYQ5wkPh1ZR3U5+yoIopFCCYrDv5csIvtxdbZPXyyGGjJFComLy7FdXPLCpier4JbC9ftHdspQnMU1z4Q8eZzfMYVcSDHh/LS3Sl3yoP6XHX2UI9RUKTkEZpndvYlpvBvL01R2p6gXoyKcibo5M6VLpBUyOYgEGQNgT5+HUzMrBqbDpqadrYBjtE8hvZzkDNXwT0wL6awuJa2x4XAZUtp2MO8Ng82uqJJhwS50elv6x+TEEz5Mb9ozgFpEJh6H8NRcxB0hTYo/qh3uMh0zHeqar+kG55HjOZndGnOn8ZnW5znj4yk5sntq/GnW5eUcfTV8rMqLNHBRKdaMDpw3Q8SS19BSl4O27vqd2+98U17yLi2JMNbfLZ9skGEDI6i9q8nIa8Nxc5OvTZvXYsRlcevmxyW4+zQcmA9Ftvb9yUN96XTSLp4iGBPZu/b2G0sbr+NpiaqS250m4f+vAvl1yGv1/cLKhEX4XCMnnP43W1IBq13NecCaF57f4K1QF2sdwr+5ZymhKg/kaz+G0B02tiVmRfY7wjENWLRIBb2KG1QbWDjw6hPhMxFTHzg9X1PUf3tG4W0YLWsHzJELbvmLs3hDF8GtGWBn9hX7ZMfJbiNUJu5uJtzy4BDhTO4C2OosQctq1sOAZqIG7Tgq9mU19zxKnzCVmb61qWdW0h3PvVZhn4vqJ7vtnetN9Yrop8kfqDyRGvzyogkuYPAbGVUY0pmHn7sYL9NgmMThAi6uUPqc/YkLaqirShSYXp165pp1GGDNawwp27JzPKvV72GgJPPlb8DWdFWwEqSEmClbPfK7x0z/zJzZYL4hqQWfQMNkXGtu/H5LW0k4zOw/E1/SZ/L8exRiI8fIY9Gbq834DGcWbftZxniVc/9XZ7Luc0Ynjhm1nOLKDpIYtfEaaqA18Zaa
 9SHUceY8
 ep+LIQDJJrEtDcWQXAqYoTXRVVTwJ1k8SLJ49zSCJBgFr8GWg5yATviFLaoJCv1GHCiLUZdFwYVvUtRWKUe7eR5jBM3ZjUjjfjv4hAZzKX/vtVXvWv8O1xOp40o2RMxgJ9bP2mTtqSzOhrX5MbBKZMMKkla+O4JsYpwTld/aaCZdIs4Nlh+ADuCS74t3pzG5pMi0Q63Zt9fSN/vcwhj8Sxd/A5qviMOtmHAgA8vy6MBvPvMPAR/L8ee+qSPVk58bKd06MOcOrErS/rroyZElOEUHKGjCkVAXoe850jYY34wYVG3vZWBLEIcDHRfpb3R/VzLaRjywlkbvxE80JfI9ifkhpKaOLgJ/+XMyyt/yt7x33MsWJMTUTn6XI6cckVt8ZvUwkU6jT917jO/E7WM37MD2Fdw98udX2StcFq+vb49eLxB13vskP3wNH+gDV5Y+dlxZz+aBRjVAtZEl/CSwa/L5EcZvKgfHCe5xSfmBpKRCCIhSTWlXC1Y6k+szAlVxMauk7MhYBkyKd3sUQ082hQwsStiRs5KsgEUL7i2UEqdeh5EO7Lb9JYWVdMEHTFT8ENFDxr0UpBt1/nyIEhTNXHdM70pLK3knet+XHnDPiVexugbyeEwOOA683uaZnd9ksFb+Ic61DMGZ6UAfYX3RcfyYOw5zgKmLLY9G17CLlOZV7Zuj4dKUaPPd0UcT4rk2whr7mB6OpM8TBAff2kKg6OYqKgg==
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

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (3):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  45 +++++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 136 ++++++++++++--------
 6 files changed, 142 insertions(+), 54 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


