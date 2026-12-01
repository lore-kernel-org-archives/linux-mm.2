Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E075A606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=AhVyFlHo
Received: by kanga.kvack.org (Postfix)
	id C42DF6B05B7; Tue,  1 Dec 2026 03:53:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF33F6B05B8; Tue,  1 Dec 2026 03:53:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABB756B05B9; Tue,  1 Dec 2026 03:53:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3DA496B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:53:13 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B148B80D80
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:53:12 +0000 (UTC)
X-FDA: 85494799824.12.6ACC5E6
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	by imf19.hostedemail.com (Postfix) with ESMTP id AB1CA1A000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:53:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b=AhVyFlHo;
	spf=none (imf19.hostedemail.com: domain of fthain@linux-m68k.org has no SPF policy when checking 103.168.172.145) smtp.mailfrom=fthain@linux-m68k.org;
	dmarc=fail reason="No valid SPF" header.from=linux-m68k.org (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796115191;
	b=BKY2bEei5/QdrwqdqvLxCUwIQv+NkuMz9YuyrWhvEDJsQ9nIFGr2EUWVFEBkBVSScVGVyv
	JnW+6advtr6QNVWNuLk6CtjPyPO+fNg0fKWMynORYe48YBSdW6ur3B0NSiVIu1I82TX9fL
	8gDDmvCdKxdvx+O8Ze/+LF1sBiA53xw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796115191;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CgixqWhLu0pCSqUo77zQl14ExvVq7EtpJEkMkwnODA4=;
	b=DWGV7beyv4FuvL8u06lPa3t01/uO615y+yp3AolCg0BJ9HOsLJKOI9lM2Kceik7SJ6gQPK
	MRQNRXt2UqealuM9KLiASIDmwlcFfSUEADKSadR85XcsEk0BCLe+n78mOC6rgCj4My6ZRw
	LfWfu3I+RRw8cj2oE+P9YBMvIuQcbG4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b=AhVyFlHo;
	spf=none (imf19.hostedemail.com: domain of fthain@linux-m68k.org has no SPF policy when checking 103.168.172.145) smtp.mailfrom=fthain@linux-m68k.org;
	dmarc=fail reason="No valid SPF" header.from=linux-m68k.org (policy=none)
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 25C82EC4CAC;
	Tue,  1 Dec 2026 03:53:10 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 01 Dec 2026 03:53:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796115190; x=1796201590; bh=CgixqWhLu0pCSqUo77zQl14ExvVq7EtpJEk
	MkwnODA4=; b=AhVyFlHoHwhG2qs+q2EQdScYoa8GgSUzTOB3e5Fw5zUMusf7J4C
	j4iGtInND9+01u2G6u2lNM8u+hR+Hh4v1BbihAATf18Bi0UKvc+pf+fJKx2GMP0X
	C67qT7UY5uOK7fLH4hH98/MwDQgDOHoCSqvByPl6dT7uwDWrmf2zjaLTK4nAWQgR
	0A+0tv+SHe5pOKDI45EWRTeoq4SER+3cxDrtGEX/jOnQF+Mu7xYVw8dlps+z9Bzw
	iE+8UtMEAv2KrUdlj4/9bwB7NkrZyPnfFuazx9VujLyBOFI/nUBIc8fF9OItcxjR
	vENRpcjxVhiGM7wn4+2OYWh9ZFowD9GUOKw==
X-ME-Sender: <xms:9YoOa2MeH_p5q94FQbhFVeCil9PPALlf8GIbRQEI1uKCmL81UPsbRg>
    <xme:9YoOa-RRvjVk2_G1FT1wQLeHFlH7ynDPQvVY_JdZ8YciY6Ct99IKB3Yf5cdFVgllJ
    oGufTz1LAehh64dvxLUSkTCeccxqMkVk0pnV46NE4iNeEzT7pnU8zY>
X-ME-Received: <xmr:9YoOa0iFQXzDmdusnKBZIKK7jASa1WynJKABmGK2Uo74bMbAWOF48Gcj5ui8tV1z-yE84tMESvBCBioqPM4dsv8VUbLWwQlzqH8>
X-ME-Proxy-Cause: dmFkZTEntXJSCCneLrOoPy+8HhScoDsVDdjZotloXd+XXLIhUCSXjeH2SnL6m0I9+/ZIs+
    nty3tGnwbu6ZBwMFaX1zkRtmShNkx0Y4M66G5jsmEsgeI9Xhb54iYLtXVyM4KCrNdIU8fQ
    78kQQvWhlpRnsslTnNSpkJGOsgup2+spkpPG4AFffuMWEZum3Kna2v3huflronojK5EeHr
    KBObSGmuIMfEzcoYmENXXDXJHLPVbETlZ7d16Xmt1Yqt2CTU81s+i+8xsmjwvY3mlr+yvk
    BJMC+W6Fl2lHRAqlTfDd3nku36uzuYLZLIUrEKxPDdCrIjTIsldT1hLjdD005wIhMgNEEM
    yK9FeQWeGXQoukwk7yhznZQTF6S9CpIM/skXXs4+g7GDYE8jL8CT/aL1MER6YSD6jKLq03
    EXbHsiA1Poi+bkoK26FRZ8WQ0NZ1JpqyTTX93JJTe3sqn2fEjdNjudcvpTaFbeGRk2yt+p
    Sz54aBvrm9KveBy9eH0Au8JUGRFvhZ9REuGxyMBcIuJaJDfs/YEwtPpd5TG300YqG1EkJT
    QstziX01OsOl0ifoSAiZR1LrLh2ZLWM4BDyXIio+X6XuYHNTkWHN4FoUkoLyQa8Nf4Rnzw
    dACXeJYbfiHK+mY6R6jdA/DjqiSHfG5vsJgTif4aSAHiPQphCp/KbH4+1Dlw
X-ME-Proxy: <xmx:9YoOa3-ONKMNk72ggryTZr0EPeHK4tavUHQLdBV4lIQWrdEnpwnR6A>
    <xmx:9YoOa7E8g0IfJJRATdJaHqqCEpxFSDQ9MKU4Sef_diyikeeGLVN4Pw>
    <xmx:9YoOa6nhYar9dVqGiEsN51dsgqMdHMnZOeVSHh5JUl1zUjxsY0tmLw>
    <xmx:9YoOa_bGev3lFTjZ6J5vjxmOoql7L-VtyvxdgVMALNeincuFnzpujQ>
    <xmx:9ooOaz-9dXYPFjy3A-YAs-ixX4ehxcs-otKsL2kDj_PHCKsleVWydcEi>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 03:53:08 -0500 (EST)
Date: Tue, 1 Dec 2026 19:53:10 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: kernel test robot <lkp@intel.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
    Andrew Morton <akpm@linux-foundation.org>, 
    Linux Memory Management List <linux-mm@kvack.org>, 
    Arnd Bergmann <arnd@arndb.de>
Subject: Re: {standard input}:62623: Error: operands mismatch -- statement
 `move.l %d1,' ignored
In-Reply-To: <20261129045221.UwiLNasG-lkp@intel.com>
Message-ID: <de9d61f3-b3f3-b1f0-b78d-cedd4c0d9071@linux-m68k.org>
References: <20261129045221.UwiLNasG-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: AB1CA1A000C
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: mzn1fbj3sq8qxeidc5t4bo3ontrz3ouj
X-HE-Tag: 1796115190-439191
X-HE-Meta: U2FsdGVkX1+RQPAE27Yf2FxReX2U332CDH0b6DOsyQS/x90YX3o2L3mhuSKL058Ze+SBjG9Nd29BvfihKNUjwlvCrfoRXz8WHuze/NOtG6YywxI2k+aiDYawc57Q4li6eq+yaGGaPugRWVLZyka+TdD50Lc/fTKqXKNpAWrTE1NalkJhUstnUu8GmrC0GfXNpadoTyI/6+h1Qd3Lo+4iao0rvCe/WpEeCn8DZQ9ba1cXeu1atGiQSKFC9yasNWDxbDTEXPr3CCcmw/qJU8RuPyRXifxzN04LxCrOMp1lwEPbmOXZ6ULGDis8bW8YjpIF9KhHc8hBrVaVxqnjP+3f5opMmDmlOxviGCBFxafOKsa7zx1z/GDQDw2nmDMuFFQv1lP13GlZqAv0uNHe5J2T8dA26CIRKevZ1XRhF3QaKZ6/cACw/yprSVtlKOJ7aigO7nzVzfRaPgxxTqyU8UJRv0nk4uiQ4Ap55ohT3tB4gkhw/C4tD/4Ew/kRKGntFjqfllpowcuWni178fSmkVe2BcunoKdHfUrClpJ7TDymufCx+UGWCr83sIfy4qhwmD7+8zlMmIhdfg6h6BG+v0C2OyGap4VUYf1ujPUpR+rQL9pPCWevWLGHlyI/iHTED+8i3w+Q3w7BmUPzRHEMXgs61y6oZTT5C8tNzlsQOhVehyWrhRul7+yzPOyWHGhnQFxxnIp/FrutZWnumXZ38c1L9YqkSX0vfTq9g0j2Y1uKh1gSkk3nA/J9I5COLAOroOdFClRtb1RreLpZi2llmLcqPPQbFOph58xF72AeGJv+R5/pFbakH8sWKXlCF6W4b+ziXFSaMUn/S3KNr7DAH5EGyoob4h10C8wqyVUyKEaeYohc8Lr1A0Q+X/s9/3F2fbQEQscAjIVFK35lefn8RbG9U2KdOWUkEbE62oD3RNtHSQI0g5uz3cNoM6IQZXbQSUH7bG8114MGK+SdtONCZ2+
 WPj0+ZFv
 EjOfcV/LVK4xeFejA/BQFETYeyMNCeGBAlPKXnaEsCZnMID7aR3vJRYcKANiFf+sj8JI3EPOp9Gh/RcsXrjUwYb+DhawQm+Vfnspjdobma3LDG2yO3BH60pn2LhsKO8yq1XhNqNqGS8nb6pcTDwe7h5wxSHrpxsk0oA0J0pR5ru1sI6I3aoFL9adMlzoNvadfGpruJOBfsaCTJTYA9kJFGWR51TJ9BSvivifOpgsNr6otaYOFvy55uI6NiWQ+McXZY8pg/KUx1DH3IZgGuZSTvzwLOH1eVA17aXFR2YCV7kEaAFwqyJMWNZXehxuIfxTgoaY3tyg5atRgWgviozPYk1n/vjd+krTp9FUA7xLbcixMOT9rTFaRzJJ95vzvj4OVyDrKO987OMVgIHFk34wuI/9wGc6zcdEguioaeyMB9a4gsuNjyR6tuerRCMdShaxgOWP5UUsigQMg9yPkXxZaRNQWaDkKGCUMeRauRYX13EsNXmiqBGM2ZKou/a8ulklxge8+Lk2vITx0r5TcSeGBsizJeVbM4iQTVEt5a06PoShUShIAj96DGWOVLKXrlhTMwaWX8m5nFnttssZ5BtPoUIZ5uF5rQFSrwNQFnM2kw7IUChDxdu8nzBMxQ6Gn/BGBCXgr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026, kernel test robot wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   3dbdc13bd4b313b3d94c0f719378a4641a39db46
> commit: e428b013d9dff30f7a65509e33047ba975cce8ba atomic: specify alignment for atomic_t and atomic64_t
> date:   10 months ago
> config: m68k-randconfig-2001-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129045221.UwiLNasG-lkp@intel.com/config)
> compiler: m68k-linux-gcc (GCC) 15.3.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129045221.UwiLNasG-lkp@intel.com/reproduce)
> 

This failure seems to be confined to GCC 15. The other releases I tried 
(12, 13, 14 and 16) do not have this problem.

It looks a lot like the regression that was reported upstream by 
Adrian Glaubitz last year:
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122066

Andreas Schwab committed a fix to master and this fix subsequently 
appeared in the GCC 16 release. When GCC 15.4 eventually gets released, I 
expect that it will include the same fix.

