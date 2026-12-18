Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11CBA606A33F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ht2cAeA4
Received: by kanga.kvack.org (Postfix)
	id E95556B05EC; Fri, 18 Dec 2026 12:53:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6C616B05ED; Fri, 18 Dec 2026 12:53:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAA776B05EE; Fri, 18 Dec 2026 12:53:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BA6C96B05EC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:53:20 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 48D32A864E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:53:20 +0000 (UTC)
X-FDA: 85557850560.16.FA5D824
Received: from mail-pi2-f4.google.com (mail-pi2-f4.google.com [74.125.227.196])
	by imf17.hostedemail.com (Postfix) with ESMTP id 49D5840018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:53:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ht2cAeA4;
	spf=pass (imf17.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.196 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797616398;
	b=MEvWubokAtKIKL+N++12qdzXNg99bVruqj6uFeLKjcSn6nOFc9YJ5Ei5TNi9fRYx3I1040
	xOgzWblIdqymOmBJynnC/W+Et6LruWjQRS55cOlN6nI0Tnwsnvp9OZjOHgg7l7HlYblBM5
	SEZMH8gJ3hU+aYVN+1ZQP9qwRLVIzaM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
	b=fuwiR0CraEO0GycL3roB34GeD1JDWu+zKf9zW04f+UVh+vWE/6TaHQbcN+kuPjKu/MJlbQ
	o6HYT3UTr9gFs02jJxHdBR/J2ChXAESljtRzuRdmmBfGY4IDZJwVZnJzM41k0TISzg6tx2
	2FUztu1u4Zi4zWAZSFfU1b8GdYiDvb4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ht2cAeA4;
	spf=pass (imf17.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.196 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pi2-f4.google.com with SMTP id 41be03b00d2f7-ce3344567d6so1079733a12.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797616397; x=1798221197; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
        b=ht2cAeA4y0gU6ZG2Pu/5xLdSlwZnn7PvlA8qw1vt+2WIhKtcmHmQFkdVn+Kw19+h8r
         IfoTL7b0ILjb9olKqx7aZMXVkVwLWMgXbVh9IddmSvynzSAj/oqHh3suubHYd0SVmGek
         CGTZoxu8dSwCfonYCkXcg0er0F/Rtegago6FyP0ZaCGap7omViJPS9j+HHytAldQwNQc
         FIZRddmpvsf1a40oU2K9GbIHnozOPYPL66N/kupsogzL9CQ2pzaEsZmcU4S3Q1vqeCtA
         PH3zGYk2I3A3438EJWmRgjAgzDDpaRtH0Pde4VcSYLaLPM2JNRLyJOCJ0Pse1YJ6ntps
         UPRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616397; x=1798221197;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
        b=gz8t14FHKMAheRUSlZJPbPZa0pGgAMXAx6XVTgjRSs8WiChcKswWC6DhaIBw1gbO9c
         9uWj08QBHfPhAoO6MMLDmPxzM2Fqxvu5UsvEnM4x2sFdUWPMfeBWZJRjq+/pVLIT7Enq
         cl7Mnd3aWx6icRLnzalOLX+0oN+UWBtf+YhsO0sqoJ4Ya+R2lB/vxivdzHDuPf640Ggi
         ErJfGIX4q2FjrScE9Ey1sXrKxNjSO1Mhj87Lr2ppJsqJ2stRK+5yrfEkKmcp6GsbO+yU
         +mbqyK9fck9mzXKc5+7oElQ5HM2gy0OE1iZ/ppZh6yAAbGXmM7c3Vum1WHXz+cyypuKn
         JCXw==
X-Forwarded-Encrypted: i=1; AL+hErGPY0AY7MsVvN+HVnPCpMaRigFPvNlGITWisvVxxxIhuDkSYPO4ZwEnS2mmzIfty79r5QElU9BLbA==@kvack.org
X-Gm-Message-State: AB4q+uFujojQpR4ijzObQAgE7d2lnswu7xUIbuJdonuSVOd8tlrozNqs
	VHIox3GfxIeET/PDURgat7SZl4kX4s4JN2/EkrD/eM1R+8XMnaiRjY2L
X-Gm-Gg: AZFdTZfW6SJ93M5HhShnxqrtEk83P6jsNdlbyvGfxMi4wsfVi6Qjmu88qUI92G049v6
	cdhQAu4921Eyd0Eu794RD0pcyzSIsDdZJ+2xCDU+NgOmuTaKJwK5/HH6+o8H82fVCAFy6L/Yvjc
	q3BUrpVUsupbA0tdl8gWXVr/c9St5LuDilRMQEnLhxOGIOsRvWZp42OCeff1MtOVKUgkcBU0j97
	NSPrMneL3tJYp6EN7RXYRhRaJJlrIE9se1bSIDY6Ba+H9oQYFP6daiIlab4KlGzB3nA9Rlj6Zzs
	EvyG0WovRzwEiZEf1f6/dUbI1uebVLetFC//CGU0/jrTxQKCM/3yOJICRKJEwfWwSUnQD+dY/L0
	L1k/Z1TPBc+VF5AH753CuyZqikohJAa5hZP0HHaFnYb9NyOhkm2DVuVq3gcttNhbPc/mdMipiwG
	XnHtxibnk2hii3OLacy0Jv/ZhyzpOpGt49+VnyAXn5x+PZpfyNH9v4PrFkjfV7lKLVLxkXD1RYY
	R30g2wYgWJUdhWTzFvEqrJ/SPAJATcueFMLqmj1TVUtXpMlhOQ9SeiqNtQBXyrOKZcwFutNhZzD
	9ykE4M1X5gymBkUIFQAgInu63a17otErr4mmoVwQVQYtNl2ZH9/MrZp5uylCqf0v71gXfjPQ5gR
	ymiyTeU2Gdll4CXBVBRrJHzoPqG2zHtuZJVWz60wcssyNUPX/UODJdJ4rDlGtTrPbKuNJGviV8P
	FblEAMocyafbGsmF9DPrc1OdV0UluiDRiY/coMMQ==
X-Received: by 2002:a05:6a00:8c4:b0:8f0:6731:1975 with SMTP id d2e1a72fcca58-8f22c5729e6mr3152207b3a.14.1797616396309;
        Fri, 18 Dec 2026 09:53:16 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm11600259b3a.38.2026.12.18.09.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:53:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling
 memory tiering
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 04:51:16 +1100
Message-Id: <179761627632.1326392.17995499648514288394.b4-reply@b4>
To: samera liu <liusamera@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
 SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
In-Reply-To: <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org>
 <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 49D5840018
X-Rspam-User:
X-Stat-Signature: uojso8dx3zdon7fw6n6c93sg4p49p5ao
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797616398-759790
X-HE-Meta: U2FsdGVkX1+ROzx6Rx0bP9zjHoLOzA9Opnj9keHr9FaaKACO5E2M7q9yEUuLDGEzHBU9ozHbCgaCNcmLIkDrktol1kf2VIgo9JxXxMZBNLmt0jsu/Wb7UHkDNQRJ+3J8K8IPDBGo4CUWy5lyl+SukzEQfJ7dvEKaiNBp3jIK+kwFvsl9mjNRJtFndHdCcTxfsre8LliY7mR21NAveVaGDjHOjSakaJiKGVrj0QBwUiNXm7t+6kAPCzgR4Ploy+8XDmlR3Fxk+gTSyVtMDibecASRFWOO1XmG5zJQ5hFcor9aHYmyB8ldYvD5SZe7UHc67JFbdfABpxgupqhjR05e2I84YB0AA13CVQx2uF3IMlMZ5WzkT9oR2XrAJArvF1vnsLuZsdrk0xA4EtfE90/ZsT3EI27R2HFH3NQiwLDCOcbt4/zQBDPn2xhoKPROb/eMaQxHZ7aI6Fk98HL4JYY7Iz5V+SkooTGzh8OuQf/3e3WTPsYTPVD9V66p/S32SZL/pxJV8U/SzjsSq7N47yR5RSsAGsWWtHV4y1fV/hghFVvJbUpw85jcVjRgyC4W+RFqcY1jtv00WhNfLvI0d+1eMqPz4TD44jb2aGXggJllzlQHUOX0sVFmS+dx8nY+ughnpOe0B9lycGCyPYjJWsbQLnxcf2etOEav/ePYf0zBPXwl+g5m+bnZp6tlYBYaNn6mBFa1LH1Db4CFpgtqNlpMQ03ZIIJw4whGI2Ue14Jt3z3AhjP6IkqmFlqoRvwrscS7FXIIT/IydoEe4cE2MzXuHe+R1EZA5fPbFEE7lR3Kv0lQD8/xVy/YSsmXo0B6XUMgocyjJ2ZDoe82DfrnIFkFdeumovtXub3Jg5g3Z0WFy/LE4M6EqbOXRujaw0mE1jDJBM0Bu72ikr0PGUf3HNkjgcHqfkltLx6FMrNy3vrHy5v20ahHyfMIBZ+lh3/LHb51ZWHBySrjad7PJwSUTof
 g/KmHzA1
 2/CgsZJ4Si0igU3lgDR1hSgjwdFd8okHCqJUgCTZOMaR+xzBYn8K7VzG4OxLK9jVF/KhsFh35w2oCfeXWfLXvZ3+c/DfKRCobk2r6NupFVoqzlspJG9bcTmUjsU4cwDo28SFrGAkqNhu7+UeujTv0MTqVRNhB6A/v+6yARNZy9GErYIVK3wDUY4YPRkKcWU4SeFl2bA6KSKN5QWY2vmjSxcEMKmIQlyCJE5IwoQ2HtTXxql+iMZL4YU8xpuDK+/cAT/3PYpLBT07iYGj5gVMaTCmQmPVMlwisoqts0du5gRchqntpyzmCIB9a/RnLZaHiNuRZ6dkKFGm95378t6C6i8UdMtDWgV8GpBMeZdZ/EGMOtqUIuZVVcjxbXZdl6b1LEgky5pcL9A7WVaglOPOMDiUFtk9fmicPz22CmGZeHGv032zLm0ZmZ3zusWH+it0DQMlsjOVZNMqt6Ql4K4HaDl8USHNl2aRJKVBOfrwokSD459BKyk3jGKncdUSZoHJiSlFLYgT1BPUhTIs/WNq9G8aYzwFx9bS9XzdfgpuYmTRouVay13N6c5DdnsQY1COaQogE4Xc2ZZYGHhWzqe5H/UuylF5r+2T8A7/l8DPgS2t2PQ2yMym7YsdX5j4ckiZIqc8Kyt59/NYLvVvL2SiJKQ57FM9UYp/2XJjJ3J32/TTjfoHYD/7zbQFmUrpbvL0DenuecSKzIk5d//Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Samera,

On Thu, 17 Dec 2026 19:22:59 +0800 samera liu wrote:

> I'll try to reproduce this using
> move_pages() on an unmodified upstream kernel and report back with the
> results.

I had a quick look with AI assistance and it reproduces on mainline
(b83b037f934e) in QEMU with a CPU-less slow-tier node: numa_balancing=3
until the slow-tier pages are scanned, switch to 1, move_pages() them to
DRAM, then read them.

  Oops: general protection fault, probably for non-canonical address 0xccccccccccccd2c4
  RIP: 0010:task_numa_fault+0x7f8/0xfb0

Your analysis holds here, task_numa_fault() only checks cpupid_valid() for
slow-tier nodes, so the stale access time gets used as a cpupid on DRAM.

BTW the first access after the move needs to be a read, for a write goes
through wp_page_reuse(), which resets the cpupid first.

Checking cpupid_valid() for top-tier nodes too fixes it here. Happy to
send a patch if you haven't started on one :)

Thanks,
Aveline Noir

