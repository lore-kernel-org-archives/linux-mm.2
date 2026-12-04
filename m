Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBC04606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=venF7U9I
Received: by kanga.kvack.org (Postfix)
	id 047756B05BA; Fri,  4 Dec 2026 02:19:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01E546B05BB; Fri,  4 Dec 2026 02:19:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9E1C6B05BC; Fri,  4 Dec 2026 02:19:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C9DBB6B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:19:27 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 61DC9C0289
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:19:27 +0000 (UTC)
X-FDA: 85505449974.24.48BBEBA
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7E05D4000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:19:25 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=venF7U9I;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796368765;
	b=NGiNE1pBz29v5zR58O5M8M47xRn7YQaArRtoQR9LPKRbJKaPlndUHLYxoVPpudjnisybcB
	38zdUmhRfRvI7gEfujjdWwnq0cESP4EZ91QivHlkuzXXzxteSq0uV8Hz1qGUsA7zIonE6N
	BPD2DHgxXDlCNWf+wEVBhzA918qwtew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796368765;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aE0lTcuvVzxMpDnmczJzSZxcjVvf4Jz0hwj8v9EWDFk=;
	b=e/pblMTcW0OfDoNR6SV9p4FYA+HdVDzkSF2F6g97d3nsxVCWyy7tT6jWRh1wLMJ6difvoc
	cqw9q4TjEmrEUu6+7ECjpNjvWB/br0AgtFkFfDP+OEQHpZRZZyxB/lPl1YkEpYKV6I7l1Z
	i/jeaHwHnrMK2x0eerMYH3C5FmFfdtI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=venF7U9I;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso491624b3a.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368764; x=1796973564; darn=kvack.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aE0lTcuvVzxMpDnmczJzSZxcjVvf4Jz0hwj8v9EWDFk=;
        b=venF7U9IJmmESAiSZwgeryoCtdCFYsxc0m/bkVQJq64D2uz+JZ+aiO7GCTBtyZNzYC
         lqGqYXq7Icu5d/ZZ3SBI1493fBaYlupwYe0YBg+siBjGpC8deXkb4khphJQQcBXuBa+D
         v+yYqR+1GkEsb8EcDYDvm+qETXO9l9GRM4365JucFhuvaecY83XktF3gfaoJIaeG1Qmp
         HI+WXG3cVigpHfMu/cCwH+KJVp8cGiMJvpL3GHyMIhvcekIOriywCICiXUwJ4cnGMOz8
         kczlpFZzV9Ykd5Jo7s2c8+f2Kfb7VDZA1Vuyb6gGoHB9n1mMEx6VSvcjSEE36H4SrQrT
         jK4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368764; x=1796973564;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aE0lTcuvVzxMpDnmczJzSZxcjVvf4Jz0hwj8v9EWDFk=;
        b=A27hOIGFTvS4xWDobb/FHfSFxasbRG9ogfkz9gehCH77rYAvmWD1jJTZtAp5hx61Wz
         r9LHSUSVDCDHiKlzroNbxhvlvA4mwXMPUazoZKx+DGpVpdc1vpHgxM1H7/gXl127pMXO
         kZvSjwhl5MT27UcmPyICoVOloH+KK/bSJoZi+RyxN1utydaF94KRTGsDHdG3DJCms8s9
         i8mYfSpLRfrcyU0j4muYDEawGK752xIzmK8z3gdfrAH8RFKoRFNg3fqPf+VCyYmhDlBf
         PVkIU8Y3/kq/SXXyhQS6euvHmeSvNdTjaanbF6P4enMlVhRHM3UW5bJCirV4VMtRb1xz
         z5yw==
X-Forwarded-Encrypted: i=1; AL+hErHROEEoewnDKraanDya5rwZFt78pB3TGdhPZEtxKi84vIoaw3e0HZ2uW4Y/Q1W9TwcRwOudf1l/tg==@kvack.org
X-Gm-Message-State: APuU4Z+5nbDfbdBxKXBmzp/Y9nN4pYtxYT1597Kyuk0jX7mx3tGFmmei
	yup7kgUfl6oVemW1hMmDsZmDtpMRO0Idyb90eRQNE6qVC4KDJ5vybEjl
X-Gm-Gg: AZFdTZejQnxyoNHCljINyrdtqICR0Y9LM5eiz66fl5gwoEQDJaNSGHqYWaeID9sLBSK
	juCo1Im19HX15gbqLnfXVvCCt0EX7o0U31TSC4k+LwCl80i+yMwydKi6xBU/VXj59NZF1wWlAoE
	kCLw9qGmGepWlxrVvPv+zl07ReWA2MTt/BgoZdziNQBQUvTG1QbEpZXl6Anv3qNQNNfFJarjOnw
	Xb89A1Amix6mTjE+D6JGQPqjboIWrD5er2m1YmbrUw675c0kn88M6pAeAq0UxIvoYn2p8eX1Hii
	h5wTzzN5ZMvei3WrGZsdS7zmMlTo5eHQhwdEE6Lp77MV6upwl95/xj0635jduM+sHmOsGTIQl5t
	LxbmYQcRNFMF1TF9XjnzAjOJOnlzf3Z2ZQih0gWqZLTQBnKZX+quC7ovKO5upeGV0mtjXxIcWcV
	cQPDxe0EXj8TXyaEsW/NbqjrktJibgn+jbL0m0p9K+B6bYSba3zXqpvKLe0CCFmyuZGykplNMb3
	r9Ti9x8txSmBddTwrjTHn4mMVQLNlAQNaIWYnXtBIc6CR/zldCIgdaef8t+wfmYvy9nU5mFBHdr
	0mU+rws5ODvilVSGKLrevBchCIJo91Mox75XlqgmNnkHBY+ExbkDQhnmHso2
