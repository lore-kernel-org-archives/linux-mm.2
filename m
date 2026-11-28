Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 850FD606A325
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=NV8KJRnb
Received: by kanga.kvack.org (Postfix)
	id 7E8AE6B05B0; Sat, 28 Nov 2026 14:40:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 771366B05B1; Sat, 28 Nov 2026 14:40:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6119C6B05B4; Sat, 28 Nov 2026 14:40:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2A31D6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:40:38 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A7138C059F
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:40:37 +0000 (UTC)
X-FDA: 85485544914.20.840B118
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf06.hostedemail.com (Postfix) with ESMTP id 72F5C18000D
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:40:35 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=cs.cmu.edu header.s=google-2021 header.b=NV8KJRnb;
	dmarc=pass (policy=none) header.from=cs.cmu.edu;
	spf=pass (imf06.hostedemail.com: domain of jaharkes@andrew.cmu.edu designates 209.85.160.170 as permitted sender) smtp.mailfrom=jaharkes@andrew.cmu.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795894835;
	b=ZvmkLZZzw98ED0V5C2L1Xb0sS+mz7ue1Qg+Coq/e7SebQhMAPp5C7eKsol5W+SOcXkZgfB
	8qwKKQ3FBt2NTgCDh6yEPhzoMpfycz5bKhvlMRvhfapWtsvmEmh29wXi3eDvBwWzm0yseZ
	cDVe7acAMzxG/0lj/Bo+joj5h3ayjSo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795894835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
	b=KUTsnByuhhgV8RGCRKUYJqy4pJBYoj4Z6HLGuTJ5gr9i0F2uF+33uVr1F0TnZmf3Nu8tWk
	+PHDNA/dYR/EXwVGy5YcEV5JmVou/Y0rNo+0I6v0SthsxMm6eT+/xfuLjhml5BRZ7quF6y
	/tf2NjGkwpBTK0titLJJBF7bT5la1OU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=cs.cmu.edu header.s=google-2021 header.b=NV8KJRnb;
	dmarc=pass (policy=none) header.from=cs.cmu.edu;
	spf=pass (imf06.hostedemail.com: domain of jaharkes@andrew.cmu.edu designates 209.85.160.170 as permitted sender) smtp.mailfrom=jaharkes@andrew.cmu.edu
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53634b8328eso86899711cf.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 11:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.cmu.edu; s=google-2021; t=1795894834; x=1796499634; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
        b=NV8KJRnb25yYR75w6yEVk5ik76cOY1oQ24PZUFzjKg6DrgeWdFTNcRvxNgnLD/cbFN
         laHdCBSXUGtow1+ggS/7fYqx97KWeXY/Ce/RwpMLOsiKFIb3yP0BeI/4NtTRxkPYTJKm
         feaW62xBtWpcCMSlh3/0qp1t7RBANRCqME1xg81e67C/xgUp7eLgML5IBv2MB5sHMGRc
         4L+Wcwd9x4jXwqm8vIuN7J/uyZth259TRC5WskdgcDIlBiTdizQtW6f442J93W8ogjIu
         o9arHUZCr4aMrDCVplAWMdOvzsD94xoG3gVKdCTE4S5cezThLYnx6LyIVT4ZZDOFAWCL
         x5ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795894834; x=1796499634;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
        b=g+/7L/L3nToaneGDb4PbQyS9NmRj6tHqbtxeRx/Gbl0rSDqQ7A0IaZ6JGd1oakC+YL
         l21uRsLUhJ82MWRe0cj6jgBF+E0iCyW7fRrhYyyEQG3KEDr6dpg83VF6P3bm+pSDBRAQ
         tuWHa108q/7egWYT/eKdmCF9zq1AYgd3BAlPbua/3WP/0h7L/fj0/hMXfSoYoEgXf/55
         le5co7N9Un0wu0zEaDFMXKxp7Yim9KJMKn8oifB52HiEm1xKhjYC8CFXi+mwK3hljO3z
         ukQrdFAM7TJaDmWbNnveaxqlcLPkWjBW5kObxf75gCbD2lnfJlowkLAOAFh3rwZfOTNn
         MM5w==
X-Forwarded-Encrypted: i=1; AL+hErGlEb0QaRjdLEWj7rLGmucWeByXc3b8tRe1HRf5BZXVyjZJny3ICxkVs+jQJ9cHBu6ersivBvIlSg==@kvack.org
X-Gm-Message-State: APuU4Z98yTDmjDywew9RkcolUDGN80rUbF6qKcSWZwEgT1ywXWBQU/vd
	TEa/Hc5kCE5TmnU9ZHZfeV15T2XBl3jehmxwDwl+WKywnzv+bVamLVAVBWKd3+gdMg==
