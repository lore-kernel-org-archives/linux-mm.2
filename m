Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37367606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 01:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBTQ2ay9
Received: by kanga.kvack.org (Postfix)
	id F1B1C6B0637; Thu, 17 Dec 2026 20:44:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC6446B063F; Thu, 17 Dec 2026 20:44:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB8236B0647; Thu, 17 Dec 2026 20:44:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B08EB6B0637
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:44:15 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2A2A68054B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:44:15 +0000 (UTC)
X-FDA: 85555408470.15.A068767
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8F343C000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:44:13 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eBTQ2ay9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797558253;
	b=i8N6PxLGsikUAv23O0vCyNAZxEywvAcWreJnW2ZyIqHxjqrtz5vJ6lsnHiLliorus2jHku
	6WdBBIsYLWsfGbl+gX7iU/zZUO1I0IJ2l5hsyZTrOiTmeme0FNMzn7Z7bDfgp3xvR1pqsE
	bACE8HHs4EGQb5QEJigPyMNRB0YXB1g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797558253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b+S1baTjauJa5WsYrJ/M1ZKufSpRRE/J7f/yYCKa9bM=;
	b=m2toWmdl3t1hH4hRxrrsDMz6uQMdx6S2rJSQSY6s//uLPyRyvjNiElbOFzzxVtOLp1ZIGv
	MmJlmaSrbQy8hn8ydh/cDs72NiMcvgbmMyd0HGv91AIh9VlgzkJM08doGx3M52u/YSxwa3
	tQGqfvqOFPxoMO1qctP3t+84GW8wX8o=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eBTQ2ay9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9EFD41628;
	Fri, 18 Dec 2026 01:44:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A8BE1F000DA;
	Fri, 18 Dec 2026 01:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558252;
	bh=b+S1baTjauJa5WsYrJ/M1ZKufSpRRE/J7f/yYCKa9bM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eBTQ2ay9iEkI6litLR893umKfinGkdk2iW4MiXR0nxE+O1QVwvWTBCdFp35InhUKy
	 f1vhkYFDGQIeSu0fc2j6jrKxu2FOcsYiMLeg2OXpmGiUoIO1NQmKTga9l0DJxHgkEx
	 sbB5yQWlsGOBvL/LS3evhdTPjcI68+kUFPOk9TGC333x3kbBMYvx8sTCKc6vlUVtRo
	 JZe224BiFRocv8ULakwD/Wyk+ILdZ++DCcMv5KYgXg00JvzEOO1WUWlkGaCLgxLAmY
	 B8UM9CZYHSpv6J8pQbSG8twlLZ/WNoWB9edj0lXydG3g9vl1oyORjS7EuU44AK60Bb
	 ZG7+g9Anx1aZA==
