Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D56A7606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=F+kCzjJW
Received: by kanga.kvack.org (Postfix)
	id DB7B76B05B2; Wed,  9 Dec 2026 13:27:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D40F46B05B4; Wed,  9 Dec 2026 13:27:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C08C96B05B5; Wed,  9 Dec 2026 13:27:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C2736B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:27:17 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BE895A7E9E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:27:15 +0000 (UTC)
X-FDA: 85525276830.20.65087C8
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id C7CC220008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:27:13 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=F+kCzjJW;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796840834;
	b=iaR7wz4y9yVKfju3F1XDiCyCGvbZQvuNFOmrJtKYHEk3XTYkxColUmj8w0oxD/Sg3utucB
	je9oefELL0vzoICIfY0T6kjVHVNLbMhXBiJ/I/e20VrQT0r5WTZR1B32DiUf6YAiDNa8w1
	W+B1Q2AHNwJc+acVyX+TwK98zW7PS5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796840834;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=;
	b=WNsn2x0AEUuTUErWxbvC8zz3DX1U2hSCrQ+/ks/6Q1P16ueh+YR5JrvYC85di9k+/21foo
	FOfRCMvbHsUsCjhvHmf+uVpEmennHcH3bdxhe/KCHcllVDJnRuNbp4C0otir6F9N/MHFYW
	KAdICmVig49o7dMZCAZwYIOBIZU2JLA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=F+kCzjJW;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e04eda5aso10412967b3.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840833; x=1797445633; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=;
        b=F+kCzjJWml1DAg7Xj/xm2DA30jjdrWA0J/2QIc5OGXQ/eaV9z781DPSbDDltr69FtJ
         TXVTOqJphJNaY8aggH7CATN3dSrhLyv+/xRATmFKW7r6BuCxMZwGMkKa5pSWVjJnMPMW
         moRMFZ2GKsaxkG49/3bGb0kbCcMn/3pMnlV74=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840833; x=1797445633;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=;
        b=ZB0FnTyGGICtofe2Dc+CSfXiH2rEM3E4FN4UTuxTiU+GxzO4yud1wt+c2kg1vl1Xq1
         ltG0c6YKNVDF3fJjI3PRBGe9MUPsAuAiQlQ+1uWTYGPenqcexWVmnxkiwlP0BMmjJ3xq
         thenMj1kFx1GAyXJJKTR1ZHWisM2N6FRo6aOKrPafX4wdcvYmXcFamWeEkDlPmPlYrC1
         Ztlz0qNgWA4T9lw4AffZvxrBWItRBS8iOQeyX6kwxD4cldYt4WemYPKCr2vQJ/UT6vZb
         spvu73tWWGqSbqx8htu31oJtVpcX7jSqI1ovr1HFYj+M1ZzaIs1yzcTcqrfoFXLUJLW4
         5IIw==
X-Forwarded-Encrypted: i=1; AL+hErFWCIdFSm0t40ZUUPI+lA7gtnh24dq+nG2DV11lvymkgtws4754dn7B3nbl5MsK+mrFkIPA9Q5bqg==@kvack.org
X-Gm-Message-State: APuU4Z+sP4ycD1UdMTZd8UMLLfuoXtYf9OPcrOjTuNZA8A64dTukLsSX
	79CoHaopC1p8XpwIwiFh+SP0JYJgUd2aSrOwvXhcVmVJ4j9VrsaaRTj//QTcHVvnLLE=
