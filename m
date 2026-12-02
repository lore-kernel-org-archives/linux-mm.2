Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45517606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:54:39 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 616936B05B9; Wed,  2 Dec 2026 04:54:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5ED396B064E; Wed,  2 Dec 2026 04:54:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 503206B064F; Wed,  2 Dec 2026 04:54:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E3DE46B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:54:37 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7C7A3A78E6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:54:37 +0000 (UTC)
X-FDA: 85498583394.07.0EB971C
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5466540008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:54:32 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205275;
	b=vl/jCWpSAAPzRRq+IgXalv06A8jQEvH1waIbhqyw5ow1NAH453KWvg8jPguCCuNOZ7Urt9
	XgOMOqd0xk7LEODE3Dfgjk0aBRvuUQL1gjzNGeTWIt2KpYYq44OmiQQyc92PhwapGx/v1g
	xE94qIQyOi8ALTavv7UrryQV3/DyiRw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205275;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=545Yn5AdNcq+q/ZRtltMGqVDyTQ3mwRjM7Hnkyg9J2U=;
	b=Qyv7OVsGy6FXr9UY8/S+SObzY3viHUOlfFpOPmGAlGLLTtXFvkSlt5eKrYqv4YYDYJlyE1
	aPSnQk2D1Boey3PiPH6vTzRYrN54ORy3m/bCMq3oJIHyZbuh0F8U7ck9MUlq8hY3YO8q7I
	Xyseano1hu34VXieTfC5qJqyaUFt27I=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 58cec410ee3611f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f14da8b1-64ec-48f4-a6a5-bbcb2c7bc4bc,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:3,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:13
X-CID-INFO: VERSION:1.3.19,REQID:f14da8b1-64ec-48f4-a6a5-bbcb2c7bc4bc,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:3,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:13
X-CID-META: VersionHash:7db8b62,CLOUDID:de5edece0448d27ad27b213566222d37,BulkI
	D:261202171206YPWWFIXA,BulkQuantity:2,SF:17|19|38|66|78|81|82|83|102|127|1
	53|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bu
	lk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0
	,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 58cec410ee3611f19a56ed5b684f684d-20261202
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 274328150; Wed, 02 Dec 2026 17:54:21 +0800
Message-ID: <86ff5b78-f165-40e7-b748-536ab49dd4b3@kylinos.cn>
Date: Wed, 2 Dec 2026 17:54:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] mm/damon/vaddr: implement sz_filter_passed for
 migrate_{hot,cold} action
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-4-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-4-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5466540008
X-Stat-Signature: dna85m39njj3chtxt9r49cttchh47bne
X-Rspam-User:
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796205272-35426
X-HE-Meta: U2FsdGVkX18k6svhZPumfRcSBl437+i2wmFrU6y3WkW+z7fpy4egPl0+RR7dwZiMPg9fJI8cxyyJNf6WrgdpQWSgBYXTOrJoHZtGhjrF2xqli++9wQ85QKjst+/D8UyH33csKgOzRjtpjdF7zazbZV6G34bZeA2p7ep+dPxOkDDAP8y7eyd22GRNbdMESaU5LIZvK1vYgJLUj+scAs25W8T1ZBprbzzD9mSG2bJ4PsQkYlRmDwG/DXk79t1zAQooUGFubyXAem8df0NYLrYQAdcd+u9lVWod892QaXbaqlBnUhCDJTrx9JTDlpZJNIMQ8KE0OblLso0f7jVU4TpN/ZQNqf992uyznqqCZDEUKOGFRymM77CnXaKWuOw1lIr+/w6dGR446xpvGXGy7pG7lXwLdz0bkwxpYc9aeW59zvUPrRYdunJrAE4ZLFb3WgeToIPE6Pl/ow0JUcR0lTTo2a6bJdgAxOoR7h6NYzLVzu+NvRZn9QjUIBKQWmVTYvhN1+YIKLsWjXuVJDuu0mVN/KDyVPCXCc5ZzcZg7XPILbSJ8bqCtYyyF+8XuOTRhle4pBnAykRfDILDyB9iDCYvgB7emv8V7rBAR6I47krhsves+SRYJBoFRlQESZtIPlzyr8ZEVtB1hHyyeYixwv6RlN1fOXxnMcZlyrcTQcJ22AArlnoDFmW2sOz85UqD9/qosBEdVLMiMXu90yyeFq4n9hWMha70rI4JNYjw0rP779cHttpO7GvOncjZuF0OF3/X850jwWtk0HqpE+sMTnAnX8aLlRh/M+c18AMAW70w6iUrKZPgZo5GGDEWWMCFZsSWadxiang8DyBRkUKMZeTcwc5Wsf6VusyI7bJSDPp5U3QBIf3OG0b45lYvT8psYPi34gVfZqdVRXa4dijiWW0tfZah2wT3SG/fh+ly9SSg2aHPJ6rCGGt9Oeo9LjWY8QGPLdwSw4q2RoqAMhfjnNR
 xmGuhjX6
 sV3/5RppWSeUgZIlZpr/NCXvU2dp+0AxpyD4W1IPqUcjC/OA/7YMfjvcmRBU3ctFpeCoPJDj8WL1tHxqOPFD9N8n1hbapOYLldjpoiBGcbHDAJyPHH+8WTEfKVZbTgU1nd0cw7X2F2P8dsKMs7wY/90OXHZylRROudYi+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

I came up with an idea: now that vaddr migrate reports sz_filter_passed,
how about adding a selftest for it?  I don't know if this is worth
testing, but I'd be happy to write it if you think so.

Thanks,
Enze

