Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACE24606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RePAIdCj
Received: by kanga.kvack.org (Postfix)
	id AE9596B05B2; Tue, 22 Dec 2026 15:50:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC08E6B05B3; Tue, 22 Dec 2026 15:50:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FD226B05B4; Tue, 22 Dec 2026 15:50:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F4AE6B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:50:47 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 072A4140330
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:50:46 +0000 (UTC)
X-FDA: 85572812934.29.02D4E8E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 50DAF40014
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:50:45 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RePAIdCj;
	spf=pass (imf07.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797972645;
	b=GzqMtexg3uNQ26l4Nq36zMnRrw54A8U9PZHxAc+Ml7UyCF2yA0aI3RYRUjtXaa5/QsIT6q
	1Zz5QXVU7WoXDYRoWJ08w/Yy/XFP8+x7PzoEJzL86g2sO81d8Pz56U4k65vPeJmJI5fNi6
	cmwj3cIU7RhgYZSYvaWxtyq7v2IahhY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797972645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3CSMJNjg4KZR1dhd17QOMF6HAXI2d34NqqpcsOMRo7U=;
	b=QetjOCn6Rm35u8zM9nQ2FkCaCqyWn/ct62f0+FMFaQwnaZJR+O3UNVhqzdPJiB9N/ZpwR4
	KErEGC7Hoeev93hZjdC8axHMXzrW1CQvj+qy0K0dvbYuoJ8D4X24NCRgVDYwj8fZgXqpxj
	sYdTwW8stljXol2AgR40IJiwKkz8Ogs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RePAIdCj;
	spf=pass (imf07.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6CED544298;
	Tue, 22 Dec 2026 20:50:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2440C1F008B3;
	Tue, 22 Dec 2026 20:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972644;
	bh=3CSMJNjg4KZR1dhd17QOMF6HAXI2d34NqqpcsOMRo7U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RePAIdCjCPZFjWJhhcM+ZPij8U6022lb5ORI4YpBLNCt7DfXD5mSOELJpY5pjn/6r
	 ZFUFJbmYBGSBrw/pT3+iRtcIJ9puie2H/wN23uYlvkxDdxjDszJBgHiiiKvD7j01ZP
	 HKuFy+ZWymQipp+pm5gZDyh29qNwXix8/SuF/zsZPf6QctP0IIWUEivrg8jWbsEF9e
	 HoYSSShmCEIzMB5tySZ5TFRW+knJCUj7zjROZUC1rzfWQX4oXgoHXJRqaqSTmYr5K5
	 nCHAl5dD/fVfXW+6USQUiyeyXDMMnX/89lHR3x9JlhUKF0LLZ8HLQwSOyR9rYidSU6
	 0XFF9zkuqquSQ==
Date: Tue, 22 Dec 2026 10:50:43 -1000
Message-ID: <fe1a839c7f05f52a9112cf6a85d3376f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter in OOM scans
In-Reply-To: <ayWr04dDn-If5FWL@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org> <20261215205342.1042564-12-tj@kernel.org> <ayWr04dDn-If5FWL@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 50DAF40014
X-Rspam-User:
X-Stat-Signature: yc8picfy8nwrgef3uj3xn5osi8q8xbor
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797972645-29156
X-HE-Meta: U2FsdGVkX1+1shKArrP011jj9OGXTbOv+MyRhJoJCNYqzfohWgdBl4sXFxie8yABBcoGGsDbIG6wJpmIYKleYbwJOwNd/fP6M6Y2wPpeyo9t9nAuwN6lSkbK3sSeTYGWdjWjjXtpZR0E4DLtW7BrDyU78Aqe1iIJikrRXzTLPZdnNjqflwc9JVR3G2A4XHfrHkTcttZyGzwh++y+6uqx/3NVF+SuvBf53kNa+5jtkxtbQ2yT3XNeFE9bdRJ0aZDnJCAvVX/tnNse/CEOuUz1/AVxw9UfHExNcjjaraHR0LXOCtYHz8CFlLasEy7okYcTdIrzvUGaDaI2nD28xfn4K3MgPaH5dBuUJ3BkQCQw3WS8uTcAU99XkwUnfA/X45Umywn0KI3XwV94nasoADmttGFwHZaoZgGriMTyrLyiN7jnO6M7YU8Og8KKy2xFKGZFfVnTnJ3YWvdWS97P2lcxUywvkXEjkPcWnznaAG+V4pG9tXQ3EMyJ5j4hVk1D6z7Sko1XsVLTZkw6ujiNaweShuDsjzRQxnxDBqc8ZMwGbrM7k2bbhZYeBgHbkgtChMD/NjEpeahLVFNHcSYaFmhP5oX/xj0gZ6VDrCUfn7H08mo7hAuMUDazQv5ggeW+xGSQ7HPOH8lQdo+cPUm3whDgIERa9lwO02q/DhFmWG9EovZ4sTrzOll/K4q8YrB8zaniSPAv2fFWnelsC26w5uwioNHY59ppWQLBrkQUSHB/3t5F7T4oiFhI8cAw0vb1R5qObZHs6uc0e30OW1ETvGnelWxtxZAdsNXR8jLWy+HEl/+N5ziTQ5UIb12jOYRan0igdQEpmzZRESLgkefMn4OxvBdaKEp+ZLjXaORNao4BafzszrFK03UN5ElMWy6AUhu0r6GyTG5AO+QYzMs3BdXqiSkbRHEU/Gt1XZ/KzgS/Rt+u/mOZw+cMVA70WgpuIH54OCruNAqfJ8Q9lZ4+l23
 Q47nhPAU
 mKHFOhwaG5EKj4RpHN9Lz2G0+V7ncovYP+rDbkDre3KJ5yz/B0IAbGqGXtYyJfV7NZqJ08YzXThWKsCivLpEG+mxfUngQGsUBmQVC+qKaYfYFurSrW6Hs6cRNax4EMDj3ahHvmaksE0FMRPhVTRUjBxTtn72TNZGDQkKBrN+7R3lUYbIvabrMPSmMUK2XRgC+PXRbKNZXfHERUbzcHKt4Ts/8DogjPKqGnylzLfwbNoArdCzt4hsSCmbFCG6/d6zWaXCsF5C7RnBnqhP1sIH0o+g9uhJjl4Hdv+i+TRhJo2353orwCc/Z9kken80tQcf3BfK/6p+MI6rRoqmtwSWIKqvwzt9ATI7dbJODOvqnqwdzu7cDHFhhfE6JPnTwPVqQxu/dB5pePx8wSpeLvgl0bAHveqhSQIB5Goj/G3qEAscf/e9UoKlAO21DSIrTWcv39rgCeYcX3XCjmx6o6JoCNVLer+Jsf8wSdC7PFT2K9e36Ih4jrtUeseFZMxHY9+KjkEp9jgeOBNwZTMUvcqzP59ykpg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Shakeel.

On Fri, Dec 18, 2026 at 01:59:31PM -0800, Shakeel Butt wrote:
> > -	memcg = mem_cgroup_from_task(victim);
> > +	/* @victim's own cgroup is not its process's if it's an exited leader */
> > +	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);
>
> Any reason we are not changing mem_cgroup_from_task() to do this?

The charge paths use mem_cgroup_from_task() too. On cgroup1, the threads of a
process can be in different memcgs and each is charged to its own, which
going through the process's css_set would change.

Thanks.

--
tejun

