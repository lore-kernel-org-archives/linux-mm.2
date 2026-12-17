Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F206606A336
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=YFVdU9UV
Received: by kanga.kvack.org (Postfix)
	id DDE776B05BB; Thu, 17 Dec 2026 11:27:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D876F6B05BC; Thu, 17 Dec 2026 11:27:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C76CF6B05BD; Thu, 17 Dec 2026 11:27:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9FBEB6B05BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:27:03 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1E48D12034F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:27:03 +0000 (UTC)
X-FDA: 85554004326.10.C5CB5F4
Received: from serval.cherry.relay.mailchannels.net (serval.cherry.relay.mailchannels.net [23.83.223.163])
	by imf23.hostedemail.com (Postfix) with ESMTP id 922DC14000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:27:00 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=stgolabs.net header.s=dreamhost header.b=YFVdU9UV;
	dmarc=none;
	spf=softfail (imf23.hostedemail.com: 23.83.223.163 is neither permitted nor denied by domain of dave@stgolabs.net) smtp.mailfrom=dave@stgolabs.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524821;
	b=wE0xZ56fY87mMCg+dHNcGnZp790E7wpSRptOdRDEBcCtFH3ivi3bnkMye2IJ1GTVe3wKbr
	YJtiv2hcna4UnU3gwWhXGugNZdUx2Ko+hop1undakJCbjl3ZUJGjMCnjzVZbWypS1u5/xm
	M46wYP3Aupi+hG8qr5es9Afjew9SfX0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524821;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+ohPKBwknL5O0sqOf91QkNf2oAmj9knPp+ERRM8l0CA=;
	b=8r7wg5zsUpW/be2x4Y7HCMHrzlrhHDRL6JKxxgJZsxdTANCQGLSNHJtWf2eu9VUOXOuY3L
	EJgTb4fLaSG0bP/SDxzcio9nXu+wX05i84TnjOeIvh1qQWJbgEhz4QmA8DGNsrde20j/p1
	wTGY9tHzDT32xxVW8bD/6JbUhNgUlts=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=stgolabs.net header.s=dreamhost header.b=YFVdU9UV;
	dmarc=none;
	spf=softfail (imf23.hostedemail.com: 23.83.223.163 is neither permitted nor denied by domain of dave@stgolabs.net) smtp.mailfrom=dave@stgolabs.net
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 93896803222;
	Thu, 17 Dec 2026 16:26:58 +0000 (UTC)
Received: from pdx1-sub0-mail-a203.dreamhost.com (trex-green-0.trex.outbound.svc.cluster.local [100.100.223.91])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 1300A800452;
	Thu, 17 Dec 2026 16:26:58 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Thread-Abortive: 1b6233fe46d0c141_1797524818379_1996269584
X-MC-Loop-Signature: 1797524818379:977772853
X-MC-Ingress-Time: 1797524818379
Received: from pdx1-sub0-mail-a203.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.223.91 (trex/8.0.2);
	Thu, 17 Dec 2026 16:26:58 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a203.dreamhost.com (Postfix) with ESMTPSA id 4jqx4w74FQzQS;
	Thu, 17 Dec 2026 08:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1797524817;
	bh=+ohPKBwknL5O0sqOf91QkNf2oAmj9knPp+ERRM8l0CA=;
	h=Date:From:To:Cc:Subject:Content-Type;
	b=YFVdU9UVbGffqDSez1Yrnqwk+hrDc+HTY3/63hmBGewOjn3EVaFni7/uBP0N54Uvt
	 k8hRLMFDtFyt5fHQuTxmYGL7mgRPh23HnVIv28m6rzeW+uYEJG340PLjfgMu9DKhb7
	 Gfdz78AHjIljDDQR+Juig4zVcfHA3JIUzb0g8dWcRSQ1XzDxEcgsluohlCNDrrDQYK
	 JR6IZmMMCfJmZf2n/tVoh6hLWtyPrQPKx0V+siOChDBZv5IVrJ1C+UfqqKt/Fc19vo
	 yYhq3c8zZxNoxACi7z1pSe6YELd11hDrnK7HPPAdp8glZqhZ+vo3xH7cwGazW/zSve
	 /tnxS/nCeLWBg==
