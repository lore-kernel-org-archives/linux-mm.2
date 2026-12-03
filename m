Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FE4E606AC16
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CAGpaQH4
Received: by kanga.kvack.org (Postfix)
	id 37EA46B05B2; Thu,  3 Dec 2026 07:12:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32F5F6B05B3; Thu,  3 Dec 2026 07:12:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21F346B05B4; Thu,  3 Dec 2026 07:12:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F097E6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:12:49 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 820D9160644
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:12:49 +0000 (UTC)
X-FDA: 85502560458.04.D89DECB
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7B87C180011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:12:47 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=CAGpaQH4;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf16.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796299967;
	b=hbRdQ8QZr324bR4/uYMwDu2SoIbQR76AHSOXO6gcQDvnWEcMLMzNSI/ZCa67qFXyujZ4zA
	ZeXmlJa48dTSPYrdqoSHuqsUcNWj2v5BmqJX+4EtXpiD9Xv/WnEaQT6GbHdSdOJ9BHH+GG
	myZZxKiqSEmX/X6DQbuvc00mVskAu7o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796299967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qmqsn7ICgCtIjoH6pI5FmeC1iGDlFJhb6+eX+bbe2Do=;
	b=fqEnMUcEyqHN4Hh4OcuQc2LbryQ8pri1+KP7hrJxzoGnnj0qLJY6HBJ3qYY9GtID40oxRG
	BzwEgmfISaaMZ/Q66aQfGWSu1SP6k6rOH9HqIMM39PUcoKUvivhBRFRE9nFzcWScSIFqp5
	L+pjj8Xo4T3w2FmRIvUDhH+ZsfmDXbg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=CAGpaQH4;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf16.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10402405e9.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 04:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796299966; x=1796904766; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmqsn7ICgCtIjoH6pI5FmeC1iGDlFJhb6+eX+bbe2Do=;
        b=CAGpaQH43Gh+EykQHC6pJURryFWm7zpFfBpKrrmiuu31fkbJRLXkUHq4W8sS35JThs
         ieFq1jiva49Ae2jk2zDdSqOXJEpgUTv5Qlvvi7una25h0+ObWRco8BKBBVZHXDWLDVhq
         ETHP+De4sYXHBl+8kBMKEAJvcHkvERh8jYvT6R5WAdAQF6sRayzb+hcpE8PAcCh1PR8P
         GviYBl3D2ASTKxMFYLH4a4A6oSc7FlDce3du3YHjqBrFpfSqnn5blbffGCw6BJQU1VzR
         dzke2vfRcTYhUu9bF39y8QY8OLol4bk62k1OJbkUfF4LhvMNr+PWhfP3Sq3+EHBUbrM/
         0BfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299966; x=1796904766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmqsn7ICgCtIjoH6pI5FmeC1iGDlFJhb6+eX+bbe2Do=;
        b=2FGzxO21uvTJw4+FKvWuQTXdH3YyEsS7bunEE9rPxH8D2Qsiy6cx6q++10m/L5V9u8
         d6dAaAjKLIABnTkLPgANbjk3Tqouh96CaK/XWLGMW/uhxGL/D6VZUgeZySIOqrLqaBsw
         InEqtJu84ngLwWJyM1nhro0CKZyLf2xd77LQTyP5LVn9fSpH0jdRvZ3h08iHuWfA1Xzq
         NH/nUrpxyyK8SM6UXpjESsWJ/zv5Pezk+JqRriu0fiAvbpXDLEjA9+nVm0ky40TBPC54
         3soc75NJju2sP4YxO7nXNIzxr61lTgu+BYLlYNKDFEns6tQHtkClkQKqjTMUPb4sYcvw
         MOcg==
X-Gm-Message-State: APuU4Z8FQcdL2+aDJsLwn1j0nLWeJyNPuNVJHfdWFOBMrEaLECug5MbP
	b/XsKn5h25ni6r32+a7WvrRNb2Ry+PFepGslq3WhGJgKao2fsnWpe4tVC8PCEFpATF4=
