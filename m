Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DFBC606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 06:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRxpN9lm
Received: by kanga.kvack.org (Postfix)
	id 109186B00EF; Sun, 20 Dec 2026 01:41:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B9C96B05B0; Sun, 20 Dec 2026 01:41:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE9E66B05B1; Sun, 20 Dec 2026 01:41:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C67E86B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 01:41:47 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6964B1A0F78
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:41:46 +0000 (UTC)
X-FDA: 85563415812.29.A5CF971
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf08.hostedemail.com (Postfix) with ESMTP id AF7E9160004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:41:44 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gRxpN9lm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797748904;
	b=OtAHz/ySS5sq/0rfxhlHDMBzpfUvGJfqLTpkYmR6UdMSUY4vEP5+bCYUDfJxtp4p8D8mNC
	rQKtTeNuTPDXIljIFKMj9Rhtpw7RO2GgRwBP6PIHMEtyevWigwz1od+McayBCEexC56uH+
	0XpPoB/2EJFGrrMyE699oBXlUbH86AU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797748904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
	b=FZhxfA1WF650OcV0lq+/uGYRQ+lG3z2irMuAa5FxipoqZgo5+LB6no5OMWJk/ZZBXcU5D4
	FvMMJvwjityTod1nQwaKJ7Lmo8NFh8xloN+Uj8LwGC5yjUMeYG4njSK/FMoS3ndrty4rrY
	rUYz8oxqIZfnwNXNhgCUqAaT6qlo7MM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gRxpN9lm;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f066274caeso18371465ad.2
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 22:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797748903; x=1798353703; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
        b=gRxpN9lmvIG48o4PMGZ8vWyEWwMDnDoBUvsxGudj9lpjf62mc48mDYmt94VzmGm9Ea
         vrP9+paurnpzdSDoxgyBV1N2sZPZVIRPO5kBsmZdKuhLNsMljwoeOGLuCSABwNtYBRa6
         jHEWHcswyIaXKTATVU11Orwyii06UTWbtf7eyzYmW9MV6d74fUTlPL1tsyHFX34HdStS
         6bFXG/O4wVYg3l3k7hIOaxMa3ptU0FSJ/1LDEiQOykcjRpvfqsdAXXzsLbkNZr3nEUHv
         iY6Xxytp7o5NQV7MQa2ZjZXEUMPqjsXLFt+3jzCovtU5uvUsLQx5vNsgwHyr9xavPwOJ
         GifA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797748903; x=1798353703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
        b=cxC5TlGus2fCp6nnueKF6oQT6HLFoAtyHRp6R08BD2vL215Isa7BjZ3LCkNCrIaM17
         IC+SGr3dem7OojQ39qREREhyh+TcSu0rUG/3Zy/p4w5yQTHQr/ATM7yX4j4rQQg0WbpR
         BvRr1DPyYsYRhldiZVlfrN5bSqPeQdFAOLZtVt0DX23VbTkfUz7Fn/BuUF6IIaDltwfw
         DiAKxtZJSHDh2tckI4YGXpCJznfRmnjOGB/3lR+t39QtMBz/gXQ2S2onqbEx/M9SJMwJ
         AplGRrQPWRzBo2pb1nTlNL9LKaHcHVForHYRR/mYd4VQQ5RJTWcbXD8Nl1mf2cuWNV5c
         rPfA==
X-Forwarded-Encrypted: i=1; AL+hErHde/avaXGI8dcM39A2zq0bdbkpT1h8yIafFoaOfU/b5qfIaGkBfKGrDZQB70/3MheoF85wldTW8w==@kvack.org
X-Gm-Message-State: AB4q+uFg/Di0neGKwYQaQN3KdA0dP7NIVO4cGgCC80nxSn6CrTPQOX/w
	uE/g8pwQ/nVyisIS7XBvUePzv4xADVnYd7INe+76ReJQPgSbzbhrAs6y
X-Gm-Gg: AZFdTZf4jkY7mub8AjEjU1hW2+tIX7jxDOarN3dHVXDhW14FvhKxNq/fV8JXFinxMxI
	dU+VZoNyvPQe1kSxAumJpLVOn3uQol7P9yPbLjscxg4CVI3QrCRzwmTNdRxK1cL9w4YGZZoTCYu
	jgSBYTs+QSROKHFa11I7K6uuTBxbXxDw0k3/Dr+pPdDu+Cnqt3IB6wCud9gApViI89pr24tf/4W
	aAirT2NirrBExIcSG6b0Jcp8yAxIvzNnm1S/nHgQaT4HECOwE2CuUA/U5frpq5WO0zJ1UloFK6+
	1WdZh60eJKFWdR88IFzlvqcNTXts4nPN/WxInNAhWZJiQHve7D0U9tY816dengXKPcx3GfAy5sp
	HHFFQAj8+hWxhwzxVyLdLXVbx3ZxIzDfVaQBmRxh45kkgaqBOvU5ASkQmA5ZjizxJawQpKAt2N1
	dz7VSa/fHT9QB3dFX60QFmFHHH7pdVBdr5Pg/qjeV8Z52NJrT7qxvvhi9938E94OeQF5arfnYPA
	Vlnh+ZsJI4wEa8rQf+kk1i5TsApBujEEgNLZAlxZoYXst8Guy5GdohPak6S1OhvgEvGOYlBTuI9
	zU5NKK0y171tCyogjb1y8ZvNOmPx7fdal24u7AvVpf3UKfy6+KX/Sq7PMX7QAIW24+yS+WnV2nY
	8aW5OcQYLFVtU5dNkNkOyNeM=