X-Gm-Gg: AZFdTZfVi7m49ZAotDmAYNkGNDRP/+rQnchjAK2NYP+pFFZcbSrvTY6i4XoCE+7v0Og
	4vAA85vf3SMcOJzBJs/bXRyZDCp9R2YlCVAYSePtunhBcYnR9vOmzL3hlD06hylVpJJyBexpna1
	e0Is0P4shGoNYTbafChdKxp9cdsoRV2ENSdrj7MKyp3h/bDP1+PVY/sW3AbMzXV6JTofMg/D0xq
	Vq5EfbPctmNfEiwEOmvKiSjawXxK5NzRNdOJCPzZydvCUWMmXfHVxEnUHpOWZs2zCeDsMs2FvNA
	w6097d2UuLqVhh8b23pYkIT2qkQ0yO7vDVzfORW7JH5C9uFMlD1VEHRmtShAhjqUc+9kE/wRz8u
	5cqOEY7S18ZNoOyCRIJjSPAC3yc7wcS9aGduaAnkhMbfE8cKk8BNXrI7JvrbRCCYwvfucvHWto7
	Xhv+BAPW1/O4dLyFI1wMLpH7I8ELNrkYi4bqzVYSeUG/sj+fydxAa5z05kgwWHHDllanlqCSnty
	BADDvRZWeZa6enUssu5TqQEzScjbpz4G+3fjGFJzHjrs0od/ogKe74jGXbbsrACNCU1Bu4YHfYS
	zL0dRt7WBT6/NwS9044/wUqKOhoxMl7WN4U+93GLPjiUThO7nSIao5daQFdns9jtu6bepKY=
X-Received: by 2002:a05:622a:1b94:b0:55c:4382:7c4e with SMTP id d75a77b69052e-55d76a2685emr533288931cf.16.1795894834381;
        Sat, 28 Nov 2026 11:40:34 -0800 (PST)
Received: from cs.cmu.edu (tempest.elijah.cs.cmu.edu. [128.2.210.10])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm239456721cf.26.2026.11.28.11.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 11:40:33 -0800 (PST)
Date: Sat, 28 Nov 2026 14:40:20 -0500
From: Jan Harkes <jaharkes@cs.cmu.edu>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rheinsberg <david@readahead.eu>,
	Hugh Dickins <hughd@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Alex Shi <alexs@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Rientjes <rientjes@google.com>,
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org,
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <20261128194020.lc5sblsbe6pvv5mm@cs.cmu.edu>
Mail-Followup-To: Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rheinsberg <david@readahead.eu>,
	Hugh Dickins <hughd@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Alex Shi <alexs@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Rientjes <rientjes@google.com>,
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org,
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
 <20261127124428.f1f66c6244d3e5c2811f56de@linux-foundation.org>
 <20261128010821.irhzl7qcqahz6onx@cs.cmu.edu>
 <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>
X-Rspamd-Queue-Id: 72F5C18000D
X-Stat-Signature: 6w6kctwym7ys4k1cf81ikqywtpqgj1w5
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795894835-110271
X-HE-Meta: U2FsdGVkX18ByEocrgdXuntBQzLEjJFU2kynG59jmkRNu1t1iz561aU4AAR5jNk5bxDiOBGjkFEMl4vbWS672HvMuroF8GSoDhrZYHDSPaWK9L1e/Gq3JCraC/rYKkAUgJvfvBpcBXjzRs4wCNO5iIkCB5ajKsPIC7B5yR5S7mfrS9ZXMJI/5H1UINEpRmc45e1JFT2jcatIE9w4TcYCpfgw9nRoaEy/ZCBSq+BI9VaYtuIstIcT0NW7G+uTD0jr9AuPqWIpvasteTiz96vdzfC5ZzHfwSMoqOGezxH6HSPIBDVdbh896IumzO77CiJZUnpRHbq1yXBT8FOodPyhdNtT3mcLBW+fwy5pgxqlCdkd1FhNgxWiQdpIHRLSMkhzScV0PppsJQnACpjAF+IjoBz+dDkbSwhXU30baakvr+Q9cmZvfcWRm0sx1ig9hwfBYF7c2qQAao6hWNs2boX/y6lFiYW00uMZpIf2i41W5TmXcLtZTtOvkuMEWxt0ay4OZWfBg96DugjUkuL9EBVc1ZIOIyqGPtNRP1hRGjVqMD575htUvfMjwKOchF7ULfIWJLSMMRoN/mhRG7iUGg3niWJMwfG/21BEJFkevbO5sS2rd/nk/4C2gItkyEe48ZgsIarl9Ai5c8niETxB5ZIfYkbzxRUuCiqT0+trTJkCyZe6eXXSQ9EdwDCX1ow9egeYnWYSPxYaoK7VJ71BldXEQVJzoHyFURPOvqjgr1Nk6KqX/iUoqKOyeokt243ODxZUxD+VSJReQyD23kOwlGYdgAouBZOqMZMcspuzn1ZNJtdwAhBCDfbcmLulSAKGN/NckdyUKe6QYSNjieUztRnt2YgAcqkpYtvq4U3wxXsEAACS44dZyE/9CKSAGrJ/tDcBs10x9H+0MnoQFO+0zJypG/jL7jOtVgzgQciAbrO2A3udv2Cx/bekn6YBxkXizNLOH29WkOHNoZfxue3wvpK
 nkZQbBvd
 /xVVBtnBKep6yBy3/wcBJEtFscTwI2jDgSUYIX4wDuAEAZu6byNs1qwBEBfdkS55UPfMBOK5p/he7HhUGNbuWkmyVOYzlZBt4V7sZpWRUrRjSpc4GpSdV8daM6JRerlIFjDRtTlMu4+J7ucI2vpeEYgJYWsdwLhwbNlWwbc44EKdCIj5wkUUv5vvuxUWo0h+XGreOn0a3sUn+/OtahszBlU0iEp8rgmOcBXl1DNENkHiS7Xcw8GDpyWRfZFIfRH3ez5u/i1r0MsY+RRWPSo87UnMHEPvhI5LbjhORoaEXSVZyPXvZsnnWHLFINxTNgexZ1/uBvU1RUeTSf7krL9x31mwflWzzEo7TkfG56ZFboMSbl30EMalnY6YgVuBnHcF/Gnrj5JuKDp9KNahqda92ZWC4HL3rrxrcgIAGUM+ggQuiZuWhqMIsdHZdqRDoMDlb8dvz6WU7Vb2sCdTnevt/ut44ubtTL94LkY+TgR5DoltcbDHCvQJrKLg03RWAuZfOy7iuFjJea8WGatD1aINZ88Vq4oNLeKXGAFA2NsvV78orLvLqcikeUgTTJcvwuUSkbl92QavVbK4Mf448sK6+Cs2PcIUv89oFJ0AWgTOtDOsXWF6KVcr8fxLsruvnQxde1jg5o3iXyv/CiUQS7NFGslwd+HocdIvK3RJIl6Q49gHZGou7WTw5YlXgt7C3bwS+wQARnW3U1aBL3g4utlsW/UwlBF5sVFSOcpc7pHlOpu15C6k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 10:23:08PM -0800, Andrew Morton wrote:
> On Fri, 27 Nov 2026 20:10:13 -0500 Jan Harkes <jaharkes@cs.cmu.edu> wrote:
> > > Yeah, I hit this while getting
> > > tools/testing/selftests/mm/memory-failure.c to work on all Linux
> > > filesystems.
> > 
> > Did you test this without the actual Coda userspace? What was the
> > cache consistency model your userspace was using?
> 
> Couldn't figure out how to get Venus working (I wouldn't know what a
> coda is if it bit me on the foot!) so a mockup thing over tmpfs was
> used in place.
> 
> <tries harder>
> 
> OK, reran with real Venus and a writable file on the server.  The below
> repro makes a writable shared mapping, then opens and maps it again
> while the first mapping is live.  All 300 first mappings succeeded and
> 299 of the 300 second mappings failed with EPERM.  This uses one Coda
> file and doesn't depend on Venus changing containers between opens.
> 
> That one-line-removal fixes this up.

Thank you so much for running that test. Rereading what I wrote, I'm
sorry for my tone and truly appreciate the effort you put in reproducing
the bug.

Now I am really confused as to what the use of file->f_mapping actually
is. I thought I understood how this mmap stuff worked, but clearly I do not.

> I also hit a lockdep splat along the way.  That's also appended along
> with a slop-coded "fix" which I haven't even looked at, sorry.  But it
> did make the splat go away.

Sweet, it may be slop coded but it looks good. It fixes both the lockdep
my moving the upcall copy_to_user outside of the locked region, but it
also corrects an obvious bug in the error handling when copy_to_user fails.

Thank you,

Jan