X-Gm-Gg: AZFdTZd1dBkNI+fdl/VivgPZmV6+fr1Ns/grXJhWFTBNEYdBpZt890cZLAqzkTYYz0c
	PgvG5upHPZ29pR3s3dg9+pRjxTioGIxl0DTkMdngZj6HVw1QtwNFfkF8Jl52FQsvmWfp3SxfEXh
	IpFOIRtRJ/bx97gz00OEP/yIKaXMytjaidI+mQe+l67iBFyMEuUSNJZhRWT8jpZmTyytbmOU6zS
	fS+B7pyRblEqHH8DaH2ge6gMJqaZ04d4IlLOBk/H276JiHgGCw+OHh3/4e8qVZ1dmME8yCpfvPI
	zxBYlrqGClzcK0rdhrurpfUhqk4zj4ZYY4CDI8nHx74yQyOEw1xdsp7ar46L0koiVN/6jAOYMqX
	WW6FNuRZDDs6C7hOFT0c9avmLlACZ7rPzym9gVUIcraYiFD5ceWVj5DU0Y88vFrrkgOomla7+z6
	T2lYdntjh58tn1+vTWyocU90Q9nuHeSsj8c2Z1YXn0u/oEy2nM3dVVBqpuyE57wOvbAFXgA29d0
	+7ka4R7RIAjNDsFPuVY8QPwwiNBFQXcUFkr505SGJRUjgbRW3lpumZSWyxH7VfT6t0wYt8WJUe/
	nviyTr4Gs/A5F2kMbTW/f0IMj2kjOzzazmaYBh1KUW9okr2S2Z7epCXn3J92PRpRlKPJhuc4vFF
	WjG/+dS2UzT/7DskwFoWVMEDenDIo8npCAsP5Ujg1u1tPu3ZM/K/os1222i3ye4JavYojddyWvK
	sVKjJMHAxBZyF/bTp2VPtnrl6NWa3vVm5xaKstpyxcDzvAa6KCkZgoT1MhvsLXEVncUlinwb4b6
	80TaA6t07qfDqQl+yU=
X-Received: by 2002:a05:690e:1408:b0:67d:a7fe:a90a with SMTP id 956f58d0204a3-6802db505d6mr2340977d50.79.1796840832915;
        Wed, 09 Dec 2026 10:27:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b06sm1698136d50.15.2026.12.09.10.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:27:11 -0800 (PST)
Date: Wed, 09 Dec 2026 13:27:10 -0500
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>,
 Tarun Sahu <tarunsahu@google.com>, Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com,
 sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
In-Reply-To: <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
References: <cover.1796764025.git.chris@chrisdown.name>
 <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
 <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
