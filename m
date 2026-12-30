Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27783606A68B
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kug2eahz
Received: by kanga.kvack.org (Postfix)
	id 3188C6B05B0; Wed, 30 Dec 2026 12:20:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C31D6B05B1; Wed, 30 Dec 2026 12:20:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D90C6B05B2; Wed, 30 Dec 2026 12:20:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E6C766B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:20:44 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 76D641A0A1A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:20:44 +0000 (UTC)
X-FDA: 85601314008.01.2B703A9
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf18.hostedemail.com (Postfix) with ESMTP id AD3C71C0003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:20:42 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kug2eahz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798651242;
	b=RAR4CPEj/9zODwOO4at/+wOv4ycwwakrsGcAixsu6caB/18M7sMoYBoBIiE6WdMu0mPYK0
	Rq15ssy53O/8zihVxivtHXlpmUiGij578DAjACuJP62Huj+RejaPSnb5Xwai+3aDgL9jeV
	qj5Puj7gwIBrec2YAHGtw75q7payCUU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798651242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5b9tBDlqVps2MEhvgLaLhi4egbCKwSNAzzaXjAVchcs=;
	b=CNuMuSGllTAnpk/xWjHQU6z7JrpDDPtqoR/24Kuy/IWH9mg3n9kiYb6FP1g+2zmugUXXov
	t7RW6+CIPcPDqV8ZTD1vun7bnO0Wiz9sAQnCbYW0+ML711MxEQtSA2wdVbpEDQJNVlZIUB
	zcLcg+5zd0nlYsWu6KnSP6nBXKg06zE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kug2eahz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so50084175e9.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651241; x=1799256041; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5b9tBDlqVps2MEhvgLaLhi4egbCKwSNAzzaXjAVchcs=;
        b=Kug2eahzlzdVBnRE//Rp/8El+qdvdXTvj4MqUpQVuEp1wqjkalfdJSf4Gg2m7IV497
         m4TCtpAVYFFuXgL2pTZjlnMRflDVtzaxMWMKgHPOtcNZJJxnAYPfDWKsm7ycInCs/fEC
         w8o5E7zYZ+Zy0JRfFQZ80vb+/PaCUVedufv4jVdY4G6wd9lhXpwUKQuHhkfl90v6s8uW
         s00iFoUe/LtPYeL6Zu9NvpRIllPDmy2Sg7QAeeu0ZtTGBZMZX4C1UGNim7ESXe7Y6heL
         R/jeekajDwFdQlbMkV6b+UjTdea/hpuScJkqCl49uFl5lmS18+JhzKHClMyNA2IHWn39
         atIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651241; x=1799256041;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5b9tBDlqVps2MEhvgLaLhi4egbCKwSNAzzaXjAVchcs=;
        b=tj6CA4IL2gQ2X4csP5jzG2qC2Y3Cwmun6b1kcVXeyXRnS/JNfdNUulO81IpUjKoXry
         pcCBSZRVOuyb3j5fkAqLcARq428UDf+Vgp5RX0K1jdJ2a0f6FkDf+w/EZSJ5fG50ES18
         WJE1aeMVvgpXd9aAI4SiFoXRGjuaA2ZBvzZzQjEVE72g6SVo0/si+tp2XnJqqEn/Ltke
         D004Q/Fr933R/V/FnDooyERtKv/0wj1V5QDnczSt+Ds3V6WsGBvHDJyqFmOqrEGiYYMO
         fmRqHPXGHZvl0WjJpWZDUCgCMEhGdM4qnEvVTzTTCewjwdfTw4BLKJVk9LDHLuCusyFT
         riZA==
X-Forwarded-Encrypted: i=1; AL+hErGNt4Kb6vBENGB48YidRlYdoeQZlrXRgPQ0vxnRND9Yc+fCBBfVYnpLrUprfhDEZUKuHRGVdxShiQ==@kvack.org
X-Gm-Message-State: AB4q+uGU4xLKSYpnuGXJCD1AgMcOSuY7yfV8frq96PNC0TY/6KeaxP7X
	oBREbfUvQsNJuLgeyI3Em12ep5HIc3UxdEd0xxCE7Eg8I5S/XZ4kGclT
