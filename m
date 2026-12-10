Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DE37606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=O9C2JUSp
Received: by kanga.kvack.org (Postfix)
	id 7B6306B07D8; Thu, 10 Dec 2026 07:00:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78D5E6B07D9; Thu, 10 Dec 2026 07:00:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 655896B07DA; Thu, 10 Dec 2026 07:00:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 273B36B07D8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:00:31 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AA84BC0706
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:00:30 +0000 (UTC)
X-FDA: 85527931020.04.5E89970
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	by imf03.hostedemail.com (Postfix) with ESMTP id A903720022
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:00:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=O9C2JUSp;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf03.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.182 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796904028;
	b=MTordI0iqdIU76S2iHFEGUUYFGKciccOdcmbcOsPy/bym94ThnYJ3O34LWbEYpxC59bVMl
	eJP6jzX2zlqJeVCMs4Pm+Q3kpVM9zq6IE6APl543jD/ZMqoy2JeK5PLA4zLUg2pPNeuFJh
	v4JJsNDMvwSOpWbSJj5QvCHNO3wQ6ZM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
	b=REd+lf+LZae4O6OpZBOJp/DooPnLieP77aKbCCEg7ejk49b5YnjZCUoJLD8qpj8kviuk4n
	uR1SBuUgORZZWa/tNa0adlCilocpdJP0HnceG7GpLFx16V7zNefKYRGqZe7ytbLcXyTZ3s
	xAIIl0FXrvn+/Y21dGpluRNz4EVG//o=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=O9C2JUSp;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf03.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.182 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f02470d653so149682e0c.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904027; cv=none;
        d=google.com; s=arc-20260327;
        b=qhEXVmON+j9plhZ7A+IWT//LzRXMPUObPvQJ+86ShxLtGMKhkxcDRgAfttmADeT66y
         geDyfdGgeFhvX5hKQB46yu5yRrPSo6oCTtnNI+J0m3RNRnqf0VsYAQ28pVsMSl0WaCWx
         TiqnFenPbkNMGXBzlxDsDtYbJ2ulYM6TBUOrRQDOpzU6m6BQouFdDJnktfRbuaAcfT/e
         DOscB83WsbEh8TqDJ5Bq6QXI8RAFsjCGl+AUU55/BNxpqFvkNm/ahYuVTEu/s7aZ00U+
         jvGrEzdrPAILARIifwLjHhkPDAJVI/ip81JY1/pc3cA/0b/n5pjeuE8J0panplf+SD+4
         lRgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        fh=AlvSkdJDM0785kY/s95SYeUaNMKC3m8DRmcy7aSLVfQ=;
        b=KIH9dmsCXXslcJ5iMerBj/xWslbh4Md56YVEKlr8Rt7/ZhqhpNhekhBgSJ88b9IODe
         wdmg5Z9EYRQCxySxXoYhhUFG/XQ2kbko81xg98mdJ7HNehZo2zN3Y2tKO8Tibs1RsP8T
         43lwphQaQYay145WEGcJddTL57xriyGeqYZsM73N7kSR0bLRojrawSW4bR5npGQVuEO0
         LjBXyiEfy8vkPgd5IHDMGUoiit8Qfi4vsffrZAZ+wpUwyBugfQ1SW7uhkW7sSz/+VyM1
         SBW7WmFP2hs89Dz6UAKrzzBaBN1+Hl9DndzN56jxFC6Dnhk/Mmbe3Vklp2eN1knrG0Y1
         IvfQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796904027; x=1797508827; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=O9C2JUSpSY+nUzB6ANgVyoBCyXWDammi9E5b5X+yMLWoa1PpdoJ63ZkhyIqxxOnhB2
         GNUBKtpjIIRcBYYosZsa016L/1q4k0K2+j7XsVUr+vJmWHN5vXEq4U93UAuJXnmsYS5T
         kfk2rkHV+FdRVVaDv8DFLXklRJNWvLGN8eTuiMEsnn2knvyRKoL+jjEboB4+hykpFd5T
         sKf3kDQCGt/kT/TwSYWZYqW9oNp30sBiX5YxwtgIKNrRsGzPWtTyRCOuTQUWWSWBMbj0
         a+XUl+Qztnq90DNWpW8SrB1O6FwSr45RcYcWLqD0EDBNuZs3oPmacti6YeiykkaUHR+R
         zh4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904027; x=1797508827;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=ZL9FlS6O8Qinhvo8l5BLNzIt8RTLNbdD/rQSxgA/t9tiSB2sUQTf+Gw7D7Gml92kkJ
         M83jhaXgWAtB0lNtoZin/+FYJJPF8C73/cYPD024N8oe7N8PTW09TD3v4xtl1go6P69f
         ++lFutzeT9nV5IdpAaqZ70KgXP1K2v25iIqdpQHgZ3KLt6pSK1j918HVvPZWb0D/t+WN
         TbtgNS68enIPtqRoP982x2ldYUQoWu1tog9Y4mSE2vVN8DA7qq2Qf13p3kr/qWFuzftI
         PDpTejg+i8F8M41VaYjCmJHfzdOzEKY66D+JvRnGQFzn946lOdwppJyINvQ4MRUoltGT
         DGGg==