Date: Thu, 17 Dec 2026 08:26:53 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: David Rientjes <rientjes@google.com>
Cc: Fan Ni <nifan.cxl@gmail.com>, Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	"Rao, Bharata Bhasker" <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>, Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Message-ID: <20261217162653.zdyplmjw2grjpz3p@offworld>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
User-Agent: NeoMutt/20220429
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: u66zf7gjwzbni3c7uq51xyu467g4rnz9
X-Rspamd-Queue-Id: 922DC14000F
X-HE-Tag: 1797524820-30944
X-HE-Meta: U2FsdGVkX18+nSboWeJATsJ/CvqA43aopN5UnVY/9pBoZZ/q11NZe6RSMa/85qH/e0kNr4WnADaO/UHWyny3A/Nova0zyrZv9viD9MXwX5vuN7U6JWUbvPx61S6M56Txn1eA8aDBvTVdUc1vHGFqmqSyH9MVLVDkL90yIC3DK9dWaRfeCOfOPd+U+np+Kjc+XOAqIKpz9kbNZ5YBBrUGrWAsHY/H33OBDahBmaISf+xYdS2y2GHwdZ7bI2i2Ht/Di6U+0bvFYVWNoaEo1L79QSvmvP8JmEK57Spn7jOmT+ROB5y+mFdZc+I5SMFGAwsdCKJGIbEU3DUIt4+rRavn5FyC8dZdAeBoiBIU5KjeKQ6IrJp+46PCFSUTSSfFyu2MvieYkiBAzVRfIWFA0WmLJdZfePFlCUtu9S5plm5TdXT0E3D3XBcVyte+kBmAOTNl/CqB/0fgSYC4dMYqG7UEVrCzoJiC0vitvDqRCSAV6eQ7a3uVZy4tXMQvIySEN9TrHymtwAH/4s7iFvHdDM2/vEUA1bAEeqiDUqbJ8h9eIISZp6mH/ESaQBtHQ4mFxxS8np+CM8S+RIyyhWgEiYfxvB5As8Hrqbu1AiLHyAqShw+7Tl8q7nQ2eGi3AttEZvEzcw+c3IAW/ZJEuRimVq+KXronLGILTKUeBon57IFhCCTD+apK7DLJ0PBf3bI4TXIBoKNqcpipK4yp80nFIdrklJeJyK0AF0gCcG+S4JmQqH1Sp+oceSesWg9k9gDjicx5Hym9+KWSbgR8ClS2RnEHXCXYbZsI/bM1vfXisfSwDIGEbJgTb3ACjYnvr7+1xlCFrP8aW/UWlxE2nOAguiH+UbWoScPh/g3eUvSuvPJRSG12X1IDmgrx9HESZWoE6HdvZA8wjQDHaoyrlb0k7MYfYy3jcpfSD3/Kk1HNmTYiQ8+OOdDLpEceo1RsZndvN7JGOLQ7L8RwUhEVvQQzcMr
 FGmBk4x6
 PU1AiwyP0DIYoZCqql5BRKZu6ue1Z2mf1nD+bjbHCkjrvn0IKx7RuR1UlkpVy0cOVWmmmHXYy+IbaUYUXqPDat0M/cgVXYxxisyx69JI1ojjWd7nQqyv+XO2P8yZg/rN+53vq3InVB3KCNshLT0z9C/sHOoz+htutxbNP8rz0HFgEd46G68vKsK9uw0yy/KRpjAugni9OAy5Ft0UHaob1DneF6lJEppyO6XEh8OF4bHbltdlwDJNj/YvFqagf8kss4MJmdKx8CfuJUUXfsAbXMhUtR9vKzJVb2tkGsyms+SyhxoMhhIA6v17aMMw8znFysEAHbySqDcr90Vjg43sBKNMKzwhfW/aI6+hWsYue/btkq3v1OlwPXD43DnxqORHgoNY+66ABjGzWvPMYhRAZWRA9aPVvGpDmdWDGeC56zhHfiSmK2Y3ABV7M5NZe1alH2tkoURvV1T+WTz+NbbYGvHanCLNU29f6hTdxFsGSibBY7EHoPZnOvBSQ88ob+Mf6dN2dLHHzZBij1rpmysbP1Kc8+MyFKQ3nRkHcgzlxs3syXRM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026, David Rientjes wrote:

>----->o-----
>Davidlohr provided an update on integrating the CHMU driver with DAMON,
>noting that the CXL portion is complete.  A recent DAMON patch set from SJ
>enables external information collection and saves approximately 1500 lines
>of code, though it alters the request-response workflow from Davidlohr's
>original approach.  Davidlohr plans to publish an RFC in the coming weeks
>and hopes to present it for discussion at the next meeting in two weeks.

Because of time contraints I uploaded the series here first, but I am
running benchmarks on a real device, and will report them as well as send
out an rfc with a proper cover letter. The branch carries SJ's reporting
patches from mm-new.

https://github.com/davidlohr/linux/tree/chmu-damon-rfc

Thanks,
Davidlohr

