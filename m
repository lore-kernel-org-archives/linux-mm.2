Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0C92606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tzp6O0zP
Received: by kanga.kvack.org (Postfix)
	id E69286B05B6; Sat, 19 Dec 2026 05:39:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E19A56B05B7; Sat, 19 Dec 2026 05:39:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D56E56B05B9; Sat, 19 Dec 2026 05:39:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B120A6B05B6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:39:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 28F3FC0CB3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:39:37 +0000 (UTC)
X-FDA: 85560386394.09.F324FD1
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4E7D4C000C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:39:35 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tzp6O0zP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797676775;
	b=U/OiNOQZdVzKjb9RaqtyoB2RXmjVz6AR92O8RrQuRDlOB/cqDNaGZefud/Yz1QLrKF1rb6
	8NA6rsCiHF77oo8boMclhE4YmM8TIptJ9d2pN/8loRLpw9vxMmM2X43WfuEru61YH50tb+
	vi+jn5MxvdIN1dg18eBs6FnoC4VsvSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797676775;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RbslyladbL8/KNWRWDVN+Gszxqq9yf9QHVExq0S6mKE=;
	b=ZCM+ijVMaoaWzEPGF711Hf8N0VOwFeApuT71ocq9mkkorbF28debw2XeZLek7+j0CoIyfB
	QuRsdxs+cWvSm/YaP/qgslY4tjKQ3gpWeukvy+fmmgLDyUl2i0b3XyoRASS4/+7GrX5NEK
	KIXsm0+m0Sdg+pazuDB/ZSH2r0+AlDc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tzp6O0zP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f23caebb97so784587b3a.3
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676774; x=1798281574; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbslyladbL8/KNWRWDVN+Gszxqq9yf9QHVExq0S6mKE=;
        b=tzp6O0zPD8lZUsLoUdkbVH1E8FYyrA0/VoDPczc3f8WQOhERccjUr9SP9t0c+YY6wZ
         8YcR5fR7Ne0tsezDSKAxvmCe11apwn9EJ+bj3fiJ93sARVCNc+4NFzmfT2r0rHPQp3xw
         dKkL+W2GXiDkGBN9VMRTceT0hMfQh61hi/aFn/sTuoCo+wJnYTNnbHWYVZS8YdsHYWll
         Jn297m6praJ4qWV+P3CoRzrSherTIxJN7QgYBm6CrwWKbduaz0rBPGfAOmKT44DPyiav
         PCEXhOuQX/7Y9bQJGTcSJ5Fh+Wr8ukNnsAAbdUbI5jYpWwnjg4naeZiQLUsaTQqjDTEC
         Frxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676774; x=1798281574;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbslyladbL8/KNWRWDVN+Gszxqq9yf9QHVExq0S6mKE=;
        b=oIORdLTtbfcb9uK+DKKGqmQU/Sq1Kjv9Nn7WoUM1p/aaCgIbQ6ylJa11fysdGza2/t
         eI9n1UwxFsphUp0ht6ueFxp0SLYqS3lwYY76/pkfAhdtsXLW0IAdOXQGDwmOkeqWJ3Zw
         4+NyZgDTn7KFk+TRGp4uxHGlnDulauKNftV/0kBAI9gjwrLILKSfJ7K+LQ7NZ2Rd3dJa
         6gDCKwsaTGWYmrDQxiI5jFqknjvvlzwPHVABuhQcNuvNlsuCqjVa+lZ5jrqDJddQvvtf
         t9jqtCQwNutVVk5WMedpA6jIzPH/1wDvK+bD959oNksmDPG9hmem483BR3u186Up4nu+
         xPqw==
X-Forwarded-Encrypted: i=1; AL+hErFoY4RGPv5Y6UC035N951kIUOVpIpgf58iKp+3a5hOrgCVwg0tKQtfaubSMLxNNs9JOP9au3Y7K2A==@kvack.org
X-Gm-Message-State: AB4q+uFUmRQgC4+0CZXvf8VjT065X5skF/mPZCzcUoCcQN6eWmFbYCqC
	HDorLkDPz5AUoKd/fcKAGQxoQcRLA+7qjAGyjoK3AcGRuB8/p6I63L59
