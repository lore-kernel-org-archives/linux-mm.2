Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DD93606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Uuk/h6PB
Received: by kanga.kvack.org (Postfix)
	id 3DD526B05B2; Mon,  7 Dec 2026 05:43:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B5066B05B4; Mon,  7 Dec 2026 05:43:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F1DE6B05B9; Mon,  7 Dec 2026 05:43:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0EE476B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:43:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 93AE040995
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:43:24 +0000 (UTC)
X-FDA: 85516850328.14.615C182
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	by imf11.hostedemail.com (Postfix) with ESMTP id F1B6340007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:43:19 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b="Uuk/h6PB";
	spf=pass (imf11.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.6 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796640202;
	b=ZVh/7+zrRaUfSl/L6M0Flx5yRxdyis9NxyI5h6/omLxLH9YcMh2VoFLQmdTt9FsMUSSPhM
	4g+jPIVN2FWxidLho8zcVUs+Pq9aPJvwvja7AE6r0vz2g3IYXHCdeB6lRHWDyO3KWtXvHN
	bKtlRO+uHuk7fBPmpZ0hx69mxowItr8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796640202;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tJk7MTsu8TahvsVWClBAXsPbnzcIUovQhzoLrcrv3CE=;
	b=2ae894ojXuvtv4ylnrBIEcx2L2sbWmcwHsV0SvjODyT24WO1NDzO2OQayCo18iymt2gtXp
	HBnDD/ZSdRbBprrbdf1BqSxWNF+dLNLSCRuGk7jEk3/XNHgdmSLDrOo38oEy9qqxot4SFI
	8mT3AqdS/UXIVftjidDfwxE0WbQXmkg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b="Uuk/h6PB";
	spf=pass (imf11.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.6 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=tJk7MTsu8TahvsVWClBAXsPbnzcIUovQhzoLrcrv3CE=;
	b=Uuk/h6PBOtvqI+Jd5NUKa28VrCkLXzDEnEU0AINq4emHATKNl9tsKmz22d6CWv
	Ol6c1WKQOzgrpBXlYVHdeyU4dyWf8PbLKy3QKXi/P/NhdzrhsZk73LS1+jFZdPxZ
	myE4FehPL46Y4vr/qn4zxxky/qkOFSzcFxRiFRzfydvGs=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD39waejRZrlq0vEg--.5056S2;
	Mon, 07 Dec 2026 18:42:39 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 3/5] zsmalloc: add deferred threshold compaction
Date: Mon,  7 Dec 2026 18:42:30 +0800
Message-ID: <20261207104232.3209984-1-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-253625@kernel.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org> <20261206084905.2849666-4-senozhatsky@chromium.org> <sashiko-outbox-253625@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD39waejRZrlq0vEg--.5056S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZw4DAF17Zr17CF45Wry5CFg_yoWkKrcEgr
	Z0vr9Fy3yUC3s7Gw42kr1fZw43Way0ka4kK3ykJrnrtry7JrZ0y3Z2kr90qryrJw4rKrsI
	9Fn5Xa4kZr9rXjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRimL95UUUUU==
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBoh-qumsWjZ8AxAAA3G
X-Stat-Signature: kcny5uzhzx181ejzatc3t1p3rt6kmkqd
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: F1B6340007
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796640199-23595
X-HE-Meta: U2FsdGVkX19rbaWTXsyo08x7yQ6mY4sQjM0BRWJarPadaEulDgtLYB8POSZDKjyUEKN63bH2D5/DoHxj6da9dt/D0XSVnm6KPDKvTM1vUjNSJp/yiPPMq4eoq/nVSwHEcRLPlG0Dl4he0poiH3oXaDzpDvOqzDJ+N1ymXpl3asQZkS8wNRnk9KD5cWxH7lMpv3QizXDhkcBZIWIh7BgbT18a+jC3157eH+u0VCARG9nO+CxzuUGoIOfCiPDli2OjgLCNH48f0qB7cZDi+8E+RPxPbYD1APQ9p9+ioBk93CXQ6eKlVqLpnUP9YRcd07YROgClE9y3ja7Su26AMJ8+KclvIoWapDpDFIaEIaTNkchBEiStc7f8cgd3grnwmPFR/5gKTeJutUX2DyNsNfFV0g1it0G2TAGfNGU8udvME9H1wlsqQWAyCbB8QlHLVQDBzRhtgRD7TJywBP3VTJqtLGN18/McIhzWWnVu7BFoLaSGhU7cSSMfbtVLPJpHJpmxv9wrFhgSfBLs0iGs6JGVq2SYz5ZVVjkDxYa3M0rmP6TrphKTLNFWOFgHkwKvd0GIrUqFCsmJpCiEFV93ZLZq8f486QFm41UYG3TEf6R6Wl4ILKGQ5MxXM6BtZ0VhZ2tMgt1NmXj6RYAiNefSVrd5FGh1+s2l+hI3CVW29qUduwqE9Q4m53hg/62f3t0/8nT40yQ/bZON3NcE3WhqncLshzhrZ7RTTx7k6hdZ950E5mheVIc18kj6CYES6XXpMPhv6DrGL72Dr8ksKYtIR3lbm+FdOLkVp3MxHK/+HcJmC/WPcwKIvnQ7JGwWe+2nbCtDJsKHWGYFHVKsiiiaBVGnA1GWPQGVDhIAEu/Y4Uee8NTNdbLFIOKYCFdZx0M5yRnf5kSsNqBJxd7DdPuKoOXLy+QSS+wBnj3MAxdqdIvWz6GEeeqWq7lrZY6WmfUM+OGAkP+SkHwjb0yrOSgRqm8
 M5ly2ADz
 aqsuHJOxiCmooP7gMYiGbYAYEHx31+VHBPzwXC1y3LBwsZ8X08DJcnnYFP0gU92xj8M+KmR7ynx7iPanA72adorGV9gftQMHGOIxr+aRezakXdsukaGS8rZ1EhCrnuccrrfPnRTovRSWgL4V6KyU81TTklg3O9P2WEtC/OH5F4WSai6/iFOvJPiYx0qHEVOxRD5SUx/KvcN9qT6W6EdNS9JCHCVz65rVA058wwdaOzaYz+D2ae/I8mlTDAH3MeKTmj3HU0KIiYes47Od0aLFMdMlkyrVgcJZF/vdqcJOY/XSkybF01OrBRSS+AbeGbC4O+sZFwBZGMC8izR41Epvy2/tdw8V7zkdn4TBweDbCv/hlWSI57vu+DaRpmXPPyBZ4ds9YReHXRX+Yx9bP58OZnjTpBgXVaFAkWUSAv/RLRYAw0B78K0J4rhxvmZJUDNM+qLtndizBRh5/iff+JzcOlL5qWbK1AcBXJPi8Cv7Uxa6iOuLMnkRG4xdbJrPNGqy6Jk/9Z4DeTTGJjG8lOO923lfz3ATNmlqrzDOdFl0IxuZ40FwVGxml5ZLdcg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sashiko:

Regarding the cacheline false-sharing comment from Sashiko on patch 3/5:

> Can compact_threshold and compact_work share a cacheline with
> pages_allocated on some configurations?
...
> On 64-bit ppc64le 64K kernels (128-byte cachelines, even with
> CONFIG_COMPACTION=y) or 64-bit 8K/16K/64K builds with CONFIG_COMPACTION=n...

I think we could probably set this aside for now.

While cross-architecture generality is indeed an important goal in the
kernel, zsmalloc and zram have very clear primary real-world production
use cases (such as Android and ChromeOS devices on ARM/x86). It feels a bit
demanding to expect the author to account for every possible configuration
and architecture permutation right from the start.

Moreover, this is currently an RFC series. In my opinion, the discussion at
this stage should focus on the core design choices rather than structural
layout details across less common configurations.

At this stage, I hope we can keep the focus on the main design and not let
this distract from the RFC. If Sashiko takes this into consideration, could
we perhaps hold off on reporting this specific issue in the next version?

Thanks,
Nanzhe


