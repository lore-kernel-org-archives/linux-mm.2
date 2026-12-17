Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FB78606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ncqQFUHj
Received: by kanga.kvack.org (Postfix)
	id 02FD76B05BE; Thu, 17 Dec 2026 09:14:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F22446B05C0; Thu, 17 Dec 2026 09:14:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E11806B05C2; Thu, 17 Dec 2026 09:14:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BBB0F6B05BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:14:31 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 575E5802DB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:14:31 +0000 (UTC)
X-FDA: 85553670342.26.D8881CB
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5DD6C4000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:14:29 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=acm.org header.s=mr01 header.b=ncqQFUHj;
	dmarc=pass (policy=reject) header.from=acm.org;
	spf=pass (imf12.hostedemail.com: domain of bvanassche@acm.org designates 199.89.1.14 as permitted sender) smtp.mailfrom=bvanassche@acm.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797516869;
	b=rIj8cpyG5WzGxoOoS866HAp/4pvsv4wUt/2VSFJ2PLmu8IcHnHgzBkZFTP6vLphdG41kms
	Ju5s4CcE8fYtnwl3Ip1pBiKifF5HDDZqctY/XhHZcw5CoMQAusEaEDZDNxUNuvc61yVxrw
	Z5Sdi2dglIQQTUSI+Wc2I/WreYQWSow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797516869;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ruLd38Bvb9/wH5jD2jT4ANbK47uGQXUjm1AvypoAzL8=;
	b=euH+9AgICqBAg8dHE1fc4NhG4s/dygqi/3YVgdVxhHh7ngyjrMPBFsRFTkinTbE8Fe9PX7
	RKtUGFBaGceElrFc4f2iE6XAdlYJDYymYbCut5B2BYxeeZUTFcnz5tIVnRvl74ssSBxVTA
	gMjbdnhgAqRGzSBHCKECZPZ5wlcEf6M=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=acm.org header.s=mr01 header.b=ncqQFUHj;
	dmarc=pass (policy=reject) header.from=acm.org;
	spf=pass (imf12.hostedemail.com: domain of bvanassche@acm.org designates 199.89.1.14 as permitted sender) smtp.mailfrom=bvanassche@acm.org
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jqt840k0Tz1XLkxh;
	Thu, 17 Dec 2026 14:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797516863; x=1800108864; bh=ruLd38Bvb9/wH5jD2jT4ANbK
	47uGQXUjm1AvypoAzL8=; b=ncqQFUHji0HTR4Ggupr2jniLPp+g8cRCG4mLgdyU
	ObpuFJebPAZOzyZsiGtqjrzs6FVY9IgXUWSNdM+AhkuEftMBCygetxABMX1Wf1Oh
	Z5MY4JUb+hc+MK6S51oqOb2u3GgqjO8g3TgLRvE/PJSvI/eOK60i9TaRVXiVJEd2
	/ZB0SGFAD7CQHsHiCEsG8EmM+7Q/GwhNLOtGMhM9vwGT7DGXNLQLHHBmEODD7vwk
	gN+esZyC7qIDgDKe0CxO2GPSxOlRLWO9os68OvCCj3Gkw/XR1N13E7lUsX953MS2
	fsWLGfQkxjRdfbrtDdifIFf3izCeKGjE23k5c3/E/QPujQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id B97nwREHBP30; Thu, 17 Dec 2026 14:14:23 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jqt7y2jvKz1XM6JF;
	Thu, 17 Dec 2026 14:14:22 +0000 (UTC)
Message-ID: <5190e2df-16f3-41a5-91b6-4bff54ab3006@acm.org>
Date: Thu, 17 Dec 2026 06:14:21 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_read (3)
To: Brahmajit Das <bdas@suse.de>, Josef Bacik <josef@bacik.io>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com,
 Jens Axboe <axboe@kernel.dk>, akpm@linux-foundation.org, david@kernel.org,
 edumazet@google.com, jannh@google.com, kartikey406@gmail.com,
 liam@infradead.org, pfalcato@suse.de, shakeel.butt@linux.dev,
 surenb@google.com, vbabka@kernel.org, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, nbd@other.debian.org,
 syzkaller-bugs@googlegroups.com
References: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
 <ayFielH3MWeSmOK1@gremlin> <1797350932.b611530326074063@bacik.io>
 <ayOPAJ39rhKzLKoj@suse.de>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <ayOPAJ39rhKzLKoj@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7kmy4ozrrob1oriapn1bffpjwrg765th
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5DD6C4000F
X-HE-Tag: 1797516869-370863
X-HE-Meta: U2FsdGVkX1/lpZDSPVNsAl9EJjUUAg9TpAs2dzZ08ZYUrYaW0QFO/Fdvxbs53KLWosu/gZGou1jh3zT9kiX6aocXZjpwJ3GQgNF78rNj/wytDi9XOmA5+UMMvnu7+SI8rYeEUlzElZVcTbjXNGf+V1+wOe2cl01+hoVT6sVr8ouqK2yt4+c/MyNf51SFRDChA85SC8BD4wQPWcuAR0eMGByrGZFEnVSvvPnq3iW3RicZ2sK6rgNmTRrIHdGtoBurbFEwZHhmc/bGb2A/2dj/P8N2qWpOUlk5Z/kMeQmp8GsiWLiq5/QfurVjqZyiJNr+lRGOmaO2MskeO8FrrEkpARMqjXchKLJnWtXzADO3Rf3sNoDArQbXOeTBgSoyCCkgorodXKeNMsdTTmORcZsVj3OU1VJHN41uHuidKBr/g2iNuF8XCCdXrD2G+Esj1HHRDLaU84EXgqO2ZD/9A2x1ZxseCrBBA5TFCCExVG3dor30fQiuWabFbModJFgFJTEzcEVgbFjrEEJ2IYybs3NO5xWci6F++AM57qb+XI9Ip6+aBV6og0459lBovlgK/KPZco5s+aLoCMCvzN2DdiKBvYS4Z8h3gWfjOOGQusfQkFdv/ocuhrivGcxPHJ72bhQ5KiY4vNnEml862W/piHAiqHt3m50+CjIhAZ+AyoSOYFDOQ2skr+ocH3RFVY0iTS4ZAZkoNFEU/IoiF4Zj63Z4r1YHE5BLG7LpKX9D0BNQFRKJ7RkWKVGts9nGm2fWwCEM56t/sHvYuLT8UQpIKhTcAi0H2BXKYTQTr2mt42K77ugwurMsz823f8TSML/mRWoFo3k6CNV81OtflkTqy5ENFFjZRaqQ0uqXABRKtDJcnDPbkR5G3y7bSpBbTkhAQj5OCn+WUaTHDRPsU7DiYnJnek4KzuNtGLIZ2hEfN/VsEtK8dAGPQY/jQRA8DFX1VuG5KiIkq/egbeZuU5pixL1
 WM5VrTJU
 WdExO6iDQfkFjBIF6XuXtP0NXFqj2w11WiDo3lyiYcuufEmGUEU+IcQZgl5Iu5AStuBGaZg/zNyQ4cMOACm9dK4xS+IA3Cmq+R9tFwQjZp2hKmH1etkMDWPWyFCR/IIXASCi25ZooR21rLC/zj784sTdy3HEacsv3WboHelrqParqbEbAKegrBaRhV8gFe3iRK4O6VYOIqpkYxXVmddDwPl7GTwbv4wpQ6PhoZBNOu995b1vwqHo7bQPsqFdUvrPQWa919mgiAR1/HZ99LAA2DjI+qlMI2xcy+HTNVmaapw8w127ez1wCABtjIUUJ6T2BlFAPJH6oo5CrsmCD2/+bXK4w/CGqOe2GLlVCj3u6GtwODDwyRvuQ3sM3do5PLKWur7KIN4QjbedxAMsC1c4aDtbtWVroNJeAl7754EkKTNJLQTY0V9+Tp3TCDEdwawbIOD74NvPuLuHlnp0KLpGbIoaJffUbRbcJ23r57divwXRv9+jWhr4DoN0h81W+vhmneY6j29TUh/D+TL1GtQdBRde61u4lu2HMsReml6X3dpCOucIbXUl2KvFJ/YZSYcQAXXagtd13/0yTW2ADfzn9cUJJbHS4ZpG/mVEbUVl1n6n8FLViokIMPcjENY3ww1fLMHWhLXOpm0Pz4X4eWmg7Qoez7hZt0aqR23dO29bQ3RaWLlSRkmHrobH5zXvZogJGFg2CTVRn/pVLFMT9x+/R756qR7f9pE03tmiCD9aweqJcI2UUqJ95452PjWpjnbxNVjFTO4j8l2jspoHNr1l84TkHfQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/16/26 11:29 PM, Brahmajit Das wrote:
> I'm clearly not experienced enough to fix it properly and taking AI
> is taking far too long and at the moment generating wrong results.

New contributors are welcome and using an LLM to preparing kernel
patches is acceptable. When using an LLM please follow the applicable
kernel policies. From
https://cdn.kernel.org/doc/html/latest/process/generated-content.html:

When making a contribution, be transparent about the origin of content
in cover letters and changelogs. [ ... ] As with the output of any
tooling, the result may be incorrect or inappropriate. You are expected
to understand and to be able to defend everything you submit. If you are
unable to do so, then do not submit the resulting changes.

Thanks,

Bart.

