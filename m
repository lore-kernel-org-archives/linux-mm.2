Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0944A606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 00:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pS94UK7l
Received: by kanga.kvack.org (Postfix)
	id 151AF6B05B3; Tue, 15 Dec 2026 19:48:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D4016B05B4; Tue, 15 Dec 2026 19:48:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2C4C6B05B5; Tue, 15 Dec 2026 19:48:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C61216B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:48:33 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3F6B81205BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:48:33 +0000 (UTC)
X-FDA: 85548010506.17.4129B8A
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	by imf01.hostedemail.com (Postfix) with ESMTP id 205034000D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:48:30 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pS94UK7l;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.232 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797382111;
	b=JwydQZpp8zsoUIQk+oGdHHKmhrxBxpug9AGCjRzDBBmgtrtSP+P/WkcO57Uti3gCvcblBQ
	REMr4iZDkaOpjN9tBVTJ+nhgQxlV6Xv8wnKzIawxO69UQ0gVhGoPp4lPbLkcaNcoz6rD/e
	9lo+Jzqo4adHfMjg++DSdMxdCedEbHs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797382111;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/AkEuaod7v27ceZ66oRjIvcp8Ole+voVOmX4RScRAkg=;
	b=W/4Lppl+QnvPPYuMSfjk1vETNzdNIwrpUksvagx4GQVmv+5SwkoeHdnSLMeJx/saprLHJz
	JDbVrQyGOrq5zwwz3gnbpc3civOWo+yFs0DZKHLqTPZukgXUDEXWZeNrWS0x4RPjL7/4yl
	XAYyoRAsuwvOh3SeC2ZxPa5wzBhmefI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pS94UK7l;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.232 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=eFaAJxdnOuawUZU/4FPGPIzZGmwnrtSEt0yXC5Dcoxg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797382109; v=1; x=1797986909;
 b=pS94UK7lWjCQxSOrsehkUJOuCC8EOl2yuTxWZsVtHGXs+ngKkJVry3KDzsCKFWiLz5HhHKO1
 VIk6pGSW1wKuB3dRoQFxvmhaHnI8N8cyaCxc4FJkmi38D+A1SvxSVJE3BsZDrauhqVrgmeWwuF9
 pU0iATE+przuBZiyPhU/Ka4g=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1c42f919977843a7;
	Wed, 16 Dec 2026 00:48:29 +0000
X-Mizu-Trace-ID: 1c42f919977843a7
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 16:48:27 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Jin Huang <studyjinhuang@gmail.com>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@kernel.org>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Message-ID: <ayHfx2Yo7w5vEyBS@linux.dev>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>
X-Stat-Signature: g9ukdn93ij35j9g5gon548z85x86c1fs
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 205034000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1797382110-610179
X-HE-Meta: U2FsdGVkX1/mNTn+BkUHyHWykl3I0tXJVDl79b2jCMQJfpf0D1SPHvvy3RwQ3VoTS3c9S6Y7IP7T+Dq8veCZYKP6nDi5z7hYzzEjjSZ9R6sTt3Q8YzOAuJ/6EYXn1e+hjS+mcHesQekHTuKWez/4cj0n1Coq7FFs1sgEmrrODJwT0/YORhZykT7KbiUfXHe4wFxC8YYZyfNCKI0KM035SX2WAs7/Gt/sath8GSea/aJLRYOgqkVYFOPf0yDs0xlWWT1/MaVKJQtIt4JnRlKMvefYr6UP4+i1VFwFr9+xPcWaM65jS7sOsX+4E7/wa6ro0UNQK3Jm3oraDIWSkUbq3dWpke9o9tn0QlVtY2bSYyL2+2xcZYzpVqje0Tn+EJ28P8xvOmhJyl5hzzhj038M4n8lQbrF31cWDDn4HKFFup8eloyQ9Ow4l+p/J1i48w/AZomJ8IzxnnHK2QYHSfdGxXay26YnnZ4+AQziOY3YSmj2m2ELX9pgSzzp6/UkQN3SFgVTF5r1VIr7KHBMTnrtDNEm/my29PLvUIkAiSiIGdEHGRCIikCZBQL6csaPdDBoBwt+rsoNveBVH/2DyJ4wgxGn9/rC1ENnqW1e7bxg19cRwblB2MHSe/x6krs2yx265W50tlB2Kd4dPOQ+7EK3xAMD3Iyy9Vq3rrXx+xaQkWcpDSFVX6ZSw322Qi0WfV4QXfKU5pNacfQhaYDUJAgUao3e9m70Y6PNqrqeB9tgqsLIyXQSse16P6Xyn4KOH4E2+qRGer0QkPi4sJB0tvyeySdNasYI3y3gvcR7KKOuqM/6TS/tTsRILNnSQuGkHDxHJVjQSB+q6e8XnajlOVn2gK3x8X+2k17WS4QBWz5fDLyPsQj0Dd7aEetxrsql8qH8Ol8cr5srl410PaGYkiKLM5qYK3B0Txth+1V5vKbQGOlWCG7sV8fduH9BUJ5TcP2F5AWCyrCQdRMEMAjDSRx
 OfE0Xq2M
 AXAm1naqylKmXyQWIa+LwndIImGrE/G5iGNTgwzb9dWiKYXPXyRs/LCZ6KSMObKiHWeFDEhcbPbk/peAEEGLYHpmM+5l64MliBmA/nwHE8OL+RrrenXygw9xZ0qITEpx2mXW6EDUgoJbzGXjW9Shk2SrXDE7XN7cEZfil2TLGaiFZog+Y4LbXzvRdoMN1JB9+nafdJVOq59SYuNRVVct2qBpTAohBxxyFByipjSmNZXTFeK4LIqfsitbCaGxSnNglssXwYE1HYljeRhNCcfigX59dQgnm/iA57wjBnTsk2/gQ/KZ4mD5FqhjPWyF5N2EQjWg933KMrZhnN0tJ0itkAQM6PCXWXFp7chD+/vGPDFRhTcay0d/3FInXuSIrMTde2p3By+0AuBNOj4H8W4RH5ImxQK9U2OzkJVYyNT5WywmWa0yK/3nfYKhNTSa/vCfd444inDchu2tPNE78gNABbvcZBRj5c+Km8mYRJLAs6LA5W90J7JWTh1xepm3p3nSfed/q8+JgE9P0mGq+QKlxyPvXIptuQPuHLOAg1g9Gk8BvfP1pgG0zRPJzxW9USQ3pFoECqEDsr1szNKBqPjMvOQfGzJKHT0cQ92CKspY8NXTt//PpHoiArwVYwBR7Pw1RDyDU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 06:01:25PM -0700, Jin Huang wrote:
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
> 
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>   killed before writing it, the read end is leaked.
> 
> The leaked fds stay open until test_memcontrol exits.
> 
> Close the remaining pipe ends on both error paths.
> 
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

