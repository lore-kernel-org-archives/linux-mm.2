Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85A94606A339
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtaFtGk2
Received: by kanga.kvack.org (Postfix)
	id 3DAB76B0775; Thu, 10 Dec 2026 05:08:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B1736B0777; Thu, 10 Dec 2026 05:08:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C82A6B0778; Thu, 10 Dec 2026 05:08:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D8D7F6B0775
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:08:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 562C51202F2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:08:36 +0000 (UTC)
X-FDA: 85527649032.23.A63602D
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7B7341C0010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:08:34 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RtaFtGk2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.182 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796897314;
	b=g2m4TiUUaoey4UeHy3JZ+nc8vvPNM+i/+KpYFn5r8PEzL5xKLQQD2Yt/m7JN/wnPB6NxWt
	BBu1IJ4yBain+mDmS5QC0oxhCtdxZOwTa/PAkciiiQ5MF1Da/Vy5uwDM3kUFso6yk6eFqR
	eIiMfybWF+QzEsS4n71qUspgHAP0Md4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796897314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=byHxVmcUzOAL2cLfIlD+4ijjfTYeeMTudx+Nl/MeFXw=;
	b=XvqH+H5jPl7+N6h4HZKhN0ol5jE3PF5xiq8L+2O16An4nR6zDdDptUK5vByLFCsH2YovCN
	xP267eBvE4zraww+CD3Q2QHaL3lTa0jsd8TpXFvGu8pp4ZmAYzjoWk/Cyw7Q7DdQJl4DJJ
	f5AhbEYV5d0RGar4PYF/N3Q4Au1Pyuc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RtaFtGk2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.167.182 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57309bd40b1so946911b6e.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897313; x=1797502113; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byHxVmcUzOAL2cLfIlD+4ijjfTYeeMTudx+Nl/MeFXw=;
        b=RtaFtGk2OzGR9O90VQ633XLge448FEEkqLxPxD8RzGLCfnmQwSRuGUvW2WMzrCpvev
         dRaH6znvlDOczrghS5B/QfBMqcOV/Lxd8EuP2e2IzZjpViorktoHCPNPrj55Z6CvYY9Q
         fV+KaeeQDi5TqyQlJFxPGxsHqDD8tAhT7fzb67/H0mPyKXz4rC66Y7m5T9B7/IHkqxGB
         woOV/50jkFzClheZocC5/KE1JhPdjJ/WaukVvGIJ8MmfFvYlRJocWBItzFMpPzAfLH9z
         LC8/4thCPqLX00VkgXmxvCM9OPTq+BUnBK/noSW8Jw4PFdb2Kwt2I+9xI177ouI31Bhw
         wjrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897313; x=1797502113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byHxVmcUzOAL2cLfIlD+4ijjfTYeeMTudx+Nl/MeFXw=;
        b=ci4NDl+z3XSyh8TEFK74aMgyDM2dW15aohDuXXbyjfSwgs7vft+d18C8B39jwgg2pu
         zbgEEx42wKohnFC0hr9K2l2mINXTqIwLYE7BxSKDaVt+IoGOnv5U0IjczewpWPbSpva4
         rfncsSoBZ35OR2PADN+CNJCCUipSrm8Rd3/CT2NASywPeoH47sbF5KeEMEAa++LlCaui
         MSEf0GYEzmCyrvYysatUe5ajzAK/GSyaHuVwSqrhos2KC+TlZKAZ/PWltlORk6atfbsL
         vcGdSk6OQ+xRU9zsWNseASBtiBIo3RWGbLb+SWHqXWRpKasPITzzbYqfNhlzLS8G4Ejk
         FLBw==
X-Forwarded-Encrypted: i=1; AL+hErHH3AZln8JWu6zTNkG+5EipgLePZjKQ/XJYWLPdzrfOqRg6tV5GxM8zS2Jxnf6p/1K1jx6pJKHE5w==@kvack.org
X-Gm-Message-State: APuU4Z/Zd1nLm2mshsArVfIj6CynJ2+dK5yMTe7PaF0837UvpI2mPAFZ
	2yjgLE+XYK9KkJSPjZCBvZgpMlhuXSGSWQbJwoimvB1ze4byencR3PpL
X-Gm-Gg: AZFdTZcJ4buGtJpciAvUFWuZho/LUZ85NfVqv8eaUXVME4o+8fulyJUOoRE8GMRAiFf
	cHGJEKY6X5C/CrW+zyKeYF4uSiD+swVnXcbVY/CALN0lZIEJoh9X80AH7W1sf73WFb3OVFIRMrh
	pYYLM8taFewRXVf0tNdFIixCa+LSHsZtdu/eCCQp4FEuc72APW9tULZCRi2McHp9S41Rn9TiM4v
	4vF0zGizty9CGBbeUORVAOxPP7SSnlJClXYDnHwZhQCWCPQGrwEWLY4SlCJ1IC/3kQ9Cxblahqx
	ufHQVd3kcOX293MvKUTioMcU0/i3BNpojDTtn17LfjfW+aUjrrA4pCN4Bz+r+MbfI4ItnZKt9TX
	eqHSAhOsWBkqq3ZQqT1OonIsOS8waSkqAKAGsQw61wO0ydY6oRDeq+u4l8tLjfdHD3HKtNRAKO+
	4fwvdCP53X82gEboBvNFGOMRF9vKud+fNWYfZV8dyVKIcqPesOtxoOIEhxzvjran7G6hlXbqkiH
	NLec9ULv9rOggVtBmhWfgPIBEM8OiNKqiuYKbrEeyLWv5nzmXdicMinLvkbNP2+b5qCVyTwwCYh
	i8JVLOoxfr2a/pVQgHxfXnJt/4mKVS7E5l/3/2OZUDSBvZ783CeuFMXijHJT
