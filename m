Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F516606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 13:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nseupd5S
Received: by kanga.kvack.org (Postfix)
	id 96CD56B05B6; Fri,  1 Jan 2027 08:31:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 944AB6B05B7; Fri,  1 Jan 2027 08:31:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85A0F6B05B8; Fri,  1 Jan 2027 08:31:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 655156B05B6
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 08:31:41 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AC895C047F
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:31:40 +0000 (UTC)
X-FDA: 85607994360.23.395EE32
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf09.hostedemail.com (Postfix) with ESMTP id C406C140012
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:31:38 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nseupd5S;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of vineet789thakran@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=vineet789thakran@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798810298;
	b=Y9hp6xDTTQF3MQZS4kuBcSs7vXT8d8kC5T7TaxjjTYAsyxxMYZqq26YR6CfJ01QYaMP5+Y
	7qliwYU5al87TkZl+Rd3I7w3WuQVu1i44T5NwasYz8nH24E1l+m8wj1QpF6ohdOqlOYg6z
	iDFW25XTIPANwRLPg4EUQ8CGAUERYvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798810298;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jgh6lhYVjdeagYC0uNcT4uhKpWwYrwpM7gSP/UDdW+A=;
	b=hJBcFT1gE7mA0eKeaHro81iF8gbBnUKv3K5TylfJ0E1+xKQn8eNAZApUAA2TyS3Dw0w6dA
	qnMQmreMf/5eGuL90jOB4KRG7+G2azPBxPYqrMXF5kglkMAQ+1k8kT/a4RIkyre/4kr+dC
	096RX0yQJz3TLmbMQL8C41o2K7n7Fk4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nseupd5S;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of vineet789thakran@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=vineet789thakran@gmail.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7309e15a4so70669965ad.3
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 05:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810297; x=1799415097; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jgh6lhYVjdeagYC0uNcT4uhKpWwYrwpM7gSP/UDdW+A=;
        b=nseupd5SZ4ffrJUzBeEPQXeBQNfeMQz5GcaDTmJqNQDm52g1vWEaerDm2cWNV3aqmI
         lWfR0Fmy5oU5khiEU5HtjZc7j+/KPrz5+r6W1c8mhQ1oVsxqq/Tt1AiZCoiYNLaPHEw8
         XZHCYMpOjF1GavSUC+x9esRc8+vDqz9B0Y1tYkyceV4VInXhUjhWjGolwvsayZ+YY5+Q
         fXVCXzfmA0SKqVCGQitfITkDnMSTDkMWBwprAA1+qX9lFO4sSC4BZjrVabxgY4qw0E8C
         6b1V0cowZXeZ8c/GRB0vALax+nkvKQFN2mX/kOhZBuknjJ4bKjhMVZ1/ZV1bY1TfvUWB
         9S6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810297; x=1799415097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jgh6lhYVjdeagYC0uNcT4uhKpWwYrwpM7gSP/UDdW+A=;
        b=lb8YkKrtgM97rsFTsz9py1ZNhjTZNQ3gM/TvviBePYnpDzIbAQaPSRoKXvrlj9jUpn
         52H5SIclQ+uq2hAoCeECy2a4kpgnfcGhwrAkhQnAQblAmal3ktkI0inQwKnTo/DgLY61
         JOREFpbSlkIne3g09xXl7L4FqaqY4nNVhSFDb6joqXL1VLdSDEVEU5IXLWKVxg2ZN8/4
         77GKd3PgUQDVc2ys4mON9iNKLW9uYeQ6qLUz7O4LPBE6p56bVMD7MvlgRK731LU3/NtP
         yBUEcMhdd/vZNt+k+YrQDccXK+LbBtlWqdXaOgoTb+qE2hyZWQPdy/Ifal9t3hnQXuwY
         vTvQ==
