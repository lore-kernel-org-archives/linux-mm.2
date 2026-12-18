Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D40BD606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 01:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2YV5Ve2
Received: by kanga.kvack.org (Postfix)
	id 920046B0751; Thu, 17 Dec 2026 20:42:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CFA76B0757; Thu, 17 Dec 2026 20:42:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79AB56B0759; Thu, 17 Dec 2026 20:42:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 557F96B0751
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:42:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D9DACA80C0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:42:39 +0000 (UTC)
X-FDA: 85555404438.22.02C6DD5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4FB408000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:42:38 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C2YV5Ve2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797558158;
	b=OlZkMxCuRnD7N01r44VLNHw0CvwSBN/1R+ySU22O3Zo0UOgMUrJn75uPAUknFlQY+M0JyJ
	d3do0l7BUXB0nilYqhqb1quPq7PeV2EmsbKa9PuVdw/8L0V24p72La6DjtnzjVGHVahLlA
	0dEszea/sA4ijAFmsY/+iYaP9thJDmw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797558158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HRkP0sY6iUpLz9zjGsycmUUXWYsQqQ+F7SBhNGf82z8=;
	b=mvqIkptGFHpT2+/u8hjg+0RkF/06QqqozJ0csPYfwmq0riwHp3EnfYqHCC57b+gGkGeTe+
	J1nm8SHfFpbucKO2sb6b5EoR4S4y67ByKW6nplJ+wE2V7ZE4zGNF8BUpTFOINQi1Z2XP53
	zadEuaKZptqVRCspW0l4RMGe3ML9MCg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C2YV5Ve2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50F674037B;
	Fri, 18 Dec 2026 01:42:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8D01F000D9;
	Fri, 18 Dec 2026 01:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558157;
	bh=HRkP0sY6iUpLz9zjGsycmUUXWYsQqQ+F7SBhNGf82z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C2YV5Ve2jHpqAXMQwwZzFxR8Bau8gBw0AdKT3ANoGgbggc+6JfPDGkIqDKzQxOHvo
	 ZHE58DAIBSYBXgHjXwsbCdFZQUjHsr0XKMlWHKHT4huVbbrCe//63jRp9ItXxdUwdD
	 wxpFDaxLH9CQ9RUpe8onS3x84ZCnFN5Mnsr2mq1A/KkRLWg7yYbYg8VRCBiVuIPbC9
	 snXACe8Ex/9yxU5E7aws3BzWAxU0Arxh1qmuWjsTHQ6X7oM+2rzCoicfyU5jm3dLHv
	 0DybD8UBt3fntBls/ZE8jIydWVT12D+nWI4qJOz4ZTAmHLHzZeyek4w8Vl3a9h8G0h
	 p9fnRvC8i7RRA==
From: SJ Park <sj@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	david@kernel.org,
	hao.ge@linux.dev,
	dennis@kernel.org,
	abhishekbapat@google.com,
	souravpanda@google.com,
	tatashin@google.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling is supported
