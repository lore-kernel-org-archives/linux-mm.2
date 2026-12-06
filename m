Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3972606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=n9M3a+3A
Received: by kanga.kvack.org (Postfix)
	id 6FB526B05B2; Sun,  6 Dec 2026 00:35:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D30D6B05B3; Sun,  6 Dec 2026 00:35:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 610766B05B9; Sun,  6 Dec 2026 00:35:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4197D6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:35:55 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C7E56160771
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:35:54 +0000 (UTC)
X-FDA: 85512446628.24.B259489
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf30.hostedemail.com (Postfix) with ESMTP id EE79380005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:35:52 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=n9M3a+3A;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.47 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796535353;
	b=EHV/5g93ADLJ9M7J9XZH3GrMVGWAr12aqQM7AMxgIq9nYUncNTKG5wb6MTGv0QPBdZAn9k
	jXHg4+SGD7SMquQZZXBSTWnftO6MXmShuPbgIkDzOmR5W5kp3EAqmKE2Y3hlzoQnZWtEC6
	xVf9PmDH2Qn+0wQgqIZmmXFEL1Lg41M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796535353;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
	b=Zyz3iOfPcY102b3As4qUNDOk2/WauTak0UtNTnDTAHUv3gITntOZB5/TW1X5N2KZOtPSKF
	va/1WHazdKeYaJiFjV0AEdIgzwhtPvo9z1Rk1OlWKPgkPPW0dTuefOFsiA18sfpY29jBZR
	9B//ErNlRVy8p+pe0KrQIKzqGSg779o=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=n9M3a+3A;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.47 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so3392106c88.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 21:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796535352; x=1797140152; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
        b=n9M3a+3AKbnXSVw4pFjWhITHNqaIy69LW96Ubw7mgltDUGlpVkY6ltAhrbP8zIMUD0
         aoejO7flso6L6R/GaANVgsVw+iExv8KsUWKQaHck9DJFnwDVTUlPPyJ3yJIy6UirvYpG
         6OB/5sJE2z3szLUCf/y6Y0iTpI8qCaEjb5U34=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535352; x=1797140152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
        b=vStIgbdt4YwcLhPGfz0usFfgJxYLteQr16CS3zYxqHmM6OTQ+GT0RuGK00lIlhVAFX
         3uh3jM57niGCYOIEl9DC+RK8u2XTQNzreY8wT5QNpJG9AzCUqmFiJdhe1UF8aAMtYFCt
         Qvc37236fMgpc1WR3KIkVg8wT4q9GZ9r5TutU9YUntdZiOtq4aTLLhcOPGULbqx5eDu3
         i5LL5aPLOX7UXtxwYm6LON2N/8NIC2qcRkAFTKspk6YWNdEOytfgmRo/RF0ngHF/QosD
         kRtGyXwBKrJsA8NxhugVuJ8uYqGFCGx6k4gpdRD6DsdXarwNT/mRYFXvvOXClcHbLR4y
         FZcA==
X-Forwarded-Encrypted: i=1; AL+hErE2i+8+8D3+y3YHra0VI9nXB7LWSRFhWA/1/3SbTTy26UMWoVSDHScqoMPyizRbRxA9jg1cXbiHhg==@kvack.org
X-Gm-Message-State: APuU4Z9uMQiCBieDkCpZmJudXrz0XAnJU1J8NtRC1jMdv3faUIOQbjZG
	oil6qAu28DWcWyrUcIAaHfW0HWXZK2Q/d1b14qT/sviKPKlwdV+riZTcegkVHFvyEg==
X-Gm-Gg: AZFdTZd5tr9k2nrktlt9mxNoFMvf5ANxKwqswSpofwxTYjof2xQheWgN/mu+YYgklwC
	b+LZyXeKvbQkZlrqEDbZV3N2HJh9AdmwWY4v9zqxLwgVpPTrXc5ZrEzkBOaWFnjv/KIGnCUCpIl
	9KXPvXQrZgWNz4WSJkzGD9pGoS1U4s8j51JLh0K/Ai9XiteDyUfukHPaO4mF1cLE6T0vAt15zon
	0RTQ7EVSwc8rvDlRMOeyFoUpO4J7HKYBgsva5wG4Booh+jbfMyJg/j8cZI1C8Ms9uJBKdUtnbSP
	ZSsn1G2SC77r0ucmUUQ2qyKDiL76dlRtVmiWo4OuvhsjaVcm4b70F2+nU3ymNi6Rp5dfjSv5e0z
	hY9wEkrrgwpQbaiyD5LgLsyi8X5J5C6ax9XC9Mf7JkLbNdd0W7DCZCPEY6kOQEw5opM4rO6+Nc7
	nWMGHUt/jpiwKDoedtnGWXt44FiotSN3ZwyMnzyjHJMhVx/A2wa7uPMn5+rmMU5heqy7gTX8pqd
	d2VkmhX4jQQe96rwa9rro2RAstR2pWTDb8ivTE7ReX+JEpzZplqfWc4qBda5sgl/u7lOOPu+pjB
	rPmQ2DqxzqbxJczjUnrK7YMgFRFoSGeDTDMfqmvIX6kTbDbWszDoUACDFj8LHng3JsZ6
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b5d71035b9mr6282428c88.10.1796535351776;
        Sat, 05 Dec 2026 21:35:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm22829904c88.1.2026.12.05.21.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:35:51 -0800 (PST)
