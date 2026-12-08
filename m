Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6C17606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCFepsSU
Received: by kanga.kvack.org (Postfix)
	id 8BC076B05B0; Tue,  8 Dec 2026 12:55:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86C836B05B1; Tue,  8 Dec 2026 12:55:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A92A6B05B2; Tue,  8 Dec 2026 12:55:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 593146B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:55:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E2F2514014E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:55:03 +0000 (UTC)
X-FDA: 85521566886.10.E0B380F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4C749C0018
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:55:02 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dCFepsSU;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796752502;
	b=lBGqrRHdP1toZwUO2I1QBM7YsBdS+B1ku0GZNyEMd6SlYswqM67ccYdtEPxC32YGrtGzfB
	7L/CrF++y9UrhOexdMXrBF7VDnj64UvK4x9xTWWYo0MzzL37zV+IgXELmGAUO/1BDq1WqA
	JojfJnWEYPp1vz1Evr3pCs+ZUjMvDNk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796752502;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+5eubRXxDsO+oh3FkrQiV8VYHnjruJV6RS7NcGELhxk=;
	b=5fqOh2jbJfbel+4cx43XvnFNFz0qfg4DkjWWXnOKhEuh89G4ATgqDCVgRmNswNTY62wn5W
	vP2cdVLYP0FWDFuCvf2JuCbqQo6LTZYQ2tN+7sd+tyNE/hbAayhQXTyM7OpXhnYUetDnCD
	dJjzXA8Q7S13/6xWRU1Ee43s8h+A240=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dCFepsSU;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C1A9D6187A;
	Tue,  8 Dec 2026 17:55:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAEC81F0092B;
	Tue,  8 Dec 2026 17:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752501;
	bh=+5eubRXxDsO+oh3FkrQiV8VYHnjruJV6RS7NcGELhxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dCFepsSUPKLobuNLpVCcgZ83dOrlnbu41ODk5aebSXpiLZoQULP3/TiRy+hKteSrc
	 C0mZl4Wzi52EsDOzNyCxCAjCC95/o1u6+oBKnqb9Tg2x3/bhtKcYiHhQeMKWU2KM8E
	 CdfkNeh2ZOhymmDV6hsqPmoPUnLg/430TVwCLAsu/CSNZRmTgLL+onF/E3LpFAt0/u
	 yigDtJ0HdMiDoxVUiSHb80VB6plz9LwxtrTsZIBzYR0czQ2FW67Z8kNwlsPK3+T8cN
	 jbzatm3tAIU66piyLya+EN9XyJxhxOIpI9AclU0MsfswV1APCdgdnO4EhyCfkGpNW/
	 qpmjZ+Ns0XpEA==
Date: Tue, 8 Dec 2026 17:54:54 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
Message-ID: <axhEHcYdmyoaUDS9@gremlin>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
 <axfPeEoRWCmwMRpN@gremlin>
 <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAKwvOdnSdkdMS9+V3h8KVoe-9XeUWiuo2Kii6x_tPxu2Z+xJ0g@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4C749C0018
X-Rspam-User:
X-Stat-Signature: ttiusfj7t4rzzf9ar37tozqad49k7tg3
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796752502-385144
X-HE-Meta: U2FsdGVkX19k9Yr9Blt/xtCQWONwCjuxkJHi27GvUw50uRIW3gftOcjcQJkp3S6qGLhHgQDbiccwN7P+KY11ID6rLEgc2IkME4H+wTQAL95VtqrOZrvzR3zxAhnjyuKcWUdQ8UqiK4HmR1WvKOUdHjh4hLDKHrxAMbRRUeS6/AUlSq3IrFqsmsOQ5ph2Kh90KTHzpv1paXqQdoia+rH3Cj0lMYf6l9NyuiFxMbE5P97W95JgV6vlx6DSuSOQc/knNeyxcurydkN53HP3BhUmmI6mvoTtO1p7UsVg+1wE7qakImDopo8CXnor53inpctXmUGHXcujZi/qR15JY2aKDuTeoSzhWKwUXWfaoKG2qLJwFZCIzRKhtcrP9ktCoho916UtEVh/A0QnZwPXS8qsVK7nkknP1IqZLslJzW/jagpd61bvc2LXsHQixc53VH+NlAktx6vm2ZU8SSG3Fkd1e7DLYmjNvupfFbRi0g6hmWKMT2iPEaBoe4AnuthninaTsgpaqbS4iqTexT/hB3ZcQ0tfgMXTKft+uJnA3WrVM5BKUKtsDNrEA2Y8Yx9Eve3FnBIQaqmy2l1zbFvVpX5vAWOyvXW2Xk4nb0j0fOm4iRiv6nhkoM5nvbkTSfgMFqYmVfQGxcJ8Pd95wwRroMDVsgiVtNcut4zviQcj5IaqotWGvwXk/JEgVC5W7ZyF9sVK6LlULrCuYY7VAoUiV+uCIFnK46hUM5HCaq1D9OH1xlpTdRCRhDkCYDWdKhSqNtISjFhk10oWJ2rdEP29Q/HL+fheTMJyx/HmIK1D8vwUiXCNWgqGHeDLxo2hU6sbTJM12nOstyj98I/8nwXytb+YvnbZOS0Kiae/JV83vLrK6MEpOv5SKXB69/3JvB+EpyGOBQN6DnW0/07mRg4rR8QlNIeo89VG1wn/fsohlry0zCTIJeg+lVPOblHwvXYSMZHgReQs10ZjGVE4bkTAVQT
 Z90HMQp5
 xkTSbM4DR8muOuJeA5oV8kmcGcLuKJw5jrN5EHRBimYPcxmEDi4p5u3k6p5bghY09HcvljNR5LPVt382/Buw3FAImKOSu0+fgUdHYuCWFWgen9BD73Pxk8S+awEYLOEHnBm0DThVSgKaQil58t05eu+0VFS8TW65coB5i/9wQM+1LUVnZabZ0TT35xfYWl65kT+mKYnh+bgVEwPJXN4VPoFCR9NiOOCKe6KyCm5sw31iRakMggkG3YBmJvVp9ShWL6XlPjjvxKQCOdfyDXMrSW3vI+R96rpz4o7cv9M4EepwGmSDrs+5TKm+YFMppNymjLKJZHzuUZJVRKx67FRh1lwh6ytcpgPjM5eSNIzAhneF3AV8oKykTkSAOcbV0yh6tDIRCnqKXSF6OgATAZz1GEgM/ObWZfrw8JPHoJZ7sq/z6QcX4Q/YLOgBXWDPQYe4do1FjOxAa5Js1whkKjvWZc6yTCkXPyTDSvUWMVJ5A6Q1+nE0JmihgMbSLp0ovQnJ+U5ZEBc2CuggFIqcuacUbYm1yrTA38/vFgQTUBJDVDh2Fcc3UXGTHkdL1p96OyTJKYskKHFAO9jQkfcTsWBXuogX/0M+BwjC3H/U3qtmTCGIK4OqFy0Wph959tA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:28:59AM -0800, Nick Desaulniers wrote:
> > This does fix that, and I don't think it's really worth adding additional
> > complexity here just to optimise an unusual runtime edge case.
>
> I'm talking about x86 arch___set_bit().  If there a further callers of
> that, likely their constant folding is getting pessimized.

Right OK, yeah, sure.

I think that's a follow-up though, I want to address the proximate issue here
without having to modify the broader framework as I expect there's more to it
there than this and I really have absolutely no time for it :)

--
Cheers, Lorenzo

