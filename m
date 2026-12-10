Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DADD7606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gIUkHOrc
Received: by kanga.kvack.org (Postfix)
	id E27786B0649; Wed,  9 Dec 2026 21:48:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD6A56B064B; Wed,  9 Dec 2026 21:48:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC6406B064C; Wed,  9 Dec 2026 21:48:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A710F6B0649
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:48:33 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 337ACA81AE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:48:33 +0000 (UTC)
X-FDA: 85526540106.18.95F988B
Received: from mta1.migadu.com (out-115.mta1.migadu.com [95.215.58.115])
	by imf07.hostedemail.com (Postfix) with ESMTP id 373F54000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:48:31 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gIUkHOrc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.115 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870911;
	b=r1vzic65J+iTp4hJ0V7oZoY+8XmhxC1nUARXmORdSxE4Dgc8TePDwBAWZ2Cjs6hZsWrioa
	/hqdNDfVtzCz7tgh0UeCWvOjSg7D2YaZqtBNN4wd5ZC68/zw2GSoIZfi762nkkrFai691V
	bcPxkr67bIV4Nx+/Y/yHv136zn6pPFQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870911;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I6QH/S8eFaexfTg+qcICQxAS6LdiqLYH/VUhm9DDe+E=;
	b=0enTHMFNJjzVLRfUPUOaJbYo7yaCVyMiuyAevFoxaWhp14vZXeGXX6JvP6fieKxG7Gfqyy
	PJ4PkEJbgHqdjEwpaIoNlZNWnmANz7Zcy1/8TKSBrxfUeM1P0/2A5N8Of+lrpoU86KifdX
	oS48jZOJbS6iFMYvlpqcHolC8sSDYiA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gIUkHOrc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.115 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=bkvU+TU1K/xZVhgMUlftAAhzLGp3Pm4DYt84Z31MDb8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870910; v=1; x=1797475710;
 b=gIUkHOrciPOlyFZUl/7fHdNAP5c/m2IiMA8Kd8SFIAABhRBQOhVIWbI8DoH+8DgtTuJUwNlb
 LGUXje1ajjja+iFqIrCbjERe8fyvzp0JYfCMYFF1j3BW0Mn+hW9iK9zkejekuseJrMKbTUxwLgK
 ztT5+ITK8qfatVNXywmqBONA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b4d8afd518159116;
	Thu, 10 Dec 2026 02:48:29 +0000
X-Mizu-Trace-ID: b4d8afd518159116
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>
Date: Thu, 10 Dec 2026 10:48:13 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <0F82A4FE-73FD-4F44-992F-21AB7AAB35C9@linux.dev>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
To: Jin Huang <studyjinhuang@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4s6up5b53hmo3qh6x8mfuutdzerria6u
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 373F54000E
X-HE-Tag: 1796870910-913154
X-HE-Meta: U2FsdGVkX1+FeMDkM6HKrV6x+IDo5CrYO+NDjZSMwOTPO1H+TT16GWkONEaBhgej7Pi7zlxYi3g8A1obnLfI4wdGPSoTjJPW6Ogr8BFdJ3prdzHFJ7nNPaQEIlSf3sReuZaA14daNg5pUAnE8+eZ6k/UleBZY0vtBn318TJaU/zz0Z2DZZOpczuQBgAsr+sBtFAW7sNlsDdBZ8Sjpz6oeCKTxTN2GanA4Rit8uz2VQMARP3/dO6+HKR6z9cY6zkkR82pWSkFGynLSwv3uKHwu6rmvaYe+EhwkqJg2Pw/5mdFmnvtkPfhg5/fsZ5t96CBFYdsPnenRJ70KdtSUNw4h+t/naFeVTnWna9fuOgIiRB1ErcjNOTsT7MeMcCbgDSYxLfTJJJaIYJKbJg3KPchXIBepUrFp/BDdi1lyoEIX9QG7Hs5VYNiWcgVgN2PzYB4fstai68ETdyj14XEMt4WPLQtOUllCAcs0uvnbDjsFvfWXQCrRm9isDjKRimR8DwK3NSg7K9nNYuteCV53OYdM2KJ5X48zyMGhzub6oJngP57ZDhSxgUoJZeYikGypPucsWMPDhsqjuJDo6SRZCxvTHyVpOzrAal7gQJMT962j4AcJoXAzncMR6BVKGEulryjJHVcp5Fpc44V7DDHlDsxj2IbwLVpXdEhTKKzmKX21Tzv7C37npgXq15fCeFcSMUuep/oI8kFjoFk3IyYXkv+Y+4RwdyT/EouI4KiULSU2IdTSeB76oBXWz4mgnVRopGgmtzEg2wvJtpLo+xEWGOjhzXlheS+aIG2G3zL4DUWxhl33GWemm8EITE6mBdCwX7C+g4AAxIwziWImddgCE0zZJN4Ue/pbsjQiVuXf+KekvYlBcml4uuwXFEJ770EhONMSpxpAtz/Q56Kn38uQ5Lav7NUylqcbqtTGj69YwElybZFR3peJWFvKffqB3euvNxzGBnYbrm3mocbQY7lpvP
 ZQKM9BQH
 kB2a4byaKk74QKo74sk2hf5VwixDUnTtx4tiiSmygG8pTQV2SZsGBZKYISeufYW5vcAkwuGX0Jfc4J0yBAKfZUSe7NnDelb30bkeoHsV2agM0RbewXtNZzRIGV6XPbERBFHLCI4PGEt/eirmSbVG8e4g+sl3Jno92AxfPIQKEgtahDWbsiq34tlTHPqOhoXkbbfTSPAY8W7N/EZWssKQYYTkC+DIyPplMva3fmTeUjyKOLRsFSeBl1rcBKbywz8XMk2jiYsKvVQmAWYK55WIpEj4JxUEddDz6q8hTX/7x982LUQuSrZsGMacpwM2BsiDUV6y3cfKW4KMUT3se/lMcG/BmWq4dq4WDTuH3FmLcATiPLywzTUnodSVvkThJSG8gt+l9acB/2xp6rMGTCqmfkVMl4+raJiMUvSiFLCw0dNwp8p0CnABOcAIHMvko+96lI7nkqAJBtDV2fcBi/0/pBvhatM0jPUX7XGrJR7pAQnLxtsLuKzdMIW4/jeIp7tdweaKgMMwvIn0Lr46sQuUfJ9wliTJ1Q9M4co6/b6zDdwnwPADwTuCzbZDpqfJ36YT5q1uz4URlKAH612xOg+COi5JH14gXV1ezRABO5OqRbpqxkBCK6nKGntrNOg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 09:01, Jin Huang <studyjinhuang@gmail.com> wrote:
>=20
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
>=20
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>  killed before writing it, the read end is leaked.
>=20
> The leaked fds stay open until test_memcontrol exits.
>=20
> Close the remaining pipe ends on both error paths.
>=20
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for =
socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


