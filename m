Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04FD6606A690
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 03:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iRHW1QL3
Received: by kanga.kvack.org (Postfix)
	id 1226E6B00EF; Mon, 28 Dec 2026 22:36:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AD886B05B0; Mon, 28 Dec 2026 22:36:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB7926B05B2; Mon, 28 Dec 2026 22:36:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 857F96B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:36:44 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 03438C086B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:36:43 +0000 (UTC)
X-FDA: 85595608728.14.A8A86D2
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf23.hostedemail.com (Postfix) with ESMTP id 20E63140014
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:36:42 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iRHW1QL3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of pdaejun@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=pdaejun@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798515402;
	b=p3WkbPljWILDkL2O0krQ6BNIsFQ3bXuKGI78tl2HXtJNwSjDgZvjTv8L5madTif/PGfur2
	qYvXrJXYmc9gI6ubJJGFYyO0Mb+dy9UoRrHyRQ8pa5oPXgnhx0vy52ttinHX98gWqwSZeL
	AjqSIwLbt1scllY0SsPMR90hvhWWDVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798515402;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
	b=kH7pQr08h24VBY2wWjjbwDFohstXGf6Zdua1SHsn5meD0UFWdALlvcBb0Ctav/9KZENrV0
	QnU8rFX36MNnkwrgFhuWPQIBxQkgxyzk4yNq9f7qj5gl77T4EHfHJFu6BrFvVwpRnXyeBc
	3rqhD4VI2ntIWBBH90lJQWfUz9XS0Xw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iRHW1QL3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of pdaejun@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=pdaejun@gmail.com
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so3211337a12.1
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798515401; x=1799120201; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
        b=iRHW1QL3+lrIIqKATvGKL3iZutWJBWORNyw71+MJbyU0Lr8FM/40isXt27Box/5IoI
         QmrzwW/z5fA92tKd8BGaIC0KiOg9ZKBDOChW07Fltl3AacB4TEyIeS+KwgGsN+ikfDn4
         Ezh1QDvtAfFfmTSbCrlCqg+x3+NISoZe0QfBuLIRziLr94mbtO2Lwg62U+I7z0IEPFae
         65KMYT2xrUb7pd6cDBxIBZFwA4qOqJFDRORABo5G+frVe9H24QFHQ5SDfdNDDT8kLU3b
         3nh8a/tKtON8ZA4zEQ66LKY3UDItpptvu7VkzmOwVr8XDxPebwVQJWlj+ei1Z6p137zp
         YIvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515401; x=1799120201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
        b=n6X+pbz4h//YP1a3ok7VndvSqN4QmLhyvtYzox1MJ88It1qyK4E8bIHENZ4EWY6xlD
         vELO13SmxvPf8hocOvhTBPo830jAHiNkeCuWKYDl66DK/NjUhiRk+2wtZCMAto53cdKV
         cQ9ZOdoPATXJgGK8/wGtI34hdkYZaIpPnpc2gc5CEzJcyVHBQ2tvhSLd23bx3ippxW32
         VZRXd+EdOajsRSextsQ9GWxMz4505JJ1yyVBr0CQd3HivshXaHj/VwlfvfWvsX7sjHT+
         j9MUqjmOOajTRHGCeikyeDKgGtWk+1erXGgS/o/vPi+bG7lwonZHkW7bfsHzjDX0U99N
         xEQg==
X-Forwarded-Encrypted: i=1; AL+hErHQU8sP37PPJZX5xrro3pzeI//6PsPOsxY7PJwHDsG/uODMYXN+z8MTonIXMDwPS7RObf4x/quHvA==@kvack.org
X-Gm-Message-State: AB4q+uEIcm18X+oZG6Dx+4VIGjB9qghYwJWdjUo0da1TipIyHlowHUIe
	7CwqmVusLvjfI7LSAtD+WZFpQ7LdM8iyyzIUhAKZUNuptNnHIC0kOByz
