Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56D2A606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=IxwvZiu1
Received: by kanga.kvack.org (Postfix)
	id C13BF6B00EF; Fri,  4 Dec 2026 21:31:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC41D6B05B1; Fri,  4 Dec 2026 21:31:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB2496B05B2; Fri,  4 Dec 2026 21:31:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 828166B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:31:39 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 01962A0424
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:31:38 +0000 (UTC)
X-FDA: 85508353518.15.FBF6F4D
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	by imf03.hostedemail.com (Postfix) with ESMTP id A4C852000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:31:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=IxwvZiu1;
	spf=pass (imf03.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.6 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796437897;
	b=5UngBaNjHeExEIyUeA+x73aZOAIPJTL6KGZrGxQRL0wUxdA3vjwrXPWneAcerbvxV2l/ug
	7J4n2QZwxdgd/n/99DGk0ey3qK+xEx+xPz8CsM3d2HpBg2k3bVRAazXmV8rqRzSYCEX8u+
	w7g9LUSxe0bnkJzSc3uDOZIsRdkEKts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796437897;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OYQYgQTVXyayMpB4gXl+ApxPP6Wtjt7kYHQKbN3U/Lw=;
	b=X7QuXULkdXkszCPAiyLqMXPo22AylKPICkXUFLCnD8B/R8meRMLcHib3pvvsTn7+Lvgaoh
	SVPwdUAThf9bl8nRwO9StHehfAgSUU815EPxar2GXrcC8sjmL5CPi041/3317Fek4Mi4yv
	98L8EVbQiuIOWO5xUeVps6P/FH1glqM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=IxwvZiu1;
	spf=pass (imf03.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.6 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=OY
	QYgQTVXyayMpB4gXl+ApxPP6Wtjt7kYHQKbN3U/Lw=; b=IxwvZiu1x+5VPiO7Q9
	zYb1mgXABTupW3dUa3GnbY8u0IcglpwjFgwfYA7/m+FFddXVsPg9fGpJ1/nFxlp4
	vauTeK+k50+ZVASwIgfleybpmLESjq8NHOlDoPio20+XMKdPuPw0piyf7ObGvj2m
	ua5cIOrUb0EmQ92M/Z6VFyYsI=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3v6xHdxNrePtREQ--.51032S5;
	Sat, 05 Dec 2026 10:30:39 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RESEND RFC PATCH v5 3/4] zram: backend_zstd: use multi-page size for zstd parameter setup
Date: Sat,  5 Dec 2026 10:30:23 +0800
Message-ID: <20261205023024.3718932-4-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v6xHdxNrePtREQ--.51032S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zry7XFy8Ww15WrW8Gw4fAFb_yoW8Ar4DpF
	4xZw1jk3WUKF10vrs5X3yIvr15Can2qFy7Wa40yw48Zry3JryruFnrKw1fZFyUK395XF47
	XFyUGF4Fk3y2krJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-_-9UUUUU=
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsQ+QYGsTd0-PZAAA3l
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A4C852000B
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: gon9ctw3gakrngu41bbh5ae3epiwwjro
X-Rspam: Yes
X-HE-Tag: 1796437895-292254
X-HE-Meta: U2FsdGVkX1+7e4ZujeVt7hAGOOZYG9UIp4H4h3LYpyqnL8NzwHJk+We0pSdzBtkGaWTbBCrobW130aX/YRSvThmqXoVE17kovcFgZgL/Qmk64VnMcECpak36IkDLGBWM2PkNFD/m8L7Bo0cvw55+b3f9BvfyUQoDtqaLbU3DX6MeK1ms6OrN8KvIQlj55DGDHoy0THoZVGJrrnKdNfrNdcIS2Vd33kXuXKxXXec1S/gK2Z/DUPeu8DLHc5RGQU0maZDuTSw1XsLCM84mCIwMV8iVv9+jeeO2jwmBjGSxC5/UHPlHLIm7aWiRDhYTot6Jlqwmv2sbzUDc5sAZLBNhHgX1rbgyfvLIzmI8mJJm4la+Rc3V2p7vBcXdhwKXSFdee2TG5hwJjDlF1pPlGHiaAOaIXp5X/3TTWb9NI3IyNq6TgwHSkN1ekXObylmJjZAPGRQwBquMVDYLXwviS0y0NnKCm51uSWvHQiGsjt8PMyfIhRlWw06f9+AsRO5EgSptUxMkQNP+AQv5Wm7v7MKXL5dd+MwbVWyx/ew8iarHseAKhGOTG6KXiwWFBgZoNNQI1ZcPocWYfhDlJ6DpcPku2abY/avOkZJenn4yKy/mY7ChgE5RqIq6xBjIghQVuj8YBb7RLp8HZ1C+KP9G7DHSSgmCkBGlq4oTj5zvuBa0KWQFG+c82gF3Pe4iID61uSFTF8Rtn+Emuh72D6U+tKnm5rl7vO9i35W3eSRbIwv1YCeG9NejR5qteYuYRTtyGIJL9CqvILprxmva0CGLe35GOmcnhX5A6Hf5vgMX+Bap1ml6NpHd+MbqX3gTJ1FZC9ECsmqdKJmaFUOuWPjzroqpfNLIFmszTDvWn0c6vUlrivdQh8XEkTYjbfuvetWEnsSIVcrvBaeVF7cXNMX8kInHt/PDpmuvsbuYXpJcTUAKjZKhsi+rXJsGVXLm1PlBiISuhDnXfljY0J6R5c52Ln8
 tnIOOemp
 LTm34rVpaCVaeGNkGBl2ysYJLQ+UFPUnGhH39kh/8D0uQPiNwzOdGgDl5oM80XtWsHisK39EhPeJCyOxibwkog1eqWYXdqMpJmseGONzxcE6+A2wVwr1yNaHqLmY0HhjjRT2orEBGgUZjHU7NzIv8rAnt6ksOK8F1LFLgEPuxj+Ym/9UR8AuE5s3TuGIqmukVXh2uTg+fwvDPv2JjwiJzJsH+eovmorMWCXypnVLjD67IszxIhUKRlBevPV4qB4kS7w/vu5Mg9UXTof6gEjvb/Ou2ucbo084vK3lC+ZZFJWpWZ0O1iahtPXa1LU4uFbTWumOvr1WgIVtSfsPX/CIZ0LMJplXU7o8JUE9G6dFVEU4R5mPQuKU7rY0PiXrdbtSeRfKwG1r6jFvHzRQzPD+UtidXwY42YYJkx+kuvTIrKsi2MWFBIVslb0zI+Ha5mWrhtyV0CBqN7/bfu77Le6pVkClZ4ZpygF58RuoZlefZxuebERLwy8oap7f6AIM+rwpaKT30fV1/LOl9saaKwCcGB3Uno+zQ5rw98sZ02nIj+Ot0+xA0bNX1TlyE2PV+4EY0Mt0K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Barry Song <baohua@kernel.org>

zstd_setup_params() passes PAGE_SIZE to zstd_get_params() and
zstd_get_cparams() as the source size hint. When multi-page compression
is enabled, compressing 16 KiB blocks with 4 KiB-tuned parameters limits
zstd's match window to a single page and prevents it from finding
cross-page redundancy.

Pass ZCOMP_MULTI_PAGES_SIZE instead of PAGE_SIZE so that zstd configures
its parameters for the multi-page block size.

Signed-off-by: Barry Song <baohua@kernel.org>
Co-developed-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 drivers/block/zram/backend_zstd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
index 824174815ddf..63f133fcb4b3 100644
--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -73,7 +73,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 		return -ENOMEM;
 
 	params->drv_data = zp;
-	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
+	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
@@ -81,7 +81,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
 			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
-- 
2.43.0