X-Gm-Message-State: AB4q+uFvkF0iX4HQItUENSqiQHWjO/pAH1Th0jzdPRGvCTjT1J1GPv06
	vG/muCox2yPBF+EKU71YNIhdmWZTm8/m4CCSZYYOgdmxags31nHqsUa/IVnx+VtPN2ELRjQGq2J
	HH11rLn91vEDTxDQcskW5rNrAfBKQY4jKRWHNgyoPuQ==
X-Gm-Gg: AZFdTZduZMf8ffXKJq8PdWG4+oQrQBpZoiqwVEK8k22ynbXXcN8xEp/3gIoPcDGJ4Ew
	nTcBbxXH8PXwCgnfm973g2BNcdfbnGgr62LblULRBgDKY0jnPUhBP/t9+qw3kWJKG7yeCgTDO3O
	cQu9ied8Z1AX8nRZvzXaOYwEkBEOyvSXf75pmcyLV5BlKFHJt7yj0KXWJ2LFsb5MXJSmJp4y0HO
	IrFGJd4gtjnaKh9TjKQPZhuKG8oHQLoWnNNP0kJsuldC5eozaGn5kKviV03uAdg4ppmvOCJ/Fl9
	6GN74bgHXnMdmwaDzgcrFPQhUNieDzMGSB9IM7szUdR0XiTzGGe+cAhivTZmPGPsNLolklifv8/
	GP/VdrjdI2uBrcQ4yoeHrFT7jf5liIJqIZ+gzXcz60goYh6JalihzT8FqtcMWwHlXL8T2hX402t
	AKf8azEmxGeAlKOQllf4QJYen9IXYAIHw=
X-Received: by 2002:a05:6122:310c:b0:5ea:dbae:3cb1 with SMTP id
 71dfb90a1353d-5f053337368mr2716409e0c.19.1796904027606; Thu, 10 Dec 2026
 04:00:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:00:15 +0200