X-Gm-Gg: AZFdTZeKbBaMeW6OiB7+BiUVhGYzaxT1UBu1L1oUMF36Viw7Lk4ag3w4j2OY7Z9nnBa
	SK6QZV1Fnr7iT7xeFKMUQRjB0xtrZ7w5k0xK4zLpTjMreV8kYyRjWNU/8yQ/eq2VCmNhPqsyDLF
	rwHfKnK/Sqmt32d3ymuQFW1s3r+fe+i1uKt4KIJOxF93EfFfVe2yhu6QBydexHjNMFGMSIUT/2J
	jcgVeg5UBsPDoXG3EtoPCi0dzzug2SXJPR16Zf3IYBtyzSM4xDHOb0FbLUz9wr4EYyFnooTI2FL
	eIj2W+kulT+UyusbCULZ5Sp+5ZKzWfkujBnvZzeSEFp6mJu3M+3jmbuktH+CFMZvJsfvbZfVJde
	0XLUZiXh/osT3hGRx4oMCBXapgMNNq2/3+xV3zZfD33/ngZKBHSD4gqSbcw9CS+D1Aqx/6j9eIR
	TpcPobMYiZfY7lEvc2b3CikFlUsSFwSWOmi6iicoACARSarX7XxoCczEhkCoY1dUGP1XIk5mi1m
	xLOyPwO3o/daO/BVGXh0wD+H+mkyIkvFSy8Z+ASzfWLNb04VnoA9/mnk2uGMXQLNEzgqtnBlVLF
	xHA992ok54ga9pih2BgZ3HxUwDvVITvX1FwstUlM1A==
X-Received: by 2002:a05:600c:46d4:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bbe19926c2mr36572525e9.16.1796299965861;
        Thu, 03 Dec 2026 04:12:45 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm617602415e9.3.2026.12.03.04.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:12:45 -0800 (PST)
Date: Thu, 3 Dec 2026 13:12:44 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: ANNOUNCEMENT: memcg changes will be routed through a dedicated
 git tree after 7.4
Message-ID: <axFcvB3K2D5SSXZb@tiehlicka>
References: <axElxOlX-36DW-nn@tiehlicka>
 <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>