X-Gm-Gg: AZFdTZeQNaI+a5JDslGkOBP1yqbyjVJjUOG1kYPpq+7D6Oz2/YZQCG6AWL27qclmwMb
	27BV5CFkalg2G5HqUyQqYjfqGNDXln3mCHzIyD/oq/bymJGLouNjj79T4yOfB95siexGexgCD1m
	JvZvKf9eNg52cst2rIJKsQmA5dEH71bEFhn3bNI3j8R+4aVSAIDnfkazFLPTG1hhjvxukDQLLcP
	y+JfzipjW8q0rYybzPqG+rTRz2MEz5ww0NGDKTySy/i9qSZ+L1wIr2D0GsmnOrvcSf4Qfdq1mLC
	ungUcfGQ7GAD+sOZ/rjTIp3Y5WVCPRBJkwx9kIZ7hHNxpGz9LckKJDsMH65sc9h0DJlSHAydCcp
	PmSp5TLsI6BiJT7vNgNcTMdTCU6anWqZHLc4YxxN+4eTNgjelL44nNP0KE3/WXS1wsCp+RUbKQh
	xwqf4xLWsczCz5MLfXWs9xOg3Bzu1E1qjFMWG3avjNieiicKP/OCXlypZdrupVcmSRiJMbvqw/D
	a3pTpL5V7a/VG93f6EfDQKxUOBfqF1DaFSiEgbyngd+wxkhkDnn0K7aJfGDShMCrA4ueA7jGZC/
	8VsuNGkpd+nYDgYNwb1mwe2eFWue2g4NBiiXCK4dg6LTgnc9sOGj228Zmpv6AVbABCIcgMJ2jRg
	BW7RLWVk=
X-Received: by 2002:a05:6a00:418f:b0:8dc:926f:26e8 with SMTP id d2e1a72fcca58-8f2460c8eadmr1039073b3a.10.1797676774024;
        Sat, 19 Dec 2026 02:39:34 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm1026905b3a.26.2026.12.19.02.39.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 02:39:33 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Sat, 19 Dec 2026 18:38:54 +0800
