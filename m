Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E312F606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 03:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzkdtW77
Received: by kanga.kvack.org (Postfix)
	id DF1496B05B0; Tue, 29 Dec 2026 22:16:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC9576B05B1; Tue, 29 Dec 2026 22:16:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDFC56B05B4; Tue, 29 Dec 2026 22:16:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B7866B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 22:16:18 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0256A80ACF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:16:17 +0000 (UTC)
X-FDA: 85599186036.24.F4703A3
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	by imf04.hostedemail.com (Postfix) with ESMTP id 27DE640007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:16:16 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rzkdtW77;
	spf=pass (imf04.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.216.54 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798600576;
	b=Pj7HCbBg0lgg2IkdtsyAa4YwYVkYC10f5Vv8mI+Zob8dSojwp3AkCsX8b5PNvP4FHOGYqv
	Snz1zJUSVycpA7Wy0gtuzON/NR1iJNXoRlgx7BCXcN7XAyJC3l26TSoRZ1BgjQEscdMlA1
	q96yPjzegdx0T0yDUDyA0yLcqfd6hKE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798600576;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WWopiw9d3TeVfzV7lg3g7iWlltDk4OtgArGl7m3b6q8=;
	b=M9bIkT6dx9fVmWVCSY5lIizTLl+Z/60D5zwAJgMPyX0B3PuEvjh5o/mjCjV5AkfXtxv5g/
	/PYDGlj/mUNKbBXLgJpJ1VT2G78CrBKUXD6xPeEgrUF+YgSocFGWxretvLX0bti2Yvbdr+
	wWaZejINi0fagO9ro6N+5uuTRMMJ27M=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rzkdtW77;
	spf=pass (imf04.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.216.54 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso3141073a91.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 19:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600575; x=1799205375; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WWopiw9d3TeVfzV7lg3g7iWlltDk4OtgArGl7m3b6q8=;
        b=rzkdtW77K8yxz34TbykrynDlhTNfJkvY4YxpUwzfQgZgQ26Ea/58S5z6bx5lxkgwiD
         hVUZZpvULKTmJ2foGLzAKeFcLXLUxYHD/GLOzLsGkbg9NDryPMWIdsQg7VPg12UZXyFN
         o/JpUtpU4CRe4Dr8NQT/5qxJHQsJGnShjCzb13bz79NqcgQATKoqhF7O1FSnFjZg8dRL
         Yl9I4rs8EYoOOTkuITKaWs8h7rEPGiEmANKjY4tyZGtVyfJpogkA3cyKn9puQ//OqQbY
         x0+M7RQ6UNqmPoYZpFtFNJIr7HJN01njmcg6Znk0Eka6SqHd+/UVFqGpbh8Sho1p1+/c
         ld9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600575; x=1799205375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WWopiw9d3TeVfzV7lg3g7iWlltDk4OtgArGl7m3b6q8=;
        b=wV93LD6N83eJsDt5OFQJqZgbFLj1m4aXZNkr6ksibzwyyb0mOeYcfw23LAde7SexMe
         k6rPsY7IGPLbM3NLUdqy66rfZJhnEkW32UWqCl5rlOG+UK9QOndwwMo0PRQmu4U/8dZr
         yjIG6vVBRMGhxVfU8Jnu/Ig3XFONp1Y78FTgF+Ut0Y7zYCSV35Qvv3kDCf6at06r4hdA
         BuJqMPT6sGR7e+dpsKyajKaPu9mhxProVUBqRc33N3Ss+NkcnRZhWmT4JKmkUngUYxmR
         C3qH499znPphDZn7cP4Kn5Q8gItNmEBzkMsjHlHOprRwjHsfpOUm9KqDyVUzTyh8qhDr
         AaGA==
X-Forwarded-Encrypted: i=1; AL+hErF/ptM5CPL+phcz4wMcoMl1hVkbD3YNRCgIYh/aB+vdTyAB1cHKt5a2RnysezndwX9naGiYpjoOyQ==@kvack.org
X-Gm-Message-State: AB4q+uFCv3Wfxo4lYKWtYYoDkGofHPf26p5NUegHjAEXZFDDdmSyYSOe
	9XLY6dKL2zxRZzCjQIpAvGbgtPt1wE6wXpXkCSXiLZp6p5djQIUr/OJV
X-Gm-Gg: AZFdTZfTJp03Ssc9Dr9HW0LFDUUawBSMJtOgBxwncDEfr+VDBemcpofoBlQ4Id0cXYK
	z4DfoectzdMf8MIwXlKFzwhzU4bcUpvUEdgrse+uqAkIgLN4v/VfyqyjLmnW5zjUCivhKEHwe0e
	u9krknIWH/okDU6HIOvPIJiquc+CZLKgS6/906p6B5urt5KEgsv0+RgLJa63xuLg8nOYsFWnWqo
	12L7Sc7a0T27sIiedDmw2TazVK3X646bGN7HXZBlOUmSBc810CXr8JGysV4d7+I6yxlek4TbYrl
	hWqSjnbpxVzDsvyhsVbj1ZtkhFIgtyYg9o8OXjFTDVOklJDlnj7wDynibXBZ0xL4a6kVgnB8kzw
	dE9MhShROJ2LhAdsZ2okC3hMdmAGbtqCCQ5pUOa0pyx+4yZ+AJgjuRX/B/C60T/DGIm8G/oo3fy
	bzR8XuUv5WgsTtxjdsXQKqBfOsuozu4OUGo4ctveY9JO4kXxJJRrlmyPOP+8nkbxdXyEuU8BHND
	etprTI7JlzjxCHiW0spZYA4V1jrKCtvBdHeH849TLl0lXRbleiCg+x9AIiIX0PFHjNvcrXvsgS6
	lPOQc/5GjDqfrbpARawDVeZqflQlkIi2A480gxP1hH57W120t0Z4RCRpElowAF0yOdOoAK6ZBax
	Nxd69K1Fda2HbXvtJpUWMdwkMxQ8ANaZARDRnw5CBGfJK1lXOqZ7cRmb45L3gBsrdTcBg+CxxTO
	nI/Y2cSnqEZxMshHrnzwk1X8q5HTTB9BgsW+g=
X-Received: by 2002:a17:90b:1dcd:b0:3b9:6a50:d4c9 with SMTP id 98e67ed59e1d1-3bbbb4c6d7amr18582146a91.47.1798600574638;
        Tue, 29 Dec 2026 19:16:14 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm51430883a91.17.2026.12.29.19.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:16:14 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: liuxiang.277@bytedance.com,
	akpm@linux-foundation.org
Cc: ridong.chen@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	david@kernel.org,
	ljs@kernel.org,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	lianux.mm@gmail.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Date: Wed, 30 Dec 2026 11:16:07 +0800
Message-ID: <20261230031607.3230862-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229131615.559130-1-matthias.goergens@gmail.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org> <20261229070153.2580621-1-liuxiang.277@bytedance.com> <20261229131615.559130-1-matthias.goergens@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 27DE640007
X-Stat-Signature: fb566safc9r4iza6jq5cnj3or4msjs1p
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798600576-551468
X-HE-Meta: U2FsdGVkX18hv1V0Q/ieTkoYmcJa1knspdhu0onVi75an5Bz+a+w4iLQSHstqPGn6EceqfWz4xRfqxac3Kp8xTCcA9kOYGBCkjvv7qz3T4ua3jIX5N18W7cR2vx+RQOcYtqA7EZXdrL4pDLj9IA7fqWZxp0yF5x4EKYJZInc7XoIoHGDf9wl2Izix8Kz2usK4M6e25SsIjYc0QmS1+p91xgdHcEZFjhntkWHjnI+Mlty/69YRdNxS6DBN9ctRs+kMjhp9xVJqwZiZdVligijYF90BqJeeJniVqe8p/HdcSPNM4rkNbikHYEHH0oLyuVgF2fS71cM4eikbyWF2Pa5OV861Sq4aLhsCCBDIeV/CyYRHEUwM0bm8giaGfGntIYDvirV8d1RLdlS8Lf8lIoLVgQ1fNhKEkVrCIAJIdSPHlPakrgpKvMT1zReFmxkuaEOgKlyBhcGA4Xg18Ksoodmw3tuJlMQ8jbdUb9W7nonxRcP5Dyr5kk9V4P2OYNULTzcYa41NOjeeX+SdVetED/dMMKKutSOmVL66FkFJa7GJkVZpmocrFv4il4nZwGKJEDnTJOURiQPHYsao9ipW/tDl6Wq5256aEJ5lQ2kvFMZqlup5cSC7QmkuGXy1QqLCkHCvxL4SewlehfGuIOLAtQLOPYyzs17w/IHgS4jvAVkuRNnw6jA5D3WxRD3j6RznbuH4fr5J9EwHwwZO8yRVg30lOTy0jRAp4yhkU4pRK5pKFqpvXRUddb7pqIzbe3XOk7QSra407Ut6MBUj/mGP2qjCtTKaulXe0tUsuXK2k9nsqCriFdhwfwtzj/izsBhJQYnX4xUa++hmN3t4+EwV57uLHG57jmvnCA34phPCsP6v+P35bNp3cg4kbi580sAtSHaQqHYcBZ4NnpAoknghZLkF07bPt1SPCh/+yblihGFr8ARtkPDws82GN2ZNwbT2c3SHtOzP/uq1CwitmtOIhI
 n/OrlsPa
 DzA8czV+nm1kk5GxzZ4qWcNo8kbqNdIl7rw7+WF1OwCmgvt/vSi/40qaF0mcNxLO8h7oAJozmYD3gqM9c8EakjHFTT/qppO92rTTU7ZHilIOPVdzRxEPK5i/0oc1LAWcgHccZhnrBnhhtfNDRcs6LsBwB4ic4yYt6I04jFEIC8oY14agI125YgCL9FrdaUJVtDAnzzFuZtuLy0AbWUE9iJwkQxQYMi9yIIs/3S/wDr4CytqBT7UVwPzOqz5AsaW9yv6e1gzShmE3BQmrpxvVkJDu88atairpPf+25kP2e89iESB+pQ8sHLWUb6SeOGesUwUEuetI+J+urWOLQab5pmfoYTguUWTPtkbT3k8yvYVY2LK0inc8MFhqCHXAhY6Nj6HkTJS3njOLOnyo27OZz4SEIPIzsVtK7V2zgvtko5MRPnBSEj6G8tsE2v5P34lUfISWQ8KvqA67h47gkfkHH+8phQdz/KwcCTv8hf+dZsZP1ycBVFg2512dOxV5XoAhLb5pWxfgyoeUWPezYrmFtE92WJAqNzrsKtXBlx1j6RMu+XZtTdZSbdrH0aHr36ETRsrj8lLB/ZHUQoDZRTa/snp5+4OaIWX05noDvX+c1qdU03n4c2V31j1dKf9HT5ASrMxjv1JFPj9VeNdnG16eE+AiNmyATbG/UPUjD4eC/+58I4KF0DQW59ZOlkw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiang, hi Andrew,

On Tue, 29 Dec 2026, Matthias Goergens wrote:
> With 4 vCPUs on one host CPU and 100 ms time slices, 26 of 400
> KVM guests panicked, and 0 of 400 with the same check as in your patch.

I've now run your patch itself under KVM, on mainline 19ccdec18fd3. Two
variants of the slow disk reproducer, one for the whole VM and one in a cgroup,
ran out of memory in 40 of 40 guests without your patch, and in 0 of 40 with
it. I still think it's the right fix.

It doesn't stop all panics with the mapped file, though. In newer, shorter runs
of that load, 2 of 100 guests panicked with your patch, and 2 of 100 without.
The two with it came later, after 8 and 12 s, and almost all file pages were
still mapped. I think that's a different problem, the one that patch 1 of my
series is for ("mm/vmscan: wait for a contended rmap lock before giving up on
reclaim"): if the vCPU that holds the file's i_mmap_rwsem gets preempted,
reclaim can't unmap any page of that file. I could reproduce that in emulated
guests with your check, but only with a long artificial sleep under the lock.
So I haven't shown that it's what happened in these two.

Reading a file larger than RAM wasn't measurably slower with your patch: 1.01
times the CPU time (95% confidence interval 0.99-1.03) in 300 shuffled pairs.
But that load hardly ever reaches the changed code. My swap-out test can't say
anything about the cost, because even reverting 664208a30604 made no difference
there.

Matthias