Message-ID: <axmdfizO_6qL_Hgy@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: kpnczisu3p4phxuzgy3zsakdyqcn36ur
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C7CC220008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796840833-518422
X-HE-Meta: U2FsdGVkX1+KeO7NEnNzCL5B9JqR9H9Pwm3MMrmq9Nr2ED8Q2K7yk7NbeDiABsbsyF/74QVSvmMSbIF78e19ZfeFWYVamYQWW3uXHy/tWqtSu0Hu75ed/H/ljgDpJuc7ibq9AidTc1MvBJtvHX5l/rUNfmJcz3a09z8YlSNjvPEoTvTikIoEpmaUYoYFRSSjCfOkxm6Px6+5J5BjHvbdQNTbhep54JbzYxB367gz48vXq6k1gzuk+JXKkNKW6p8r7CRKs4y6xV00mRWCuE2IZ/CVKiNtL36HjO4+TelAtCvUe3CBZQ8jC0MLMiARGhVS9dXAia/hvfNyyroSV6rpSqIiHFq3eFvTEe1g841urM3cH72y4V6dt5jKikqQcucbbnUYXpG/u9HFca5gaLUk2c9U3ikrXd+qCPli+MeDkLuMrZE8N7chtK/DWx13ZjMZVjhuk1JDoiTdb3SF2JdXI/eqoBkAbtIUlEWqTUvdaZRJQmGQZISTKezuPDkbhuoBvzBT20vQVApuMvyy7KtWcpGeRyPKtRX9lmfjPMbyaQwsMG/GKFNcI+VVSOcyDd5zDY/9ntp0fzN71AVQS2KlcbIpSJIaCFHdLyzyKuwngNf1Gfx5j4mcovkTt540U7FjEKekYMXWz957JTXJlOTZJlsg8bmDJW87pY27lkypxkYBnOmm93wNbLL1wS4UN37UYIOFNtkfZyChm0oosyt8kgDGFeXJ2M3FF3GIB+j4q8uqAuw3d0xyMTf7eLYyfNXK6EIwpOXklXGnxNhFgs95hNek4KQ6LNNKrHX9z+fwkxeemgm3MhebmSv6VVCLws/rM9PhKdkaB5GYIxXRcIsLSLuS92V2waJFpbVPfG5i/n7/5vc43A95OLIgbBF2B9rxC8ZfqwRopq2VGQC5N7KbWpwlQWVHLWGqLvqUadQu0dBDfR5pKz22cOWMSXuKJi18nMy8aVbUu7NdHUU/9WF
 wLi5xRPB
 u3Jqgb6YIJXoo2YgGKA2aH7t+HW1bayUgQ1YYOEUwj5HsJUxlJaWOWkdbUKQ/ko+HsZOLRSf7+J5NQlRsFlw4lAethf8mXF5YDm6AnWMBRdJILRNRe3MSqypdfnrsve6Q9RnTFLa9zfx/BOl1lPHRCjGuzfm9yzC0JIdqkkUsprc++4uwe+tJ15KZKWunQT4rsmq4S9kq//zAWT8+avbJKuiQsxHFYGH78F0zwdNqc4v3dCNHQS60ZaYbo+9E5ItT3cziNSAMI2wdw5ShgrefDUO3DhtUyEl1qveB03nOAeQOhnXTDnSLvkAnhBEFyc5bFd65/9mMDKj1c1jVMzcIj1Z81W61BTBUz9YuvIbDlEueCFKRCEAOZwNj6zGUuPoZSekJnJEw2AkgJjdgHhkLhrL01ZFNKKUS65H9vSixScANdiND4Ykeygo7QjNFV3yyt8givET8vWO91K71In1nxLmzM6Gm+MADD6J0uSje6tD3T7cEpY9c93vBWm9dPiw+9HZL8Yhac1gU+JWHfU9qEtjy75Oe8bp+d18BFl1SPxb/kSKMfW3PwnDtMT/2CbkTWXc4+FwKiLKS72kikMaOoux1G7gkmpLPcSVlcS9i8Mtww/jCToro4OpRAthCpODpyd//A0+k7QOWWahEAMqG6LTJbBfYEaUJ0JFPEwlEm6JA5ozNuDv95CPi+dqLSKs/Ub3wlilCJR7910xEiTLEeE+GVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

David Hildenbrand (Arm) writes:
>It's absolutely disgusting to leak these KHO details all over the place.

I think that's fair enough. I have also been having similar thoughts when
working on the other issue with memtest= [0].

As an experiment I made for_each_free_mem_range() have the same logic as
memblock wrt what it will and won't allocate. I think that would fix both
this and the issue in the other patch I posted (although
calc_nr_kernel_pages() still wants to count everything, so it would need a
way to ask for that).

Mike, would you be open to something like that?

For 2/3 and 3/3 I'd like to keep cma.c out of it too. hugetlb_cma could
allocate its area with the HugeTLB memblock allocator and hand it to CMA as
an already reserved area, which I think is what Mike had in mind in [1].
Does that sound reasonable?

However more generally, that only stops the NOPRSRV-only mode in memblock
from spreading, though. From reading some archaeology, reserving aound the
preserved memory early (so that memblock needs no mode by the time hugetlb
allocates) was one of the options when discovery was added [2], and in the
end flagging the free blocks was considered the lesser headache.

In general I'd love to hear more of your thoughts. I have a lot of interest
in improving code and semantics interaction between KHO and mm in general
:-)

Thanks!

Chris

[0]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/ahyAhyVGzXdrigIw@kernel.org
[2]: https://lore.kernel.org/r/agmS5yZRflzN1M8U@kernel.org

