Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4BCC606A697
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 13:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfAfe1jm
Received: by kanga.kvack.org (Postfix)
	id 07BF76B05B1; Fri, 18 Dec 2026 08:06:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02C5B6B05B2; Fri, 18 Dec 2026 08:06:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E840A6B05B3; Fri, 18 Dec 2026 08:06:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C7B786B05B1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:06:16 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0A4A9A7E06
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:06:16 +0000 (UTC)
X-FDA: 85557127152.06.13AB733
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 5B49EA001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:06:14 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RfAfe1jm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797599174;
	b=u9JtN1c77ZF8e/Kb36z6/Z1xW7vzpufRrVfiY+15sgXq9sivco/vLd7kHmJQ/4ZK73wRCI
	PCLNnFIOJ+kelIr+9aOg3Xaj10vfeQstgRtE/C+8ETPISazh/aYfk2kZTy3bAbHd8uNXDV
	GZ1UHwuxGm+cgChAdvRZNzvpd5B8JyI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797599174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZhRfwJEkIzY2k2qdlJbo9iSA6CTD7UrXEKgETo7RZTE=;
	b=CC/xbuxxWLuQtfKod9e04vyAmZgqd6EsS4zZ/bkaa2RRgtT/ARc2myc+zh2IOevXrXVyR+
	daSwsa5jFN5tirwu6T4pz5JsftQ8sST5YTkcuQNmTxeKDKAkUKqMBg1sjo23VSqXzcnQYx
	8y8ACJMnr5IFAspoFaV1Uo38zMnWuoI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RfAfe1jm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D80D43EEC;
	Fri, 18 Dec 2026 13:06:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2581F000D9;
	Fri, 18 Dec 2026 13:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599173;
	bh=ZhRfwJEkIzY2k2qdlJbo9iSA6CTD7UrXEKgETo7RZTE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RfAfe1jmTU0kt12za+NwodfzM+PVSLerV1mgICd6KOsvbNTjdtUlZN1hTxcybkO3G
	 wCQ5ZHPv0BQ8dod6nR04ra662Zc3iJmmB146uZHwN+BZvmzNWW8l/9XNOOkQCU5dc7
	 +xcOUwM0orjmFRGnnWLiSvuo3xKirsy+aKfnO9SmYPN1mfo6T9S4d3LRLgo9982lW6
	 bRtiPOKY4VYztroBFQy/rU5oO3N30qoLr2HfSdnCjm5mug93DMwunSefDVyxxiisS9
	 7iSCERsDHaErOrhOIuycS4H9ZMQLiKOJN525FjdQaQtr5m07wqKwBxVh4f+z8/DxGA
	 uQB7FxWV6u6lw==
Date: Fri, 18 Dec 2026 14:06:08 +0100
From: Christian Brauner <brauner@kernel.org>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own
 cgroup membership
Message-ID: <20261218-lebewesen-knabbern-erfreuen-6d2c4eb51b8f@brauner>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner>
 <20261216-gewollt-dividende-hergab-6e16e2019632@brauner>
 <f5d178cd601bcb1bc1de4ec735a2c67a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <f5d178cd601bcb1bc1de4ec735a2c67a@kernel.org>
X-Rspamd-Queue-Id: 5B49EA001A
X-Stat-Signature: 68htyjs3wzqnigiopmx5xpu4hnsa1bbp
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797599174-673485
X-HE-Meta: U2FsdGVkX1+rO/XAk8Sg5vrn7A+RhGW1st08IHgSuaUIvgRTyZ2ZGPlj2wn67vPAB0WTFPqOyMPGqUk46y7qOniqXJzUICja6rXcKrg7iWOCrFFFgF1clDH1DnyhCMRTTZ9UW4xwi+0W03WRT8rXQ+DhliO5uCms8nUb9xeS2Dh2rONQoZorvWOTEcQjW2jloqmg0DT7IormkgQm+MkZ1P3RccNp7CLMbRIzqHWLQj6MegPtK5thCruZSphNWhcwV87VupHa1zpf+Cwdv9D8UTIqOVlIMs6kR3Ph9kqyEvNhp/JAa9z3nPeaE1lc8Jax5a9M2fmgPPBF6HAVPVhf1HT0sVu2k5ivSAjPxUFFgZgzd1uATHKiJZWEe/KJiz7KTW7Ri8amLK72OOwBUXDIh4n2vRXhHSp/con9rcXLXthBelFH8qKeZnHs6f9BGQkNIwE5h+lsmyfi7Kc1a1u8hceicGtKdGjnLdUjr2gpZoSwxTjY/Gcc96pHGbLInwIDfzCrIzROf0uodekQkhykxoEqklTEEYivf/uf2FOaZ2NxdknnJW/HQJ8oumHSPDbwC/u66DBKVRgY/shAl4JnQQHGKpc121JVWmDmoiRcnqxHHNBLG4a7Uo1vn2GQrpJuPJsYCX6GH++4zdPEJvtellvn2luQF7HlPCliFbuYoj5Ip5DZoNemzdPZvdI3sDMkPEYWbNoEwF/ZHCD9LJ7xqYD86YNuj6elf4U5+FZYH2FpB0VRkQK3RDuNRKlSnsqhaYpudmwc8fTY5OnSLEi+QKUggJiXqw9cHg58qzyvmagpiHriYETqWncTDIUoAWJMNJgNG/W/kvty3Cxz/gEQwSlJuNLow+R7+v+ippdmkJK3gc+1AEOaO+pmC+8VeQJ+tNvuKgPCgBmmgzdK25AvWaM+6UiX1auQCzSQpIDAldB3vj1epGFKNiU/YYQENmSMDxA4ksjhonXxY7ImZ9a
 vBTySBJz
 A0q44wkZryAEh503p9h7haMws5MrK7WFDzY+ubSX4uxCcIQi4NUOXd00MJBe0t0Wf3CrMsqT64E0Oye6Av/DYwJSI7dYQ/IXgKtKzqjZ7IJVLlHJWXZbK/Z0c866i2bvcnQjIvWK0PgJtsiW8rkNs5iSEGpT3aeT7DQfNgKvFysBD+Gd6FvLFPMkX7CFwIIlN27ilGbeJ5wXGo269HJ8FgjorCBt+ZJ9f5X0vZmWr8xoDFLIqA2gwVgG94ctsthtKY3nZ6azIz0Kliu0exaheqCEnMiL/GEcz2o3Habd9UlUvYcO8qdLTPi0dzV7P1g5UICN8DhcVYNnT0XeGwoozsjhyy/wgvwatXQ1iv7reanknWuZQY2qK0fovhmYE2XTYT3pt3S98l0bCdmAaE2/g9fnAsIt2CqyYw3PNC6VXG9xACinqcncNbNPvhM48ev/kbEBN10WV0wHrvidt3wHgJ2aiWBkTA27Cnklh/dgz+4cgibhdjcYKzCu0xI2BVR8YGpAJ8YDTEsTMa/G2yLR2sFkcdQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:03:26PM -1000, Tejun Heo wrote:
> Hello, Christian.
> 
> On Wed, Dec 16, 2026 at 12:35:04AM +0100, Christian Brauner wrote:
> > In general it would be nice to see perf numbers with this type of
> > change. I suspect it's fine but it would've been more reassuring. :)
> 
> Fork and exit are the only hot paths that the patchset adds work to, so I
> measured those. The test is N processes each looping over fork(), _exit()
> in the child and waitpid(), in a cgroup with cpu, memory and pids enabled.
> It was run on cgroup/for-7.5 with and without the patchset on a 24 CPU and
> a 192 CPU machine, with each kernel booted twice and five 10 second runs
> per boot. Forks per second, median:
> 
>   24 CPUs
>      N      base   patched
>      1     10104     10140   +0.4%
>      6     47307     47228   -0.2%
>     12     78110     77486   -0.8%
>     24    103842    103122   -0.7%
>     48    105477    104782   -0.7%
> 
>   192 CPUs
>      N      base   patched
>      1      3145      3184   +1.3%
>     48     55858     55625   -0.4%
>     96     44898     44396   -1.1%
>    192     38828     38660   -0.4%
>    384     34642     35324   +2.0%
> 
> Other than the last row, where the patched kernel was a bit faster on both
> boots for a reason I didn't look into, the differences are about what two
> boots of the same kernel show. The same loop with pthread_create() and
> pthread_join() isn't slower with the patchset either.

Thanks!
Christian

