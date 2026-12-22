Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15330606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 22:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wgPJ8Anp
Received: by kanga.kvack.org (Postfix)
	id 1443D6B05B2; Tue, 22 Dec 2026 17:48:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F5F86B05B3; Tue, 22 Dec 2026 17:48:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00AC96B05B4; Tue, 22 Dec 2026 17:48:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 89CA56B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:48:58 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E351B120470
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:48:56 +0000 (UTC)
X-FDA: 85573110672.19.7AB3259
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	by imf26.hostedemail.com (Postfix) with ESMTP id 44158140008
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:48:53 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wgPJ8Anp;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.36 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797979735;
	b=cL721lPqoUByPVAGwJETEoi1YB+HJVDtXqwjTaDu98a1iiaVAH/trxsG/xBzt8RoycDVwY
	N/7zghCEbCjfkKbmqzetAdIvQ/NtaTO/zQLjjnNxwYunuiJuNg4sFkhfDRXegykNg6lQ26
	vTy5gUDVuUSL7oG1nudKnpncp89KQg8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797979735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sNheWVQB8k+91ZCP6gyr8ne1pXSKyLR1colDcOfqJPI=;
	b=vqs300fqpg0TLqnqA03NydWiPLXpewSDsL/qeDbBOR6ND0dd3vSYxsDyyfgC3qcv5SUv1A
	M+EBsNHlXSKvCKKYBUDqQgRVXRyJowTUxLzOJmWtgoPm3ZxGSIlODFvD3OSielsFCI13Yj
	CHB2c/qp/Avf0rMab9dc1+M2z72ByiE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wgPJ8Anp;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.36 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mVT7HHUTOqr7jAA+mPuIO2diRnTmD/OeIAkbPKZV2x8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797979732; v=1; x=1798584532;
 b=wgPJ8AnpibycQFzUA20rd+Zn+lMt9VGtgM2qsWbZhufQvPOr4XpD1n5NX+vxiSWVHVfkckdF
 QNllN/DWNRoHKWelqvH+I/lzmyUjh7Ukdh4zwnj/zKFaTaXcuwv6wQwjC0wx8TGdtynI3RsWtN/
 N6JHq1oIpchonsDAeUfZmKTQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d33e4b7ce526fca2;
	Tue, 22 Dec 2026 22:48:51 +0000
X-Mizu-Trace-ID: d33e4b7ce526fca2
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 14:48:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter
 in OOM scans
Message-ID: <ayr91X8RtKhnmYcW@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-12-tj@kernel.org>
 <ayWr04dDn-If5FWL@linux.dev>
 <fe1a839c7f05f52a9112cf6a85d3376f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fe1a839c7f05f52a9112cf6a85d3376f@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 44158140008
X-Rspam-User:
X-Stat-Signature: cfajmjaazsj3debp3u9o4w6eng4pmwjq
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797979733-653972
X-HE-Meta: U2FsdGVkX1/f9C6SorNORuGT6pARXKOZvQasSMBvhWQwIw8HobLZe3eg/q3nXQ8aMCJM4+SUmnz7S0HsCKwNpINxBBGVOtQVuqk+vvXQvKkR2I4LD5Hh8mzczpvrzv14qaq/4BqZheQTqS/o5C35TfXSz+SgS2sxXMAOUU/OCUIPGZD5R3NoKRTBBVr8Zh8+uUzSOFDDOe5MqL9s6z4lTGIBypQhk/e1yMtPTh4XqSpbTT+YjRlBSQxV4PerKbRJuBW5OdLEM5SnD/F793tWbsKPhaViwNIVYJ1oSjJBSJHb44+y0O05w+gUvV6sAFD1YmMjHlgqdJ9B4j8BiX5zTHXhkoFfiGZ7wmZ6a9YO6Mdh3OEMBwgNDKqKTVrl75D+YRsLnF4hmRXw2g4VM79qM4MBvFeOeexLPVqSZ//XX2NaQGiSMvyr/fiUZyZgMZcSP4a+TDPIiW7MnyJd/vC739XX6m7AUaW1L34NyeZNktLdyUpmAVic8l+0Q3A3vZW+QS9QotLTYKMTYQ59d3aMslCaPkHZHNW1gFC20oohCoRKE8R7bJXqqS4ihtOY2BATJdBMe+sqKMxD37vfxiEgFxfuhfB5ulcqG9r+prWdrQYzGCCjfCQIhaXd9CLD0hRYevf8tu49BL2In9Rdg08wsxxWEamw14uu5Ni5h9wc+W0brBWl79dCTgGs4CC/Sr98tJ0Hkmx5H4w6Xm75+2eDvekOywBC4RzR0IC4sbAHUOhZKDajDh2qkacsor8r3uHYc1Bi7UKsTDfHun5/729jxvHGLrSdnj2vDBY6w9l5FUstnCoHL/hpgG2C1Onkslo0evXNcZK00GfKWWLKrSH67f7Z6f77x9hTXusZm9LBWoqv1OfgLM97MVbeMCM0xnqwH7QKpdQWNfrA/9OhwrpCACPqtdfmhqcvNWa/NiESmmzC3XfvwXe3t0RziM6ToJ/1ZCftT3sBwsUOkpM/UnD
 JCc+kFMd
 +5jIDOB7tXvs681pYEY/4Cm6wSA+/ZQcQFUb2PPImOy0trwV5/NjJhciVfaIrZYxdqnN+eiLuxE+hIVlpwiFeFaeA1jAiF3dT4vkMaQBrMkZiO41UeCp6VmLI8tbD0Ta3vOUcVnE9srgWWt8kzAeezefveIksy54DpEJ9OdtOWpFfcjrnzsegt+Ci5pPXy4kO9CiRD/t53tAHyuCsMzoCRPYIsfeLU2q86+CeA4JWh751rEep7a6e5Esxx64MbD773OxjVwW7zW9QRTQGh7z8F78b6cvpOs9BK/bcGef8Q0gxXiL85hI0rAXtwfO2UzQ2w1JYH742WICZyGzICNCdIUlKrmN12d8HoK7zTlMhJX3xkazeFSI6RzOQARYYb3/CHG5Sy3BjDXJ28jJTLCOW2cgaaf58S1Besc6zhQcklH8pK7oEOLjzC7cgddmdmKCga0TTGrcEe6xr8W0DjZnVWfPymqtPHAGNqHog6AGDO/R4HT8xJK+rchq3RgpxRRy+060RMjYbbfm9BqOhCgPAwhQ5Mw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:50:43AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Fri, Dec 18, 2026 at 01:59:31PM -0800, Shakeel Butt wrote:
> > > -	memcg = mem_cgroup_from_task(victim);
> > > +	/* @victim's own cgroup is not its process's if it's an exited leader */
> > > +	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);
> >
> > Any reason we are not changing mem_cgroup_from_task() to do this?
> 
> The charge paths use mem_cgroup_from_task() too. On cgroup1, the threads of a
> process can be in different memcgs and each is charged to its own, which
> going through the process's css_set would change.

Oh yeah, I keep forgetting about v1. (one more reason to push for v1
deprecation).

