Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8238A606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEIc/oyf
Received: by kanga.kvack.org (Postfix)
	id 806D56B08C3; Thu, 10 Dec 2026 11:36:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DED06B08C5; Thu, 10 Dec 2026 11:36:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F43E6B08C6; Thu, 10 Dec 2026 11:36:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4DC986B08C3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:36:11 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E75F11C4051
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:36:10 +0000 (UTC)
X-FDA: 85528625700.08.ED76949
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 34C5640012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:36:09 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JEIc/oyf";
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796920569;
	b=gejg7rbDg4AZfaxcNHTK5rLXHj1vp5M2Cn3Da6Sb1lrh3UsG5y0+dmmdopdmxUag5MLdFk
	Fa3Ki2mlfmR8LHsf8CSWt2RUvUddJ+GvgBgCn8twZv/rs8MubGzB82zk4phGOQSOisdAmW
	umKIisE6Tc8YBWURmjTFN/jQRBXZTB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796920569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/t0qciwSngl4QXCrgoXcwxCrWfMTyoBlVwP6YWs83fU=;
	b=VTSsqY6JWtisOec1Bh1CjTyti4NkwSuUsX9f6FjM9NseZx36gOPx89nwnNqcch19d1FY4A
	szRI6EhlrEBo9ZETGYGeKV4OrlOV/PfoEH4NvEA2ioyq+kRX7ieo0XE1QSRa7vbj2U96YN
	Q/WK/RU8ktuMkTF6gtTTy7TSlA02ioY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JEIc/oyf";
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BD82F62FA7;
	Thu, 10 Dec 2026 16:36:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD911F00936;
	Thu, 10 Dec 2026 16:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920568;
	bh=/t0qciwSngl4QXCrgoXcwxCrWfMTyoBlVwP6YWs83fU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JEIc/oyfNjn0/FIglwEYmRY1Ew0d03OlHjVGFg95/zqZk7t+cvYK5NvKXmzxF0T39
	 WotQg1VPonFvHBBc9wAvW8y9Y+iDJnEFTq4bvtxN55wuUXhgUc15oADGBAqn3M/rKU
	 gIQMkK6O6LcsBGbc8ZV+mdwUPwGGox/IZM6bI5oKzlwdLVzoBCXI7FQBsmuiJq+PE1
	 4PoW6UgrsxJYAAu1hLQDqDkwuR8LOC3/cKl5PMRH5BQoZALGZVOl5J4kstapOnJZGc
	 JL5aqjPgxy9gVyMwx/ah8hH2h6clsPtfkDgUNV244dj4bhTNN7FTCNHMPNHcCeNyWC
	 +LchsNituGprA==
Date: Thu, 10 Dec 2026 16:35:46 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <axrTVeU4vOf4hM33@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
X-Rspam-User:
X-Rspamd-Queue-Id: 34C5640012
X-Rspamd-Server: rspam03
X-Stat-Signature: seriq5a3aj1eabm4gr1mhcn7hcezz84q
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796920569-573057
X-HE-Meta: U2FsdGVkX1+JY7yQuq5e3deX4bt0FIDjJDQJNLuGvlT+Df+1t1Wh89mF72MfjmU7L+opQjRscClGgCvUD1g5V5FIpTSBsin6NByXsv7YP7buUok6d0ilv6ojFkYi7uxk0oZJJuJxnVJoy1yvNVUU/RyXH5CYcW4RwEq7OylCojXWDg/0kGiKcdEfBUig+owYrXsySOvWLkuWNPTsDbNEkUkU0PUxUyiSfOwWRITTWMzPfkhjYqTtAUqpDOdSqfqy/9E57F3rVYqQbDgiFx76Ve4Yh/OYXwTWakbtTcqof4GUYt/hxm1shLJsoRv1KAywb/UzzazQpOXxDo4thxNNs7AzUd2q40WRkZNHAON1ais13YrYh3c1+YaljdT6FwJr+iL9Vw8lkynIBpazYUpFhy2Zz6vT0xm5HCDDrQYcnbQL32JF9xmTYZ+g3Ppl+BBViJ38dx6tL8m6odXGZV+XohPPwCXPnEi9oVLc2aI5PpYiMRBiRsMhvBDnEqw+kSsL+lob1MVRgdyNCG4RaA99LTHzp24Oi5BcDqufVz59I4mjbSp1MKr14uR6Zm0X5CdQ9VJG8u3QQlZslWAR54CZitVAQGcVlHuoXtQVXC88SIgFb9GYSqqwWXMnMDzBP7CA/LoXaxb298HgzGAhGeUeUNvAVw9KlRYDc0r3QuGmhg5oWbYrtW5I1xZQljNiSY+as/sISB5KLRtDH+DB5las7hAqLHZDWbRwJTUfRAKJIiJJG1IUlTCNG4eEnLyhBGfBsJ/IIFUrWZTZDOeielgduBFVf5rJX4+f69So3yrRH7UhTVIvm4fuer3KI0uqJ5qJ9LeySyigGjW8VF4x97jHM15iBXlLZtTzKVFgD96HicXPx3xc1tmbRRKYj+mnqhuZmhR61ThPMItf6lP3FcamDRc60HXIEpuqww9UtovUuaI7zQR2XY1ars+I6vLjylIfM7DO3gSVlddsqtz7w+j
 e/Q4cNK/
 OsK9CVzYnnwHGCpK0AA5+CbsfCTVCkYEDJlvFuvcGUpOtTm3d+41fVuC8QJr5vyF9aMSukqhZ05kwVIKmQThWCtpIOeniAZ9qC03K+q3k2oLNiKLdZwYhiW0FSbzHU3sl+YekseQ1tn7JAkguVr56EhTBx0GFRYo25gILm+BguHsjZizWTQtBecQsAZs/dcgLRuKy2FG7caHfGXl2Sw5Mf4TfMjGz+2C9svomaGt4/tlWtLsHmbfUJGqQE9h/9Litev5DSCwgSZY7wFhysDHy3VRJeFacWtqLocuh/UubZ0f2A50PT2EmGnzfXnht5EHbfytWXqobrKOt2h2U66BaW/3ZGRxjwP2vXEEE94VGy07y7ca+rUS0P1owaMM+yXddlIX33xgPk3EPHeWhnPVFtgKXDWSnYb/LbsmuFoUSF7Yw2pdCoz3W9hW+ShAgE5WJNbq7PZOXw1YxM5LIQT6pnTw5BZPgjXNP7caW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:32:52PM -0500, Chris Down wrote:
> System mapping sealing is currently a build time choice. Hosts which
> want it and hosts which need to move or unmap these mappings therefore
> need separate kernels, which is not ideal. Let's allow the administrator
> to choose at boot time.
>
> v4:
>
> - Drop the warning on unmapping the uprobe trampoline instead of checking
>   whether it's sealed (Oleg, Jiri)
>
> v3:
>
> - Trim the series to the boot parameter (and mandatory infrastructure for
>   that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
>   selftest changes to follow separately in order to make it easier to
>   review (Andrew)

Andrew? :) I don't see anything on-list about this, so presumably an off-list
request.

This to me is a key part of the change. This is an mm feature and belongs
to mm, I'd not like to see e.g. this made default-enabled or having the
warning stripped away without mm being aware.

Can we not just have that change be part of this series?

Likely we're not looking to take this until next cycle anyway.

--
Cheers, Lorenzo