Date: Thu, 17 Dec 2026 17:42:29 -0800
Message-ID: <20261218014230.181818-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217164853.3671152-3-surenb@google.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: h5qs1sc8gk4mg9rtpr587xoask6iywhj
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4FB408000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797558158-871848
X-HE-Meta: U2FsdGVkX1+gISJDhh8nNy6DJtttYUd/VGf/NPWtLTIGUjNlhOBwxvT3N2d7hu9x80z4PlUWSueamGoYl0xMf3tyA80xjg9RlLHbWRj4+0CrrGANVywrvxS0kpBSxX8wm/oEWiFPqodZh8Hl5914d8Ak7lq3mJl5wFi3ODXQmr7N0PKTREfP2nM8kPW4YC08rCCRGEgx/CH+iGcYgSNkQEeQfAPfFA/+nHDMf3OTU7NifM99AbxKSEIMu08o9s7qFVrtG7QGkz04iSSkrE96M2WHKUbtFU8MuzE3FzYDz2VE4PQm6iThrSuPMX4Tfm6mM8HKc3WQIoGd6LhCdJXsMHRsa5IoE7vn3WZ2uhpR3GXBdwV/j4vg82G0TRiIZcInTY+5OiTle8W7PEyVm6w7VL2tltuALG2wXJ/2PwK3UqPSL3HeJA4ijGYmP87XxHKX/8evvYUV/oKDYEE+d+IqGfPPAK0PfiKw9h6nAs980AdxoS9EKE8F9Zp2R55GC4YnTrWGgHt3Hx2PArm7pbRozD1NohlJ/Qh9gyYMfBMAB/0kMz7cWECWwUKaU0WoPIPQaj5m8Jw44dHpcliKRxeS+D8ZNcQ/TvT0PCF6DnBQo4Zt17cUK7/b/wAXGQiavGTMt6SDnedrnqrBsBGFNiGrJK0Q+jz/2oLqWGY6nzTVAlwUoXIMkpBUhPMpgvifeawM87iGW3G6LG5NreFc9cwwiR1xvGYJVlEy3bNR7kvmfrTCVDSDQdx7i9oTAXuxYm6TPXiQcNgGrJ5j5vmIlgpWZRkN67UMTQA6nukLhWArNj71yE6GfJNTsyibzIYSDeYEg7/NMIxQwj61LzyTVQ20g0nSqia8AMuBg06Y6GOsGAJKYAZaJQeAZ5RcvnyEpjWTEcoMvKYxv2ZO1Krj+OeyVu0+Sv40OwWQIy8zbbMgtuk3Mi1+6xvbTRAH0pSW9DZsO5x1OF3A6Rre3G9N4Vg
 HHlbrwdO
 xfeGne8HRtgWwRUMOF4TAO8aUvQvb8QInFUiqkbQRTd/r+KpLUD3rBK50826VAw2X5HFDJBDkmc/8JnPfX6y+W1Bu4Fd3fw1to8GZtAkt85xF0bJUdt3tVw5CxYpI3z+jMw9mylczldQYXuixlR0j49iFZoCU5/J7E28Dnk6buRUrALRq5tTsjAXiqDuVm3IGXhmSKVtzdJwOt+lYqsdi/nvXl/Lw+3ydKfMSDtAS9hSDQFQUf+uhso7cQ3cXB5cBXxK+GOVcOFa9gP08YiGr5HdsYCN15C68eSs5rPysqrxqLfgL7WZiXFok5W8aOoNrYIjXe3Mw9vfBmtPuGeFhArugKt8yzu31IKUNqYujhhb51MUOK4bjVy5pjCCIVdFHEx+1aJG6kOUh2fGwRFbK6gwdT8C0LkARg2lbXe7uhbpsJDv4mKzs8xJsAXNfn9KO/VcGqr72mdyerz3KTKSQS7aa4mtNmt09Q1ff6rr98/A0qUFV87euCxIJKVYG60UoJeBEEUr8fQ2s6phNSOloGL+idw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 08:48:53 -0800 Suren Baghdasaryan <surenb@google.com> wrote:

> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> enabled, so every percpu chunk gets an obj_exts vector even when memory
> allocation profiling cannot be used at runtime. This includes:
> - when it was disabled with sysctl.vm.mem_profiling=never;
> - when it is not enabled by default and was not requested on the kernel
>   command line;
> - when it was shut down due to an initialization failure.
> 
> If kmem accounting is disabled as well, this vector is never used and
> its memory is wasted.
> 
> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> instead of the compile-time check. The early parameter is parsed before
> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> be turned back on after boot, so profiling can never get enabled for a
> chunk that was allocated without obj_exts. If support is shut down later,
> chunks allocated afterwards have no obj_exts, which percpu allocation
> and free hooks already handle by checking chunk->obj_exts.

Looks good and make sense to me.

> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

