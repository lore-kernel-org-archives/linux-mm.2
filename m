Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C2D5606A686
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eVdJZi2X
Received: by kanga.kvack.org (Postfix)
	id 956106B05B8; Tue,  1 Dec 2026 04:07:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92D876B05B9; Tue,  1 Dec 2026 04:07:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86A166B05BA; Tue,  1 Dec 2026 04:07:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 272C16B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:07:17 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AC11C120DD3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:16 +0000 (UTC)
X-FDA: 85494835272.28.0225108
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf09.hostedemail.com (Postfix) with ESMTP id DD28814000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:14 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=eVdJZi2X;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.48 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116035;
	b=nIVbXVQEup5fxeonMd5mMQR8jYBF/mi7u4/lzkjMpWBOyRih5rVfcf7W0TUrgeZs/cVzjw
	bN4AL/wP8w0nYjZpwBTEgLoNzTxH7DOeODBXT6nRtdDNUU9tK0u/rFOFw7ct8YjBCE8+UP
	oDfWthpLig7Q8eFF3AtGU/CLmpChwc0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
	b=aI4hTa9MPPY8uOyn8+ueDjqKmyXi2/GMtQCEHlijzWhe9tcFySbldISm4I7y0mpUsNMjTP
	V1Mwc61ciFjTM1TBUS6xm7hHUYxFUQGMTMkT7viPPChHW0f25N+8VjRWoVuSz8rTSX8czC
	E+9gwzc6zfsTOESzBtKsKz0bupE5NKo=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=eVdJZi2X;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.48 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1299022a91.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116033; x=1796720833; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
        b=eVdJZi2XzlID0cJU88vYNV1G8cG5eL8SaHRpfiOwoH3aDavsfWWQeh0IxbO+U9oO2I
         kl0PPdnykgScnYKX/UpTmR5wNQIdwOwK5C8+dasUCLzphVVvAooFalgaPxJM9tWLp29l
         JSixiaVB0yspnc5gq9DjRi3ZPJRb+bq8699zc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116033; x=1796720833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
        b=MOg89mUP8+gX/q7X5jSwFQcvizVxX/wZ0QsVnSzdcZqnVcEDJS4nkvCyqcKu/lkK1y
         vliRYV3HQbk5OeotlwU9zq9elOjk6sl1O3gBV+yLSb4vDURjjXVgEw7zaJxJ4C9OMqjq
         rpZLfKj+Bk6sJVE5FTClqV+gQTlJ4pOfFn/ykgViAOvUh8ixFWHh3ZLuQ0vi/1NU8wDd
         ql7mpfDlb992YmMtuWdXz5DP3/kEuD0fUIwuoXj22YtQlD1oCbQpLdkIo5GP3LyPkwZC
         OIgCmPFHNMg8s0jIsfLKF8rwq9L1DLxkYUwz56+B7keiH7QD0PWY3DJGw60qfKc6cxjH
         Geeg==
X-Forwarded-Encrypted: i=1; AL+hErEdyCfxp0J02QmNpAUyWE8qjmu2TXyX/cBFLLLnj34C8qXCznYI+qdIU3ZRO7UdjofeHeZhHvf61g==@kvack.org
X-Gm-Message-State: APuU4Z96Iy9YeHKoekxokPPRlEkbeNaghjdovTa8O1alpJkZSmoNb4Ou
	qsVCXD49cdOVHMlN98slmMQ7cAn4ttzU8rC3Cpi9LqczQrBddkJ/Nmwpkry2X4ULKQ==
X-Gm-Gg: AZFdTZc7URHuLnV7OQgG1SL6YXn+mW/9oPts2ieKGa6PZLONosv8SNxsPybBdWsaGei
	69FyW+fAeLBb7GkcDbDyQH2tlxMNozNuF4WWjFLtuSuObK2mlC2MYmugEe3pt8N2tgHQ+ag5bQM
	MbmWuXGgDdSsCsnEC7y4MORT/VvKA4+1OC5aNzpJoo/IUgOUoJe4uo4Zh6qT3fhaNSxGTj/33U/
	QqZnONQa2GsR77yDoztpuZKRXTux22Oh8Gyn4pFKnDeimvu1wKovCxR+eL0NXyC/nH2qLyr/HJs
	VBgF8a1Y8Yx3Kmavuj0w2Mj7WZBxRq9e8Sxg9cafXEvkJcuFXLghAF11x8pm1W8ToQGp7Q+2B0J
	htiSTbKTqbrVboxgw2H+YaYngpyoSNlxZH1Y1Mq5V9xshEMB7q5u3JBCxFsBwwVAxcGh6jd9KSj
	ZSoBfY+fWaoW+kYoA7ilUGOLCzzLD0j4I51hbWpCDA7647hR9JVA/bmnuJbfraJG69LltjPi4XW
	jbrB0kHO2QdyzADB9a41rcDE9AD93FPMQymaaVm8dKxs/GFIQfOqFgwrewOHFz4Xy+aajuWLchT
	+TrXmTbpkUGKLHq4ODzNqQHmYxumdNp+bprHay6VWWtaIUJJum5XQ80VkQb1OanwcZtLaLGyteJ
	zGb0ItreYL7yxbUq7940asW7hyXG6hbgu+D0+pN4=