Date: Sun, 6 Dec 2026 14:35:47 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Barry Song <baohua@kernel.org>, Minchan Kim <minchan@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
Message-ID: <axTz9ORI72HJ34d-@google.com>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
 <20261206052927.2499698-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206052927.2499698-1-senozhatsky@chromium.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gfyexsp3krtktgndhf5mnjatcns7wpoz
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EE79380005
X-HE-Tag: 1796535352-769706
X-HE-Meta: U2FsdGVkX1/ZBhFIp9REP3/iENvqQRGZgSrDGo4v5RJMhrbqjADORSsd9x+p49JEbWGtihxrrVPCdpWsk8swcL9V1HHGspNEBc+sr6gydMwJ3v2uTuuWJQqEk5vRvgjqAeatiA6ESn10R5x7ouDbj0yxBIBKwVw9eSDEMTluEqri74XdGnBpSoC7vJWnhuEjhYLboGwBPzs3GrAbYIxigSVEjuC4PcX5Lhjaa5acRUejtE1zHEy1BYH764cW0rkH1AlsA+cM/dh3iF+joisKaXdU0kGJhUNxxQjFCZ3CQ3t98N8sL35dsMnAAuuhwwHYEj5PpML/gUydpGZ2xmJWAUHVbMzU53YyDEULPv3bim3Poq0l14upPtfrfVOjbQbyZ5ar/Vm2QHJQ/s5+cg22VCMJWl3t5iLhHJ63TsH4HW//uPmEOVZpjsozoAB61AZL/H83rm75s/hV/2nqX7m9b/fdhgz7fkaqoXxNbbS7aJUBbVmR4BZEHiiET7LWHRUegINhh3Iztnz0OSDMffaj4mbFqZNIVWWyrhAmqyiaW9ZmiwyvgdMlvu7HYx55pep5bhsplhrHlzS9Z1vWP7STOyq+SiRRFDyRj+/G8k0zuL/e+pSBZgicoUT3pza+CIrsZlz1ZL4XmwnkYAKnuokEB6HZU6kz1EXPavGwIdyhFGyqPt/veCVcLShYBAfiay1oQ1cvdAYRZe2NL22P6vdX8NeEG+JWkgmVXj0H1BLTBZfpPb9RZf744E7VUk6QgVrk6Gmnez6DAuZ7NGPpNhYYgiyqbrkBRwKUF0XDzsmEqDtrdcxMFhQKWvAmRP9kbGqZYG8kLXsLYAZNm3A47bu/SeGHnls+dlRdNEGOEt3dSgJH8NVxxo4thB56hwQrwMjy6DOxnBxuBwz3OJ4Ua9ad3L2uSSEi79+tRNhljv1nB2x+xXNz6PxBwwD50rEucY4xYo7rfD9qOrUlRmuo80Y
 uoXVip87
 wipVXCGZ8uBnyYLSQn7u1MGhVKP65dJdh4zqINJXr6CDQzllMh7gtkfBNbY0JgI5GY/Vfr2qzRnKKP+O5KSdAVWSRUD+1J6ZRBZxmQJTmIN08njIoEw8OhQ5C7s6sJNbASIAAWFDdhV/a1Wo+R01+HRltMZquZtjhsjXxzVGcr4IhJ937N0N6tuEzVWVhVw/QsQaIhnXmQ55tOlte0Ri9dMRkHbJRJPxH+1GwuHm0DscJWnWwuCGHjDGxQa4gjl/1pjuo/1gaclAeHrlCDaCiAjpKFzv6CboHkzbRJ2pi1BPkOGV1HcGCP//LhuIUrsIuEMDfkt91su4Jijko3xPp3CtfmRwAh7bZiqZ3Hp7tW1MMW4z+N/CmngIOAZhUSPvYNW1ZztL0oi1c8mAD6xB73pluy9VlMTVac8dKVo+e1w/eAbMf5lYyVRfX1h8NdhiNV1YXsihQ0fYDktLgjGAc5Xlel1Yo3bLRinF0eaXN4MlJXuQousZQHevn9FjH2ylZw9PEUHXL2POkGPm3K9mGHo8Htnb9tj7c6BGUMTQ6vQaID43H1IRMaBLTVubcM8BB3mjoosFzwrd7JRsX2KOvPz2EwCpyU3zTten14bSSxdQNDmnP0UU3RUEJIVQ/O5aBio/wXbU/Rx8junpI7fOVfBfY3Lh6QMPcIbtAswisMLZrwv/1nJKI4KNKf7CzL6voPf+x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/06 14:29), Sergey Senozhatsky wrote:
> When several processes free swapped out memory at the same time, e.g.  on
> munmap() or exit, all CPUs update pages_stored, compr_data_size,
> same_pages, huge_pages, huge_pages_since and notify_free stats, so the
> cachelines bounce a lot [1].  Keep the six counters per CPU instead, as
> s64 + u64_stats_sync updated with preemption disabled.
> 
> munmap() test:
>                   before     after
>   4 x 256 MiB     18.69 ms   14.12 ms   (-24%)
>   8 x 128 MiB     14.82 ms   10.09 ms   (-32%)
> 
> Link: https://patch.msgid.link/20261123054746.2579253-3-senozhatsky@chromium.org
> Link: https://lore.kernel.org/20261017031542.3504947-1-hongfengchen@xiaomi.com [1]
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Co-developed-by: Hongfeng Chen <hongfengchen@xiaomi.com>

Andrew, can you please replace 25-new.git/tree/patches/zram-keep-the-hot-statistics-per-cpu.patch
with this patch?

