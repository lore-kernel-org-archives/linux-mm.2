Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90625606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=boER4Yan
Received: by kanga.kvack.org (Postfix)
	id ABD9A6B05B0; Wed,  9 Dec 2026 10:39:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A94D26B05B1; Wed,  9 Dec 2026 10:39:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ABE16B05BA; Wed,  9 Dec 2026 10:39:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6CDD26B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:39:22 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5EF0216042D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:39:21 +0000 (UTC)
X-FDA: 85524853722.07.5B7CCEF
Received: from seashell.cherry.relay.mailchannels.net (seashell.cherry.relay.mailchannels.net [23.83.223.162])
	by imf10.hostedemail.com (Postfix) with ESMTP id DF753C001D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:39:18 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=stgolabs.net header.s=dreamhost header.b=boER4Yan;
	dmarc=none;
	spf=softfail (imf10.hostedemail.com: 23.83.223.162 is neither permitted nor denied by domain of dave@stgolabs.net) smtp.mailfrom=dave@stgolabs.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796830759;
	b=mfpmHFt1e7kBtPzT1svwdJHT1BP2nalqMpa4DUFgDf5qJdsZXWEJlVh94Vgilu0NzPgO5L
	ZPgtASipikEwY9kEzySkAm2YGfUIP+3aht2TelqTaCBdHWS8eCI88BtiXBfHB962SfTw+A
	wTNqzXP9dt20V8OrsZmwry5e0GDovXk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830759;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7dsCm563CJsvW1D3SZ0yjQGLEUcmHVeTe1EiZUwPEnc=;
	b=dlj3Ya30kjoEKWhe0iTYnvxVrl8l6sPt+vRZRpoxtyq3lxRYXlA1PwQY7s6wqyiEDfH8D1
	UUEuvQxujVEbtYwyB23B27OTtemuDD2kPKv59ZD/qHnYYD3a+FSbpNhoNATh0fCd0n55D5
	LRbjo7MP/T5U36ZhsALK3ZkJeg88wcg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=stgolabs.net header.s=dreamhost header.b=boER4Yan;
	dmarc=none;
	spf=softfail (imf10.hostedemail.com: 23.83.223.162 is neither permitted nor denied by domain of dave@stgolabs.net) smtp.mailfrom=dave@stgolabs.net
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 558D462C51;
	Wed, 09 Dec 2026 15:39:16 +0000 (UTC)
Received: from pdx1-sub0-mail-a250.dreamhost.com (100-96-10-35.trex-nlb.outbound.svc.cluster.local [100.96.10.35])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id C00CC62AC6;
	Wed, 09 Dec 2026 15:39:15 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Duck-Squirrel: 67b7738350117a78_1796830756053_798875340
X-MC-Loop-Signature: 1796830756053:867202123
X-MC-Ingress-Time: 1796830756053
Received: from pdx1-sub0-mail-a250.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.10.35 (trex/8.0.2);
	Wed, 09 Dec 2026 15:39:16 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a250.dreamhost.com (Postfix) with ESMTPSA id 4jl0PZ3WYYz105H;
	Wed,  9 Dec 2026 07:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796830755;
	bh=7dsCm563CJsvW1D3SZ0yjQGLEUcmHVeTe1EiZUwPEnc=;
	h=Date:From:To:Cc:Subject:Content-Type;
	b=boER4YancOoiIxx4gYQOjU0TcaRz+5kswNCGlPZp+zJH8+VLYs+2j2cQ92yYAfSId
	 u+lXOw+6C6Bsa1MCSAmptLw6VqwojVA65GSh7vwnuc0hLuWzN8mnTrWq2R2+QHuRWu
	 iUUfbEKX0W1/o6fNtBU3ALmUQ2p0lJiN8LeIjnzQIVX7ZSH5jXhmsd35L7Uwdxip+0
	 30eD4q5L2Uf7HsoQgpEwsIgje62Q/jpi0eZH1qkuZfWsdbUyuQz/dHLfrwCfaHXzQX
	 SGBDcsasGg4reI3rJRgOMK3+OicVRFphzO9Mivk5QbxYocI98F4HzqwtNM5Txbb5QZ
	 ZHCrxXjIdLC+g==
Date: Wed, 9 Dec 2026 07:39:11 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: David Rientjes <rientjes@google.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>, SJ Park <sj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>, Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>, Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>, Lian Wang <lianux.mm@gmail.com>,
	linux-mm@kvack.org, linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org, damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Message-ID: <20261209153911.ri6bt5hhdmnetwu3@offworld>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
 <20261209054944.88433-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261209054944.88433-1-ravis.opensrc@gmail.com>
User-Agent: NeoMutt/20220429
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ch9okqe14qjkiccayiz86d8zmcnbmdbe
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DF753C001D
X-HE-Tag: 1796830758-410260
X-HE-Meta: U2FsdGVkX182mRS/tEJYoZNfXAx5k7gQDiZEIVq4lKHR3T2Ia2RTqlv85mqH4hAI59I3XqdxPAj+30iJ9r3bLsiwK1lfuALXW7cebAZl3xWiqRxYz2stga3I1XjDmJtCMO2MIS6rsROXHlfRHK7mq+1lVpjEE8GqPIuOGctjNgtcQdJce9f6oSU5+V9MvTzg//xlHs5Z/Gr90e6roV43C+wqh0Q6NCspABaM7QVLf3hKSy8hewtJyImaA7ulEVIBmOLidIVzYOxaj2qjLLbAT25KRv7WU40BTtylk/vOSPkcPkfuaOCWlOCC6zfPpvk1ft+20Y1Fz31sJtOAXYeViJypfpkx4q/KnAXiAp3gen5JTUHN7xYSa5VuZlGXIO15Ii28VTSu0yFSnEbkeuEPVTdapXwG347keP6dw+iWgDcMZmoj2G/Ct09fHW9bgKR/2lmOHvLzvjgF97mkwCOCU7ME1wevK+/Tpohq/TwjWmPtVz/wEwVUbHV7ILSEZEKrJHZck2Gwc4LvJopXZ+AlaO2hIKcYYturegDfs+Uj5PIk1SonsJSNM1XeOZncL3t88ndBb6kV+zpl1rX9K9IkJ/Alg11HIbrwp4e+YwKD1qE1bpLb3Uih8aIsSGT7sI962x80w+RgKtE3b60p4ZKTaSx34SxCtC8ftvacNdxaosV1wXF1D6IBHsY4M33Tjmt0LvfL+M99VXek1EBOJFeh2mJlsdaqiWQC/lPKLJZYIRd+2hOrbJfSPpDuOa8Dzs6Y02hlA0o71SrWlCqmp3dA2ykvuYnphkQwUqBgn9na22iH+5UjQ3AIeyhjsIsvqeB4fbRhNLxFexOdcOT8Y6lrw4PeMXmt+E8oUHSKLR2X9evvYWWfWjshhfYLTw1YRUoz5sfGjGE2fu+o6V7b9lcdtwj2tDnbjhWVs/hcO8cCvIXbp0o0v2aH43a9+IvDSEN9R0ZcMRi4o8Xvj5DMPqB
 piyruwLx
 YMAGy2aEU/e8NIGyQjNoCwQKo3ESrwjQ8/uVS1ApXpBhMhkWgZfECU9vyyRGP0AvfIiUJprH7+z5nbn+o8bKfjRYKnbFguBCt29KtaEv1wN5SQG13WCRh04NJJ5Inrh5f4UAzdvlWYyFu0EfeYSEDm2fwk6R3QvN04IW0Z7pFAlr4pW7Bk9Q21DBx7WPROp9Pfx1lUsgz8COHuDD/o2emTvdg7dLxEfpwala2eAPkEcOf54/JfmC4wM8ggqK6CSozWeCT6pkBxsgMF9liaY/tGoQZhsdou7pmEEaZcWVIIhZ0AYamGo/rcq0czwbn/jiHQeURNX5+2iMuwICHTzi3eCzFO07Oh4YGRwukak/rv+aCha3GbaeC0J/Du5Y2bSzL41spuvo1UbfmJbVP8HEQS8kEAEQX4UF4RgYTLF/xuQb6R0PunXYqtB/hIfH3k9SiYO8GCQkbDIlZvrlx/s24nVn6HaeIF5hos466n49GDnJwsrV7fyhPPrhwCc+8ySFyR07H53UrczoWLNVQ1OkXy20gtA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026, Ravi Jonnalagadda wrote:

>On Fri, 4 Dec 2026 16:11:12 -0800, David Rientjes wrote:
>> Davidlohr provided an update on integrating the CHMU driver with
>> DAMON, noting that the CXL portion is complete.
>
>Hi all,
>
>Two questions before the next meeting, so hardware-sampler work
>converges on one shape rather than branches.
>
>- Davidlohr, Jonathan: in the CHMU driver you plan to post, does it
>  still deliver its records through a perf AUX buffer, as Jonathan's
>  driver does [1], or does it move to a different interface? With a
>  port of [1], Kunwu and Lian's perf AUX API [3] and Kunwu's DAMON
>  AUX backend [6] on top of my DAMON series [2], the reference in
>  [4] already delivers CHMU records to DAMON through perf AUX.
>  [4] combines those pieces in one kernel tree with QEMU CHMU
>  emulation, as a reference the two shapes can be compared against.

Thank you for sharing the links, I have been working on top of [7],
but extending it accordingly for chmu (ie weight/count factor). I did
not know of the existance of [3] (and I see the appeal of one path for IBS,
PEBS, SPE and CHMU).

So for the CHMU integration I'm working on, both. Userspace keeps getting
the records through the perf AUX buffer, same as Jonathan's approach.
What changes in my approach is is underneath the hardware control (config,
enable, hotlist read, interrupt) is split out of the PMU into a small
per-instance core, and the PMU becomes one user of it. Then other kind of
user is an in-kernel client, which gets the hot units as HPA ranges with
the count the device reported for each.
      
The DAMON side is such a client. Instead of using perf, it reads the
hotlist from a kworker, at the interrupt or by polling for devices
without one, and pushes each range into SJ's report queue with
damon_submit_report(), with a count added to the report. A DAMOS filter
then lets a migrate_hot scheme act on what was reported, and under a quota
that cannot take everything it takes the higher counts first. There are
no perf core changes.

The reasons I went that way for CHMU:
   
    - The device already did the aggregation. I want the count and the
      unit's range to reach the policy, because that is what a CHMU has
      that a sampler does not.

    - Interleaved regions. A unit of one device is not one HPA range
      once the region is interleaved, a 2M unit on a 2-way region is
      hundreds of ranges, and each has to be found per record. Your last
      commit says interleaved regions are not handled and the records 
      keep the DPA, which the backend then drops. My series has a DPA
      range to HPA ranges helper in cxl/region that does this in process
      context; it would fit on the drain side of your path as well afaict.
      
    - When the consumer cannot keep up I want the reader to slow down and
      the backlog to stay in the device, tied to the scheme's quota, not
      to a buffer size.

I hope to post my series in the next few days - but getting real testing
on a device with CHMU like I did for the pghot experiments might take longer.

Thanks,
Davidlohr

