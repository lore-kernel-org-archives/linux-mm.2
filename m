Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CD03606A33C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkWKqnqC
Received: by kanga.kvack.org (Postfix)
	id 227EE6B05BA; Mon, 14 Dec 2026 09:32:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D8AA6B05BB; Mon, 14 Dec 2026 09:32:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C7D26B05BD; Mon, 14 Dec 2026 09:32:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DEB416B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:32:24 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 143631C47C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:32:24 +0000 (UTC)
X-FDA: 85542829008.14.2C41F9A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 079B740015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:32:21 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RkWKqnqC;
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797258742;
	b=xzA7ig92wjLIalvpqao6RDvx4nxyY5v+xiyusXlqbBhFKFOxwznxfekAXuhXYwJXeEHeMc
	5vsfx/iqtnMNM+hJT0BO/vzVThRdCVXsY7/lidbJL8QDwFNp5gXXqHNlCjF3QbeapoOqsW
	HVppI836ObueWTobxvQ3x217hWhMe0E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797258742;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EjsYw814ZEFzzZ8FSRFEUr2t5Nijs3aD905a3ao/bp8=;
	b=ZvBwRZdHjnIMWiX5239Xw2Up7nDnB6+VIOUOHhEMqCbLjemeVh5AkyFJfu5IrZBbAvScdw
	kpMEMOZBqblQQIJ6dVA7Vy87qAlSrf57szk4Wmxemi6NP6hxM8Y6accBrTNI3aDz7qmohy
	PZlTwYW/Mw2L+j4K0+xQqCwVEKL5Bhc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RkWKqnqC;
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 932C760D5C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:32:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2671F01565;
	Mon, 14 Dec 2026 14:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258741;
	bh=EjsYw814ZEFzzZ8FSRFEUr2t5Nijs3aD905a3ao/bp8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RkWKqnqCCUCPqbThUQtWDiPyOqNpUqS/MVMMOHBg6ZcDUzal2LVRBGJ0fQgqgYjqh
	 fN2YHnZQsSYEA3YOExprqBoelbRFpRwZ3un+pllJFK0rKWPSAqgvN0OdvRLpel26Ix
	 YXxNsyi69+cHB91xzEMoOkAhG63Z2CNPogXY/ahVj/49jnm++oGsjScM9S/5ib17Uy
	 fHRHCFaxitC3Ygr6++y+t19cln3XfOqsBU2FkYFlIog2XcciEmF9PFpKaIU5/X0b+Q
	 X+DP/Z+ki7E2u0h6VbLVD73elYXJSbtff0XFCgM/HQ2FyA4lYQOR/8c/tqtmUU7kYj
	 n2ofXnwENck6w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 9F0C0780043;
	Mon, 14 Dec 2026 09:32:20 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:32:20 -0500
X-ME-Sender: <xms:9P0fazCf8oC6HMowl_PZ7xl-zX2qZiZHbgFet2GBckdC-ENFsVANoA>
    <xme:9P0fa0W7IR7z4msEcTzNjRKiYoPI0N2wayMw30E9H052axUk_YNyL7kRebB2p4Kqo
    VC68EGfmNEf0_5qt0droDCo0Ib9OgOzWxCKLV3Cce8Fqf_OeMADOQMyXw>
X-ME-Proxy-Cause: dmFkZTGr48qwaKQ5m/icIHgmZo82UkzBFNYTmplzjRb5A92GZB7BXi7hp+hoL8TlZRQSls
    MqysUJtxfcuP9vjxepKoIMVvzk49+0QwfqdBU+gJNPJmq/jdQrI6cw+8sjdMdwn/vPYuAP
    +LI4t+kFBme4J7MbrWxNKD69FH/C9y+BMvW8396rrHak0k9TF4P3UaDe3wSsTZy2PYlzG/
    C/B88rV4V/CRx2LP940miWPzddOKTQUEQB7mUAt5EEMGycJfEp/g6JMl9Ymfn/1cPpI5/q
    /0IDb/r0Nf1nGoBn9y6ZUwEkK8O2nmfkXdMhc+dqkFlNRUWOw2ULUPsP/XuJOnWhK8nXk6
    yfNTRGjrNNIeQXwEhjBS4hpVEtqG+TYE7m9URL1SUV+3FXfoau5WEHT6QDB1I1S+AQdHof
    +fY2iU+L6yZ+k1gBSFdVppP6YZLgYV8bPi0ZE+byynJQGc2K3wWMBJg7kM0/eU8TeWhWUQ
    zglAz1ForpOzg40Ky2DaDQcSwwJ3aklQxrbMf1L1I9zWKwstFclzpEOdKB0FSNruzkhmbg
    Ylo70cdOZ3hH9UVIrI7mYBRmOsYwoUI3fjFFAOrSAsHnpCmVpo9Jo+/YXswfoBJn/tTcJ6
    0K8XlBHR9BSupkNZ1ALQLUu8RISAwphmxMHeoIGgi9Emj+1LyQduRoANuvqg
X-ME-Proxy: <xmx:9P0fa47_lAn8PNoAcELgHXuF8SjdwT9EYfLzTjfYxPc2qhjKSoIRiw>
    <xmx:9P0fayA18df3flWN4prdO2ydeBSYPHbWsDUpgUeVUQAyBWo7IdHHdA>
    <xmx:9P0fa29shypaE82IOx-3JR4l9117uIGLvdJULrUGOMneNeE-IJlAIg>
    <xmx:9P0fa9Fj01GZzmoCkfdjQ8ZqNwRONI8PDGEpOSQIN4Y5oAXbinVWVg>
    <xmx:9P0fa4RnS4KU2JGw-M3msyNrjLZkVM599AwLPLYloXWpfkfzZIOhg8pP>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 73A46F6008B; Mon, 14 Dec 2026 09:32:20 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AnGefZkeHgAJ
Date: Mon, 14 Dec 2026 09:32:00 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
 "Jason Gunthorpe" <jgg@ziepe.ca>, "Mike Rapoport" <rppt@kernel.org>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org
Message-Id: <1797240275.4.3102.0@kernel.org>
In-Reply-To: <20261214065427.GB7743@lst.de>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
 <1797043635.1.22966.0@kernel.org> <20261214065427.GB7743@lst.de>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 079B740015
X-Rspamd-Server: rspam03
X-Stat-Signature: 9t6rowm5e91yh9ir43u3k9wozrmjjbm6
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797258741-17123
X-HE-Meta: U2FsdGVkX18Z6o3CMaq6AJ5LIh5BP7YYMT20M/44X1vtHpTutzRu1SErqeuLTEzWaQszKE8HQRea+8O8IbkUfw7zAVKo8ireZko8jQr93Nazq83siwviB+s7taASW1d7cnQctALqNqTbYO80zd9lAygmCQ133M4d1bekJsHRKB1kqLLhWFPF0mI87vh7J/3pLGXwgS5/Fs2T1HWkET9j32AqPb+46AzCOpI7y2QL9n4riHTilKACAdtlaHSv0mhwHW0HqWpCT+6pyY5c3LDnaASR8QEi0lkYkdIIiUMU/YFiFw1BfX8AZEXPTc4JadlTGC1lRG60XLNPbk3T6DhbdkqYxF8ee00upZAAIgl8crJupk5Aol7xgroP345A0msLrIPAUYG4+AzybHmWMRrt0cuD1LuwhYFliNwGx+877+zrvhyNtHy6+lXoVQNKrDKegUutn0uNq6m/IQf4AX3ZdV28hXT87AlKEDBCgL7AzqGpo+euAm3N8V8jBsEsLnK9p4az1w0LxK35HUkGWdiCLSYmq0LTKoQJJ4GYL1t3eg3lZq7Pnjtq7HC2UJ41Hr5hEnyvJZuTIe8Rycd09Lw4o26CX2ntRgnHo691aJSXF+Er9ALsa0OYbwDAbUNXnlzjooV6a55DahwoBmAdVQco8on/z1BMmR0PSmUY3jv0P6/ph2dv3V5vz63WajT6P90tGygT3N5tbbUIxlEmJei6A2i42RTKiS/XpXJvmuxQOqK/0dHcCX1Fbcjh1orJcaKmM0QU1OwIfmOOn9xFgl3umtM+aJ3JoVTtpk3y7ysR8AWroUsu46WXGPxjQ6v2nz/ISj9OPHoZvcjUCm2KvCEAhVErK2hJh0S8DBBpYdDseikbVYo42VZ7SRvMXjsE32+yVbqB2TAxci8BwuOqI5cpahhtpd3+0Pbw9rAEkJC67oLd0rnLHV0pGJA8E5vcegivreW3Fq8Mmtj2DkrguTe
 rABL/2Xo
 cZRd9PnyADNNyJB8eeMsqRcmXdEdX4nh6Jb3UnTTSEYezmTfJKLB2J78F1J+ZSUZG1GmY6b4nstyZaBeFkX/JLCxDe87pio5ND9xrVjdrUg3fPtq+VBU1QMZV+vLsLXhkwGQJ/hftTKFRCyHPIXEB9QxOpHsmIFbadU5jobWlH1q3hVWG7xKDnKFXpmfJ2kqwHnyfX0Jq3smhd5UHnD1dgQi5YVxQjgdR42QJauUez75WOpOYG3uOpFRR9ElFoPsMoWbqBVGKJeWc32o6S4+h1FczWX+3urMHyeHs5NvdW/T38psJrZ1klrrwc6pdt7NxS3KhGNHZrbexMhdlqYENemUVjTM/TwmVIV5lir2GNiClMXlrnJGTIZWASNj1V6xKsmFKejZEia/7kV/pjt8sSSOnaPWmjlSoWLThjg8A7MKPCSo3fYnOsA75IdQyCc4+pFlGga7EcwKV9mzxsHfY4FXq962TyUj7JzWm+rJSay5skKRsP1+z82wL0vUlsQVMpkTLF1xT1EZD5KkxfbsFWmpMi+12YV2fpZU2hBD5+Q1Y0Qw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026, at 1:54 AM, Christoph Hellwig wrote:
>> XFS still needs its own fix, since
>> a ublk server can return -EAGAIN too.
>
> You mean a BLK_STS_AGAIN return on bio completion?  That's actually
> not valid - the block layer only allows that when REQ_NOWAIT is set,
> and xfs only sets this through the iomap simple read path which
> should handle that fine.

Yeah, but nothing enforces that today.  ublk hands its server's errno
straight to errno_to_blk_status(), and loop does the same when its
backing file fails a read or write.  This patch makes it an I/O error
for bios without REQ_NOWAIT:

https://lore.kernel.org/all/20261214091556.2677-1-mason@kernel.org/

And here's the GUP change as a patch:

https://lore.kernel.org/all/20261214091555.2661-1-mason@kernel.org/

In the bots' tests, those two fix the v7.4-rc6 regression without any
change to XFS.

[ ... ]

>>  	switch (error) {
>>  	case 0:
>>  	case -EAGAIN:
>> +	case -EINTR:
>>  	case -ENOTBLK:
>
> Yes.  Can you send that as a separate patch?

Sure:

https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

-chris

