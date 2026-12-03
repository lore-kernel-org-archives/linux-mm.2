Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E244606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=j5/PJVuE
Received: by kanga.kvack.org (Postfix)
	id 0D3016B05B6; Thu,  3 Dec 2026 10:13:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AAA56B05CB; Thu,  3 Dec 2026 10:13:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F02CE6B05CC; Thu,  3 Dec 2026 10:13:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B426F6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:13:26 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 368E212077B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:13:26 +0000 (UTC)
X-FDA: 85503015612.05.7E6820B
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2092F120006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:13:23 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=hammerspace.com header.s=google header.b="j5/PJVuE";
	dmarc=pass (policy=quarantine) header.from=hammerspace.com;
	spf=pass (imf29.hostedemail.com: domain of mike.snitzer@hammerspace.com designates 209.85.222.177 as permitted sender) smtp.mailfrom=mike.snitzer@hammerspace.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310804;
	b=Yry4SAz55UfgZy/DeUZHqgF20b19vL4A7UHZoudmLsW1SjRwgbq3NcE17dhTnHLWS+nRxP
	JBA0zklDgvKoRDFKw50DIm6PKjmIi1NdQKVuOh19Lx8PorOXhmqgd42vh6LYh0UYV8NA0+
	HqE1TYosKaOnV/IFQ8OlMTDwX826fhQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310804;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qaVy9/S+0U8O50SClMIi+jFuCwv27/03LNFjbRTuvRg=;
	b=Y178yzSaQ0ZrsXZTPySIGMP4qyozpIq8CPdiwKxGMZrIs89ISMKPJDWVGV6eACiA7dp90D
	3Da816crImDRBOrBp0frJv8aEGTfCmcJuBp8ruOgfERicbynBmiEFZ5oXcPpQitlswO/J7
	TmmtPh+ZNFp7rWnmMsnJprW8Q/ZRAS0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=hammerspace.com header.s=google header.b="j5/PJVuE";
	dmarc=pass (policy=quarantine) header.from=hammerspace.com;
	spf=pass (imf29.hostedemail.com: domain of mike.snitzer@hammerspace.com designates 209.85.222.177 as permitted sender) smtp.mailfrom=mike.snitzer@hammerspace.com
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9497a167a6aso114758385a.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 07:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796310803; x=1796915603; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qaVy9/S+0U8O50SClMIi+jFuCwv27/03LNFjbRTuvRg=;
        b=j5/PJVuES5s0pkzG3OKvv7cRzMhgfzJyhtWGYvnsDaGP7uOxeE8nGn2OG1qvLDt+co
         vQWS8fu79vW0KWIHms4r9jAvCbKm7q/lWUZ1hh3XkS/RnByF3KCMRu61rW69wpeZUOGU
         l05v3uwRo2CQGoadEQPvfmA7XWrGsv64Y8obnepwrM4jtXDH94Doy9BJfD2+Y4hisFMw
         97NG0qE703NLs282vABSxLWsfKtpqD/kPVIjo/59Me+YIfUEJRtDDkXdKuhkGACPm1sS
         L5Mes65i0ByL5CPuiSYjx3CRenoHQdSS95OdJLLqeZ/BZl0EGk3SKLuQkYuLdpjxE5TR
         Qnow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310803; x=1796915603;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaVy9/S+0U8O50SClMIi+jFuCwv27/03LNFjbRTuvRg=;
        b=ehoezDZBvFbp+2RfE0RWuOpBiQK3YkaC4eIwjnMBvwuBNPuJ76uoXqFYlWXhuR1Hki
         ec3v+KE6tGd23ezj/pUxgu9M0IGzAC6ULXYzlOnaFFOszGaFVpsyhvEMdy70920MwB9i
         GODO53W3TCpqU7zRiw7dfY2n8Q3OX2uB1eCf0E+zkm9pXSA5yej3NAzGElh+5JPM98eJ
         d1o1rZ3IntMx5A48G6+F12w0wFnDsDrs6z+wtnU58kqfLgX2yi1WgDQK3bCCjWUlFnQB
         6NTD2ulv1Fjy7qwC4mEzQRWFtNUp6yDuDuwqDQItC2KPzEbsr2ej8g4BESbccaZda+c5
         lHeQ==
X-Forwarded-Encrypted: i=1; AL+hErEglS/o58FDUi19K7wR/tho/saJAq28MZc+a6oJLex8mGOp+XrH+9Ia+Pg3NGOCFZTf4Ls1C+P6nw==@kvack.org
X-Gm-Message-State: APuU4Z8atbafmqbeF9bFEaLigkqJiFir4VwdfrvMOco3FilQvnvotkr+
	ztQcw+5sLXdt6koOD62VTBhpgct0aKcX4FibCprbh6OfoMOMp2wETw77og4j3/1OJO0=
X-Gm-Gg: AZFdTZe2xTlrk7kFXkw4z116RD1mK/oWBbuZoU42Q37QfFQG6aJCOi17aG/rx9aiiN6
	LF4wkxJDcL9mgLqSNtUScGvMYAcPsfMI3CDIQJh3RdYoXvggH2zSEE0QxfqT8ovaHUrqKkMb4i7
	nR9DDFD+G7LXvMg4FOBNVj08f8I+20Rnn88M4uKhC+I2+8UfxzGFymz4GJMEFzWmS3RbWWnG09C
	fQCLFcHvvH3lu8+CggMoDxAG93CGhl61NoTpkoSMNdfv64ABTu8qA4XGbcasuIIkjGJR43WCA2r
	1zltsfYWjyAwaQVXn0O5MDlglkVllFfQbjViyoCxTJoIpt3MJ/rm9J0vM+528JzvaRVeOz8wFP5
	vvsZ7SZNm49kSbOyl81KvYDC6Lme5n53VwadMZm/W89Df9yAK7hNN+y9EaUykKnG6MSic/aI4En
	4A99g01TqrnrHZoOcrGd/2ly2a5hUpIFeID3RaIbDuSw96qNmRx5scLVab3YCx4ix/U8spjlI+7
	csqgrdo8ofo073CDuNrybnd5FWWRpZFqCd3ZTdjcu1xTlmTSyq54dhNd+7A7KaVkStisZXjWuUv
	C2Wt5Z8ZbQZdItMa5/EGuAOmqgRUniWVSbyjM/d52nhewdo9EmLE173yWPmFyFptQDLqtu0sLm9
	DQsVy9ljMeA/DcuSq+Z2ZVFdQFPgan4ar20H8VW0=
X-Received: by 2002:a05:620a:4045:b0:949:8109:67e7 with SMTP id af79cd13be357-94a72337e41mr415432285a.36.1796310802855;
        Thu, 03 Dec 2026 07:13:22 -0800 (PST)
Received: from localhost (pool-68-160-167-46.bstnma.fios.verizon.net. [68.160.167.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3361741085a.36.2026.12.03.07.13.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:13:22 -0800 (PST)
From: Mike Snitzer <snitzer@hammerspace.com>
X-Google-Original-From: Mike Snitzer <snitzer@kernel.org>
Date: Thu, 3 Dec 2026 10:13:21 -0500
To: Christoph Hellwig <hch@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH v12 0/7] mm, iomap, NFSD: stop DONTCACHE writes reading
 back shared pages
Message-ID: <axGHEUegsqw42dWO@hammerspace.com>
References: <20261112190911.84702-1-snitzer@kernel.org>
 <iushs6l3mjqkq65srej4gevaf2oeazy5j5miaipy6yxscetzjd@d4ti4qgbhman>
 <avtr9YaUNyjGHk4h@kernel.org>
 <axCkYqYo0E4DzscV@hammerspace.com>
 <axE0vh_NJDG_pSM_@infradead.org>
 <axF2q7AuLuSzQ75M@hammerspace.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axF2q7AuLuSzQ75M@hammerspace.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 2092F120006
X-Rspam-User:
X-Stat-Signature: 57a1sk5wmeb6smuzyai7ofgnaa1g9pa6
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796310803-308778
X-HE-Meta: U2FsdGVkX1/x/iXiwaeO8djIwgWk/xUz2yqn4IdJ1082lBGwa3rXvggt+d9kxHX5lwYGyjYXuMblSfNF1X+YET1e3XRY+n53AWkAg8UfadqesA8hU1NZBzOP65G/lRiPEAMa/gOuFe6aDXopGXGmFgIXkyG15ddj8XWGlq3dfcReYUa/gYPltlQJC/JUqeR5S5gLqtDKU6GemrDTKyKy2h2Kev+OniDyyipfwmAeh8SNDkYAi5JZpy2xZA5ewiSBXwiuP0d5tTZYMBZIGtiE6xTUOpGpQadW5sDA5LVOd0bUqiSPDSZdD5DB/MgiuwHsdnslDibpXXvbW/8AN+7N+44Bs/3PDTAPidwUN6+pCHd147q2gB826/nbODxmq2+QiCem5+gcf/C6Q0FG8Rv+Zmc296nbNhYDrdodCWC1ra7PDtbibZrkqzsclmVcM2KTWf5ePR/+2V3axOmyTCPjhFAoNLIeCEVj1y1pJz4mGwGHLB0QwqVF4yAawbY9QVccfg/ZjhVdTgOm7mjejzN26LBtPhJrOSY5trOwYM/EVODxhATg9M9AwAb0twB45dUKXAgOUZ3T5sRC9yFnOxo5WBHkjFOWPCrzf5PgdkxXspMvrOKSvbK47/WMNh4pnrKxnyvPJR17Jvtl/bAKtJJqTPNM7mbpM3l5En4hbUMX8kPxmXkroByfHsW/B5IBwbk2qc8oh60VLHGl0yLMncXw0ENL9ZUmzjIPVm3IMfd4Uq8mE2KS7EUsjVJYGc2SaiiMqtadrd7pGx7DyFAxip+rtGeLatrZEiAvgJKaMCrqotDTLB4QUhZFn23xSOc58wgXT8H8ntqv07MJz20ziiACdmyQc7Dd1mx7KzcsR5NxRlAoSuYXNb0b10BoRkH3f9lfA8UiFAXw7H8dD70U+unTFGBhHby6s+1N6D7st0X83B9XmgjdZsxM6uEYq77W3LIIo4LzWnHSF6UGnb4HWqc
 K1fwx/z+
 5e9LcL4Fq5HDTqa8cRtYAnHSaWtSrBi5rQHmZLPhjFtr/z4ZWohamMgvs201ktTcP4gDITd6iHoH3cPCpnoSoLgff4PdpEuIe3GFvr7KDb5VpaAJwg0j9i/NH/kYvhhrJ0EfZ3rZWZDyYdsPB234ybuZspOU5Gr051EMtsDhPTUAQbegyXz7iUBTzLtE5iU10cjSQxKYiiNqOq0NPaxYTxEU2iryN/dCekJjLwpwhYjh/9TPIDM3rTLPHbeiDEz8e8t/7s49gp2D2/Qh9Rzdd18tbv/ESYDS4oxEGFXsUc0gJWyABzre9njBoPjUilnQca3xyh1w5UlbnMPD4uzSMzdTG+8MFUqSk0L66ufq0eDKgsitoxAHLgKYL4Ta/ECPMuYBnNkICPLH8szMgBfLL7H5aloyRKhILOBJUQS/NJOkFhlkHUtMcbRHPqjA6iB8YBzYhIH+N0x6D+++6xS7H8y+ohTlaQ1ToqCShRx5TfnxAsT6/YBEi+VcBkrl3aJM9Bnj/ePidv6N/M8ipso5qe7AboH+gYycEGhJgKgpUk1WD0BqE+QRhrx51lm58oDbTyztI2+wBVP05HVONxf/75mZBQD/m9WDjiHjpJsv7ZnP1TkKk4cPdyprz6ni3/MG7P3sldEjk9pd/iU/vmR+tAmbNrZPd8pheZbGYkwT9llXiOueckK1Td0oc0urJYsb49DCd0BMiQLTmO449t+0XPDH35eKd4UbKo5f+MW5jdAdE/w/ypTARFogM8sQn9whTMmsZMKdKqz4waZ4auSi8J8SmBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[trimmed my frustrations, my point stands: misaligned IO matters]

On Thu, Dec 03, 2026 at 09:03:23AM -0500, Mike Snitzer wrote:
> On Thu, Dec 03, 2026 at 01:22:06AM -0800, Christoph Hellwig wrote:
> 
> > all my points about forcing this benchmarketing code onto the kernel
> > still stand.
> 
> Handling misaligned IO isn't some conspiracy.
> 
> Hopefully Jan, Matthew and/or Christian ... realize my changes to
> DONTCACHE ...

are meaningful and that their complexity isolated to:
1) DONTCACHE
2) associated generic MM code's flag checks minimal enough that the
   demonstrated wins are not something we should ignore.

> If not ... I tried.

AND I will keep trying because these changes are important.

So if we could take a step back and not get too hung up (on there being
a benchmark that shines a big spotlight on how bad Linux is at handling
misaligned IO) I'd _really_ appreciate it.

For what its worth: I understand the concern about making changes
to better suboptimal IO ("doctor it hurts when"), this isn't my first
foray into upstream Linux kernel worthiness.  What I'm saying is: 
that doubt is noted, but Linux should handle misaligned IO better _if_
the cost doesn't come at the expense of optimal IO we do want to
encourage.

I just want misaligned IO to work better, because as much as I hate
misaligned IO it shouldn't gum up the works, and these narrow changes
actually achieve that goal for all Linux filesystems (XFS and NFS
included) without too much complexity.

Please test the changes, try to prove my claims wrong about these
changes not causing inefficiencies for the fast path (optimally aligned
IO, etc).

Thanks,
Mike

