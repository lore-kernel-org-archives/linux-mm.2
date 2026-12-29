Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31066606A690
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 17:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d5eGA6p0
Received: by kanga.kvack.org (Postfix)
	id A227F6B05B4; Tue, 29 Dec 2026 12:27:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D2E26B05B5; Tue, 29 Dec 2026 12:27:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C2016B05B6; Tue, 29 Dec 2026 12:27:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4D2266B05B4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:27:42 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B28171C431C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 17:27:35 +0000 (UTC)
X-FDA: 85597702470.12.0120395
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf04.hostedemail.com (Postfix) with ESMTP id A81ED40018
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 17:27:33 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=d5eGA6p0;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf04.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798565253;
	b=2dotjZ6bfvdBpD2s3zU0xySV/aPPKEtbIbgmr/6Uo4T1zzDb/Lp/FurAuDndZAO7vO+RNI
	nar3CuFIA0bkzJpDmfTXVFTOQqkNaGXgDPqn3ogaY2wp50bvWfX1Ljkjx4N11x67RhPURm
	fomDBwduXscR/Be3hAihczKyx2pJt0U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798565253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BrTj8aAqBEz8z6V7bm2s3PuAUsOoycqqB+pjJSATPys=;
	b=EB1Eyhnsud6LOp28nFqEnG0jZQwijqt9UCDgSa2listhR8bVrIaaP3MGV4atgo4D9b99K8
	dKg5Ey4FfPLtctvixaPhR1tajJbARn8XYsRS7bz9DxNncEteiVKgxpaXop1ZKg9BD84rII
	AJgU4yq/5eoXmGXom9Ii7dK2TsebN7k=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=d5eGA6p0;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf04.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so44834735e9.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798565252; x=1799170052; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BrTj8aAqBEz8z6V7bm2s3PuAUsOoycqqB+pjJSATPys=;
        b=d5eGA6p0w4wwnJFAErk/sRGl9zZunGgGMKyOGu2woQms4dvL7JFtww8fXIYEajS8gq
         yCCfPn8oRoXjavhm09ZWDOsj+Bk6tji76VhjLkwpjENr5uN39/DSV9mfmiXshXc5lfRS
         cjQ1RHzv4lqJmdQFK7RUXa0pSg/j3NNHUtaF8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565252; x=1799170052;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrTj8aAqBEz8z6V7bm2s3PuAUsOoycqqB+pjJSATPys=;
        b=QCvWLrSHU+9YRhVjV2AE69LQ1iU6XLhS8/0VBOUZjyRwNOS7GLDbXMUy3dCeqDKzQG
         haKoUON7+Wg9XjL49HymSthtXrjF8p0u/KvQ5ScbGDyrhfW/IZLBFdWmmfSeLisVmVNA
         EybZ+ehd8VnqZEDd0jYY2eIUE/9kRPhct0CB4C92U8tNs0dY91HmDMa0o2RcwLkQcMhK
         cER2ZcWLTh6+o3IPOgU08FZujlWeYCLBw86whmp0cyaYngzPiukyfmCsxUB8SmE509xu
         ugCzcD1w84AVthHZTo0w0C/1KLGoHH4fK7MkGIHvreHExnktw+Tuq+XIzKeMD3ToYN0C
         PHtA==
X-Forwarded-Encrypted: i=1; AL+hErGNFTfsjbHdsNN78fE82Y8aakGy07tGb1ZXjcy0bKXr3Whsiou2JcfTL6Do+a+btHRJWnYo97Vs8Q==@kvack.org
X-Gm-Message-State: AB4q+uHBdHcZ4F1tGcfjWvQM9Mb6S1OdcxPbZrzvpZPFHhAfl7rQv3F0
	kL/VaxDhYR2828f/QUCimA4ioF8eIEBLNHdRhOdeTJ2jtBi4ordlzOe70brObIYgzzA=