X-Forwarded-Encrypted: i=1; AL+hErHB0Clpg5HnWyTVecJhOioGVnwmLdf9rVoTt6GZwrSvcFDTC7I8D7caYq1tVRw5ARHFV6XlIYVi+A==@kvack.org
X-Gm-Message-State: AB4q+uHRJtuZVsRq3jkvFJHxBEphTsQ+SSaQsAzO26OIPyq2rN1r2bic
	R7UjzLzyX4gjox9Tp00pyhEjqQtkSrdp2kgBO3ibl7mi5z5ZigeURPsS
X-Gm-Gg: AZFdTZenArTjUFTsi9/XWJ7s/XPU5yO4QMHgPnORbVys1qbuOMba4ioN+m5jN6Yj3kQ
	/MYINWnKDMwXryzvpbKFPIpxSR4+Q+SVJe8eTOmZz9Mh+nwPMQdjJQ97h9ww55K4vrTqulPtbwv
	1CKt4TIq1b8aSkcMcX8CU6j4ilzvNabyANnPPHtj+sKqac2GOyP6UZWw45rkuJsaQeu1UuBcWAj
	mYfpVOHjYHi8A4z4zJeZShbh2KJQIhKsgKzNeKj7QuMOwTN2HKVrbq0tSGwhXjfPFHZ/DkQdbee
	8zmRC2TEsCUxytFTYq4ar7BAGtEWiDVoma20WICME+hB/10hE1BxgQ2jOmKd5c9CaSD5NcchhmM
	9SQHlaMcbPVMz07A3UuXNZdwjd1h6hlj8FnD+m8onYylAPxZPaFbr/1l6xftsleOIYuxHmDwZuM
	VgcZSytgAcBiTZ39valmK5JnibIlLZex6VgoAMHA+ZMQI2bI5We7eXp8MGa3vr3xlDhEUfQiFxq
	1YTAQeVI0q5XLGLfchfDZBCTi2hCn84FzmuxjZF1ZbjFYsqZbFZQJTl7SiwZW0GbXbqiMoHPYBu
	zWNFxVIrh3Y4LBoBV72ZiMBa6CGAi55ztTDSfKUqogmgdm0LlLICntYfDAgj
X-Received: by 2002:a17:903:1a6f:b0:2f7:159e:1b95 with SMTP id d9443c01a7336-2f77233b3fdmr308422355ad.26.1798810297433;
        Fri, 01 Jan 2027 05:31:37 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm130939995ad.4.2027.01.01.05.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:37 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH 4/5] mm: kmemleak: stop the scan thread with scan_mutex held
