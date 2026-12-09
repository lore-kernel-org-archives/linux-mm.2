Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E24BE606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 13:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mz4rItB9
Received: by kanga.kvack.org (Postfix)
	id C73FC6B05B3; Wed,  9 Dec 2026 08:24:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4BD96B05B4; Wed,  9 Dec 2026 08:24:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B608E6B05B5; Wed,  9 Dec 2026 08:24:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 87FCB6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:24:42 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0F7C5403D6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:24:42 +0000 (UTC)
X-FDA: 85524514404.06.2A69B08
Received: from mail-pi2-f0.google.com (mail-pi2-f0.google.com [74.125.227.192])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3F4C212000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:24:40 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Mz4rItB9;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.192 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796822680;
	b=l28ONxYz71N8fb6F9QU6wxtQI4bWs7SUU7NSBlDMWcsmJpTwlxffFthYuT9iKjZVu145tI
	QT8UdMvgfxCGTXYl9Hz7d6O9q1X/eFqsckOxcAtQfFlo0vzk5g0sO3eyZePKcHmiQWy65u
	ho32a4VC/UymHrvNmBRZjPVZSo4Xqro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796822680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
	b=x3U75kopLGdp3D9ukHdo9lYl2wpgGZQvL7OLHSV31CIVX8iNgdedBfY4A7M2QXlIAGAWAM
	v9wC/USrJNv4rJm/2qEngWmePd6jK70p0m+tcQ7Vfx4TASIur4Nm9VEhvYZTEyVX0sUzB/
	49BbgqpdRTkNZnkIqjG7ejNqnwBOLjQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Mz4rItB9;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.192 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com
Received: by mail-pi2-f0.google.com with SMTP id 41be03b00d2f7-ce135061a3cso39049a12.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 05:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822679; x=1797427479; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
        b=Mz4rItB95TQT2sQkSrbq2e+Uooz9IGNjITBIcaoT4F4FdXSsqKWs77ggdzH1QFmucD
         3Hle57R734UgvRizKzH5eMHOZsu9ZjjvkwyBzOp3gpSpnVRFfbX+IdkkWCKasm5XTyxE
         asFAnnd2etPNF+bE6sWt/Ykfh4+KbTqBCFz4TsNoE9LIGugl6YlTNCGhNF7Kz8UW5xxo
         xQ0WOEJ5qx7wleUnnPMuiC+mRe4ViuZwg5qNHyhuAQE5HU/oBjKxcIhR43UIkKQKMTF4
         pdpgy7TWSq8MgIvsq8kU6Mf7U0jqUrjY6w+9pW1s9R9b42/vuX5z79y/M9ug9X+ZJNyv
         FHDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822679; x=1797427479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
        b=QTQ4yZfRYAeujL7rnR6jIA/qMF2mSqyUiuadctANGZeQQR6lA+PV9Q6RWhMnwdzChE
         gvwe/6ImvQkWlkHl1BqQDW8mBve9jYNn7XzhuI5I9PETLKzHisT2CdZu4lTwY/QNQkLf
         fzIU1Q+1nICRceNwIUT/fH2qSrNroPzwUB08ZeAw2IYdol6AJ/IKV47WviDXhOQZQ4Bn
         u6GpKBSZNWMSRMT0++RFryQx6aQkvnySaNAFGcoERQs3byikBccs1lBSSAXRzhRFzE3I
         d5fPvVSEPUqolMiEbEhFAjYbld34FlMI1nGWfw8jC4PRlF3W14Gd2U6KJd+Dvo1TAW2p
         SFew==
X-Forwarded-Encrypted: i=1; AL+hErFGaBcYqAr2hbBCI8eXHH4L12KobOP05pS5Qwz8TH1I4JoXKvd0Xzj/nRrRiBAoWPfeioIsOSc5ZA==@kvack.org
X-Gm-Message-State: AB4q+uF16eXPuF9xTrKSVfIA8RVWSZWvnmp/vjnPXO+4l++aA9uXX7Zu
	jbPDC+MBHVpi161w6N3dL1qS03qUxwObOo6wrgYrR1VB446MnVlXqn1U