X-Gm-Gg: AZFdTZdTwM8MQPKr3eb4nz/Tl8j1bkV8dk40awgzcl8pMXWI67YOcyD4IQuMNHnQmAG
	Q5MtEQvndKSQ8eJaGwJdzYOHLd5dvpc0gCZ5JLn+MEOufr3QwrFFvywONifrEqRGyDuobs3j2VL
	pI2WTYRZa0evbn79hQFiSPuYjIhnfSHbB70bTBtTNVP6z2ZyAf6yZDNdxa+ozIbnWHnLWTmi/6A
	x3l/1cCddL6Vv2l613OfNp+WxKAa+0HjiVNZst6r0lF8KRGg4CMxPb2+PF6jseR5mc8YDsgaAfE
	I9siDduGP/3wfOyXedXTODm2UoDSBntfR/L6AMb9aio9YLfLj4tZZGiNldIn6fpjxy3m+xVre2u
	BS1eS+mYbZMBZawYxXE4FWFBfQHAk5/w0mpxX66/gZNjutxpyTleeiVmXprM3mWEQc1Hz1sMnW8
	VDPbPfOQ9VqXO/3XhkXI26zDWbRHUQubBOrgLOv4q4/nnmVgBlzu6KBT37adbkBD+pRmiSJb2JS
	KSiX6ct18rBuEyewruz6H0eZ/alY1/vPbjgCbAJCuPza+qS8x5vF68afOfdH9Whpvufn4Lln3iR
	8L5XWKiPacEzo72ypkJ0HT/DeCv+gu1OX8IBkKLz1b/ZvdvkMTVovBZ4JZ7LlB33GvvKRIi88eY
	wsWrJCkbICokKs+oc3/7+KZ0PaLIgDwOQ5pojy8n26yFUok/5HByNfiMowj3R3VV/w4SSzkB9DV
	G6nob93puGun8UchxLbHohWUXojyr5Ovi5TOcStT1BCvLMINzv6vf66dHmS3Ks+OzXglPv3F+Zz
	p0vq/i54evQBF1hWxUQo3lTouMCEw==
X-Received: by 2002:a05:600c:1390:b0:4bd:d632:42bc with SMTP id 5b1f17b1804b1-4bdd63245cemr341593585e9.17.1798565252139;
        Tue, 29 Dec 2026 09:27:32 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a02::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm415852275e9.0.2026.12.29.09.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:27:31 -0800 (PST)
Date: Tue, 29 Dec 2026 17:27:25 +0000
From: Chris Down <chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
Cc: Barry Song <baohua@kernel.org>,
	Matthias Goergens <matthias.goergens@gmail.com>,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its
 generation
Message-ID: <azPtfWob3Yx-uy2K@chrisdown.name>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-4-matthias.goergens@gmail.com>
 <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
 <azPiyPY3JBbt9Kwk@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azPiyPY3JBbt9Kwk@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A81ED40018