X-Received: by 2002:a17:903:2983:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f58f947332mr27433505ad.8.1797748903518;
        Sat, 19 Dec 2026 22:41:43 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([103.74.125.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm21584505ad.73.2026.12.19.22.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:41:41 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/swap: skip swap areas without a block device for hibernation
Date: Sun, 20 Dec 2026 14:41:06 +0800
Message-ID: <20261220064108.9457-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AF7E9160004
X-Stat-Signature: uhkwx7xfz18krtroxnh1o8hgnmupd3km
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797748904-606511
X-HE-Meta: U2FsdGVkX1+TTGsYvlI5ELSP9MUIWpVnUj+e8Tel6SeGXnimj772WvML49te40KAo7ZB2GJc+yDbm6gLXoyh9uyyMRn8Eq2aYAU/z8uUyA54PSL3etoCQgJ729J8YEJLEsYF27pm5hh5bhU8TOfZPuBmtpaqypZVknjyqfFtob/nBBY6mqQI+IaWZWeGYZJ9BP2mPr88OA9z2Tvsf6nc2wcRbBF9josbwO1SxA2t602BF6HL1q8+Ilu00I5zUjyJ3zshk7NtgyYSUHeHzUxyVdVoXpiCdymiQo+/1OkWf8Qk7aB6bBfpoH0EozNfgM34VCi4M8jnet93j672mOIUgs54m/VxLO4gfg2GotL6gafbhebWbFLHQMIwN10aSXkuMTquLO8SltCxLktqtyWpye6qkXZSMlcS/rWOhTtqOgjMNzYoOWHqqoH1Tjq64j1IPLHwy65RbDz/PED8HY/ljzGaSz4mc3M7QyBF9ZvS9QhvM78M7ZxtpswEbngNbgxTVdSJFu3vkAdSmC6mvvFjVqJ+BfdfnnprtgS1wK8SwF0pq2piFSRH1UOeajYdcnti+vLendn+0kUr7YX932jORqiC+ytfwN0b+JHMPFVuW9FVcU7FLhaWwqJ/liAp5fi21EAyhvCw/EKa0gPyWFd6d7Pst4f/MdDA3SZe0jCUf2fQBXuzos4W2MRinuQwuFdWBTW6L2PhnwZRbr6GoKRJ1gLoNMOx9gzYzoQEbTXWXQGjBPwtVfuP5pQL6sVW7MLaNtPmSFB6rsnDMrZ4xTT83ebhsMfoMSibtt1B1NsolUfOi5NRlgC8VrDtgvv/JjIC4UQT7ei0T1G4x/0uCJ2yGcxsx0qAknE2E/XyZVRqBURvcH61nB86zqzE0WZrMUXklJkp1xdt/C/DdYwAop2HFy3E/9uTeaD5sEpHEK+d/G44rwQwcL08qdMMLNvLHa6L4bxfaIOvJ1WDEsGGPwB
 bMaTMQyW
 Cg24WEln/xCEBBXvtlMcmPcvU7PpWHj0N8Ue0ATSAlIXmqc15jSTFkyKs3yhIV7FphUK89Ko7CI3KJ19WobRU+SjTlrdLUfvJwAEokx9W52QcM1lOCWHfpqnnM/neFuUrgsrFW4NhfiXkgk35hZpublbOO9Bzf7ztzUq8WcJcx7wc2cv+mbSm4MDvcXikCUe3kWMre1raGewFyox707p+CvBHUhGxL4IN5DweUb1BJxIiquCN34UNPrKyvLBcgxSOWk8cm2C42bM+vxi8cTcU7twsojYSGJ2+V1DM2WlBIFmodMqfz/sxyjkd84UWh7PyDLjWGpbFvQFi2PZqYvXNDKBeZfmDLPHKF+jkfAD2sEfWIHmK1zPCpEZVu5+dR6RX/loeoS3LvEoZYf7kL5X/RKTTX0dwELzsZeqTwZq29KH7Ivoo6vqc8Gw+RnzLAYM0UHj186TTG8x/omN8kds8ZU36aGyuS9deljVGNX45eN3kEpl31IloGSqKOn6LgdfHTDyZwrrawxCNa1MMpl10ZAJ0DrjL32JxzMNBtInr8uuegwucBrxlGmBxi3tZAxuRJmQX+9D5SogboDdgZr1x9ffor0AyTQr4riHwX77uX5lUxo2++/yWgZge103/TFuFzt/wEZ63A5ByYvEv9jRQx2ZeXrKa2XTvEj/soDkQc6G+jvzazdVzsMt0wg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Attempting to hibernate a system with an active swapfile on a network
filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
dereference.

Network-backed swapfiles have no underlying block device, so
claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
__find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
kernel, automatic hibernation crashes in find_first_swap() and
SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
the NFS swapfile precedes a valid block swap device:

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:find_first_swap+0x64/0x80

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70

Skip active swap areas with sis->bdev == NULL in both lookup helpers.
Regular swapfiles on block-backed filesystems remain eligible because
their sis->bdev is non-NULL.

Verified with an in-kernel loopback NFSv4 swapfile:
- NFS swapfile only: automatic test_resume returns -ENODEV without oops.
- NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
  /dev/vda, and automatic test_resume skips the NFS swapfile and completes
  snapshot write and restore on /dev/vda.

Fixes: 21bd900572f3 ("mm: split swap_type_of")
Cc: stable@vger.kernel.org
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/swapfile.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 697ee88f7010..b3dfe68d81f7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
-- 
2.43.0

