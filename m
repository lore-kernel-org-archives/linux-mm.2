Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC43B606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IU/e3Q0/
Received: by kanga.kvack.org (Postfix)
	id E34F36B05B9; Thu,  3 Dec 2026 21:28:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0D5E6B05BA; Thu,  3 Dec 2026 21:28:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFB736B05BB; Thu,  3 Dec 2026 21:28:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 73E2D6B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:28:54 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CF96EC0251
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:28:49 +0000 (UTC)
X-FDA: 85504717578.23.E200A14
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id D2376C0007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:28:47 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="IU/e3Q0/";
	spf=pass (imf22.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796351328;
	b=LIWHktCHs00IgHPTGoHX3nyd9FEebOXph8t651UG1xb5S9BUh6CrztIlM3cGEyuV74Huw5
	QFi1yJFuIJrHUY9jznNkH2Q5AwMbMmEml4+xcC3EJxVXs5lZQscLqcmSVIcT3nMZAd/CrC
	tW1nC79QGGIzTcKhM4hTJBH2Hg+8Mlk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796351328;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RUtngutP0HpmTgN+8AL+gbVwH0LIx7nmQcFggZwW+DM=;
	b=nMZrCfcPy77IdxsEk6Z/JEtf7B0yT1WURjXK9tn9pr/IdOnDqzaJuWrTwfb16wz8D7cCPx
	6UO/2qHrA6aNDRLE9cdr7fE1tQtw/WRevf3pUv0dy6VO/WpjZJ3eYsSUd5/JgarxiQfj6E
	tlczt2egn55kXFLf/GNywfCK6w5Xot4=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="IU/e3Q0/";
	spf=pass (imf22.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4183862172;
	Fri,  4 Dec 2026 02:28:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7481F00936;
	Fri,  4 Dec 2026 02:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351327;
	bh=RUtngutP0HpmTgN+8AL+gbVwH0LIx7nmQcFggZwW+DM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IU/e3Q0/nkDimBupeyEOoEDqEnT7tKm064bKWW00uPeF56rwWO4gCgJ4FpUpAf5/v
	 pxzyg39YNcNcp9lNlCVhtlGx2801fUPKPBqsnYlViVAPFjZFMW9gSJ/AvHBGHhWuVc
	 Ai2zpdKje7NE6skK539kWJZuzDFS+PtH56w1LlD1HYdZMAqVqbf2PEKma8D0wqpBXv
	 +PQEp6LpUgB+fDlis/HwxBH01EAE8CfFj80Bs8R5KEimUsKh9dzUNnQj1cqd6ka0kP
	 Jf6dfCI5SxtW5oEH1VgIoYf3UfotNn5w/UtWxxflvhVFKawUtP7GGur4KfOzVZq5Cp
	 L7PFjoMVh5sdg==
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfauth.ams.internal (Postfix) with ESMTP id EBF0B198003A;
	Thu,  3 Dec 2026 21:28:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Thu, 03 Dec 2026 21:28:44 -0500
X-ME-Sender: <xms:WSUSaxoa13rOmL21QkzOowi6_W0x95qeRPL8MQn-hl375_KcMzfpbg>
    <xme:WSUSa1UUXr4g35pP1UJdmiLj-eReNHWRvd7dQoIj28Ry7r8qvB2Tz_IlqNjDUMqY3
    fe-_a5JoMF0DYizWJ-KBc64cZi47rFXllCo-Yx4zaUD_DNDsTlEAz8>
X-ME-Received: <xmr:WSUSaxq3rQU8GF4OKlYHaTywF0fso8NWyiH0PCLzeZxkbVY32OaNOHrz8zA>
X-ME-Proxy-Cause: dmFkZTGW1tg9NiKOtbXdCYfuCuTWRr23u69f4GeOg3pyKOC7cMHhjWRrN+LDnY2CuDT+uE
    zDxWeompOkcTEuOQAYn0Ut24QRTHv8/miUq6b2UpucbZG4oLSPz12NpyDHODybvjXzeNaG
    xAl37zPg5vnX6M+iFhIj6Gln62IcJIlHrx26CclO2L7qI1JUSB6LHf0AvKOccv/wOQcyu/
    a70c8iKg9VTNmdiCZZfCTGBJaUdhoR14KOEhx/n29trq2dd3lMO4xv4pyYFRr8bdCPXU6t
    sdwB9uYEqb968kVbft59si+Dk6UeRo4XG0VjfAZxbq7xcnHlASsKH6xA8W6wGP144Pdztu
    dPwnZwWdU7IoCwmEkPLo9BUFAYy7LVADiGB28EJl5nPFdIBjBteeofzEeih0KKLOn49cs4
    UumlZ0oD9OohPpV+qlyFXEmHBWCx8DcDRsVJ4YzRF00xhGDfJwqDuhHDYU69uYePQ9KX2f
    VRlJaHX/YrvcmsG+yy2Ab/CS5AHsmU2YghlXq/O9nh5ZTCD0rhkaJ92u4JRhWkqN3APDrA
    PeKJAef0p0x9l7KJXOQbGUIdt1v4RdmymR/yFLcbWb6FPAAaUCKzfLYuaJDUvds15gUjH8
    NHCUEyhU/2X42qse587rXoX2rRnYmyNEHVEmGmACmz1BzDqZYuhmk5643PMw
X-ME-Proxy: <xmx:WSUSa8tH3y7NJ_T82WHV3v_cHBvtE2Q7zMC8Po0hjxi1Zua6hHn6tw>
    <xmx:WSUSa3RQIs3-xwVW0EuHAB9KGPVSK8USNx_LnxArro7JClcgMUYytQ>
    <xmx:WSUSa4r4tg80lpl2zJDYZ24a6Jqf2M5JxNa6RLEKjE-TdeTmlK6gKA>
    <xmx:WSUSa6LVQzY5R533iveH3B2FFuPArcYEr-N0fwpue0LQpBkwcap1ag>
    <xmx:WSUSazM52mH3KP26G1Sn3z2-98Os61ZevWONWcOG8JkdbL2Apf_tkpTN>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 21:28:40 -0500 (EST)
Date: Thu, 3 Dec 2026 18:28:39 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Pankaj Gupta <pankaj.gupta@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Tom Lendacky <thomas.lendacky@amd.com>, 
	Farrah Chen <farrah.chen@intel.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	pankaj.gupta.linux@gmail.com
Subject: Re: [PATCH 0/2] mm/page_alloc: fix lazy memory acceptance before
 watermarks are set
Message-ID: <axIk68m_nFeAKFij@shutemov.name>
References: <20261130172641.237214-1-pankaj.gupta@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130172641.237214-1-pankaj.gupta@amd.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D2376C0007
X-Stat-Signature: zkc379giiup3ewwbtzj6rhr146m6g8o7
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796351327-263228
X-HE-Meta: U2FsdGVkX1+yGO4SkzrP3vPFeuyR3CCDU0gM/9SyXEnyN5wFk0efUlb0VbwB+XYfzXM/t9TVfWdZg5Vr+neeJaQmT/a2enpqTRXnZgLFcCgOo17IBujr1p5MxSXUsUhgkb0/nV99tc8jiIW+FWY1VGo4j3AaRntIhkfa7ANWUV2JA0g4p+FAjDqwU+uzcH9CXZwISpdXBFVddiCDp84y5q2OL+gde32KCLZ27MLF2L8foTEzTX1huyX/Q925kVPXnDZAkf3tFwW3gT5xBHiajEkGjbhgcUqmMvOH3ToFwbbDoM9d8b56EUu5+6DzOUGKH2qrr43YWw11c2HyQhbvm1jP2MbfZpB+PIHp/MYXKFUdzZ6zoahURYYoPDZI6F4odAJGjcMTDJlujyS+mT21Md7aQwVM7yvqe5xZasj1NmN9WCxu1fpc4n8E7eXjJlAGYiOiZGuosExqwy9FAboRGTcIR22XXJdZcY1+L2djAyw5g/eSq2j1RIyvxaEN61g8s63jNQX3haAv69ycJiWGl0OMnMWpyWVUamSQBUTE2p2Ldm8Y0Lc565eOo0M5mypW0pabZCtnuPNHdk35mm1NS1HHl2VfL+lr4MvhhKtZO9BvB3nN/6XHNivEytHDK/zDnYmwyk/6tBKllQetYDvfE+YlM2hCGuMskh1FtyTZo6MbcvO+5Bc28q5TJmGMP+S70XCvcdI88A301uHrh/PMBcZvlny8/pMdIxv5Dypid3CgIgM3JHm0ZRrShAoKYbXINWPu4TtCi+tSBBJFBRAfFnilBgcznCHJHDjCQFSDm0Js7xQB1ubJT6mWDMz4PN1PH2liT/ruQFAF6Rh1XPdHIx+AssRUXwf8ObBlrUvUWEpEXF2apAvW/rc70ahCJ90Jv9dmTL6JxSRZmJ9x9+y4/2wPNufng4ohUyNxLvyrhM8+6Ax0ItH7SRHZt04DL7BiA3PKgFWKo9ZhgMblWhK
 QSajTr2U
 ZpZLCOVRGtr+gzdQ+6yMpQW7Plj2JnjQ9aY5kCJ7a1VQPQf95MTG13BoK02kUaTolv8QbKVG0yyFtTm3ZxI/Hpl5bNuXTMdvckg4Y/5XO1Yiie3HYx/92HYS4bbSCls0JdkYOw4uQXhQbcFlIiXphD50F8Ip8mqCdIWXJkKoOH2vWQf3c26DrU1+V/YcodJpmTJ35qoJd2idA+OnbwsMTrgeRNxKc/07Fkd1Uj24uVjV1vroM1sfzuOgYecsGdFeVFNfA7MgFds3yLbUrOkP2GwIOXoSdxPmEnRb1Ud9XU+XBaLyk8hEJmucY8rvNYqMG9v75jeMpIZTp0BviofzNCHiN0S5R41J02wbpVIu3GGKa9RmFb1I5RSmKxdzrMdYEKJdhAwUP/VVTC3P+6+aDWLZBO4GYZiXetQMxgyct7rBSNnjU5EvMFNi7fEt6KI5Y6i24lw8AT2IYsz3HPV3h53EoBkVs9mfXSzKFOecmS3R90N3UZr8BMglUS+4/NAjHf+OfzS18E93kPdm11i/21xVwxic4IoANPuEK13PGcBFc4z/kE/JD4MkcImdiY9P1QXGmGfqdrve3a5j6g4LFrCTgWtOy+S7RYgvHrJqhd+Cn1io=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:26:39AM -0600, Pankaj Gupta wrote:
> Lazy memory acceptance should accept memory only when it is needed.
> Since commit 800f1059c99e ("mm/page_alloc: fix memory accept before
> watermarks gets initialized"), one MAX_PAGE_ORDER page is accepted on
> every page allocation until the zone watermarks are set. On a 19 GiB
> SEV-SNP guest this accepts about ~14 GiB during boot and hence reduce the
> boot time.
> 
> Patch 1 renames cond_accept_memory() to accept_memory_to_wmark().
> 
> Patch 2 accepts memory before the watermarks are set only when an
> allocation cannot be satisfied.
> 
> SEV-SNP guest with 19 GiB of memory, memory left unaccepted after boot,
> before and after this change:
> 
>              before      after
>   4 vCPUs    3.1 GiB     14.7 GiB
>  64 vCPUs    2.8 GiB     13.9 GiB
> 
> This also reduces the boot time of the guest.

Numbers looks iffy to me.

The table puts the difference at 11.6 GiB with 4 vCPUs. At 4 MiB per
allocation, that is about 3000 page allocations before
init_per_zone_wmark_min(). Where do they come from?

I traced kmem:mm_page_alloc from boot on a KVM guest. I see a few hundred
page allocations before init_per_zone_wmark_min() with 4 vCPUs and about
1,500 with 64. With deferred struct page init, most of ZONE_NORMAL only
reaches the unaccepted list in page_alloc_init_late(), and after that
there are 72 allocations with 4 vCPUs and 592 with 64. That is 0.3 GiB
and 2.3 GiB at most.

The number of early allocations also grows several times from 4 to 64
vCPUs, but your numbers barely move.

Could you show where the memory gets accepted? nr_unaccepted at the point
init_per_zone_wmark_min() runs, on both kernels, would tell how much of
the difference comes from this path.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