X-Rspam-User:
X-Stat-Signature: k3fgjrhpquneun9fer11itqiqynitppf
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 7B87C180011
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796299967-148120
X-HE-Meta: U2FsdGVkX19JLRLde6PIaaxqY2QcTRBA2RgOOSswdyNylinXmz+G+5zPxT9Uoyk2djyhJqrPbfvkYuV97YYks0Y4Tk9O+Q6TjhYygxfGydhBtshfrgqYXSpp7Evks5dOMt+/s6+3zuAkwQdyhvYLm3NbZcZzm1DiSfGvWRjBYAMTMBCiRALS7dc0MF5au0OTf30fvT9crZvxyZ6+7XB0cItl32wYH80An2ydpwZhb2vlOeUvU7gFlbiYwLisWtfyw6OyiqxOVomngRH5A1u8yeuYeTXy7XSfIUTX/9nPZVi8MY7J5U6CUNImhU9hbGZMaJSWcMyRQgM3qAti/MhqbeN99AXSUscpFkFhQceo7BrcTKLHbM3BH6ACpG376qhaYECsiaQjaCzoQIyX2jS2ecphxQbxr/vvr2jvcZGEkbWoAotUFfLAB06KT9ObT2MQVFMJQaODX9xKJtlY5QgKzdhGn3uM7XCFjmfjqEdoOh8rc2Zx8IlftnDba0F+xVBfm7BjN4ei99MWpn2czjk9Twb9zURON4tk7EkykbEvNw46OW3cO7mKP9MmGg7rAB6HaSS3kJVVPpQvkjppMmVyXumyQemJ2GFp6DnBqgh6CIJkly57iHA9KhjnyHtDloumY9yhiPLt8NERuTGkiVOGw0V6FOJDiSA23mwU3lndLwPgmberezKarhfyVAnNSa3ZSb16dro8GezDZQu0vh/Q5Ryqu4oDo9FH6EneMrwBfpszWLvsvsV9cVaDtuEDCURHAOhpJB4V82ixG7NdtYnrAC4RfyiXY/CKoN4g6s2enqpjIOBFx9Q9f4E7DHipc6yF7ktIh/hL8CI/0QU6gxnCmUl13GCUZ2u76RSKh7oJbPR+4TcRgKBdN6f7ri8zNMyy7tnVTm5banrxacV/SjrrSu0dtLFfMUJ2pVcNYJMxIBV8P0Pg0MAyCdT41dUuIlYMJAq9v2burbBLTN6VCZO
 1Gmln3Pb
 iDHKFNOEX5yEr/T90NJ8dbflK2/0c0R+OQQ6hyE0KYRViXCCEisL16NYR+w5VmPCM9Z/hGK0rEid9BDtzo0dRJ5YoUV1nvJvntMJcvIM2E2DceKGloC8yDP3SzgeFp7+Jayy5qzSfel/JMZv2jb9CyX10O/k60zxTgYtgXOvN+vfpAxxYwVfl2pjYiGqUe7buPJqeXO40vBobithDi7WgP8i4MRi99JC0JUtCFvMifsibhaeAwTPDnn6knC4TX+OLCTh63WbgN4g/tJFczYBow55GQit29eNxzm/4OXtQXKbDNbBQRvIxf6GFwe+6VHXhCehgJDgRoGPx42XoOw0HuSo1kgXkSHIParoJE0g+cWM6WRIldxG8udOq/U58Npns0aTLYal11+HXIU8ahc8Z5yXgA2CeScEO2pPyuqdPUbpe96sbwQcOZIiIjXoZSRohveQMM9f3SIK96r044uZO5q9v+JgwvGfgZiB44DOHau3QI/i7MgXPmpT8Hafj1cBfOd0rUFqUEUQcEmCNxC75ETQQIe5iOL36agWCTHY2xOLDCESCT04z0qi1oLIGoSR2Obibr4ssK4q1e65J+yxz+WfX6WIQOC8hkrgHpTwBLrqGeTMz/rE+2FCpM6tSokveT0PL9Ywu1affSx1Wbiku6nbLdi554TDACB8c
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[Let me fix up Shakeel's email because my initial post has apparently
used his old email, sorry about that]

On Thu 03-12-26 09:28:50, David Hildenbrand wrote:
> On 12/3/26 09:18, Michal Hocko wrote:
> > Hi,
> > let me announce that memcg related changes (those that are covered by
> > "CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
> > entries) will be maintained through a dedicated git tree and all the
> > changes later pushed through David's MM git tree.
> > 
> > I will send the following change in a later 7.4 rc phase so that it gets
> > in through in 7.5 merge window. We will start collecting fixes for 7.5
> > and new features for 7.6.
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 056408bc086e..3803c79285d4 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
> >  L:	cgroups@vger.kernel.org
> >  L:	linux-mm@kvack.org
> >  S:	Maintained
> > +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
> >  F:	Documentation/admin-guide/cgroup-v1/memory.rst
> >  F:	include/linux/memcontrol.h
> >  F:	include/linux/page_counter.h
> > 
> > On behalf of memcg maintainers
> 
> Are there plans of routing oomkill things also through that tree?

The fit is not all that great but if it would help you to route oom
patches through a tree I can set up a separate one or a dedicated branch
wherever there is a good place.

Until just recently the patchflow was very calm and dedicated tree seemed
like an overstretch. Hopefully this will calm down and this could be
just a temporary workaround to make your particular workflow less
insane.
-- 
Michal Hocko
SUSE Labs

