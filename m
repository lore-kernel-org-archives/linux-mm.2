Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBA5F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EcEATphd
Received: by kanga.kvack.org (Postfix)
	id DF5A66B0643; Thu, 10 Dec 2026 00:02:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA6146B0645; Thu, 10 Dec 2026 00:02:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBBBD6B0647; Thu, 10 Dec 2026 00:02:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 996676B0643
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:02:25 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3C8481C3D93
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:02:25 +0000 (UTC)
X-FDA: 85526877450.22.1258A89
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5912F4000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:02:23 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=EcEATphd;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878943;
	b=WdGsSifWjDsjvjMMyByOEScFtVUSW6qMGmepYY6B5AlbGQj+aIYGM6ZMglVpYYR9fvXQMW
	sGl2afx+Y9sOOQN98ibOQ2gvvvrgYPtnhCVPSJUN2Z1NxvyufkpTLICt6BEaOIG0C4vsgL
	PYv26I2LhURbBzSyZULGZPlsYwECIzs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878943;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
	b=8A+y/LQ9pG9g2JBkLzu/ArMgIlNQrMaD6kcRy2eYUM4m4tZOccrJqDB63YKfovNbNmJC8f
	hOGjpsa4KB8qzmr08bJNhs2ef+bUAvHuC5Q8PCB6HHpyHYauw1Lu2QaUj+UI2GGnoySJr8
	4TxeJPZHnjOjFaazLaUHMezXxvwwpe4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=EcEATphd;
	spf=pass (imf17.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cded3aee68bso316522a12.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 21:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796878942; x=1797483742; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
        b=EcEATphdeMAx5FHjR38wTo1HpXsN6SCkzDYrI/bfxbw9By7RwgRGdhaFu/vv7UN1sX
         cDuiRd6qCFz1SL4R6eEMZlCTnaBbhgGSUb+NjVoE8zf5isXsDn5Spua2DJwuoewiIq31
         v0vHFnxRApOruHPVnFqMmoM2TivWEzGcVRoj4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878942; x=1797483742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
        b=Nznf7R0a+Y5XU50VhBWSo+iQyQk/Zc+EmBwJj21pkRtBwxpO+pBornFSKeUvt0q+4g
         riHFBCeEjwbXPxE0mu08hFgkB41epqDQQSYAGCdeSPwuGGkJ5/2nVhQZv9QK4K7gabjG
         axE/yzdIXyzlbrBtl0e1NRo9BbD7u8qSGWeCkYw6WzyRUJK+aDg799QlVvx6utX2LMYo
         Z3/o+GySTZUAJBPWohPpgXAGzgE4MuAMnJCrTL3JQ4BNO6puF+EfOpzI5U4xwqWUKXJf
         PAXlwRoFeUTAqfuwwDFDqpmsGk5YM0/TIa/D8dwEWIqshMN34vnWniz2QLEn81TWWOdy
         pDtg==
X-Forwarded-Encrypted: i=1; AL+hErGKCi68Ufj5538r/NbahMx5Qujus2UmZs6o7hNbafS7m/OIhsW9aJtik/xGPO4YMTrjR1YYxRnyog==@kvack.org
X-Gm-Message-State: AB4q+uGlvsU+RY4jWB2mLckPTaUOp3JdctyINkW+l2Fz3Nlbv46VIU8c
	GGqX9Nmj9XNIT4xF3o2ez8Yw83tEvNUB58W/0XAsN+iSx0QjLutI3ZKPZGfns6gEXg==
X-Gm-Gg: AZFdTZcw1YFcPr8ZasWDnWne4oGIw1lz4Xzam9wxOnWRW4JYtqvJDzKM7pNkALpb4Bu
	U/a9DmXEoN8J9b3gNl6IvoBxbAaDHNoH80eKQbphVJctzAA1ssIWcBWczirzBb6yYGyx8Hsv0X6
	huVslFbYRLnzrIBUeRV4dRoP6eDA+88a077E282weTNUTV98FCbPE+6j+yUb/WYYjDavz+8hNRE
	5LIGqO/1LyOPBNKRapiOEipjgM2sw/LbmFSi7/cLK2OKbCGEaZB/0PSylvYRSZtluKLehj+bq+D
	QBi7GUO28wZf+Bf7zyqvf5Ih+pdxHX9Rae1q6S6Y/zWMJtR/uRhy4Cezt+SZ0nCQNyy5EtdbfqL
	WYZJKR8KUz7ADuDxXBUa5G8BnWKuYVkb8HVj2pDu3N0Ay4Wl1bZcAeTNOlRog8Il0xSZPcKJO2r
	tQ3WPPC2qVfcmAleCQUSp3Fb3FEvfmgNG1L62+4w0kv/WQnjn/FyIcieOIPn85kPDV/tbeUJnlT
	dLxU4/9JwRWzs591RZ1z+g4LjbKL16QI7MKi4rAfSZnJk2w0WjPXS/tIkbHv2qsk9kVosGdqAAB
	uzdrZtZrLmKFNuuzl8X998bkS8mdPiHgPU1lXhB4NAQkmwamZNjEYG20w/CQ+5WKWBQvfQ==
X-Received: by 2002:a17:90b:2686:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b89d01b40emr827611a91.33.1796878942187;
        Wed, 09 Dec 2026 21:02:22 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d44d02csm2079896a91.14.2026.12.09.21.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:02:21 -0800 (PST)
Date: Thu, 10 Dec 2026 14:02:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axoxRzLSxzHvvS8T@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5912F4000F
X-Rspam-User:
X-Stat-Signature: txzei9576b9hqk5wfbbm9cyseysfuwih
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796878943-628547
X-HE-Meta: U2FsdGVkX1/iyKhOc3i+lI9JhZg7osU4oKSSvkQl5GB8GiitoxY/Mg9jM1urgWbbX4hGt7hN1i0vkvfj07D1BOcUQHom5qbtJj01RAdsUL/c8OVhbglS1bFpp6jjT1lB37BDsYH7YJpwvezLW3NxSLg9azYiE9qv//Tj/YEDRRXG6SD84jRwh7mLYfrgiL0ctdghPMpLXHqheGMEexHnaaxfQbeRU+sA3mUSEypD1a5Y7ZoHk2Yz089GcIqNW+Ryck25EZAw6842Fv1x/F7IzKuSijrTg1zqXgEqMJEmKJGY8ZHNjmQOrS4QSUUVz2ZTS6FryQSDaKuvrk6N/WqdrwbLKWww13t1b4CiI+da/RBvlfIpm37tDF6+jT66Do3ecMPKM7AiFCS3XLFfZN4CcaFO4ftYXT3pE+XMEWehBEZmovklKvIvytwGZ/IOK8gTG9UqasyVcEmYB7AoNGlRPz+0gKm24jQVM2JNjwshkJag9F4XPqEjVbpTx1WSuDE1ejgzZ1mG45cum2pK/e0qPXpEJkF8zb4fBqHgSXnnQfv6FLspfR76ex4S5obWbrJOitBFG0c+f3pODZnJYBzDZ+Xl036GFYDDX0UU48xvOoECxmn4oXT2KBTt1yEjro78iWnJb/FircnXUJluchcYURAWJ5HretdvUd0MGyfKseQhqB90h7gZVfoDCoQpPiPxWJjtZW15Zo/93eBAv/HmmZmqkxzMHsg2q4XJEV6HqWQiFXh4gPbsEoJ81tMgfBME5r3BoZK/dPrB4EpeRx+GgAa560EYnRNfgl5RpVjerBlnL3+DEGhrrkHM75xhrhRn8V5RhXwqt9VaZJeqiyIyHo1tvSL66BC5a/EmmcZfsi3b+FCr6gvX1jsK/GKpWSnAKojjKv+VS3md54nQrLCb7dmv5/sc3MXyFYbl5NOUZs8kd0LfohUW7OOT9zu4HllRDB0F1fxZCpEbzja9aUF
 WfYW1FxP
 cbMzVHNFbiJtCbGcsm9xA5FAREs6MlV4XXt1I7VhVlmIUH61VdN8bN8Uwzewj2I6dT72z8nQVve4zYV05uzXI+fo3iDbQUx9fsJcjvkKExbqha1xLltdWcduuXeb4DSHTfuKgMU97yL/UkSjSDiePW3Swrzxov+E6S64Yz1JH3qtE/xVRvE1y/5triKohKAS9d6z0a8muQUVUtPDenQMeRNwirRYTBajBIebbMj054J6Hdeqk+veYES5NKAhU4lgnjK/13Wqq86E2tMjCa6CG73j6kj7ox5sQEFX8qXFbKuuYC4aT+aF6jEWZE2+NYLT+w4QsBgCgvLc9DTvyt+CJd/+uPhYiz6OPeI76oA5HvOyjXnzGVfDs9q8rve6tgzOZjGvs/hGCiFS1wGA+56A0gMSxM6brhfsn/4wH7uV59IxYsnQIbn+CcA2ppAHWX+8tLmZrUbzpFrZw4GAh9PsoY8Ie4tjvzyjaAUPwwsLgSkFCpn+lnA7f6mIp0WzICUjJ2aSDPOLBTOO8VWUGX7fP/DhXDLVDdGjKfFMvrNWfnXlI9U9Uc38E23d00i9CQ5eyNMRq0efmwvOHt/74wgSymRNRZDQkR3UjEqCk5K49U49G3tMovQ+Sz2zU+Z5kwf7l6XpmvFJTCdJz3vFHGohfsCWDrmkb3PV7Q57r
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/09 21:24), Nanzhe Zhao wrote:
> Wasted memory (mem_used_total - compr_data_size) across 5 runs
> (values are mean with min - max in parentheses):
> 
> Metric                                Baseline (shrinker)     v4 (fixed 5s)           v4 default (5s-80s)
> ---------------------------------------------------------------------------------------------------------
> Wasted mean (MiB)                     33.1 (28.6 - 39.5)      40.4 (35.9 - 45.7)      72.7 (61.0 - 80.7)
> Wasted P90 (MiB)                      53.0 (44.7 - 59.3)      73.6 (65.1 - 84.1)      195.1 (138.0 - 268.5)
> Wasted P99 (MiB)                      182.7 (104.4 - 259.6)   179.7 (169.6 - 200.6)   339.0 (272.5 - 382.8)
> Time waste > 100 MiB (% of run time)  1.9% (0.1% - 3.7%)      2.9% (2.3% - 4.5%)      19.5% (15.9% - 21.3%)
> Time waste > 100 MiB (seconds)        13.5s (1.1s - 25.7s)    20.7s (16.6s - 31.4s)   139.0s (114.4s - 155.2s)

One thing to note is that what this doesn't include is:
a) CPU / battery usage.  I can't imagine deferred compaction not being
   better on that front.
b) Memory wastage stats when system is not below watermarks.  Deferred
   compaction should help here.  Wasted zsmalloc memory could have been
   a page cache memory, for example.

Probably even more dimensions/metrics to consider.