X-Gm-Gg: AZFdTZfT606hYd1u+RwSisRc3WRqCnUloGtIeL2C9QC7kexlfqrQvSyF5YLaMpFkuE7
	T3hNyG2cdGIVNfK1j2lHGK9PyfAy2sCb+CDBwns0Hff26D15eF6YNXt5g/qG+4r8NBUaE6AyTv2
	p1OXnf8AD7drJDXVvMDdv20qdms4vIBim4Usg0k1vgXa2DSVJZZxGb6Z+v/cw08UIIQNRl/ZfJ4
	LSMD7gRoZV6M0ldHc9Jd6O25LG7QBo0v2Nwq4ndvb5k1ASLBxRztGWdSmcYY4HF3JmqaDK4VcGc
	87LKoXhJjJvbXv3xXpcwp/EUg/hzYreajgGtbP8NR43+XKVBsQjJQz1fjj3pCMOP8jq8nhAqAHw
	BrUafljDAGZJGztWjjZrb+4wseST/2mSGk7Vl5U6EYto3I0EuAX7azbqHrrLSTitM1IxsfF1o4q
	Dk/kxP1zvSXDkjYkYSFidKjPUjs/mcZ03Ib6uNAmwm284img9pY6vgXBsl9nwb345otdLcx0F9s
	1KY9VJg27+rmmKePiC80bBRDX5gywBdwixGD/dL/nmjryDrHjLUS2VOMGgWJMKOamyjEYdym5va
	Bd2KueaGMEL5BKyfsppAcT9jGRLxuiJooIoQ+RNWEwoQhEcfFHIv9cEQobk+lpO9FLTR
X-Received: by 2002:a05:6a00:1d0f:b0:883:7868:94d7 with SMTP id d2e1a72fcca58-8e4fdf406bfmr2225517b3a.10.1796822678943;
        Wed, 09 Dec 2026 05:24:38 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e624514612sm119038b3a.31.2026.12.09.05.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:24:38 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Wed,  9 Dec 2026 21:24:32 +0800
Message-ID: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209064551.1637354-6-senozhatsky@chromium.org>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3F4C212000A
X-Stat-Signature: 1srr4b6w1gzrybgzhmz7uiyetjd4m19z
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796822680-475713
X-HE-Meta: U2FsdGVkX1+oqMlYN/xntawdGqBYdIv0w3D5Qn+MOIdWj7Abkp8G4kjlnwLT/Zro5hs57g5ZXw2zYfDGiiiSFbDy+6tc2TO4OzbJ/HARhyOVF6uGW0Fav/VZWLaLuCoM1oAFd0Qn13lFDH4TLol9JlELqqVODLBuc3PAAe2gEKmsm2JIa8V6XiVo5ERAmUp55OWu1VIzYPtmJbEA/60weGmLlkQTHdKQXbKFRIebhtkMXY0yEVAYo1jeGKKG1NluBbu4D4cA0NRfGxiaQXzmfGz9naGsEeCdoTS6QRvp9hFHDHCJCQcw/qgYvBZcALeL+2dRkZLV8pa3PsWk3uHNJh0SX7jzYtaGJjJ7Dxy4DWkFm1R6ebmUC500hFf/gcglyZdlHhycrttlg4o2A/e7Cp7n+RN6k0NuwLco7enMiQko+u8n8vMMxy2c/7ghwZNOBHeg+XaFLU2yt3riYv5i+N+ZbHSohYeLXDWV8NQKeOjq0zIdXehRqzAyZYNIuHwawt/8PSWbXYrrCxPmn6stAko2dnz1kQWIbghPFK6Lx+eGV6y+UrbywzxVdTSkv73ZacEJChhuW7FrJTm5znENdbJnYeQrM/0GCKFLzZ0Hf0Ve7pNd/3osH/x5isPv4f5fKJpLTwplmz1WiL4wq1PgHz+pyEOZ/LXXYpnFGbszLD3mMSKcPtuoQOvNOJecdihzhkPaMmvU0XbwHuUrcXWyRlDmYVsxAef1qG4X2R/eqdYDB6hgJH+4Wff893ZT+YsVJMCyExigeUiCUCclNO1dLH4I+72487qJlS2iKVD5JWhAY9FMFHsRmz2ZQHr3iNUIMi95oHI3CrP4HomJ+yI3F0YOIc13Mb2XhDUqxtKwPghLkHoDuGh/vfz5SuZ73R1qoRAlzzwHc2rLaK1nh7md7adVyyQR7jL7LXRy4nBYjtr8BzUokLTmz6TtyR9BrIHwd6xZbBp58ONKvgGJX0W
 VioFxsp6
 jW9Kbu0B/PzMgK2qeMxyqYiqXgqp+sG+rW0qaTIwTAh//0+mW1oVuT4nVPeMhcjJ25LntLT2cLDG3bow1V4ehkdDEOWyA/YdBtcuuDS7C8IsnhqsY3r4fKDNDD+7M4i3mtC9LpJTqFZjJPsu/eg0zX16Qb5LIjZTwh7/ophW9UDHfMkcDld6hom1kFp/l6YI5LKk786Ceniln1gKqRmTMoQItqQxclFFNazmZswGCtQYNcG/2mRRdChCZPbif+0kc8DtG6tMBDMSQ5rD55nHNdv3xmC4JP5T65WmR47wJ6ALoRAXULCscuhZek6Bxd7CmjhUlqvQZBQVyETEWJIN02HqDeT3yS+G+HS/dWSm5dYzjqGEjwCUjaLJiZS/oWFKw7FtvjjqGsxvrHO9tSUcscQoIVUNJF6EokbLzi+kyuRoEpiyoEcH3ivcljxpY6Pf+9wRwP15Si8W/hPslU0TKOhcHem3bD8udyDTF0l3cc9TosM76QJm6kBFHKYKjDRvs/guzM7rtRV89zL7iR6l1aYrjI4Glo4gFpMqQJ7jJkW9l0RW20D9RKewIA6+qp2enwXLh9f1IzWxHbhTwdGGJk2BFWtTu6Fzp8o56S+FzMT5497oL1ZtzW+V+r9wnajfNFV7qb8rSVlS6kY6HIPsfUpfOWMYnWNcwYPwdau4VIffjED6eI67gYg9YPhvGemTZyxEhZ23I/1K/mfFrHkhHi+X7NQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey,

