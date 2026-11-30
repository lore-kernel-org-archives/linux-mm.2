Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A7CF606A337
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 04:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AVZbIFhj
Received: by kanga.kvack.org (Postfix)
	id 68C466B05B2; Sun, 29 Nov 2026 23:54:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63CC76B05B3; Sun, 29 Nov 2026 23:54:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 553196B05B4; Sun, 29 Nov 2026 23:54:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 338A96B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:54:26 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B19758018C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:54:25 +0000 (UTC)
X-FDA: 85490569290.02.2399767
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf10.hostedemail.com (Postfix) with ESMTP id E4142C0008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:54:23 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=AVZbIFhj;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf10.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.46 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796014464;
	b=7BtJMY6o1y1bTl+a0JbDhuCqbt/RYI3F38KsXPOMtgokCBv2v/rPIgfBoYUiYQfAuhK/um
	tuaKlC5rFB675jFisyuxYmRD/TN3z97MXAF2PjMgfeRKhnq5lUBsiXQHmvZhM6OAyS7V9G
	cCNFgbzUZeAZFYRqrvXehS8heTvd+kA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796014464;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
	b=2gk9TVO+f+eordk1G8K0yV2gvqsMvnIEJVt00pPJQbZFNdI7/J2jCUz3eS0/VvPSIoMxJz
	Mx19DuQM6z0iWNDGPjJG8n42/ovfXMSDtAgg2nTxE1V473UVwSh1eCI2knB/1LiPJtYyo1
	OxFllA8xmIYSjARj8WqItK8xx0vnE0M=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=AVZbIFhj;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf10.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.46 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4800976a91.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014462; x=1796619262; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
        b=AVZbIFhjizFjjFbDBpoUi5trKAWJmKUrXXOPrzeqtkFc9bufYZMAFUVMFip8ICInsf
         4BoGjQAt7nlysn4jBw1i0w8fzCV2m9CEgpWz6zn0TqNrw6MupMlbVPYOidMcpq6gT8nH
         vyMbsS0eZikNw1x7JLRiKSCqrKfc2Yp5m2o7I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014462; x=1796619262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SYXHKtI8woGBZOOCcdAveGX6UMDZVbXsqTmZDSYLD4=;
        b=miDkV4JzC0oHfqmVw5JWPsZQfgiTytG/2bje4VfV/8sD52Z+55NfvHHMoGNzkEHf+I
         Ygcp9Pdh1af9P9aWEV7jfCoMg0ESj0eCQu3KbeXty2WNseRbLbqJq4/wQYlMOL1+bllA
         4v8wdc6Z4XpJulvEsVkSF79Gdnsjwgue7aWy1DgIXLv3TMYqc5WQXCwiJwP4Jaa/P00r
         l86D2u8+/2tl7Ec6bfHZ1aL46JgCy+GZsuWf2aYllOz8Hu3IKN5qA5IrEUxVy157f4Y4
         vQHoEz7TBZbXEVQy/BtcSoDDy7kYnzajNyn3cRZ5JghQ9kZrFSeZ1lSc2czO21WV+oRY
         k7+g==
X-Forwarded-Encrypted: i=1; AL+hErEHqCAzHL5lY3Dl2IeORW2D4rm6ksOey6FGfvrYUK6wTMbHjvTaMs2vzrN2RKiaPREY8Ii+WVn2SQ==@kvack.org
X-Gm-Message-State: APuU4Z9EYD226HHxjAiMQPwmeF4U5c35rnRaqnVMPhEnCAT9WifrgFuG
	VOnN1KOHZIEK68xES6A8IuiPIYXuknt2NpVllCo6gIlXnlVOIR2wYxUCDoKATD2G7w==
X-Gm-Gg: AZFdTZdA6+aAC9xaZl8H6hm8l0cIg+CJCHEyM1QTBWbXNKneguHTyWc8NcC6bV9GCWq
	XEmKuqyo8JumLdIoGEhbIgxDqD0B3raWWkQNXKMcBguq8iTtjmxzJMBT2drVRUdZht8mlLm3VRJ
	ueh6DR3XgPDIrmD9MoTF/qUYazhXOoRW8VAvji89f266oZk1bsWxy6qUv/N9Qd7xAG8C5DWh2/I
	sltDsBmS0E/DX90vXaD3pRpd7dlg6i7NlnsPY92z4l1aE8Q4q7STYYosMXZ506VhJbXFIhodce7
	th36f7TA5Q+imi4wEKjn0YOYkwls5CAmcqymOidhFx/9mw6F4cEyLPsciDXN2SN2cJV0WnD9eB2
	/MvmyXE3On1dkLWDLcs33IqZM2FHH3IznwmD0Ix4TamV2ae4/FezwpyuIiA2xoIRQsO++Z2PnuH
	nOSKWrX++vSDjWDLymIMO5Gk6FuqZT66WO4nmsXSU2u86k03XzLdLMb20yzE7E9ayWM2m1A2KJ3
	CnMOOfnUNiVAPELzh4yqphNIXDv8K/3kSl5SUGm1bN3H3IiDnGdX83WpYP42825GTRwkfokKtYJ
	6i2Ib3r0eueiW7miBaAL5PWi9dUXLe530tcx5FeyD4fqNSbxyUCJ/dSf1BIUfAjoTQaLFkqB8ZF
	m5vJFYL8QGQM+48YxJmOz6vq6BaifgF+wzJpkkAI=