X-Stat-Signature: oudm4xnpur9nzhg4imxsmuyonqpc3fe6
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798565253-784079
X-HE-Meta: U2FsdGVkX19wr++fmy9BNZY2SVUtF2Vws0c1hQpWA68GYNll+KNynHJzn0M1KV4ftET8tcZ4QzKZAp6hGjOSJ6g7OTPUXJ3dwY+OmJ6dq847zf0E+PDG/LNWFo1ljKA3MAYOg+iV7DHT2GQJefqQ0E3+2HS90xpFsqPSFJb6ktc9u8MK4g3FKowssFgry7fuGgnS8zFGG9O9lljL9ISMzXTOrG40U8kBsIFidoSvusHIAv0QJ1gzRhdG+6bUuBwOUYdFm7ockUh/YYc+qBzRw9CUMJH1b4wQFNRZ4EVAerjvxv3cuBAFXk5G+vSkGpqXJRjefSy2yg8tOglgWq1Q7MgtT03FmskYemik2iNCYfy6KN1Cc3C0HAmsfRa4/MnGmoL3dPATOaV9dxASWr3oI3l6nGzaBPFzlqQYtXMPVhN8wmWKZvhDgHvYmsWL2jOSe1Oqiaip+ld262Kt6kKb6bIQebkkTYbmhCk+Hw2VETg2w9uO1uKwDkgpxCPGFNaKFTjLRxbdpJelOvp2JSrTrpAw2/QcpUTVpvZ8QYgUq+o3sZDGMDA3gci80K+xIzp3Ok1bFTYSwNr58bZIkTzZpxRawvX3tyApqipT9NO6rIz4PGa7AGByRh/EmVflsgIiHcG0g0i/NGV72SlFz3m7ruT3GhhsWu1zE3S11i6kxnI/bEybuE0n9mNsxAyCOhWcM4efi37nBSMxIZgVBF4Z3CJNzwhBWFCBXaFk9ElWCdzfwJJrn8aqC4R47FmI98oGOCea6CB7ek5J7h2XTbgRqVV/SZuRvOBGY0qJ+CrXnp3D3uzux5uH+TRaOjvKeM0YwVbkspevAEVEVHdJWrW96Og8IPSJhYMpoCnwGKasmqyePBSqLlCHXaj56OevGGnzKPjMpW+Vnp7ua7Q+n2f8oj7ctVdmeb1eqqSNSjyrCv9v+6nZMI12N6CahpXyvzjOUaz5XA2BrQA71OdZFKO
 2b0miyWM
 9vRxTsKtaD/uy+eGRxRaI7DtPPGqJVhGRxbbq9kheRGKKYcBz7e0J0TERF8haY/xEA3805aAiKWR1hv3JZy30F5bRrVOUl8p4oCSUAMehVJO4Q5zJQhqthaTh3Pr7rTsiTIyl774gQOvS4w/eR/38+6UIVDXL0whjSR/9fPCq4R/TffLTYTiQfkJEjD7WNJWP9GW68xQ3dKkm3GtKd35QppL8ZfCzbpQqYQjE5YiArBRJ2KqW4c2U39EE8EDuUzi+c0feutt8t5s3hjxIKwCrnqWUN82vF631khkaWG4EGy+m7FppaSod4cb2dMayTEtMRgp7hlIBTVhTMiSAZNOtyGuCZZhRw68/EIYymHDAYCdOL5p5MbNWaKtfLARFpKcIwEApB+Ce01hxl82DqvXVRrnPzsVjescSxS/rTNO/B3UBTt6HMOX3ipdnzdHiM2KryaFJbo8xU+CcAboP19vbRcW4qLYkVEYpjUr0wCmvbub2Gn9KfUAToumfYm3uitgm6WTxFRP2NVLz5qYpkVZDATsm8LzdhGS4ynRF6j8Te3vflLQzWLwVeUv012Dkhe0Sjcn5XyDXaqhxbYrZaw3i3R7rmIskC8FDkfF8ra5oqg7My6mklAP4lpWTn1JrWSCucAHnBLHSNJYYSDxqj/seVSfZBoRTlu4DHALj0BSxyst5up5rD/DoRuQpnbS+Me/p4o+NDOmJLUs4/IaDvxsGy1cD8CncRxt/8Vw8ezBB2iPrGjaylJXNDvfU2X4P1V0d0j5jFD+Ij1gh4IGJAwCA7AodC5iQwdF7ldooevMuJ2bDSOyWTmQviotp3+JGw3VdnSEs043QkVZMlEL5C+RwG8KumA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chris Down writes:
>In v2 any memcg sets and if the one we want is then taken off its list, we
>can miss it on both walks. Maybe just take the lock if the first walk
>reclaimed nothing?

Sorry, that was incomprehensible. What I meant was, in the proposed v2
here [0], found is set as soon as the first walk sees any memcg, even if we
reclaim nothing from it. If the memcg we could reclaim from is being moved
at that point, we don't wait for the lock, and the walk of the young
generation can miss it as well.

Maybe just drop the found check, and always take the lock before the second
walk?

Thanks,

Chris

[0]: https://lore.kernel.org/all/20261229131357.540658-1-matthias.goergens@gmail.com/