Date: Fri,  1 Jan 2027 13:31:31 +0000
Message-ID: <20270101133131.749660-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222161059.2390225-5-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com> <20261222161059.2390225-5-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C406C140012
X-Stat-Signature: 4untwwugs3b9y1ssr4hk9ochrgb95e39
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798810298-943953
X-HE-Meta: U2FsdGVkX18GEThS27K1aXIjr5MZAbq2nkAKVFGOmOz5wWWTQYlG3Q+UV9MokbUKZY6wGlbvi3jidUYq4KJ2e8g0E24VLtt4LdYfsd3cZrhRd456GiMRyOwGVpq/IcB47ZPRsrUJRGaB3mz0uSEtoz1kwkPznqD1LLje6lwCPMMHhS0bFXfhG7sEna7gw1UTjRaPWTJFHWi6uERaGy7TPGKytixLa2f5OrQhxjRvJfQu/iB6dpEaF3K1yhc01Dnkn5QzA5Cxm/jB8pDlFMC3PiIHtEKCIwxHv6jSzfwCZfKqWSpapClifwLNedpUyxZsnDm4u2uyIETcAd6F27oytO4r9gnqHmhpgSsACxW5bolo7EAzobSRp7mAFKQa/D422pT9srGMwp5nVlCYQKWqAxaVPTFE4TLwa5BNPuTqt0qGHruJtOwJN7/8BXUVAzwqAYktq+fKCORGIJUng5YZSkwJt2ayaojYJ112I+E1lApQ1JKgDyVjN4rTc4BY96aU0e1PtY8uZajLucNJXf68dBBTF9oU78vvBt2+mhKVTJVP/laI4L6EwRwsqzcu88zVuI+Rp9EPbRha7KnIg9IWHnUJChHhN6cITqSPnS93iy8MO5RCK0bY3jwVRRERh+X6KCcmMSPAqedA5h+2WzdSAJmpx+gBRbNN42sPa2EpuPbZaSy/uFpfzq+RT08gBfFtOPgI+zaI47W5KSVjb8O3XBnjCCdCPDfIRFF3g0uGlyIxscW2QGvL+Y7AElvtm15YDhZo9KiBZpPdHhcMbJdNx/cLuoN/c79n2M2TJFo1ah+6FyRmRi//uBXoJmAEi/r1Sgv8ukvzR5gvvC3o/csbNG4ni1WpANwfmqfHtoIW1DSJ5bTDzKKtLzArLT3FnBMfBAu9BLQsA+azH2/vuoWL39GNwi6jXKt56CwLbVtaOV/S1GEZitCgUmxBVOddGNx88fxaKhYNU8sEzklvFKB
 uK2yleVG
 YSnrRBU/kstasVWz0Hzojn1CTcE3ItM+eRKwNtjq83+OKnCE6L2gVUMfzWPQhLcmTe6rotp9VfGm1Shl6rMZ1OKESRsgz2CKq5AXK95N7Yj1TvgiiG9JcJEXiAHTaacLC4+rjRPgHXC9gZA33bIiv2ujrNSUNUVDh5Vdn3Ce2w8dQfH/1o9FQeWqAqL0/dOndN2lLgV9NWtDsGi9Y5qJwXX97kKeGBALoyKfUs0+NJcpbd0m3agxts0ZyJLt7oZn/xmUN4/hnjPQc1mVTr5rr/bC+BvRGooN85kkB0KAb36F7mCcPDpygKUTg2zW0zlYH1OgHne9twy5MG/bklXZ8ZQhPbK3SMnI4cjZrTxrphu6Jo2Np3KDiM/9F/kG+LOWmvfMym1PAB+uw+6XEcQwgTHEdF4wziho9LmPfrflp3Y7r+4UYZtkXdA13EMp4qcZnYKAG6avU+U0+VJWvrIGC36b4zY5RtPVFLAsen6Q2qZ5/pfD/qieH+2eMh2R4jZ9jAl8HsRXbfnhpjieGAJD8eL9XATmNPap6Orm6neDOFInVlODY36lo1G2hnfNTRqvWR3uCVcjFAazOkLvZkyLmzYevYNRM981BpW7VxrAijKo4bVvExudVlf6F3nq5TxZ1P5Qa0Y2kKhR+TjEE7nyoSpXk/iOKAd5LvJ8kALBSavZ5xtIj/JHEqNycZACjc29O26QxRGcIJVmx0p0YxuhWJmDdCo8HU4K+4pz/QIZAfrM1i1M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 04:10:55PM +0000, Catalin Marinas wrote:
> A "scan=on" or
> "scan=N" write that passed its kmemleak_enabled check before the disable
> can also start a new thread after the old one has been stopped

Reproduced this case and confirmed the fix. Tested on arm64 QEMU with
KASAN_SW_TAGS and lockdep, on the mm-new commits, before (216bb802c3d7)
and after (902e31654).

The window is narrow, so both kernels had two test-only msleep(5000)
calls: before start_scan_thread() in the "scan=on" branch, and after
kthread_stop() in stop_scan_thread(). A module then registers one object twice with
kmemleak_alloc(), so that kmemleak disables itself from outside
scan_mutex:

  before  a new scan thread starts after "detector disabled" and stays
  after   no scan thread left

"echo off" with concurrent readers and writers gave no splats or lockdep
reports.

"echo off" alone does not reach this case, as the writer checks
kmemleak_enabled under scan_mutex. It needs a disable from an error
path.

Not covered: the double kthread_stop() case and kmemleak_late_init().

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet

