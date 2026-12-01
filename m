Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6372606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OReXMyoS
Received: by kanga.kvack.org (Postfix)
	id CC3A16B00EF; Mon, 30 Nov 2026 20:13:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C73666B05B1; Mon, 30 Nov 2026 20:13:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB0C56B05B2; Mon, 30 Nov 2026 20:13:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 914336B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:13:19 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EF8A980CBE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:13:18 +0000 (UTC)
X-FDA: 85493640876.19.A8174E4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4E08018000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:13:17 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OReXMyoS;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796087597;
	b=GYiLf5PjcgE3J+hsRI36kF8ReqhjouA3qu8XbNUjFRu7/wrY0y4qLqAtq/YeN21/CF//Mk
	8jDGSuzRprDAvvjCj13rGBf0c5CzNiiLDPsBtRoc10/OggUgpn9Kf5QEE231N/q3guqqEB
	CMemm8tuuVHo1gawBDuzplEIBeUQOpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796087597;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l5rQR+Z6ZQwwm7t12ehHKZKq1c4xCYzK8SFRCMeuDmI=;
	b=5+l1ZoJ8RjHg9kYebjNt40aiFTATB8igJhbA5OjLaSH4IRz/SK+Cf2OchGcf73CAYCkrlc
	hLK/8udbPXxvj2Tw2K2BxVkRiGeaibD92cWIFhPxFYz/zsUdSZJR2T+rXOJaju3EfuvMx9
	3+UXQSVJX9ZPceWNXeMhzbXeQtJUfoA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OReXMyoS;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF81C6121D;
	Tue,  1 Dec 2026 01:13:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8F81F0089A;
	Tue,  1 Dec 2026 01:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796087596;
	bh=l5rQR+Z6ZQwwm7t12ehHKZKq1c4xCYzK8SFRCMeuDmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OReXMyoSM9RPjD467zR4i97+5Ir1S4AnjV/59vN3oXyEuDYIEoVQE4FF0yXPOhw8G
	 WPJy9Zjvrw5EVcYHBmPrrrmcOGd544uI1oSmVY+vWYIC7pNPKnMrzLB1bNyJDOPl/9
	 UGYyXY2iduaumWsTAerCGf5/CNuzhaOWhNbChNLIEA7T+RKkoalAUVY6gdesnfIEGP
	 4LqloJdE6b4mej+qMZjSB+R+HI9HIzR0NhMOKVkoZz7ChAJeqRAWOMEczM9/zqGM9W
	 NoUvFbpfq3zzz1kcdTMs7Ir5sStelN46KaXp99sKR08N/IC1Gk6NB3eP0GA9BkEEg8
	 ceZWww7mVtxHg==
From: SJ Park <sj@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: SJ Park <sj@kernel.org>,
	rppt@kernel.org,
	linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org
Subject: Re: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Mon, 30 Nov 2026 17:13:08 -0800
Message-ID: <20261201011309.120094-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 4E08018000A
X-Stat-Signature: niq3qik4365yjh4nhudpjbaphqz97jje
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796087597-788342
X-HE-Meta: U2FsdGVkX18T8WKJYQUtdf8FoVL9lnr5CJDeSJDFJp+wR3AbwzeFaoy8X7qSnRyZDo93u4OycfBke+eWbNO7b29+0bqCinPVNOb+5imjAP261hGmf5KqwBc/qdjz6Ka5Pn2j4aj/fuAR9j8sdBRBkbSqNIAkM9JxgoEJ6eZAZXrvRV9Bo8TCGsXBYXWmRmZcpnFFKxxAdgT8XSDo4oXjTPRKLFFQDpGo6TcWQ/6bt6yILYw68//3DlnwTlKZ3aOPjyPG+4ttSMntR6m2ND/jB0VTsSCXk7rT9YGynU8CT6CVgsMF537o5KdWcKjectNciB7vouVLbrGqWdp8mzvMZBQDF20BgjzPnX1t3UgwoQhhPQ/jBS62V+l5M5jUVQTyOgzml8du3clbybu/KgbUo+/m4xTc17uZoWgM2umVeE6yrJRz7hFVT3RSP5l8V47ALqZcSCdrayvN4jklN2YNJ5cd6HXUmC7npxUKq2FuGb9LS4Dm5WAuI8NJspsSP3BOFfRtirki8DIBjcCRDwwmYeX443g/Z2PUcs31cligKJuf6yJVeJ86s1MX/cF+dmbdAlm6BW4+cddryr6x5x2JgSVVaX3whTUQW21F5aXI6rZgLe4panXFniaXW2AyP3Hvk0d2BiCrzb4CwSlRgGuOgTHBh7pJdtDxj/I3vm6HSIp048FEj6hS+xaRtO4SJLHdRp6m2o2zBXgOHX1od3DwplAc4MuYT5+jtumb72sgSNJ5ccx9ACuQa+fYDg6XyeW/PRUMsNVrP81IFfkAW5ZngPd2pXSTPo1/pvPlGhH/y30oKmyD3TmhaQVv9BpMno0iF8tGwlyC2hE2OYyyunit38X2Z2v71sNHrPViHWteZM2QSZGKaLEySUD/YhdbtxEDRVn01VPPGebTZSw8VeEPuuSjFQKrcNHSvKl3+m4Kv5d69npVbstCUTx+6R77VZ22VuWgMHbRlnIanGqTGr9
 tUaOJF9Y
 +YK7QGWlvtS5+3ZI3z9cAWr8Aex0n9z3SiGWmMzH1fKuuXyAuBUYlWLNfORSaAIGK8Go+TkIFpMkYuUSk+gF2m3Be+QeuWQG079a2THysxy91aSf9CaYCdWav+nBZKS4gQSLpcsO5/lGHbbUz+0O47me2GRed1Ujl6fGKyde/9TbSg/QbC0HJLNCorERQF2OvF8ocrVCkuXJeN3YzFsiKp6uTc05qT295Ggy2ohKAS5gXPbRDDTqXY/imddrrMhcGBWdL5xKYo24iifBRalAIOsTdHQvx4jvIdVUjMUc9qmzbEf9jJG4ClB1k0Szxr+GWsymlueUTIkXgM+judxIkUxveTnqj+oYE3nX01c3OnQKqGhH3lkekR3zzHahD0bFGJtQPGDcTUJsGsL429DN97h7e9+apuhYfzwrzfvXJSpOs2wMSWdjSBs2HfNjis1Sfw8OVWcwBVbnLmP3CoNmVvt+lZxFIymyNCq6quBd5F0PrybJ4dulJf/ZNtVE8o2RMxO/45ctUy9B5yLUuQNjpvJEci+AHva8v9ZtBM8IYKNgvxVphkPcDetBpI/oKgZUUq8+l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 14:57:43 -0500 Pasha Tatashin <pasha.tatashin@soleen.com> wrote:

> Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
> MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> This came out of a discussion at the Live Update upstream meeting to
> help sync the Live Update roadmap.
> 
> Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