X-Received: by 2002:a05:6808:199b:b0:567:f627:67f9 with SMTP id 5614622812f47-57f93b48d50mr5434401b6e.5.1796897313385;
        Thu, 10 Dec 2026 02:08:33 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1f::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960542c6sm3529647b6e.10.2026.12.10.02.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:08:33 -0800 (PST)
Date: Thu, 10 Dec 2026 02:08:32 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Evangelos Petrongonas <epetron@amazon.de>
Cc: Harry Yoo <harry@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Huang Ying <ying.huang@linux.alibaba.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	nh-open-source@amazon.com, Brendan Jackman <brendan.jackman@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan <surenb@google.com>, Zi Yan <ziy@nvidia.com>, 
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when
 PCPF_FREE_HIGH_BATCH changes
Message-ID: <20261210100239.3155944-11-joshua.hahnjy@gmail.com>
References: <20261209140603.75745-1-epetron@amazon.de>
 <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
 <20261209223838.90502-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209223838.90502-1-epetron@amazon.de>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 5jj1in4jh1j41h1nwujtght4q16sor4z
X-Rspamd-Queue-Id: 7B7341C0010
X-HE-Tag: 1796897314-629009
X-HE-Meta: U2FsdGVkX19+2UdT0FpkNdFa5oEZaCDNEaWQCdPveCSCv9HNKJ8J5G0KUQNk9/U0nLecI79KqFYtbiAnjqreXmYuVkceOLBGXmG4mmNxmK8Mw79dMzTVcuVqW3M4uxobB7mQQReCIYmmyTtFCihQqqzTb9q16fULD4bM26nUuSAEPKVMFONOPJOcPAofYw+eto9Bwu3zjeVQdGphuhI7Tser3FvQu5r7M5qI1Jj1a6qeUyOJV93jSfJenoTRvYI0tneISTZi2p0l2NkINKnIeiKRh10vk31fZadFAita9H3GsYhCJ89OBoOIDEnKM1De9JTwefaBPlJIGnTL7fjt2p1WezukZiTk87mJQpJrdfea3XKE3ucF2pu6W8l4P6tmampD4A2vMCGgq2vO2ZIaMsK8+2KmNymzzKx4ea3/qNmibaFZkduAzVmcMi4ECIidCaBG5rzRWovHrYIl/2D8wXju1By4SPGYy2jCGS3W8MpuIZLfwON66l/TGmVPjTLjnYvjvjRcjw3VoKUapLlawgw0XyGpXrAz2SUVsZZ259uHPds5eEghn9s1Eq6HTo+v5s6ucLimzb2LngRkBRlyfiGHzb83MX/7wEE5ArI0EZrY+1inSEd54wPTszFiwgX9orM28EubFzKlLO0XQ6426ChdhuPb54WZyzROUzDlLw934aUIHEf/pAqMuudiknlLb/syjS1z1VITuLS2M92ZWNukf7dDYaE4MEZ/r/5YRolecWtPTIIbtZdoU1uSK3KEuewisHqEb7jt8SV5xppqVZ/BKq6Vg5FF+/JUr42ARS8oH4TNsv3Z3r6oBYj1tmfL0Vm850+mO54jrmxUuNS3yjRgDSz1/6Di/rTlmyqqiPW7Qsr+EPdOICi9ZhHE+jo05it1UwW/AI0otYRGcUkxGn0CjsfDJWitQyghAa1pUrMzGiTPcksrMkWKKsKZhq4WbTtTXs1nV25V2CUkT9G
 KlpnABmo
 LHiyZcYAoP2PK53Ik98HXgqXwfsFuc+m5DxRAOXEvgTrF44+uTuEPbGO7Y5Kn0H9ZOxTP390JCVwztXVorjnTv4op8b8vgAlJyjKPlXqd2TLSO+AWTop2wtF1bpnerTeS9PJHd89+Q4lOnP0Y+ME7QMWAXaS+aHckBMa/mWtximGv6M3QCxU3EFnuxJqt/BN4jX3f1/CRpOZql8R4Hocg3Od+bKdeG1QJLyCupG+E/RSrA4saVpQKe2/H67kmFsE+N/2ucOplZ/lhFullZCn/tkQ1cKmI0LTY4GhOuLg+cOocbLUGSiDrTXJC2fYfqGBXteTvYArVlU1/apnVi7P4JgLVJspQncfrqRFOT+d8kJQZwVwqEL/5g/yizVnfxDLCD4B9hiX65lUjS0rel3AP+BWmoGSoo0Lsy/QgsAFhYdgAkkqhz0JySuFdiJK3M7W9u/uMQS4kc7HbXF9PQOtU/8CtSvhaMNoPcHD+3EO/eZ2yp9BSHi7w82FAztY467C4ZMGoQ71jtHEjdUKetaR4d8jKC5/U0Jypn+0cmfjosf1HYE9xexhCWks5kAp5hJoJVRL3dLn7d5yP9W3Q55Tl1DCV6cYYu8vVBT4258KhwSJlC6nKhX8xs1EaoPfRmLKmzuIGSqPGw+899mfcanoL04LsOq8GwgYPwjDbN3JxInQIbav8X/fu+uMsl57VeT4976kyrLsvoA0vml3yQqIXH8wNEwccsWefmxgGDZhbaD5M2k8JScndKje1+k3xv/CLQM0VRIUyCM0BIrZbyhDCayk4vjSE4+TsmWEZuCH4KhNcRrCi8vhepaJn1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:38:38PM +0000, Evangelos Petrongonas wrote:
