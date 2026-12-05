Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 503D4606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 05:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=Ess55nQc
Received: by kanga.kvack.org (Postfix)
	id 585C36B00EF; Sat,  5 Dec 2026 00:43:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 535FE6B05B1; Sat,  5 Dec 2026 00:43:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44B636B05B2; Sat,  5 Dec 2026 00:43:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 200576B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:43:41 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 92FDF802DC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:43:39 +0000 (UTC)
X-FDA: 85508837358.04.D9A9318
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	by imf06.hostedemail.com (Postfix) with ESMTP id 1D188180009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:43:36 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=Ess55nQc;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net;
	arc=pass ("zohomail.eu:s=zohoarc:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796449417;
	b=fLVh0UXreHW3FrVHN2YCRhSMOFv9ytKUDzixmVTPVHECZQJn5mnY+/wUcVJfnDzO3MvAoo
	XIw5bh+dw/iAI8enF1UZ1M7lAXLs5LAkUUXGF2Sqqu3LMCvdvStYYEvSRUWuozkGmczrmF
	yW+1bvmDSfvihOt/ML00nCHIbAQAVZc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796449417;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W6JK4ja/IaTsXRSzQJsMKBqkrnj12YUWptRaap+ayhM=;
	b=RbgI11Ut2b8bJXGh00jNZ+Hi5orm+3Mbyl6+GNusuOQOFb0WLYvCPTm6gx6g4NVwtN242M
	R80ZUULdlX+G34LyrRELmq1KOFbn/GF7h5YAX42Aw8yNjncCtZkKE3O/9eYb1kiWH6FWUd
	Dczquyjvf0qD/p39gpV/1lcI1Heqv5c=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=Ess55nQc;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net;
	arc=pass ("zohomail.eu:s=zohoarc:i=1")
ARC-Seal: i=1; a=rsa-sha256; t=1796449403; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=BDJ1OhAW4Anljv2+PVHtmlWQSbNCaPFxmEIScAHUB+Fsvqxm0YMaPw9224LJd7gNYKtdu5ZREUrJBg+GD8ISOwAi519OBCuJju/6bf57vwfrKd89rEDDhuAqV+PdqZwMusAJSbipJRbE7MlCM4DGbhPUFBvXpmSu+sdxUhlIZV8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796449403; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=W6JK4ja/IaTsXRSzQJsMKBqkrnj12YUWptRaap+ayhM=; 
	b=SUiJxaNEyOKL6D8yxlRHPbWmHfYgrRo6IYJibtelusj7Iqiqg2RCUoeMhhxIOilXhogQVajbBe1eZqGlB6DZOjsZ87sBjQOavncewxvyaBAa/ADiRUnO8NHparsUwL6+V2l5X7MJT/9YqRWwO2WSovdtpRsBAGZX+APGUgNSsnc=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=Ess55nQcmZ+ew9LhpiH77sAstt0VLvKicekSD1NwaIhxjqflJQeT/iR4FNeV97J8Sk8KuTP+KKluNKRSner9vfwR8IFUYPIVBCe61lnb4ERMuMfyb1hc0i3hoB6kHvO/UpiwFAvI9A/X+zJsDhF/sXudHFHnI9gyeGneuLOvJv0=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=W6JK4ja/IaTsXRSzQJsMKBqkrnj12YUWptRaap+ayhM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796449401487315.9165074620839; Sat, 5 Dec 2026 06:43:21 +0100 (CET)
Date: Sat, 05 Dec 2026 06:43:21 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "Hui Zhu" <hui.zhu@linux.dev>
Cc: "netfilter-devel" <netfilter-devel@vger.kernel.org>,
	"linux-mm" <linux-mm@kvack.org>,
	"Johannes Weiner" <hannes@cmpxchg.org>,
	"Michal Hocko" <mhocko@kernel.org>,
	"Roman Gushchin" <roman.gushchin@linux.dev>,
	"Shakeel Butt" <shakeel.butt@linux.dev>,
	"Muchun Song" <muchun.song@linux.dev>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"David Hildenbrand" <david@kernel.org>,
	"Pablo Neira Ayuso" <pablo@netfilter.org>,
	"Florian Westphal" <fw@strlen.de>, "Phil Sutter" <phil@nwl.cc>,
	"Shuah Khan" <shuah@kernel.org>, "Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Chris Down" <chris@chrisdown.name>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a244ba7a68.543ef1cd1003811.4782663425943345551@asgari.net>
In-Reply-To: <2dfe4f8e-e87d-444f-b3c6-a6acd615013b@linux.dev>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-2-b9cc30819997@asgari.net> <1a239b2ca50.36a66e22694686.5140051424523797730@asgari.net> <2dfe4f8e-e87d-444f-b3c6-a6acd615013b@linux.dev>
Subject: Re: [PATCH RFC nf-next 2/9] memcg: bound memory.high delay
 arithmetic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1D188180009
X-Stat-Signature: 8ixfizb5jgzd9bwmy73ekfbnepnnia8j
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796449416-751546
X-HE-Meta: U2FsdGVkX18NJ7deLZ+JxXjHsZaed/XhCINY7J8lFZFmzmXoFMMct/+LMxbUKHfB5R1XDWlqVF6YTEifokM9VbOBXD+7ZtZDBlKWVcKPm0efkPzRg0nLTJ8IR1jhU0ITrHZiCvHYGWGveVvxOmUb1G6HhOglZK9JQPvNVYJTHrvkASY0t+6d5oGs+XHm9UoaR3URTk1T06Z0eQg6EQR7fkzWY51Bk/k07y8dHircWN1nZktFn3OjbNohErh5N/65d04N25KXrRnqZvdqZ0aIdD5bSGequMPYsxlUBjWXJG8+wVk9ZDxhlLtbOwk5vibh9X9sclbwP7gnjGFvnH7eTdYmgomEiP0u2bou4ABiZ2GK7I5KoAEH+5U/3seWEFgH9EMZIouCFt2JG0+1DpD3mFMJ7dnqBA2FpkFpnMGMwoP6II2UqpW0FobpQ4XvDtD45YZXyEcZRlKgPYZWzLdrJzXQaWdsT5b8RuxsjCHpBSGvAyJFq+bFGxlS6M7vXhUPtnClXM1hkJmyY5WJcNcfQ0qUhLgDRcgP8/4JUhtcC9N68MDyfOSgkpPDRjXPFLLZQllxR4RuxLqxwY+lbaYFabTEV9KdG0ASObHa3zprjFd7GTLkrQsOwjqj44lqUhOM37fVmNRtENoIADmxfGqQU8k9vn3nsDsPz3l9ydsKoRFPpiKPgDgsS/ilc5yG5rhx5INhKrbWSyBwFzvhh3UCcB+QDT56R1gSvY7qVPe9wcK2DFSINQo2A0V31GDfOgEk/scy7d/ZjmR2EpHCQZlCSs6uPlpqCEpmG+8J/S/DmIFZ/RssVYvlhaw9Z7JASMncfrZVKDIHLKKrMu9aSD7N2855mUtYpW4f35EEmwS1oLUpYMNa0YhqssjTZ1BS72ENwKDM9WU8X0ckuS8xA3KgjrPy7mkv6PlQX1eLwqzejcTLEFZ8M5Gb04TZThyIxEF7l5F4cORry1NN2b6ALGI
 oXFB8LGS
 /PlZgYL6lWCv4zaTF0eQ6gJ6gsbzg97jYixtGwtnT/+pUW6TNeRYmot0do0lVcvsP0FFvQpLjiXT755/oJoXDsCNAgP13m1qDe3WJfZMmmTQd3jzJoaA55XkVIYx+xopYa3OBJO+wZu56pw0qN44SRZeBy41sIwpZPvQf3wlekwsJhxpksgnHynBvUZYg+lLW41Z6xp71+F5WKyMORICGdTlz8xNHPRchChYS0e4EKTcwRMhfLnAhRuCWkntzx/osqHXoHtHhaKjliTZkcviv9NW5CUyPm7wIcspk8FrBv67rmSZEMHh/ck6W2STMO4ZowShxa+yaekAAH7k0b/S0puiUzHRJM2uapWiVf2d08F4umwRagsvnr1xR4jc50syWQ9DDteW2rS+4Rv3gRTXu7JJDff3z3q235GKJJoihJXsASrvrvI+gsB8A4hHfn5xnDIs+qgTQqmAEZ5/cgBPCCOyiemyZETYYcPhnr7k5R7fz6iK+y6ov3n0e+fmsfAncPA1EUwM6I3oqRrTAoj1S6Rq7a7DsiQ8sphxZ/S/L5d2rsBk+pGTFYBFRYYzsc9EJmZqKfVe9P/wN9wNmqr2s9iEM2Hbq2SXCD8bLcP8xPDdvgThuH/8lPWoqpeaYplupZ2L/EYNUVZZJuGuoMMYnM1fLZ4YkYXPRmgeoBse7o3UDRWeEN6r+o8DsUg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hui,

Thanks. I'll adapt the KUnit test on top of your v2 and cover both the
one-page debt case and the overflow example from patch 2/2. I'll send
the test as a follow-up patch once I've run it.

Thanks,
Alireza



