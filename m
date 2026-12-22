Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EAAA606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 12:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUYDtg8o
Received: by kanga.kvack.org (Postfix)
	id 414FB6B05B2; Tue, 22 Dec 2026 07:12:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C65F6B05B3; Tue, 22 Dec 2026 07:12:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DBC06B05B4; Tue, 22 Dec 2026 07:12:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 040296B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:12:07 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7EAF21A01EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:12:07 +0000 (UTC)
X-FDA: 85571505894.12.C4A14F9
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	by imf29.hostedemail.com (Postfix) with ESMTP id AD456120014
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:12:05 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uUYDtg8o;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797941525;
	b=Cl9LoK+G8J/Eul/NTq8t8aKiGG7ikxxTNUJCZ2glyRS9VXNNfyXHp/SKzt02J6wpQ2M6sx
	L2RjI5Lb8HwjItRM4uLBoYYhlqzfYCTjt4VlT5Qg/qKZM3n3KqdH1gok0CsjE6e6ERPE1a
	TuHF5ygFWR1x8lIQBW9gD+oT//d133k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797941525;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
	b=ueg0UrqhMtj6gtpIwcimJ2Ff3XT5fNNePrfSwg0xjlM0WofcWBGIdiiT5QwBR5ibz2qYIC
	evFyEtaxZPh0cxxm/VC4rr0ZVfc0LStfjojEXzq8qRvHOMjzk2KkgAOrBiFmOtfvd6MtGB
	dW7HXOvsIzxtKXdily9Mtq8FauuSz0k=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uUYDtg8o;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2382bf051so434813b3a.3
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941524; x=1798546324; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
        b=uUYDtg8oF8tMfVU2AwhNo4C/IQbqaHmIRC7md+jWnv4MBAU/wLMqurPN4+OnovFbPm
         LCWT25X2U3of02gcPUZPnBahm/Gz8CsoWnife6uzuq2Xdgk/HeXj5AhYo2s2XJl8bUwm
         wdmXQeaxAFtwbqT6fbHFD+J2WOWeE3hfJJ65yQ4QWl5TYyaGkmvYdAVDVdGDhc+8zhVD
         NVAQhmNpHg3AXMQIhbHRfZaWUWx5h5UWkVcv30djlkaCEHZXDTby1rQTn9kNAca76EwW
         M1rtmvNsZh94pH56jpCk7PotdYjWiB1EsFMXIgkHgichG9LmdqMaVIP/qSZRaLXe7oib
         46NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941524; x=1798546324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
        b=J+0igzFoTCIcIq7R1p7s496ZUv2+qVJOCraAbkCRfARX0z3+MFlyszO1GoVidgG39P
         hjIYK5n1WiMtrZw9iPiqbv4dtK72Ytk7UaeEdtb8p0BkIgN/8aoKLBRmhWIiV7ZYBXGG
         yKrJ/LAGMJstkoWu7WM19pxBXt1gOsv7bMneGtXL5HKgrzGASfR3sE8sOh+Iy1LMWGYJ
         A4PZIw3gnIDlo4w2YF9pyc/T5TRh2X4mHDg2CFAPqp/0Yg5ISasmFZbmaDma6YMPbXCW
         VUq9lEBjEsew+Opr/8pcdAgu1iRGXkjHOaOcKol9M89LodwN+1eSKVqg3HqDUxwTupjf
         JWHA==
X-Forwarded-Encrypted: i=1; AL+hErHyLzkf5v6AcCDroFnv0PSD/3TVCeNiHPY95gucTURC06uLchfupeOMZlUS2xMa6A2xJNfhB4KNfQ==@kvack.org
X-Gm-Message-State: AB4q+uG9pDdSEOT1mODzHXmk2c2I9UCTgqdym5XBOfxddtZxUPtlW98L
	hlO136l2TaTY+ZE4UcQw8AfHHYkwvVNaPxpzsY6zEBAXZ5boiDh/kd+V
X-Gm-Gg: AZFdTZd1nkcaB5hC2PGAG7PbeQrJPsOhDlg/Klp98a0J97EiotIKpj+gb49oUW6Hvb6
	fe+xElnMDd+xFIsU7zm33P1wXJExPnn0eYDwEmIHm90RbEB+WZwY52EpWahLoiQHbu756gH99lN
	qBAieSqAiwYEL1kGYqnJjqrGVC/VfYfZUwF841uDSiJc11Zeuf4Y2xAqgiJPsvj2uOPhwH62uES
	o8HoeoVJVT1lfBAUHk9ehDmvyDpZAiBymBurLNG06C43Fq0vfn43UU3aRVA0uWAwTqf0ut++P1O
	hAmUm9l3nkFhHEbKJonyZD1FSNHI205TmydPULaBZcglROWNR63ZpQuUCneu8eHojrxllG9zOem
	j38UWRUMCzDarDfC5mDlrXdPUy/JoSlFEp9cqx4/aAvriGpq9WtNlShRYRmjTKRkoGN9sbeuFEv
	gteOH3x4Z617kbBn+EfR79d7PslY4nKiAlY5YW2RuX8Y/jfarIayDp09M/hcB6G4hmYmyn+ivS9
	Yb3rDUI9P2LlAIcVqUHoT7HVZ7//eCcSx8BI7ibs2F9zAxjz6TuBGuuL4pz0/Jf+nJzgi6i9uFI
	GnV90H8YRIiX3UgzISRTDjWbg4djmhnFwci4Mj8+PZ7OFSpuPYEOBJuvSFQxkB+ZVuYYPBpX8en
	2WiklQV+Ydd5z465/SvvS