Message-ID: <20261219103917.15356-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261219080037.83640-1-lianux.mm@gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com> <20261219080037.83640-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 7uqyot6eqxqradfezjetgaqf8ffdtf8e
X-Rspamd-Queue-Id: 4E7D4C000C
X-HE-Tag: 1797676775-653210
X-HE-Meta: U2FsdGVkX1+teXxc77it+10e3NFG7m9mLZfep7hiqreML7UKKleQO6kPv9p/QN1/OtAaoJF/fyVjcNCBaNT8EEwOcK62MxhFpfdP6uX/AeKjMN07SQQENksOwussr2atOT11LuNQWTwEEELdJadsg92d+OWXwt0D2KHkv7h/fT+Gs6TxboNt3oGoxJm8qL+bZURGFsK72yGyAxMsHGtU8p1MYMqp+EtuSVAKitMGe6DDvusircELSYwHRtEaNsDiS7YkYvfcUJZ4H/c41LGOVvAs6G4zhBgKOYV2Z0ZNNq9C/SVoKsk70SgHo3lks4f3gR43C1/gFrYOxZJWCuPhoG3K5t1Qpw5LUd2EjGOTWtaFkuRbvLuKXEWpKHm3cuRPCL2GrPuZZt0EuymVZ9J+9YiVqYhk6ZawwRubG6RCGSQS/sXl0oFO0GbyxJIaWPLjZu1xP+paQ/RtYrNCj4D6wINyikU9HZbdQdI1U9rE5JAcI6lcIeFolpRox12IgDqDpbfpxJt1UZXkJFlMxIaEz8jh8xv0RA6whXxuhl0QrgVqbdZMaNe8On58n5EvD0iKY/3KGyahC2IATpzKCNxZB7+FVRlWcbN1XgBLrOO0+AJpsoqYldIH51Sp9NuWhUWL4JYLlx4HBUqEiYnvDcULCMNE1TIEEV+t+GY3xBv4kLBF3t5UUc4SecXXcMOWpLs3ktoA1rEnkh1PWjtdl5pW0WXDtI16BN4ge6/zkEbVBtOycAbNWnzI7gF26wwnU5XFlpAr1D+BuL5tf7AbVgjxglVm6HtW21m08HPyeH4at7cDVdsvOFotwm0I/VzcjXSHTziY95oyEiLsTqVoKEJRoiGIX3IogBmeHlwA7HJkRklDdSkXCVLwYI5Wi+Mz46ho5EW48sTj9KMG3yS6FgUBeprxanFBvP4hhoe4pvl20SXkrOC7nAH6pqE4WJlOYZykKkAeB3QKoN1VQNZsW4F
 QsbtEvwb
 NgbCZurYriraD59RMAcJtRwToFljBrFbGzYYc1vzFXTXgLBH4ejfQ7fXA93LhgBWCLC+tqfzpp/qCRzTRtj7HDYP2szrRQzjmcDT6rCzWzXMKJLZjs9+PumgAGuPJ1h5B8C4YJm5IUYNox2X61zb7w0k4jtIm8s/aq4SY1LADg7RCR4TI8z+tXunPR78flOsXWW3jNP4NIDryqYB4186K4+03loSTCC7lzzQ2POnaHKD32qMXP2sRN8fLAHexuruco/s0FU6gwSnd43GtskL1llWm1YmNol0nyhEy28aCwLV1js8bU5XJ9mHdBUX2QRmDH9gNyORn6LYulFfubq+zuH27MnFwPue/u8ffqMpJ80eKMPqJaQ5NTT+j/sydq6P4JVQrQcgc39vSTwaE4iymP//zzZzfmkpzC2FIVR4ltrh+BcDbNl9fTLFwUt6JnD74PrAmMWP3TYDnGkhImBAVv/6tre70Rnp8DvU3c5FJu027CrjrruyL7/8aM8QcaEieqoi9723tPA0g5JMZWsj1n2oQ4X63iFL6ghKyda/bePgy0qTiDRbNRrogv+crKIwus6T4nQsjqhs2dypmn24QNIe2uNBCqLXByvhHkZY1MqS+qSLvkJ8Z96NTFsi76c5qJn/nAC1El1iZrJeB10d/LjaPWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey, Yosry and Barry,

On Sat, Dec 19, 2026 at 04:00:22PM +0800, Lian Wang wrote:
> I haven't measured the CPU cost of sorting yet.

We increased the concurrency of our production workload and
collected another 30-second trace covering about 2.34 million
objects across four zram devices. We observed similar patterns
of interleaved size classes at higher concurrency.

I replayed the size class IDs in userspace to get a rough idea
of the sorting cost, using the same batch boundaries as before,
with up to 32 objects per pool within each
swapcache_free_entries() call.

Compared with merging adjacent frees of the same size class,
sorting gave the following results, including short batches.

                           Consecutive slots    Gaps allowed
Extra lock acquisitions saved          1.20%          33.64%
Extra CPU time per object            1.43 ns        22.46 ns

With gaps allowed, this works out to about 84 ns of sorting per
additional lock acquisition avoided.

One thing I found interesting is that batches with fewer than 32
objects accounted for about 69% of those additional savings.

The replay only measures the cost of ordering the class IDs. It
doesn't include handle lookups, locking or freeing the objects.

Based on what we've seen so far, I think batching looks quite
promising for our workload, especially if we can batch frees
from the same pool across gaps in slot numbers. What do you
think?

I'll start working on a zram prototype based on these findings
and compare adjacent merging with sorting in the kernel.

I also have a few other ideas for reducing lock contention that
I'd be happy to share. I plan to post an RFC with the updated
code and measurements once I have them.

Thanks for the suggestions and the discussion so far. It's been
really helpful!

Thanks,
Lian

