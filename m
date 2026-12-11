Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 810B2606A33A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Mv13cLwF
Received: by kanga.kvack.org (Postfix)
	id 569F36B05B0; Thu, 10 Dec 2026 21:28:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51B5B6B05B1; Thu, 10 Dec 2026 21:28:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4314D6B05B4; Thu, 10 Dec 2026 21:28:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F4836B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:28:53 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 66216A7989
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:28:52 +0000 (UTC)
X-FDA: 85530119304.29.FEC0B24
Received: from mta0.migadu.com (out-97.mta0.migadu.com [91.218.175.97])
	by imf20.hostedemail.com (Postfix) with ESMTP id 35D7A1C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:28:49 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Mv13cLwF;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.97 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796956130;
	b=EiSa9CkFkz9dbkvc2D2ykwk0Z6oY5utYdAp9hHjhdoRvMKW2Hoj0wlEJk2m3lTp4QjzJSk
	UtMQfcrLbpeZurDXTsVn4W8IUJUoe+n75pTE4IBgUAj48+goL5L+Yt+GhFmoSsNzizk4+A
	rgZnYRhCT9e4BYzBMX4EDGuAgMif8J8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796956130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O5B9dfE1qEMx/egWLktYbeRjTlkjOx4rtaUn8XUMh/g=;
	b=CHnq1mp8MjnBQUmrHH1eMhaqbgi52ngSkfYsbExcme2VxQvl6Xy1pO3V0sDPBq2AyhjCpe
	u8qp1anVFgK1Wj4+V0bD+hxfO23mOTF4sfyoKiWbcE/n9dzcLxbjLHjFwL1gekp7JbCTxX
	w5HhLNRXEPMsURRGdjh8n25fQTNbtlU=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Mv13cLwF;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.97 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=O5B9dfE1qEMx/egWLktYbeRjTlkjOx4rtaUn8XUMh/g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956128; v=1; x=1797560928;
 b=Mv13cLwF2Wb2+Tz5fgCEy0BCag4Y/LDveKFcL2sWi7s70BLzAyFFHPJCCEC+rL5Sy1Iv1GG1
 JDip6cCJ9jU2wTiUJdEY9Mbf0QFH+BKXf3kYjyKPGUVMqFgRv2PT5JCwAKvdbTAeH14HYp0mu3a
 t7ylbzH5uh9e3IpXFUtaOnWw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5ab44e42de28c92c;
	Fri, 11 Dec 2026 02:28:48 +0000
X-Mizu-Trace-ID: 5ab44e42de28c92c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 2/4] selftests: cgroup: stop sending uninitialized
 stack memory in tcp_server()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
Date: Fri, 11 Dec 2026 10:28:20 +0800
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
Message-Id: <5C18E107-AE57-4BF7-89A2-CFB4DF8FCAB0@linux.dev>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
 <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wimat3ti1g3qezfsb6x5dh17hkge5tpg
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 35D7A1C0004
X-HE-Tag: 1796956129-907961
X-HE-Meta: U2FsdGVkX1/I/9YVpF8ZWae8wAw2FyCgV3uCgl4aW4/YUPBtotP6uHPb7VCdgIqdlefVlZnD9f/jcMzYqlTmkGYzV/1bBzRt1ebJo/wem/p0/lptX9bEp7ga9oUX4THpAdWiJvh6+fs13OYgMv8YkExuKctDYITerMGDuMo2YkyoF8NdAKjJabG3Trl4+n1qE7fXj7ax6Bhur9U1RLoHMnXp7E/DOfGolb4WbBYQVpbuIbxSP941emjOOEUUIz/9CfKZ51pRr6xosgI+whRwXu2AHSxxCdoe03xv+3iMMhOhV6JIVD7+c4zzKl2/3Yw8/S1n/OzKIO+w3P700/xUYJbrBKsmVlyRPSlflTDBEbJbRyN1bPKquHuIOY0XBYpET17N2xRYMrWDKkxhtYyHaMmvDCgtOgooonmaGIiAvqzuvobllQcg1jcvFTVZuwBvgcfn2VcWn2HYRse0lzxkaQe8kZZiL6ZdRycEu5RarnRV29jEyfB9W5fEZ0zBlZ8Y8kI9+65soa/3z/A+2UYigZm/HWUvtpWITXMaod9xoFc07tQ34rpHvxkO8dxKQJ5oYGKACEKz9JC5U4twwfvFRL0FkMTcGBckbS8XV8zvoZ+JLx1myOdkHY+0CeIRJm9ab/r0qgH3gmb4gq/n6cC9xxxbcYL+ds1F43fnpjAEmTnGBbavzVSILtzOXV/w57OUEayZIlasVKva5QbAbC5kSj66SUzabcr7aDSAzEM/21lM6qCsYeNJu5dCMT1eYjE2b9hNOYBTLQBDFCnLLWwMWHlracx4pGxY8N4eBODGwwfo0hgRBqFK2yYeiRwn6CqUukuj22h7rxxJv+sbcUuG8Wj1Q8NtB4eSE5fH14owZMtwh7LN4FluSoeMewb5DJG1eWrAC/HY9RkHcrOH6mbVo1qiSw60pmzH/ky6cD9o1/c8TEm9vP5G6bObR5IM1zM3kKEjFVIWHWYHAIF9qfk
 bpxbAKNG
 Tq9bAHUB4eJkH3HC4GBcjYGPhG3gGHtwFR8JuGcUFFg+QWrQnBBq/a12NlQlyZWj9cx2F2scd7UFiae1Gr5ojFZ/PmJvNtOH9B7nykn35nqsHoXEMqlNVDwzbFy/aLKgK337HIcq+Oqh0QxwiJ8gogmR0jPIIDlhG8U6sC66+YXYr8/EG29IXBOJcB77CEwZafJqSqCtrbdPlrAYl1Sim/ewQGe1Q8sa6+o+bKm5p3ns0TiWtrL1uyox/qeqlY8s154HxMSMUoVLcCdd0zy6OPlPmbcipUjcyligvrGnbCFWb1V8D/z2TLiQdk+S8C+MyVkUQEcuF4LdjyX0ZGJjPzcDqZscwe+yCo3OILBDlhZdJdJgTixbz9spFPvPo7kTxFF4aK3sjgxxuVI/nNsb8JaexBgguJZecoy3gqWqfBI/Fch/59w6JzXA6iuYnDsD+0DHwxMdioZ2GSydmqZxKcpGRTUF7PDWA7u/4RMeHbyfKnW8NknXwr/j162/0rR+ydZuKDWRoPLrCPfANsZgU4luoGQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 09:24, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> tcp_server() declares a 1 MiB stack buffer inside its write loop and
> hands it to write() without initializing it. tcp_client() throws the
> received data away, but write() still copies the whole buffer to the
> socket, so whatever the process left on its stack is sent to the peer,
> and Valgrind reports the write() as using uninitialized memory.
>=20
> The payload is irrelevant; use a zero filled buffer instead, which =
also
> moves the 1 MiB buffer out of the function's stack frame.
>=20
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for =
socket accounting")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