X-Gm-Gg: AZFdTZfPhdFEQr2nfVqzDyBqYrLXai44a/4ysFHW0dH12PS/rrjWOYEIzLBDDC28iXh
	3ne+ryDqc4ZddYQJ2fsfhjSk4V/A6o8kxytzrZkXnbNv8P8x6VDJwGdUIQ8WPfLiTLdzuWz3e+p
	F2ZKVWdfzehHJn4U07Nsa2boQJ/M94oimYQlRdEueVbHrmRcFMiS75E6qnjCn2UNrwsiMYDLMnx
	AMxG5n6/aYiZNv1GB1UKZU8+bSs7uKfv6sV0ezSzmmhfJIJhwI4rmQSA5/jZbCMAcj8oBeWbrx2
	jKuWtAjeFGZnrIb3GBDDE53IjzIVIjNzcHtTFnRpYTbgNri3c1XyiD2Qc0PINUMSGRkhpcB38Wm
	//Ksc80/LlqPjZkNIqVnMoA/bbUlUGyD/Jk9YOqaNIcMHS5fj197W40YYPR2GtX4i6VlzL2drsY
	LDasSMgapFbN9q7OFU6DMme4IfOvlW8qj7r5OwCEv6Y4OCrXR8uyJigMbY9DCid9XqHApOQu4RO
	gSiSbQ3ODwsigG9Ggs9XdvfPpgE3ne7HT7HooP1Qva2Gq8JkdANtKCMkr7L9eG3d6C1FdTpDmX+
	VAA1g6vmwQFj+JHE2oRvnaqmcM+RLlnDxMl472tVS3mSH5SYsRM6t3o/DloEFTeTh855NznVHqc
	DF9UX
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr436797885e9.20.1798651240898;
        Wed, 30 Dec 2026 09:20:40 -0800 (PST)
Received: from localhost.localdomain ([196.178.143.246])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm639778415e9.5.2026.12.30.09.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:20:40 -0800 (PST)
From: mohamedalibouhaouala@gmail.com
To: vbabka@kernel.org,
	liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	baolin.wang@linux.alibaba.com
Cc: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	david@kernel.org,
	akpm@linux-foundation.org,
	hughd@google.com,
	linux-mm@kvack.org,
	Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
Subject: [PATCH 0/1] mm: zswap: allow large swap-in for ranges not present in zswap
Date: Wed, 30 Dec 2026 18:20:13 +0100
Message-ID: <20261230172014.17106-1-mohamedalibouhaouala@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: AD3C71C0003
X-Stat-Signature: syonnsjsgat5qk116afmqmum3it5kxdh
X-Rspam-User:
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798651242-850347
X-HE-Meta: U2FsdGVkX186vtfMToIhRpkIe/1beE8NKioiF5jmWM3ZIC8Em5Hpn7FL/ultD9Ow8DMF1GJcYWDe6P++/HBBrgGBhAUZG01sh1W/YA+OyiOsdJgF5oC/5geC3TDE1CRtCneVzHFseGVwBqn0rmSpmSs+6xzhnrLdYWCjUBEkJsODAPK47e8DPoYHWdRslrE7+FrV+40eMLKMD/kJV/0fugo6HC24+qTuxrY4z1jdNMlbg+8aWkbsX4HRioYCXkaV7R33VzUv3iS9WdNVWBUXHwpe3NJHLg6ZQG22lq8FAjDe+jQv9JJSiUlI2Pk7/ghF6+JqlAM47b9gKH7L9NMR5pLmh2FALG2immSX+begPqtCuj2Kt4SzeUTSJQmIjzQRnKSL+n23arHUiVArx29lNGlbvwx9SxZuVjQS9X13YVVOo6jfxKXq0WB4XPbQxGuQzzIS36f92kppXT+cuIB9qjybV3pyATKwDBhff0n70ssUwsOdSfbZLZ4FmgzxtSxWDxH4qOc8wkHOgtMEMLhGm0mYhsKpbyY1xQjOxmkR9JtQR7ctZ7b5IHvNdKv9ZgrgQms1/sWEIwVGdSCqGkDZhcjoL5V4hb9ZZz4kxsTLR2VxAOMjEJfuHBvn9gxJcdNGBSbOiyllvL55FmA3KglIO5bgH2IdUiS82w2G5Ff91JBdcy9SZUvzuOkXneBvpnXyVY2rTPbfXVFpjl7x85KHe226Dr2ceoWbe07+173myzaA1jaWHirBxWBilQobQ5/paf55xqOD7f5257yH7/0Qux3/uAeu60Hn3lIBZFMu+nVxjyuAdxjWeqfdQEatVrhtGubYsIeFuHQzlCh5DOP2XAvLy7JB+lbKvqsbtMcQBCaYlmnwS530ZSfrefqnl8MJ9OXp1IKoQdxMIO5zuna+Qo4qm+KAZCndq6hQo8B+17BkNfwmfGmP31UgnCwLW3Sr9N85wmddFDyrzrcI33W
 tAJ9pLUR
 jWPAeyA4SwsVdsVN4XUomh1IMUbk/zNju4FrSvVA2qsYzS569/rpOKX5G8faVxwJHUExqtS3RS9Qr+wRlPTQVxat/n2an0NOoRJwEFTWy0c7rXpFwH4Ey5ox11ZVeU9Fzn20sSWewP2GsmDE0WEHoA3FAnHbGjyNgdwOPEgqem80W+Cd+Z0AB0xZbe9BX5QmIUIAmIj8FGN/wU0prHvT6UPlk3D6dMPZSaSubGxXyi964bYvdBY3WuRgd9j+Jc/RH5+rXXcdkytt6RIrdQev1yElCyqOWHZXjK6nExkc7Za0W3+HbLFm9KOd7NLcf1f8/XjmznhPimHFvtfQOC9QPlWoDevQLiCoXz6mbB8+NbP0ehab4wg/kIRV8qAIASY9XBu2/KtPV1AoWyVFma4UK6ZjsBVUmki4eJDphh2vH4SGvVX4oJiwxs6oYujeADya3sQV6hDdtX2seQEtXrNDG5lxp0HEY1fqn4EcB6T/M7HDNzatjkzNCCjYoweln2cwe7Ke8FPpoqNy1Rulpv2IvqHFBW6TVkV3GQysAEIi6VNIgZ1EebU8Angjc571hAoswvhsE7f6Re88bSySq8QaQCGOF9o+qAjSaqG20iKDBn+B6ot9Qvdy4GKB2g5fEVxIbpZyE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>