X-Gm-Gg: AZFdTZftJHlPNajCUF9w6A3d/FZ6dG0+m2+uI+PPFobZYH5T9hOWYTKFvLPW1Yq1kVn
	79djAb+yKO8EtCstNHxGLK1LVq05JJMoK2CHEQBnAGqiMzbFTBna4hPlTTjX0Bf0NzjlTIXvzO/
	DzcFtJ4WFtC1sX7CDfLC8FIxqQgDGpb5V7J4zPZYSJqU1M6hbjHEFwO4vJsaUoHxQg5kVBm6QNM
	GyqUsC1U1WJT/679dYrODJeXiPlgEFEC/WOwUAPJUh2bymkw+kIVyrvjvjjPBn8UR+ww+lCtiUK
	5kZn7IzU9+a2VcYMicbpncGGVEGAIulxj4s/fii/bvZ7JYxjer0sJ+9ISB2E5QwoQniWhypNHrf
	MR459644ulRqXkzxpy3bYWoxuOYBN5n8/rvD8oBXP6qjmCbb920uE8+Dwt/QIk+mbjOAIMJijtq
	FPzMHCVRST9W0Xu8xdrQjh61YKZOHEL/YQsxYLyWzh2nn9qNjF9wwtq6RCQMhApGrrWwkrZs0Ox
	cJVDTLWFH9mXOnwVxHWEcyasbNW9KfaAY1Y3rraayWVdcHl4yUxS3U6aKNndjb27RTbr3FO2GoC
	9oFrDhmpqwe6vx2oDqxnq2gfe/J1fljT7QFzdSkcy4EfPpqrh7MNvHqxMvWoOWk=
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr14123230a91.51.1798515400629;
        Mon, 28 Dec 2026 19:36:40 -0800 (PST)
Received: from DaejunLaptop.localdomain ([112.150.6.156])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm1312751a91.7.2026.12.28.19.36.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:36:40 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: daejun7.park@samsung.com,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Tejun Heo <tj@kernel.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Joanne Koong <joannelkoong@gmail.com>,
	=?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
	Hao Jia <jiahao.kernel@gmail.com>,
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after writeback
Date: Tue, 29 Dec 2026 12:36:33 +0900
Message-ID: <20261229033633.1515190-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com> <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com> <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: dtbqpb3356uxfx5gb7r5yc9et896oaaw
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 20E63140014
X-Rspamd-Server: rspam07
X-HE-Tag: 1798515402-606908
X-HE-Meta: U2FsdGVkX19Df+/jxtPgFh70JYuNIsnA2A93yIi1w6wVivQOmr/X2qXOwDRTeXYTkPaPMLMTatp950GcVK81qC31pETsAW8ipUstRjrKFychLHaC+Ljj9Ds5bqIjoQdKrfyvqFsTqnsgdEPn2bhYVzHIHcL7UCHjLLrigFIHS456yIBBO0FMehKOJiPYlI5pSie5HEToiRuzKyGx5fflDeQ/zAnngcwiAU9IVe0G+PzjOxyvMfmR9gMXclFlIDdZfu5C/hRu8x8bfIWXRGEwenFjpgpO/l1iwrdAu/VhW729ozUBMme4zRG/q0bu2pYRCRwPQu7oia4EV/BRSsYkEojQ+Tgwxsdp2SEOqtthUfxABBX1X69tjmodq6tRHku11JvrEEOGE2+uU5BYZr8Kfh/9tMEBPSM/Je6PVX6MQBVykz50VVW5sWluS+GRourcFDnGhbQ5giuaswGjCzXZRxW60WiVJ1iD51dGEnGrs2REfXtuoLyA/kGd9hrC/awW8Jko40l295hmly++riUTt7DMI7Re36hExYyi1YyUv55mvYnhhxW5LIyddzbLYfFdiuTyqU3MpFQxLCazmOJ6GzoLDVKtmCJNSUio1d06sv4WG6Pia907P76tscj1vHARfnoMo7q54yp63AS3wElOzJdDvdbaDo9mMIDkGjv6ImVMc3TBo7/YwVlqoh2crhhOlCPXM8wwaYd7MoxB1xb9p5vIXRyWe7p5NYT5oH6bCMJmyKofEylqNw5CSMhKxz4VjOgo3CgCtes1R32owy9KHa7MHBc7D9lzKSB7KZwFj2Z06fb7bdL22N0YP7dXmHUVmbY3ZN8JtyHMhnZODX7D/Wu37IZqVKy+D2Zi1i0Kd5v0gIDFcKYg71obDwZia+GiJ3IPzdkys+XOyWi3dLlAnO5hHpVoy6X4F4x/PFOueYjflct6l01XlSfqpNYCnBB4LNgCPZEOTB5rU2lNAzP
 5Qvawmmq
 vaQ92wb2kw4zjjLz0XMwGkp7LKIK3hQjVH3iWdOR0LuE+dRZqQqmv6FsQwbmXNqtOWin3vjkROvN2wg8Pplc6tvVDrzd+XytaGDExL53vcpmJ2yhlEWD1XCmub5SkzkC8JaESTwBb1vO4IBY3cKXEujM/RHCJP94raXoodqg3C0K1NR2Crxz7n3gYwQMmVDRoyDOE5Ri7mOU0+sQhVI40jGGG925RGKpah2N7vlF+puM/de2weKdIFhDWZcVbDLdcTe8PdLoOi7SUqvfO7GHCN5gRcE8J7SWDtlXqff3IWcdauwf/tBDSfRs1G1KHCK+wQqn8NKE7y/P7UqNn+gNz2mSdlAuXzn4U/aNFesP3AUrS+h0kDkb01vPAd0xfitkKkAaHOsILCa7JBQdndNiyTWbGYGiqQitIApm138VFJrH8rQP4vpw/U0KvuvQHVCdSLsh+e7ZkMsANL3bxeU32njinhcfcvSrV/QYX4IcCZF3hpnwGjgUfCq2uNVSHd/Gs9mhSYGC6GuCuotiTrhJsIYpic3+yucrNKe/RlGoYCcM6wTJfw6YtPyACKE+zsT/WZSeujP3d0TgGCeMIgB57kP/Q8N5P/P5duB1nvev7ZwLfmPkpxTrPjtg95dp4IktZCkLrQQoNfZhC9LsdCXgYcPKtvCiVuxeLsi9Y6jaz/2OR5NkNygDKGG9Diw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:34:11AM -0800, Yosry Ahmed wrote:
> What if shrink_memcg() just returned the number of freed entries? We
> can compare that to the number of pages in the folio to that, and only
> proceed if shrink_memcg() >= nr_pages. This should be much cheaper
> than checking the limit again. WDYT?

Thanks, that is simpler. v2 will do that. It avoids the second flush,
and single pages behave as they do today.

I had measured the same rule on this base before v1. With a limit of 16M
and pages that all compress about the same, the peaks match v1: 17.1M
for 2M folios and 16.1M for 128K folios.

> It is possible that the written back pages were more compressible than
> the incoming folio, but that was also the case with order-0 folios
> before. We can revisit if large folios exacerbate that problem. We can
> also try to shrink more than what shrink_memcg() does by default, but
> that would add synchronous work to this path which I am also skeptical
> about. So let's just do the simple thing for now.

Large folios do make that worse, mainly at 128K. With one node, one call
writes back at most 32 entries, which is what a 128K folio adds. So
storing one never lowers the number of entries, and usage grows when the
new pages compress worse.

I swapped out 2G with a limit of 16M. The first 1G has 128 random bytes
per page, the second 1G is all random. Peak usage, where "entry count"
is your suggestion:

                 base   entry count      v1
  128K folios    379M          379M   16.1M
  64K folios     190M          189M   16.1M
  4K pages      16.0M         16.0M   16.0M

The 64K case comes back to the limit. The 128K case is still at 379M at
the end. Usage also stays high after the limit is lowered from 256M to
64M, even when all pages compress about the same. After another 1G of
reclaim with 128K folios it is still 256M, as on base, while v1 brings
it down to 64M.

These are single runs of synthetic tests. I will do the simple thing in
v2 as you suggest and mention both cases there.

Best regards,
Daejun