X-Gm-Features: Aa3M54rT6CpOAfoDia5N-ifbC0tYgHowmFBV9-fGpX0NnvMNJvF_0Ng-d_fRcME
Message-ID: <CAF950WJ0BtwTFJxqKpz04Y+TxNGp8SormHiHzitntjN7TNfP5w@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: A903720022
X-Stat-Signature: xkxy3oxtyjj6mpjbbihhtfcs5o331qeh
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796904028-880901
X-HE-Meta: U2FsdGVkX19x1Fx+N7KeaqMA1oT8fVhX9WmqfO9RNLpOXkCf6Np3a7e/PzcuFHEj25nFYJ0WSekqG2y/32qSq9B9vCqodsi+GSU7ebxfjAX/r2s6HSsdZUMaa8mIySp4p/AyU+MR+6HTpSHnC+SkUeuppu/MfKgmSlbHGsU/REgVuLC9OP87Bkv4KFnC1X0InQ+uI782bRW8kyJRYKVyvNfvNzwkZrWkJJoNRguRftixTnny6gk/6mCS7JkvBUtY4rRouNPJxQn4VDZsuaMyvtK+foHvprNgMNjp7w6jfwPtsnjz61aJebNtxoWz2ge9DynkalcO2KkQZziMqCK3+GQgFEmvAwUIBawvjNTiD+XxtpmobtPU7ORXnXBiNIkZmTk1U3ZocTl54ChLVOZoxJ59SW1ybrLX3cpnm0Mr39ihu/l52IiZslq3n49KBLxUxJAyUtGZxK5cFBjsey0Bf37np8Qp3O2ohjAJuzxWMDw9ZP/gPwpd49cCvNHLInLDKkKUd8LZ2oC4ylwCRDYvRRqAr7GCuV7M+qvyc6p819GU4SDqiqMmUovBnSG9sEOvCZQJhS380vyvy2In3pWioaY38zXV69th0MBuHx8XYm956etg0J+0dOPocbzKjWFG+HPdCfG37PRLwjg4E4XzMX6VKpo1DHxthQ9JJbg+1VmqRpDQlyjpYsAC1OwMi/oSOe0Jcg3E6tk/RuDnbOak2gII1Yv6EEN7tawSFFKFTLldAfR+M0r+h20IccL8kLCVHcRrtRpmpA4UhvmGFCTT+ZFgBo70oRcamAug0O0bnxwRO4tBttwO5oQ7PvQWGcoym5uYPP3aBN1Nz9M4022jYDe22fokuUmiRpYW/p7JtpQEywaALCcgUpargRtMB6OiS7Wa2aJGFDkoCX5ByVWuNV00NUYrU+Nboqjd0AulvpH9vpadfZfn8E3xiA+sf3/KCcynj1ZMuiXjDMNZzoq
 Oh/jY95k
 VdrTd19WRGu94fAskkCg/ajytl1gQ85zpKdG2dvUz/9LFxoDZrdjL2NiQ/JNh6G+8Xvl9cBvZoP4tS9zZUct2YSXpzI9HoyHd2QE5yO3tToR4ZQjGsdhR9F4VRETpUxLnITMZ0bLxbNsumLJPnexwKJp2AGQVn7kl/pa0Typ/re+MeDoXMRLJ09rjeBorlOvemXcTnbZ2aqa5Z6r59Uqh7P6fUIT0L2GdlmWoGUKD1KZClmfLRHj315QEnivmf6bG/SiuU2Ih4e2TmKZuC5P1vd8yysyv3q7pTwyeOa1vBeg9CItn+o80ofX4sGNxbktVnHIki3YBHUz1rkJw6gZQjSEYcEGDfM4vw4lNgDQouvg77lMR0CYxdC5tXQh7i3hDYnsXpLfM8xYzY+MVOIKAHKFsIMNUeU0lrAxiJbzXpdIyLtFC1n0LbXMJuTCkhJefmmb77maN8TslRpSPgTHI03wQ06XW583AFgpHpdn3PYTa6R20KB7VW4L66iq8K4J+w6HE3w8qT1SmL24=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 1:35=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 11:33, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> Find a simple way that does not require any core-mm changes.
>
> Like using a cmdline parameter. I know it's nasty, but so is having kho a=
s
> default in distributions.

A command line parameter exists, I'm trying to avoid the associated reboot.


>
> We won't hack around kho problems in core-mm.

I'm trying to have initialization return a handle so teardown can just undo=
 it.

>
> --
> Cheers,
>
> David