X-Received: by 2002:a05:6a00:99e:b0:8e4:c8c5:df06 with SMTP id d2e1a72fcca58-8f274d8acc2mr1734006b3a.43.1797941524422;
        Tue, 22 Dec 2026 04:12:04 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:12:03 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] mm/swap: skip non-persistent block devices for hibernation
Date: Tue, 22 Dec 2026 20:11:46 +0800
Message-ID: <20261222121146.209419-3-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: piathutj7je414fzf3jomtz7xay95si3
X-Rspamd-Queue-Id: AD456120014
X-HE-Tag: 1797941525-548998
X-HE-Meta: U2FsdGVkX19oyTtdnuRbAqPO6jDW3s1kfXu0imjrvDP6A9d25Leuddi7LQrDReB4L0DVw/skPfhbea6HVzNONwCq1bjcnXwpLgJcnA504sYwQopsd0nfczdUziG4CYfNk5nvQ+4xc55WNk4KWAL9uWaqNFCTsaifKacgQv6GCfb0BnVlrio+W4QG1fndgS6W7Vl9Gu2Y2HCz49WTEB1gkm32RmVQNaIugVY8IlMHkdQCqTYZbu7o138FWpNyQzvnOuDxr/OopaFQFFG4Pndt8IWcKkgn5m7//nQ1sk594LbFUSksiCPibl9J9S39ZUb0hY3IeZrdv4IEldvXZO/X6xogKS34STJFcIaLw92g/eh3AzPSEHp0mnPPmBv36MdMnGXWan6QA01znDRghkDaGgPH3I4vg+8AEHsjQ0MjkCqxKtM/SbP7Fy02Y2EMmjMgz7ahe9fQyiaLBpBCqy8bFuUWMjJKhodBUe+/Lol7kCayv+3Yrg7RQ7Za5Cbv7I/JqMqc5E8d82DFW7JBzbvFaDsx3PhJprnCpDev3JiOpaCs/QDLVMjYq/Cvs9oQzv31V2775Uwn3HojiLoDyb9gemAWQA6+8cHUe7YYyH/u3smn+X/WVd9/DRyC8WjQHihSpm9LI08i4TR8D4gMetmjZsxkDvnpzddhx5CodPwEFJhrh0HblyhqaYTTZmas5OyJfqcIaloNcRctgJwIkljVY4AisOhr36x7mklrIjTMrZ7aiKYJhN94AzWhxl+s/pAR1Ox7IxbJXfDj5fH2khF9gHT2x3/gLRxO7u6Qk7Z2b/Kvihf1ToMJDGDXlIo4TPagptk6qxrQ5v7nbsrTohy+ShYozIw0WSUCrRYJHyNTXzgOYci6x/ccxpaCv2G9COX0mDF5hX3XEwcGLMP1dEqeqTGvHoing33KG0oVZ4Of2FvdE6Dj850bmxUjj30oTRuWQMPy5MNW12U4wamK6cm
 bTHm/GKS
 hBbv2+LMsguTwINVQHhb2chhjESa9gHouySLrSXfet1ENSMILBKxY3MPcSbVeYyD6BfI51FPnIMTeDRypJVxM0YUVR4A2VNq5jRLCzBv7R1SC9FcCBlK6w4cXz5w2fidE3cC7RIfCT5ufZepfMqRSoyIyJ0G+cHbx21jFuHffaqBTnsZYBlbHEaXFh8+BP/pZNRa0cq5T+8m2QF/jLWwaIBE/B4oJR7t+K+c9b1d1LzjD/iiWasz7lRi4FzMV4ooLf+tx3Gx2lBXBjlIsPcsUiA6wkP2Wjhg1c/fchfKW1Y+ObWunhFT65D3fuMX9RYSF5ho7+XpG0lOr63uBUoyetOOwUchRR8KXj5Yx+rh2RTXq5bsb4Ecj4xz0bdpw5riH0OPZwOhp8LA9vj0DgRXgV+sc9sPyOX+uxwcIHnRpyDDQMwwFnQBdivcXURWVBcB6i8VPKIXoi9V3swkbnwMN1+Shh0KOHm/EYeyryg1sAYp1olvblTrkC2vaLTprL96ZFnKeFfbm2+mg6dgpN2e/5Lk1z3j0d1Ppb6aecqlxuKLjGDrHFh+/4N+gP6dL86N7ZPjP2vLVqnSnzjAo0ahA/eT897cTnsav6fwNNj0FeMZ99gfUvOt0SBmykBHlZoeHUmlpLlHHTdNukKFXX/9sY5cL+rkuLflhjnFjD/qKtBmEF13Tjb4yhiDWbWmUUJOWXrB2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RAM-backed block devices such as zram and brd provide a valid
struct block_device, so hibernation currently treats them as eligible
swap targets.

If a non-persistent swap device is selected automatically when resume=
is not set, or selected explicitly through resume= or
SNAPSHOT_SET_SWAP_AREA, hibernation writes the snapshot image into RAM.
The write can fail under memory pressure, or appear to succeed and power
off while losing the image on power loss.

Skip swap areas backed by bdev_non_persistent() devices in
find_first_swap() and __find_hibernation_swap_type(). Active
non-persistent swap devices such as zram remain usable as normal swap
while the hibernation image is written to a persistent block swap
device.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/swapfile.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b628..0cf40c6bae93 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2300,7 +2300,8 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) ||
+		    (sis->bdev && bdev_non_persistent(sis->bdev)))
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2487,7 +2488,8 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) ||
+		    (sis->bdev && bdev_non_persistent(sis->bdev)))
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
-- 
2.43.0