Introduce zswap_large_swapin_ok() to check the relevant swap-entry range
and allow large swap-in when no zswap entries are present.
Retain the order-0 fallback when any entry in the range is backed by zswap.

The range check is a hint and is not serialized against zswap.
I'd appreciate review of the synchronization assumptions between
this check and swap-cache insertion.

Testing

Tested on a 7.4.0-rc1 kernel in a virtme guest (4 vCPUs, 2 GiB RAM,
1-GiB zram, 64-KiB mTHP). A locally implemented test covered anonymous
and shmem mappings with zswap never enabled, enabled then disabled,
mixed backing, and fully zswap-backed ranges.
No SIGBUS errors or data mismatches were observed.

Performance

Median wall-clock time in milliseconds over 50 boots per revision:

| Scenario | Backing | Access | Before | After | Speedup |
|:--|:--|:--|--:|--:|--:|
| Once | Anon | Seq | 84.6 | 29.5 | 2.87x |
| Once | Anon | Rand | 105.0 | 36.2 | 2.90x |
| Once | Anon | mTHP | 53.6 | 24.6 | 2.18x |
| Once | Shmem | Seq | 107.6 | 30.1 | 3.57x |
| Once | Shmem | Rand | 137.9 | 36.4 | 3.79x |
| Once | Shmem | mTHP | 66.2 | 24.4 | 2.71x |
| Mixed | Anon | Seq | 86.3 | 56.9 | 1.52x |
| Mixed | Anon | Rand | 110.5 | 72.1 | 1.53x |
| Mixed | Anon | mTHP | 55.8 | 40.1 | 1.39x |
| Mixed | Shmem | Seq | 107.7 | 68.2 | 1.58x |
| Mixed | Shmem | Rand | 145.1 | 87.5 | 1.66x |
| Mixed | Shmem | mTHP | 68.1 | 46.3 | 1.47x |

The never-enabled and fully zswap-resident controls
showed no concrete change.
Post-patch counters confirmed large swap-ins for device-backed ranges with
zero fallbacks; fully zswap-backed ranges continued to use order-0 swap-in.

Mohamed Ali Bouhaouala (1):
  mm: zswap: allow large swap-in for ranges not present in zswap

 include/linux/zswap.h |  6 ++++++
 mm/memory.c           | 16 ++++++----------
 mm/shmem.c            |  2 +-
 mm/zswap.c            | 23 +++++++++++++++++++++++
 4 files changed, 36 insertions(+), 11 deletions(-)

-- 
2.43.0