X-Received: by 2002:a05:6a00:148a:b0:8b5:c1f1:e947 with SMTP id d2e1a72fcca58-8de2dfede06mr1356000b3a.50.1796368764180;
        Thu, 03 Dec 2026 23:19:24 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13391da3sm908529b3a.43.2026.12.03.23.19.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:19:23 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier, per-cgroup via debugfs
Date: Fri,  4 Dec 2026 15:19:13 +0800
Message-ID: <179636774764.87499.10640834415902060703@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7E05D4000A
X-Stat-Signature: s6n344rs5feue7doiajo6tcs31ter7s8
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796368765-946540
X-HE-Meta: U2FsdGVkX18lT4K8HPD2P4sdVAw2j+w4bvgNr9LCvfIzAv1p6giVnUO+wQwvz2FYEq1J5i8XreLw9caF0eXKW62ZKjBqLnT/cwbWd2pjCSoOAvObOYxKXDmx9YAHUjsBbvYIwT7CmStwR9pSYInOthqwGeT/OYMhsVX7EXPeO9kMfYTaihYuH0EhzHT+kDxtiyHITiggOHDI9x6FYBGY/jQl5EkAmvojdVKLUM2rWpRgK6Vl95lzG13u9GJs9hxs0hqIZo3xIzxjHnTCFuEWL1ShBcLnn+1kR/vP298TE7RlK5RFYyUgXtvpZ6rcYubO/wLp2nhzGq6dYfmq5T/5wAwHieMPBpzjwEBn5tIPiQsS0P/XW77m5j7XnKdd1vMljJygzUE0Wm+Lg5Rqen41qycbi0iRaTZSHfzUPgOHWQxF07vJhlbfH7xlk8jH9jTKq5fKGV/I1aQnTn4Hs87rLNiz32NRBN5ycQiyGx/uKR2CY2itAoeZv9kHSeybR90O08tv6ONVHdOd6CteocpKgh57GB+HDm11QKLE4DdhlmIKAw3P43k8pgg82EacG6GpvQQkAYmEZk0CxeO57QONm2H/63Z2+PpHzw+c/gufkT7Sm/Gdrhrn0rL0fsZST0kADw8gH0f0E055yaG1h8j7LxbYGuE/w3FNbw6bccfGfnAmpvjz982zyiJ8AoJdURUuOo2q14qFoMPhpLYheGXGKgOCyqV2U2srtFQkIgovH7lzvOPamkL78yCGmONdfdX58h3K/+oE4mSSCF2sUcYz2T12ioKc6F/wErjTqDe1H/swucgtrrEMIJqnahWJ/COSQDQYC9DjkKeWWonU+gV2bdURjJnifwN+4wmevtgg9LdpexVrlOCCB73Q4A1fXnSd5DphGnU5elmHlpWc1ol0oQtCCxZKt1aJCu6md33M6D1w1vbS/fEVlP/jXhEw6YG+SrjicBV9670pBA5+1wC
 ZVVYEc6R
 q1aWW2o8TGvbqJHGlDihHDSIllHSHNEjdat6LhlcvhgUfMpigtOgR8kZynIt3g9ygziZmXpF6z30GG50Q8Vsmf7PAxCxWowOHMgkxRQUj8co1oYQxWVg8U13oMZnwrJJNBQECnIKDmcrv64y7ftlXWrQ/XrLsDG5W5+QBrux8v75uDMc9W4bACzpmPCPkLKKeKLoGSvYzZn5oZ33LXqI1+kf1qne8G5qkK8/u0ONMQzUVZEd1BkrzJw8PALduUSROo5mtPrY57RtYFBDhPSPbcpNb6mN9UFAKmljP5P9TV5fZiUUz3nCLnWbFYpmSyhTDZFQsuvkhX7op2W0Oyk+QRQdCHu8Lpg883F/NtPTlgaIFyhsET64MK6+tnSCzoxJtkWd1J8foGn3Sn+mKscGhWFpw8SCBF59f/BapqtfhuGquhS8B/Ek5Sbx5Q/WBUstsvoZGaBK9NFh8TnDKl3jLgIhVcl2vNwS/T5DlI3NIt0Jr29WX9fbp2fPLizs8mc8e+4UIe4gClW2emXKHSbNjmlFZpgIiw71XfXhRK6kQUF1mYt0Kh1ZzkLMmXCIu4sCDxAp0Qfr6LrmocCQX0KuHEE98cEHKwx3ttlDb2EGJRA0o0FvlEmW0TRlVQxXir/u0rpu0HaR2/5LOuUCQvl9QKUdW6sCPznguqLgM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Youngjun,

> Interactive groups should get the fast tiers, and batch groups should be
> kept off them.

This would be useful for us. When batch jobs share a host with
latency-sensitive services, a burst of reclaim from a batch job can
consume fast swap space that a latency-sensitive service may need later.
A per-cgroup priority ceiling would let us keep batch swap on a slower
device and leave the fast tier available to those services.

Using the existing swap priorities for this makes sense to me. I'll
follow up on the individual patches with implementation comments.

Thanks,
Lian