X-Received: by 2002:a17:90b:17cd:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b41c95b6bcmr34800299a91.43.1796116033589;
        Tue, 01 Dec 2026 01:07:13 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:13 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 0/7] zram: a set of trivial code cleanups and tweaks
Date: Tue,  1 Dec 2026 18:06:33 +0900
Message-ID: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7d4unw3xhnxx7yugqo3e1fhy8f5nc6bo
X-Rspamd-Queue-Id: DD28814000F
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796116034-441074
X-HE-Meta: U2FsdGVkX18PoXacyKfzv1qbFGPTPIybNcyKIgM/VW47aryy45jlVxOkvbNeoy+Vc/DIW5S48ox5sMqkBTj7t87yOjM1KmMEhgY6glzQ6vQ2z+GjVCX8qetV/XfCZjQyvb6+riyc//4LhvzySYdQZoE7l0CPX9OLo4ht5xSSGbdVy9glik1l5ocBEFHXEY1dPUJiYqSZBNHVwTY5p85h9FqkbR+sDh2O4mxZZeR68RpIAxcXnFmNDBFvZgjZ5EveMbuwiy4ezAOm1BNhRT6b/hwcx6CqjopThpiEqJxQ3AxH8VKptGYIYwWcRg3YgdBxKweyywpbXTKnp4X8OuBEaFJKeCpaKjxw2HR1IyATjN7KgEmW/qeKCkp1KRkMCdKcZsRhzjBq7xy6uIIK2qYqldsVLyNr6ki8rV4B8PgLBG/a6EOc3AMO+g9kol/bVIVaEujlo960HI9LnfPTisjqoQbOJHvu+134afuRbWOHHsImL+vm4ARm7BatTmJADAd2A1f2yPA1ZSDLckNRsJKiTlNTAGzO5UWjnJSZgFL05LczpAY8DPmaNoPhiiZ2Ft0du4wg3w+QaFyX9fWB3FdrxncMYDZsEue2ehMsOjEsnRQHezerFU0cVkydzztdlRuPSKRHbFPEe8/PpkIWruqgIYbT2FjrrVhkjdpuX2uheA9orsSSoF6tMxDY5C16C2s0YcdhVQjs8FFeB+dIpbNATqOPo/fqvuOoc5D8kOaBSTM0mi+Kd4c6mDyTmNi0pvsrGOiaidsx/BXjOFewgIEcUPZRf9K5qexCXXgYJuU1+Y70PBS3xVz0ZANcUOetGgC9tt/ceQtuVD0D2sazDo8U40Tpm9Y+efeVJFOBAYLxMWNIaSEszzPkThENumnUozsutJ8cQTXBrH46RNElufbtcae9o7Vz9+Bh7J55TcB2WsxqkPy3d1CrE0qyCSopAfb5zrOXL4UFVTnsJLAZIjp
 0s9wAgAF
 1DxyLHnflnNcf0p+b2DUOV88pmNGr8DOsS6SvJZQ1ZmmJ1t84lBKb9hBJm+EzIIbk3RfRN5iATBmiHi2NI7QEmsT16uqwgLSlxK5rFYdcb1y5p73LdsiEaIHmkXwXfamlwQAEmMZKEOBwkv2L1919nWfsgPcuMoXujBL2g538M7UvzhxmVnoiMyhcx3j7TzC4jcWy7kLp44einxn+rMt4XLLaiskFwsmlQJZNM0veNa7Tbsod0Osc7qiPPvUaRBiwGV5CmngBK4+Wm7g65qOpy35LZnEWCU8rf5DtcF/CEZ0wRgH86HfBAvZORkZ5JFiZcR/DRaIlfSeb8qjdXyJnTNXIjeE8sWbeQnxvg6Wx5kNDtifZGdnzbhd2pL+Ypq/McUPkOquRpo7QJTOYmdSThfO+5UQfGViU15c1ancSkXojEIYRQH9tz27drRvfGKKNPuAkuVbXvPz0u3hJbGYQrJAXwtcDweMFgSW2Thr4r2Ceh5enY2A+9YGi2TglqdH7sSDcD4vqDGoYM1h82MRR6heXAOAkxH/AKkh6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Trivial cleanups, like allocating memory only after params
validation succeeds, dropping some goto labels, etc.  Most
of these were spotted during recent zcomp redesign work, but
were not critical to the redesign itself, so they are split
out.

Sergey Senozhatsky (7):
  zram: allocate comp only if it is supported
  zram: validate level before allocation in zstd_setup_params()
  zram: defer wb_ctl allocation in writeback_store()
  zram: remove out label in recompress_store()
  zram: create debugfs dir after register_blkdev() in zram_init()
  zram: respect 80-cols limit in zram_meta_alloc()
  zram: rename mark_idle() to mark_slots_idle()

 drivers/block/zram/backend_zstd.c | 24 ++++++-------
 drivers/block/zram/zcomp.c        | 12 +++----
 drivers/block/zram/zram_drv.c     | 57 ++++++++++++++-----------------
 3 files changed, 42 insertions(+), 51 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog


