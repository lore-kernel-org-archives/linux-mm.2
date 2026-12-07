Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66F3E606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwxIlmTC
Received: by kanga.kvack.org (Postfix)
	id 8778B6B05B3; Mon,  7 Dec 2026 12:23:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 827646B05B4; Mon,  7 Dec 2026 12:23:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 765996B05B5; Mon,  7 Dec 2026 12:23:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5DA3B6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:23:21 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E889BA8815
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:23:20 +0000 (UTC)
X-FDA: 85517858160.26.17D5DC5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6E54718000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:23:18 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dwxIlmTC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796664198;
	b=nOKw31t1ntY7aDlY15whiG2lCagyTkDlg8q0f8sgR9HSoIoPhgRid1kxaN81FzaTpHg6fx
	is4flsiOvO8zzhWT498EgTYoVLQqi3n+PIcOoJPM9/3TrErlpj8JbB2SCOte/8ZYk/dZ1l
	3r415jO7KQxzr65pgeTR+A19mJhiI9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tkGJM1dajQPr3QHdgDb1TfDO/F6hR+NDUL0JRpGHYtk=;
	b=7GaO8P3e/s4RZhqdR+aS8mwL2p8W3C0kJaFVUlGMYvkQWCdryWy/Pt8TMCHUVsPkBeihEm
	YEZnGTK+R3XomO6wv9eDK7aR3UrMpjfnpdkrzWJOO4wDc87f4Y3XDmsS517VP931Wn28mO
	4WNbO0Ux1Jh1I31CRd8T6uAT73uX9C0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dwxIlmTC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8FE7561826;
	Mon,  7 Dec 2026 17:23:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6E01F00A10;
	Mon,  7 Dec 2026 17:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664197;
	bh=tkGJM1dajQPr3QHdgDb1TfDO/F6hR+NDUL0JRpGHYtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dwxIlmTCBNHdWrSlxF+C2M9g03kazdTSZZoJg6DEk18KN7FjB54eTXUbPIDSpdO9J
	 JjAKbMmQNj9wmzBBep6sB3ZNLYIr+kFwFdXbRzyRiHt63ou0+ncrMRdt/gnOilHw0A
	 +3H92bslBeq0W9ssnIEOm8hnZpVDkTejNIo04I+kiCgKtFNzVooG1q/mZ7YUKhBa73
	 D3NpXX+5pcohibkyzuD+pQ/SvE3f28dQl/SLPdRQLm1qH04WVts+M2jVww57VRHnWR
	 iorcRmENxo01Gc7BBURwOO2j4MiQWsDFG6xpISOZ7O9yTn41ASnPQF3uJGdK0OuBKS
	 nAkKhwqGIY9pw==
Date: Mon, 7 Dec 2026 17:23:07 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <axbnQceV3Z-BsCSf@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <aw1lKtNfLdFQpm9b@gremlin>
 <axCEQ6dTrixtVh14@gremlin>
 <axCVcR5O9JY8cQUi@yury>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axCVcR5O9JY8cQUi@yury>
X-Stat-Signature: twur8nkiyzwpk1hi3chf1gktach19di6
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6E54718000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796664198-556800
X-HE-Meta: U2FsdGVkX1+bq1GH8is8rubBvlLND+4Xbqk0CknLFYuRVptDF7oP3AbYqDK+dyJBwAQJdwZYf3l/GhvWpgHgiFLo/vr29NjSDj18ikahSE3GPHS71lmJE7LpmaPNOqMcvHHDmV1XW+VtUkXy6sB0P9qXQqeGIdrQU6kws3c2AljA0mn+5bg3h0fm/E3AREZ8u71EOdrCIYN51KXpn6Eh0YmdkHdUtCLuIJwxcpmxc0k1JA7XXt6ZS7voXXAtBVECMz0VrfqsTfj1LucYoL6+myx6mKKBrP8BrRaDi0ZF1BG1xv0x9vqx1txjPqYwgzGy2/1hVH3cODFE0ULyHkF2tIPRcR5+iONUsMBSkDBwmN3G4hxGTczb5PUcUpQ/XwmjcDdDy0r3DoIL3UPEkA+pQcYdhYPXKYIk1drmcbTw7x2KoYCSj1oVwodWsUI2ho0WZhh93uY4NQSuvo0kaW9o+T106DGLKWd4B+G7z1OGxEuXWDWN3mA8cXCX4aHX7QF2Hg3IOy/Dpb5Yuv49IWOgA89hRi/1m+0KCxFhjyS/1QRjvV/IbmM8hNbqcEzfkecL79Gyfi+wAdcauYFPC6Cwfq9QgDYh8oV84Jot5ud7tDS7dXVpBinVHe0ffh5d2llvP1EmzS3j8SaEAvo5KSmxPHUGOB7BdBfkT0b8OWLJ0GIKcmio4KviDL1gvNxDASQ/HJ+xxCBCFzql2fMMT1+IQgY50//TV1PHRVK7af9rBmam7u/YAb9YVHufANC7hgSftbZejpYVS4YCFVF/jkfInpQ4c5TZ1gw0EkWAV1Jmb+FxyaNJTr8aJ9lUn2o+a5+6NkuHvx7UuhQwv+wUumVdudB6gqlxbX+Oiek+rG65UK3GQWWddz4og92Ihe8oF+QbOUhrDufMVowFLarFQRtN+dckH8kADwzlPJjggC+jfmz34o31RGUm2Kla7+CdSLWDbXyE9SS1DQ/kUWADQWv
 iPrqwbvK
 qK4lMyFrZvdR8zNXDOoqxtTJD8QkJN/R/ALv7Kjv4eFutep8NQd1SyJj5igtNfO2TTNghHt1s5SQKcTKXacs1FaJQsQ4XpXlgi75KpPhesmytm1hjf8EeYA8/C8lrtKQxtYcxVPx4UfA0OViVc9ywxa3q2b9HUSjZkotY7p461qE2fosJThZapdfhUNtNkuKLa4RYZhIYMEWeY3c1wSzCSTmkCl2J53alfHpwTFuA7vLxYItAJu9ZmAc5TN0XtneT5F+Gurf/pVRYVARlOKcC80hWx74RntmHGjeLIHxaoGnvikSOx2c84rzIRSdI6trVyGQSiO3Y4nwh0u84eWxd0EaP/ybTNCm4M0zpQbDKMlJL6O4oWGknl006YQ/x29uFYtzSH1X2hlNeADolMelMos0LZWOXMiaWMHz/xpQzvoL2frkMU2V/YSC8PkKG0W0t6D4vdKqf+eY6+oA7V7REFF6gl8Cs7pM9H1E/OH0CdEoq0PXUe4vQtQhSNPRgsY5oouMfX0jkQIeE6XzPl91KeZD2AMOCcVPNGvuZudKzP/feYF8P8EouM9lnoRYewf695LZrcePISKEzthi1UjJcWQPvv+zhX9dzRVDK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:02:25PM -0500, Yury Norov wrote:
> On Wed, Dec 02, 2026 at 08:50:25PM +0000, Lorenzo Stoakes (ARM) wrote:
> > Yuri - you may have missed the below because it was sent as a follow up to
> > original feedback, thanks.
>
> I tried to answer this and some other questions, and summarized it in the
> html here:
>

I guess I wasn't clear :) I was asking - what are the user-visible
i.e. functional _changes_, I didn't ask you to send me a 1.2 MiB HTML
document :)

You make a userspace-visible ABI change here and don't mention it
(cpuset.mems, tmpfs mpol=, 'N'), or how you tested that everything still
_functionally_ works, or why you're doing any of this.

These are basic questions, but I really don't have the time to repeat
myself over + over so I'll leave the review to others. Thanks!

--
Cheers, Lorenzo

