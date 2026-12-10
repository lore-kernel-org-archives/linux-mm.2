Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DA7B606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nzly20Xl
Received: by kanga.kvack.org (Postfix)
	id 4D0426B0644; Wed,  9 Dec 2026 21:45:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4800C6B0645; Wed,  9 Dec 2026 21:45:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3701E6B0646; Wed,  9 Dec 2026 21:45:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 11AC36B0644
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:45:20 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AD9508060E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:45:19 +0000 (UTC)
X-FDA: 85526531958.30.ECC8BE1
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	by imf28.hostedemail.com (Postfix) with ESMTP id BA544C0005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:45:17 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nzly20Xl;
	spf=pass (imf28.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.187 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870718;
	b=JXSTmLnR+BtQOFs2y0hULcnn2utZRlBUOVLa/E3vr6TdD0EZeWZRvfk/IuIyj2A71d+Lh+
	3swFbO8parU/j/eaPMTqZ9Br8aZO7WrWg+QclNs+o9mZbkDPZrjkp7WBoRWvGDWFvbIHqI
	vyeeyPKFbuR3EumAlvzs/6M5fwckheI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870718;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WrdHzCFul+8nkqwq6P6ytvuIpfjNDFOsPN5zrLTYKpM=;
	b=nX15vs5E10gbsUpEdXp2dye1Wx1LjnrZNSDEmZbAM1MCpiH/yqkXb+4JFhixxz8/rp5nYG
	UoCRGLq2Z/8b2Lx6XpaUonfuIDvhHasxnMRMIzcLgtM+sFHfbXGmmdsqK3Q57mxoE4ZA5u
	kNOoTXlu2c7u8auLY8N0F9JJ9KQnW/M=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nzly20Xl;
	spf=pass (imf28.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.187 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=WrdHzCFul+8nkqwq6P6ytvuIpfjNDFOsPN5zrLTYKpM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870716; v=1; x=1797475516;
 b=nzly20Xl55p5zjD2Fx1i2nYJ7tbTkUaY2Sk8l33WNTm6LS/+zIwWxzLOYPn8rab3eQvDuhXw
 csRkESBlndioa6g0yM6G04aXMHoPFDLdSD3AOELlPw1C/j+RBRL3Zz1HJ/HuXF5D5cpoR3H/R5V
 AzNR71G/i+YKBdnGZzVrTqWU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f69b036b15901f32;
	Thu, 10 Dec 2026 02:45:15 +0000
X-Mizu-Trace-ID: f69b036b15901f32
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/4] selftests: cgroup: check the initial memory.current
 read in tcp_client()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210-for-selftests-cgroup-v1-3-b433dc24dcbe@kylinos.cn>
Date: Thu, 10 Dec 2026 10:44:55 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <A280CF54-1B80-4947-AC56-43A1A63B9BC0@linux.dev>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-3-b433dc24dcbe@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: 8ttupy1tdakmzhchzrmzt75djmsytaq8
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BA544C0005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796870717-73466
X-HE-Meta: U2FsdGVkX19gDKYiqzUOa/c1zGgW+kakJTJNRXXXAYPp33HP03rdQVAwPxAyScGa4GdliLFIPqwF2APUUH86CF20cgcobca8l2tdLw7u5zdrm4aFeTowgS4bfpZ6RfHzAqEb7a6TiLbsFLXYcTRAyBdwbCIzHs5h0c4Ne52lcF6DtsBgXdFwK1NbmxLWrIq7h0m0gHh9c7xB22Qo3zNl3HC7Qp88nl6ELgvKpxiicw2DpeqdZVyyycLVDXdfG8DLOlcaQVImZrqEUVG8YlS3vWQjmeDJIw4Gc274+jx0991Qz9ssbLQDHg4N9jsQ8F37d/TGcRW3S6KYwSilE3W8eLGXYLtgzjeOXdu+MzQPxGu0bfkAM0PK2tgiaufLRyRsumTYWRO0QZPyzmAECZ2ywvVuCGp30glkSW9Yyjw1n7m1iKBXUpkyIEG4t7yUh1+Lwy7gKFkI2ZaYPqdmzfaCjDPZu8hfDTepNRK5uxXtQs3KlqE4dmLE+vPllWR25oxkW76UlBUvONdWZrQfhdFUttcwXACazSPhZK72hH0c8E66IFSVVpJYiGEqyUyn4F3N1tiT3UT4KZ2W/p8ctE3SsPMbBSrhVYfVs5J+kkxcLgmBqJrmamqMV6nJqZwRhqXZFPHfhh64t7ltBQAtus3DrdCer8SI8CTNrx5QouZV4Lzby/Qn8aR59g9lUYAspkKs1WF3tuv+ShtCjQsbpJpOENl3FewmieS3pdwEIE4K06Y0WmWBj456jGVXGzokLxexb4VIRm+JRMaE7QR1qlCLpzc/qNh0WvLY2hzzBNRMb3RJILJLtwDTvlfRY4MivTxkSCzKjmuzodz4VmnLtK/NPnU6wNKQhUulgK5IroRknXZy21fFxmOzQhJG4jKxG9cMtmcqLnsFr+f5hr3gWIM+cjFDieqhnqqNiXGEZKPi7m9g1oCqlgh0LX9LVUGsN6ZNi50+h503iM6jC1Kgqzq
 Nv75ke3C
 UVJSBlawKv/oeIgeLIJ6oHpVemCWbwEOkZir6KA9+iPIrqXE70dL6n+WTlzUSnfZQ5tppPGkA0c7Mq44+fXPWTR6cE5Q1rJ34c6c0CyFEeipaSdRnVbkyg6t3NkcJ+3sK5V5SeFK/ocAV0G6ou1Ju27rX4+S9DHVGtNw77KnUkjjEys7dZyd2q8Wrk7LbvjsG2xqb/b82oPRlxpS2cvSegk8RYD1qXarUINdK7TK3uBU9WgkAxkpdK7g+MQ2WZNfUvbsMiGTMW5LsMROTXFfDIFt98j5OJ32gZ9zW7ttT7+ZSIAPsZd+P0tvR0p9f/jFUCsfJi5FjUAwI5yHGZpLMckejunOCLwHgCjAH1CBSjTG80Ygaa4Pm3A/wAPjQajdq0rywVH2iEeG/uo7D53SRZkg6km7dr3ldu/T7dx/Rvf+m+ERvkSCaoKRadcyE49x0FGy1fE2V0UmiUfWyfzPCBZ75KQCjZyKhKsoWMtq+MHZYk+b6ljwMkMgk2lf7WlTEi/yK8zsdN0/tZovzBYGMDkLn7PEnyPi7VCMY6rP1Eg0d2hA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 09:25, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> tcp_client() stores the result of cg_read_long(cgroup,
> "memory.current") in the local variable allocated without checking
> it. cg_read_long() returns -1 on a failed read, and that value is
> then used as the baseline in "current - allocated", which becomes
> current + 1 and shifts the socket accounting comparison by one byte.
>=20
> Bail out with KSFT_FAIL if the baseline could not be read.
>=20
> Fixes: 3360cd30a4c5 ("selftests: cgroup: fix unexpected failure on =
test_memcg_sock")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.=