> Hi Joshua, Harry,
> 
> Thank you both for taking the time to look at this and for the quick
> replies, I appreciate it. I'm answering both mails here.
> 
> On Wed, Dec 09, 2026 at 10:02:18AM -0800, Joshua Hahn wrote:
> > Thanks for the patch! Just out of curiosity, I was wondering how you
> > discovered this optimization opportunity / if there was a concrete
> > usecase where this would be super impactful.
> 
> The use case is live update. The Live Update Orchestrator (LUO) is
> still fairly new: the host kexecs into a new kernel while the state of
> its VMs is preserved. The target is to keep the time the guests are
> stopped as short as possible.

Ah, I see. I am not at all familiar with LUO so please bear with me : -)

> Today the kexec and the bringup of the secondary CPUs in the new kernel
> sit on that hot path. Will Deacon's series [1] parallelises parts of
> secondary bringup on arm64. The CPU hotplug AP callbacks are still not
> fully parallel: they run one CPU after the other, and
> cacheinfo_cpu_online() is one of them. This patch tries to make that
> part of the bringup cheaper.
> 
> With the Caretaker approach [2] the goal is a blackout of under 50 ms,
> and having this figure as a north star the 1 ms could matter.

I see. Please excuse my ignorance on how LUO works, but I must say I'm
pretty surprised that (1) 50 ms is possible and (2) of all the things in
the boot process, we are spending 6ms in CPU onlining. For the figure
that you noted in the original patch (6.9ms --> 5.9ms) is this on a
normal boot, or is this for a LUO boot? Just want to make sure that the
1ms saved does indeed apply in the LUO case as well.

> > But we do have to weight it against the complexity that we add. For
> > instance, it looks like we introduce a lockless read for pcp->flags
> > which then breaks the convention that is outlined in mmzone.h:
> >
> > struct per_cpu_pages {
> > ...
> > 	u8 flags;		/* protected by pcp->lock */
> > ...
> > }
> 
> I went back and forth on changing that comment to "written under
> pcp->lock". But free_frozen_page_commit() reads the flags as well:
> 
> 	free_high = (pcp->free_count >= (batch + pcp->high_min / 2) &&
> 		     (pcp->flags & PCPF_PREV_FREE_HIGH_ORDER) &&
> 		     (!(pcp->flags & PCPF_FREE_HIGH_BATCH) ||
> 		      pcp->count >= batch));
> 	pcp->flags |= PCPF_PREV_FREE_HIGH_ORDER;

Hmmmm but free_frozen_page_commit() is always called with the pcp lock
acquired, right?

> It tests PCPF_PREV_FREE_HIGH_ORDER and then sets it, and that needs the
> lock. So "written under pcp->lock" would be wrong for that bit, and I
> left the comment as it is.

Why would "writen under pcp->lock" be wrong? That still is true,
right? : -) It's the lockless test that I was a little bit conerned
with.

> On Wed, Dec 09, 2026 at 04:22:10PM +0000, Harry Yoo wrote:
> > "pcp->flags must be accessed under the pcp lock, but
> >  PCPF_FREE_HIGH_BATCH flag is special and can be checked without the
> >  lock because the free path does not clear it"
> >
> > is quite counterintuitive.
> 
> I understand that, and I see it. I struggled to find a clearer way to
> put it. Any suggestions?

I don't think I see a clean approach either :p It just seems like a
special case that will have to be remembered by future developers and
seems easy to trip over.

> Thanks again for your time and for the review. I'm looking forward to
> your thoughts.

Thanks! Have a great day Evangelos,
Joshua

> Best regards,
> Evangelos
> 
> [1] https://lore.kernel.org/all/20261009100738.31288-1-will@kernel.org/
> [2] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/
> 