From: SJ Park <sj@kernel.org>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: SJ Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	"Rao, Bharata Bhasker" <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Thu, 17 Dec 2026 17:44:04 -0800
Message-ID: <20261218014405.181989-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217162653.zdyplmjw2grjpz3p@offworld>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8F343C000C
X-Stat-Signature: xjnway3kh1ip4d1qko5gzo545bp6sfck
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797558253-166278
X-HE-Meta: U2FsdGVkX185tRGNTRT66eax9SAwu1d9L9mz9ADeBl5jo5a6GH3BHEkW+QU3heAcyEbIB51LO29gwQ31WNwuwGb+2+ICVGsBuW2rdfnq6cK2WsVcI51j6DIn5qROpq9xnTHNPNRiJec/g75Q0e2+x7VKYoZcEFLLnclLYUg4J/yQZGD7B79ZU6moLV+jt6b/lcxXILqVtk7lnXlorB01HoiDgL4QWBgYVFxYA0AbflYt338dJODexDLAOep2qJX408y2tScdbxXyUmbxMvqCnoQXVJmjRZByJ6QERWPK3H2OkRad5cOp9i3wayqiOVD8w5mMjgrURJIXgSKI5zaS8DqGQu/ztCIBVCZmRf0eTgKsmgqdbNoGRFiagU8HsjNLenLtFrquWWcvmN7OB6ZPc6oCIICyfbYHOZFZewm8mljsLT2v0HVV1HONfJWe5xMgFM/1HsKjRLwuBm0hcrDfne8GMwV5W05S3FyCmfcPm0tE2H6fqrSPmrTnrSDecWmBfaw1ClE7HJfOggSBgrRrJ/YYS5pQIsmcjZCzstY2Vogx2gOSlPtTNx1/DbzBamLu15HrebA6v3Svoqh0ReS1fuHIq0Rr4qR8tcozoTwTfLEsGT5NCBTjSqNluxe2Z/ntFFKuvdE+29pEn7mUhQ4m+oS/QGJrmamWDPawvYqDSjYEtXFWOXg08fwbmf4VgE0SFqBz8I7LtAtCFC1fMRB0wzGfiOVYMUKDHRwzVJuOsgU9sEDXM9c0VmFF0hIVFeGhfhuv96rauCcSRdsDwGad2IDb3BSRIKkynacB5S0L/swnocbHUrZZprZFwJQdgqsUJZNy1CGqXCYkNlHP7WkEb7e+ZXH6GiGE5bmqeXPZEVnyFyrKAi+RllvJj9W/I6VmCIj6F1vZUHLBUUwRRLWju2+ESNAfxXeYhP6SV5BjMDULFx1ib8aBrtmHGg/MtMJUAP113SgHLVJeN3p5H8I
 dkqjyDbC
 dL8/9jFmMtKjqS2dCnyY05H/P+vCdBKj8bmR4y2Ir2OnHFD/9LG0azFccG7+yYDNGXmH7mhpDY3CTWmJBRnrNy9uUXvbGZBOehh0bwJV8EABlGIUNlk0hAdnOI4KHsbq9/1mjMTQMoNhqbG0PIXSbRGKL/mDQ3d21uI6rkQyhsj0Vl+gEoIR08k3BdugSznjzSK5w8NXbBALJO5194Uta2b6YiTOSjRqiDXdJg1CuMoa8ASgUb3qREZVglqhrn7lD7S6lL4A0INJasDkboiis91YI0rqGfhwJygOODo7ztocTL1unQ79394XH+ZjuntM4Jc6i5YC1f8IRvcbDQAk4pQwZJC16LmnISvacNI7pafll5RTZZNvETdQyg9NpjwkARMEeZFv15extxlKgzxaBnrvAeI9vGJQP5zAGNfk8wE4npxH8Kxw35juGy2zytRseVuvgtniJnAMrUTW9z/BIbEhWFAa763elXCo97crIpwgLrlecURHa/5VD8R1j/AKIoVdgrUGobdMLgX9hTBkTsH8sLQcPMqAz+LyJ1+SnMZ7UyPD+GdKWWOC0EKxK6CRv2Dt2/Wc6Ic6jfCbHVPQK2GUVbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 08:26:53 -0800 Davidlohr Bueso <dave@stgolabs.net> wrote:

> On Fri, 04 Dec 2026, David Rientjes wrote:
> 
> >----->o-----
> >Davidlohr provided an update on integrating the CHMU driver with DAMON,
> >noting that the CXL portion is complete.  A recent DAMON patch set from SJ
> >enables external information collection and saves approximately 1500 lines
> >of code, though it alters the request-response workflow from Davidlohr's
> >original approach.  Davidlohr plans to publish an RFC in the coming weeks
> >and hopes to present it for discussion at the next meeting in two weeks.
> 
> Because of time contraints I uploaded the series here first, but I am
> running benchmarks on a real device, and will report them as well as send
> out an rfc with a proper cover letter. The branch carries SJ's reporting
> patches from mm-new.
> 
> https://github.com/davidlohr/linux/tree/chmu-damon-rfc

Thank you for sharing the code!


Thanks,
SJ

[...]