X-Received: by 2002:a17:90b:2f0e:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b4fd8969ffmr15992795a91.33.1796014462473;
        Sun, 29 Nov 2026 20:54:22 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:22 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 0/2] zram: fix pCPU stream access vs CPU-hotplug races
Date: Mon, 30 Nov 2026 13:43:37 +0900
Message-ID: <20261130045410.68479-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E4142C0008
X-Stat-Signature: 4n4spxj8dcbezu4c8hi5p9roipyanzbw
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796014463-933188
X-HE-Meta: U2FsdGVkX1/BnvwKgRGyV9DyrV+1Lpkt9INAtSP6brnFnCxU3+MUXc7JNi9A9ds0Lm/uh2W/w4WImFiZCIb21ObeMSprU8GDnfCgFIywjXDqcHJcCb6bwaVfySMx6VQc8FJZmpn2UG2ibVphRbNiiBHtQhx7KRz/Qeyin82wTmOdtteCoJSRal/fMJClK99ujlt7+y1J+lpGFZHsKU55s0akHN6hxSt8RBE4SfV2gQywQDoxb2MLOSB+z7NQxEZ+Of5a5LWY1+K+eLiVgrY14z2jqwfoYuLDHh2DNHsUkk3FuDtBWtMyyW46t6E6lOLgEHewUTw0i2qA1Aa2zAUwYYBhNcuQNHYhmqodJKibJwvzIOgZ8why8RrvwHmIOQRu22RYVkvkvscjNGKb7CLhJ9aSDBxp4PU5uwOhpt3OY5LGDxQxfehXmBOZP/KIecLOwzgwo00xqgmlb+TISzqH2IYmVrfufZthQU3xUoZ1RzdBJrQGDYR1udHbk3CC6u/w0PHj9kkwTBS5W7pF5Gr14cQo5qyY3g8eqMet1BHwhtGQvG5NaMCI24xN+KrlqWivT1IXVrmSIcxuiM9Rf6E6JPyzncVvJpGzagSqhtEb1r5mJ1IPK+3cWNKJnlkTFJQzmwi0Q3qX1qcSfLkUrnWCE7yf5O26Ppu2k5xFsrAmZEhKoLsqc6G1811j2wKzSdX4WfYN2DNQylO0uZJkxfmTaek5PBJec0M+olhMpTNDNMzh+iXIpo0DkHejI19H4KRadzITszGPuGU/UMqhUy1ufi2au9l5UgM2XdD3FkUtYx4M6lHmbZrQ6+rD/Dh3DkNyjWadT5PcrOU3w3ZA/76PTUoW8M9rxCxaCtLmC+dwqAyDEi8ICtiqy5T4ne++7bDcRkr1JVl++wgxfFMHU8RqOWYFOaOYbrv0IVrk4mUIBaqdKJjdaxzT5K1JhHjhZgy0Dn6Y8dGQTcl8qKY8/ch
 +OJMkPiY
 6nb5BAndji1s1YDhNYmTE9NhsPyWKjhtgzn+f+dIbXVS6tQIGOEv3yxCxEGirjSwYoYP4gVvAC1oWW0dA1HltaBBY7kdz/BmW4tDNqoed7guEJi+xv3pangV6UQmMfr/z0pFqvk9vxTF62KjBy+hkZZ95qW/vlbxAYeBxzo9+uv0e/Qf+GW9qPRfXzEyQz0hYXZrWWSVf5NN6D5dDkfZfKVFxbDGDbciqYeR75rmbN1fXRf3tfxCxXyOtREa92/C7QsLyQbW3igOgrrwdJYxUsNK1iAtgzsO0tcX56qixkLjhls0bFT/ajHlZw02EH2rbsZXaAMaaTuqkB/4FzYv/b0EpJKhz7oyZeOKm/jsFoqiw36u6x1u4zeO+U15kyf98fVfwOt7pTtrEfWn9tZ9g+mPl1/Mfsb7vyOLouO0DpRW5DjBBQaF4VFjCDHpKVZTbmWUq9kEvECNNve4LoyFkBO9JSw4GONHyafdZYPudDFEN9PaLSLP0QK49mx2zp4qfyYkNN0yp2pNguy8QX9tdLtGy3k3LhHDoFJKNxVb+eeURduT18ypvC8Ckvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Suren Baghdasaryan ran an internal model on zram and found a couple
of pre-existing issues with per-CPU stream access in zram.  Both
are very low risk, related to preemption and CPU-hotplug races,
and have existed since v6.15.  Because zcomp has been redesigned
since v6.15 (split into separate R/W streams), these patches do
not apply to stable trees as-is, thus stable+noautosel tag.

Sergey Senozhatsky (2):
  zram: avoid rollback UAF in zcomp_cpu_up_prepare()
  zram: publish streams under lock in zcomp_cpu_up_prepare()

 drivers/block/zram/zcomp.c | 109 ++++++++++++++++++++++++++-----------
 drivers/block/zram/zcomp.h |   4 +-
 2 files changed, 80 insertions(+), 33 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog


