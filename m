Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 721A860A262D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=LGzFIAwM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P2mB+ov/
Received: by kanga.kvack.org (Postfix)
	id 9300A6B0656; Wed, 16 Dec 2026 15:17:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E1A06B0657; Wed, 16 Dec 2026 15:17:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D0706B0658; Wed, 16 Dec 2026 15:17:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 530E06B0656
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:17:50 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D506DC0B22
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:17:49 +0000 (UTC)
X-FDA: 85550957058.15.D532939
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	by imf21.hostedemail.com (Postfix) with ESMTP id 91EAC1C0010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:17:47 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=bacik.io header.s=fm1 header.b=LGzFIAwM;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="P 2mB+ov";
	spf=pass (imf21.hostedemail.com: domain of josef@bacik.io designates 202.12.124.143 as permitted sender) smtp.mailfrom=josef@bacik.io;
	dmarc=pass (policy=none) header.from=bacik.io
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797452267;
	b=b12GkW6kiMVCoDdEJ2T4MjWRJq8kDXgTqotHrFsniEClzzC277lDWZLG5NbOAVt22lDwXE
	c/P/tOjOh1/hfNJu/e5oiRiYtEmd0F4keMEj3AKFzR6APlmDYWVk4gdHhyKSoV5GgBX5i9
	hQby61gQS/ORmuvXKhRjSQ0/acwqmgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797452267;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=;
	b=RNS2wL7sGduCp8rX+on9LOePXwkBunZrCKtHk4o8bv1sZ0D/iyfpA4j0JBqx0VWhsDn6ro
	1pEavYJ/l330+787tDHk8+SkJeYT/tC5UI18JrTWLIxEe3CI/iBE0ZCeZkdIlicyQbj2rH
	FyKE3JjbFhC7Bcxbaqxg/4tZOPSd7j0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=bacik.io header.s=fm1 header.b=LGzFIAwM;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="P 2mB+ov";
	spf=pass (imf21.hostedemail.com: domain of josef@bacik.io designates 202.12.124.143 as permitted sender) smtp.mailfrom=josef@bacik.io;
	dmarc=pass (policy=none) header.from=bacik.io
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id B4A8C130018A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:17:46 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:17:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452265;
	 x=1797455865; bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=; b=
	LGzFIAwM6K/jAbiixotxXykUzSitNhfgLhS+0w7Y16WEg+OGW6YTl8FbJNunlIv2
	sV+qDJPo04XN+CzZkfF2feL+qpYv00zrq81zFhrRjP2MXHe+ZqROt1rKIrdtLLoO
	SJuliLXu20tFEOg6b7s8PnzmU8UTU/w0Fq6pp4uy/K4YxAkPaLk/iduO19e32n/V
	NjNtKoyX4c7W9ct6+wVl8Q+iqa4yiRDusV9b58X6dmGPTF1GourjLVogBtBuaz2b
	elvGmDQtlTd2qbCNeusPjCQ8FUr5LBMiVJMXlXKkiD8/Z9JEeVnurcTwngkrRPXx
	SEs6q4Y+HZ17eQ9q69oZqw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452265; x=
	1797455865; bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=; b=P
	2mB+ov/LXFYC0sXZqjG9eBQ0sszTG3QnFoBeGXedWYtFQDvl0iMoJAvvPblgLmJD
	XjHym8j62doQa7VbMXxO1ECsLQY9KDUt8rByC+sGR+fQMhCOP179VzYHkv+VxtXI
	48PZ8nJRm10XI6f0rx6/no774pqspIOzmmKyHExfg5tWyJBK2n3Md+5ReWRIT9r8
	RD0dgpxerZ0VARWxwcSYzYCPSy2JzAaLyPkjIOcuE3bXQ6cDVVk3p3e0KSB826ua
	SZI4MsLPhmwlI6YrDwzTjFkQYg8LGN0YsNnCHE9imyAdtU0nQC2VHudGw9mJj2Lz
	x5Zkz10qnqtpnAT76bxmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452265; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm1:rsa-sha256:N0t9ui9ZS3MT4lS59aU0LNyAcnOAitFKz2yidbCSXeszn+/
	Klxn2QQwtcS25fFEzdhbgVTLJEjK6aQK2FmQOTbpaocXLyEXhpoLazTfT0D/YvvI
	uQ5tIAMvr/dfLc9AZk+t8nwY2ON5OqPDsVJZfkZb5oXK5UpG42O5sWnt5SpJCJUT
	fBmuxKwfMXOQ2m2CW146kpuRw9XIETq/ZfwebXkvT5MbgfZ9iLeQzYJYSTzFyGJG
	Wb6LG2yeR9408EEQurSEhwHWo77xQMIX+MEbhUnTUho0EcQ2Rf7gHwY4r4GaKxce
	cSQiShFaBIvaSd6CfnQDGxRy2DGn2wHBdlVEw5g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+B1n6py57AT/D2r4FFarrUztI2Oojkq/S+yT++l6elM=:ZWZIAH01DOVqdPbkl9IvSXwktwPuRGYnck1HjPC7E7g=;
X-ME-Sender: <xms:6PEia-juEJxiajRGEEEvyztpR8fHrPGijPOT_9O2cv17Szi0udADCA>
    <xme:6PEia538SPPJHlVyuc3fpeObYUP0Tx920XbpWkuWHzU_gfFMt9t6vlPbEBVX98Nnh
    HahBjDqZX8QvV-8lRJg5ffZPcmy59Wvin2ToyPnPzc990zL8c1XvW9P>
X-ME-Proxy-Cause: dmFkZTGLeD7rwT4ulgbDRsDFwPLcL8AzIhWBxLyZDbyXmrOBwOgtz3fl3lyHxo026o4eZR
    TInj4CviyNQjn7tiJ5zDOFgCOkgtietjwjCm44IU7+GAsn2l59VuKn5jCScb0KYrA/6hcN
    SZpg+Dz45AdVSzEI1PZHFdKFVElNG3gNZ5w3jo8IYrM3UqIttEz/MqTUtc4q0RyPZcGSIW
    aJd3X0fsEI6HySH/p8noBqth5a6/9SYFTVZAD00eQ+AjJyqUknAxqeuzNowciFuPIy6bef
    zX/4ZFs8UMlR83JKUoXw4Lw87+2zi482yGN/f9ktuxQU3YIGME2mznnxLfefGPi8vHopBp
    BTVNBIzdnOm8+cJe2LVzvbnw7yGN02uSUiLOaQn8JwOWKIc4LYCCkAMbQuh+Z94YXgM6qn
    yu0UHv9BSlqTebkho1L2Ea5mvhW1UWmtllc0juimZEtUd9SRHNFTmyy8JOQPDU69Iliek6
    ZpQHbPRI1q3l0pPP6UMBpnlmdcakMPWX3HOTnkJng+cnCxeXvOyeFB0mF+2E+5uOeNhpdF
    SDmugyqseEfYoQIuFdKCcMKaVvBYLnHWF/MX8VJQ2KWb3SB4vVpXL4RWww3KMpEmqNS+Tf
    cASpkubvTY8vaUq0ME2ttXP/7I6XTt4Ccg7ci4BAdBXl5bkqTdhP4bDMBQQQ
X-ME-Proxy: <xmx:6PEia-S5n2opbvxvrxr5BKh5Tb1QypEXwMQvOyPJlxQKpV89OkTu4w>
    <xmx:6PEia47ykxdaMx7SRu-NBDHb0O1LeMh5-GJEeDLWUrtrKE9puPyPyQ>
    <xmx:6PEia-yxozEkjch0b-0EJ_AfOY8j3i5j7_vknKZEIiMv2P4uWUWwAw>
    <xmx:6PEiawASaRV-R5vxIFhA4WwU4B0VigwAYXHGtDPGyLD_qf7Rz9P0Yw>
    <xmx:6PEia4o-RnDQ6JAtHqg20NJ-he0cRsF1EeS8CCcz1nV5LJdDf6RE8y_2>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 788E1B6006E; Wed, 16 Dec 2026 15:17:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AQXcXJPpgadc
Date: Wed, 16 Dec 2026 15:17:24 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com,
 "Brahmajit Das" <bdas@suse.de>, "Jens Axboe" <axboe@kernel.dk>,
 akpm@linux-foundation.org, david@kernel.org, edumazet@google.com,
 jannh@google.com, kartikey406@gmail.com, liam@infradead.org,
 pfalcato@suse.de, shakeel.butt@linux.dev, surenb@google.com,
 vbabka@kernel.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, nbd@other.debian.org, syzkaller-bugs@googlegroups.com
Message-Id: <1797350932.b611530326074063@bacik.io>
In-Reply-To: <ayFielH3MWeSmOK1@gremlin>
References: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
 <ayFielH3MWeSmOK1@gremlin>
Subject: Re: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_read (3)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 91EAC1C0010
X-Rspamd-Server: rspam03
X-Stat-Signature: qfgjjx44axhroj7opkxkissybnamxzuq
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797452267-721966
X-HE-Meta: U2FsdGVkX1/xhJ33NcT3iS1+n2s5+cjqcYZ2NYUkZETKpd5K9DiW6Z2xwZvKjVEr0D71T0A8JanBeLFrstkNdc5ZStnI4erKFcl4ZsuuohshO4YHOVdftx+Y/7GgxzvrMdk3Ytixk3iEu1ILAoBPjLBWqS1/bIn1OBU1f08CQrcI32D8CaiKn9Fq6+gyYXfJzVHm+mQpHHXvBX+YrAHNyxK5ztPonOxMBeXckGhihHZ6Dg9MWoUjEJ//keacVXdFLiAQQcRe0HWQP90WI9rVByURxNlhowu0GIt1lDz7cUkzy8brAwyW8WLZNW7Z/r0Nw6Z1yfgb7Piuvce1fXQa2GGu8ouh60pZB8ojw4+xYaD6KUgbmCC0DWGU+wDwj4WQHnTw07atdMt4d4un2UHUO9Eri/1ArZx2xZqo+ZjM2P42Xm4Zvx8nOVR/hooY/FMa0yEnVId/I/B4JVGW50lJ/GIKlLG6Nv82I2HHJrxtbyTfphwEathsneImKmqxnPdQ054M+dXsRQAm/u2gZqZsUHRCMIIg9FjRQL7OcSXxdkRKL67lqwchtM/u/i9zGtK19Vc5RQVG3KVtEgg8H4JfHxQcDwjFcrEITipojbpj4XX9IzNALaCEKuk5qe5Xa1jw5j0NynDOnydwbpEQQXbiUjdgFeM4Z2rjxpoB2Pkt3LibZ54cwigvhE4h91eT+dR4Uio9roXBDCeAcdK+YHkNHxHK7jgXWdurrjpoG9bU2fhiLxXPY74Dudmvp0tISgGHd3xOkm6N0r9/Zg10npa0YO1Hs8sPiPaHjAeT0zG04cGw85brIeCJRnZNvKVwyGyBIRgwTAlqHLQwAnqWb92f3tDtDiG1JGrgmFcdiSxTree3Fro0YKaN/7UjQB6crfDeVSKsJFA+Vvbz6S/HMz1YigW8C0vEf3zuBm4G+hxEBoqH769KS7AqXWDimm/rWK1pWXGxCKw25ZY+uRn8DWA
 NZ8yZC94
 TcItXi+4+pQcuL9loI6FTC1wtoIWhRnZRKO8lYZ9IDDp5c37uWvapHGQ5VIU8WeabueG3hNp4OeU5PlPg5RUTMUMdsM65lfwIFU1pj/kMwKnON24T1E6giYD3hrgtzMQZ5v2ScUaY2YYdGfZ8f3Jq3qGvCB6Bncc9G08VR3ir3okgolXFwpsSxgmKTLAvKKbvfpsPILXtc83tyDjJn1ZQAEBl7ei34tTYT+1T3A71/soEwF/SilNZyiIJqDgW1kDiMUQV99r+KoNKRIzqSH6d5K1FansYNkn7/4HZMmZqsvdy6LIilDTA1jkIhIW4yNL2IpXbzJDPXBZdO4qgyTHGfEuEDSpdZe6d9F0UQdv7gxXxRWyRGrGn8mcppH2D9gLae2O27WX/MZFzI+9qy9ZGaXsPMERNl0oASy3Cknz5zrA0Xu8C7ZP5U7onx8m+hsgcA2Zw3iRl7LCfki+AhTk3uP3Xu5X2uVnTXg5/8Q4wUXB/3gjiuIRB212rQQ7VgkTbCU9TAFTC4FMxeEYVWO+Qlp9g7DuAcjyoXTeXsEr/UcmUAwI0eDYHX9pqGle60kbKFMcoLDG56AHV9Z0Zwmw1Rw7zc5fXNLJig5/49bFeXfQfY37mXaePkuCPik4KQgeRt1yHUL8frlxasaZuRR1VgraYnktclHPrW6adrAC+0O2gIzLsivTH77rjotQgSK2hu2wvKvGrL4pnv20vHaKyy1jCQbzPDPmbPrZCP30xataFVkD5fdRdy9VVKEKEk6OKqXG23ahxWhXw4VJ6HugA+OXy3xCbGvCdks31EQrtZxjeV23WSTxNKu0jjpEZF5ci9Bh7JfYE/nUeYtO5zSQbUV7IXfH2VvlHyCFYxch8h11RkHUCk4gpXb+Ig17KrePFEakpO2uyr42Vcv4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:55:30PM +0000, Lorenzo Stoakes (ARM) wrote:
> But it says spurious - 'they share a class because reclassification was
> skipped. The class name has no -NBD suffix, so nbd_reclassify_socket() bailed
> out on !sock_allow_reclassification(), i.e. the user-supplied fd was busy at
> that instant.'

Yup, that's NBD, sorry about that.  It's the same thing as syzbot's other
report, and Brahmajit is already fixing it

https://lore.kernel.org/all/20261214084930.204893-1-listout@listout.xyz/

#syz dup: possible deadlock in btrfs_search_slot (4)

Thanks,

Josef