> 	pages_to_free = zs_pool_can_compact(pool);
> 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> 		goto out;

I retested this on Pixel 6 with a shorter workload than our initial test
on Chris's standalone shrinker removal patch [2] (using the same workload
as in my previous v1 email [1]).

The delay here still quickly climbs to the 80s ceiling. I compared three
setups across 5 runs each (zram 8G, threshold 5%):
1. Baseline without this series applied (shrinker intact)
2. v4 without backoff when below threshold (forcing next_shift = 0, fixed 5s)
3. v4 default (dynamic delay, 5s-80s)

Wasted memory (mem_used_total - compr_data_size) across 5 runs
(values are mean with min - max in parentheses):

Metric                                Baseline (shrinker)     v4 (fixed 5s)           v4 default (5s-80s)
---------------------------------------------------------------------------------------------------------
Wasted mean (MiB)                     33.1 (28.6 - 39.5)      40.4 (35.9 - 45.7)      72.7 (61.0 - 80.7)
Wasted P90 (MiB)                      53.0 (44.7 - 59.3)      73.6 (65.1 - 84.1)      195.1 (138.0 - 268.5)
Wasted P99 (MiB)                      182.7 (104.4 - 259.6)   179.7 (169.6 - 200.6)   339.0 (272.5 - 382.8)
Time waste > 100 MiB (% of run time)  1.9% (0.1% - 3.7%)      2.9% (2.3% - 4.5%)      19.5% (15.9% - 21.3%)
Time waste > 100 MiB (seconds)        13.5s (1.1s - 25.7s)    20.7s (16.6s - 31.4s)   139.0s (114.4s - 155.2s)

Once we stop increasing the shift when below the threshold, the tail memory
waste immediately drops back to the baseline range.

Here I ask the same [1]:

1. Is increasing the delay every time the threshold is not met a bit too
aggressive?

2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
how many pages compaction could free across all size classes? It would be
updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
check the pool-wide threshold directly, instead of looking only at the class
being freed. One possible downside is the extra shared atomic access on the
zs_free() path, which might cause cache-line contention. Any thoughts on this
direction?

[1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com/

Thanks,
Nanzhe

