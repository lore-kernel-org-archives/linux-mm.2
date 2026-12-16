Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09476606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHVrsqcW
Received: by kanga.kvack.org (Postfix)
	id 1CA536B05BE; Wed, 16 Dec 2026 11:28:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 177F66B05BF; Wed, 16 Dec 2026 11:28:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B5056B05C0; Wed, 16 Dec 2026 11:28:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E247C6B05BE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:28:30 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 63173A031E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:28:28 +0000 (UTC)
X-FDA: 85550379096.15.09BE5EA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id BE87520010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:28:26 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YHVrsqcW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797438506;
	b=a1q2KfH/fJLqbglWX7AZixUR7085i+cbJw7QrT1MdUp272gQWnad13ow1xtEWiqZEgryMc
	IBRSwCOt0RdUBZVYz3eLT4nhRiwOJ4pt5TMS0T+47rgVnJxDMxDV7KMhY/4QnFlKcJ6DxN
	Cak0rt5n2nN4gSBm37gZr51SOpAH7Ac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797438506;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+L85WfzDheSuGn38/Ob31FMjPmG9HWNZJ6h5Wh3XM4s=;
	b=LYwdt9yw3ODmuPR5JjM08jl+KcM4xt/K9fGzjOg0NeQ6wE5Kzos0r7fclLAqNkNp5FgQlf
	FMzflrE32lXMG1ikBoMzhV5zhkf+e3QlKPFfGccmvwXd0G7eODDYs31nSRcd0GZw3t+Z90
	N8HWSwo5VJBdIRPWE5zfS0QtnloO8VA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YHVrsqcW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B60AD45DF0;
	Wed, 16 Dec 2026 16:28:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44F91F01562;
	Wed, 16 Dec 2026 16:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438505;
	bh=+L85WfzDheSuGn38/Ob31FMjPmG9HWNZJ6h5Wh3XM4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YHVrsqcWXyTVH6CTRR1U01tQ8Q80HFziSeaj5SQEuh2OssnSeRUsSfNdjB8Qa5dLN
	 RxjXbNDwbU27Yop6fvyo2uRAJB4IpCVAM8iAMcNMiMowLZJ4qt/uE4JK9K2cORX/+j
	 zn30fm1fgwV0HkgeLOkpshlIdXzpIEAPPNMgvRb6ro4vSplcgM4+wQcju6AlxIIFAq
	 hwWKP7Pb9yvUpn439wdjfkE3RyznPMKTdSa5Qs6aAY9oPDt6Kzr5+U0frQwVXfgYBm
	 qcCGZaFRGhMZ+84udIsJEXi85eH5RvU27El+tOZ5qxrf1SZeyuHfVWSv0gHuSn2AfG
	 tYT46De9BoRfQ==
Date: Wed, 16 Dec 2026 16:28:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-ID: <ayK77pNp1yj5vukG@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
 <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
 <ayKqwb6grRyYb9O2@gremlin>
 <0faaeae9-8d48-4953-9807-5c38a51f909f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0faaeae9-8d48-4953-9807-5c38a51f909f@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BE87520010
X-Stat-Signature: n4bk7h7pyxn8p87a4be3qwzxt1jzh1yf
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797438506-628783
X-HE-Meta: U2FsdGVkX191UPiFPTob/RYnw7fAeFMMZrO/BcRu7NZnd/ABDcm4Ksxg2JkzKQWhQU3MLj3vuuzB690Ik3ZI3KAa25s+w4dllMoiPplHBSCbOKa6ce3cHJcpQ93Lvf9jK4rCPTkrGedGpzxod/gDQO2s7lfgtEVonmB+MN/P6y9IilYTR3Tm0rfDWsFxVewhXmHbkAYCANG8LIOVFr6A0+0wvumRy9Lc8NyQuKdXGWKHAWyZ4+KjhY69KY44P/BUDMZx31Oq12VXn9eZM8c2Ljb6nAvy8OW311E5c/FkzBOPqizJmpz6LxIxVKA0yHuC5mEHZJ0tXQZ7T2PQmVuxYvQqS9piDFW/JmISQwKsvy4x5ZtpuLFsJaFlxGolNRFV73qHI4HvKOD0SDpsYWY+m6ubnGYERCB45+Ctosj9MxbOBXauE30hj7eiYqrscjcGJSq/c6vPtyz8Lw+XdBXovAiCHuY6+WIGWeaOobYpjt05P0lwRLUFtbzyf9N9CmM5vgihqNOd6v5RGFfZb4l7LQPhuMkOcgJlSIxoA6oszOLQdwOS8phzExliAla5+LMd4atOJ1CzMDLWSyHSlQzi3OABkhu1GmdRbTvTy1l99wuOuGPBxHjBaV9RWr8TnZqwxI+hd7Dtr+2CLDQMcjRgcVHDvcegs0CAq33HsNqW/bDysZ7Tn+wbwQ3C6idi4sdEMDr6GddF33By0GWZ4wOKVvUnRob/Y0mQYSIPGOsuz0uXhP62TucYZ6BoCcSdsI2z2EY4BqLU0FZU74AdkzgjSSA1VlI4ziXH1IWngKXg9KGxJLsFi7IJ6vrU0DKwoYgeTGHxu2hFDvvDmvrAG+X/+NBWXkes5E4RhMt4KsMEPOdGTDsDlaI3HG2PG5Y8wi2I0t7rnYvVKKtayz5EOIPek3ohWz+Q8SW57LnO7k7y4cfoqRU+wH92YKz4XKy9VPMbGNksiBP2J+/4Nmh2bd4
 CcUmbMc9
 fVt5WdvxxjaEfej60IXccZ20ALtYjokq0Dc4z5QGL90xIv1MeX9ZWpdtSTUXEHPOA2LqSvPWrcdlI1u5lg2mL08aECEROTRv2T2dVC+Zn2gk83c8qKboBN0x0tRPmWunTIV10mV1LFZJUkk3pk70SNPwFSbTXsZ5XEk6ftKA3ghZhi+abhGFG40IqpsKqJVIOn+jQqlCttzNtB60hgjVePXLd+11m9lhlCbWUh+K4ak1lsjaOm8VDlSWxqeFvMYZy51yzEn+UYelo/lyeunGkz/zNSNIVAMlQu+8qEnFSf9nRsaT/kpgTdpae5Cwks/KDkhFTeZMW1SI7OjC0pa8CE+dBMVqSh/iQZf4VRoCEKE0RhyCXsRDYP1h0QOvIInq+NMbO4/DWVBZ/u5hZPfhcMnqVm9BS+O4KbyT1op/fy+aOh/d2uaZNaFBxj5FNXOGdS+4YjR61tZhzhwDte9WvhcV+xs7EVdAsTPgz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:22:25PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 16:14, Lorenzo Stoakes (ARM) wrote:
> > On Wed, Dec 16, 2026 at 12:53:39PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/16/26 12:22, Lorenzo Stoakes (ARM) wrote:
> >>> Ack, though fixes sent this week would ideally go in the PR for 7.5, OTOH if we
> >>> want some more time in -next, can send as hotfixes in 7.5-rc1!
> >>
> >> No need to rush, this all has time for 7.5-rc1.
> >
> > Ack, no problem!
>
> Essentially: not trying to make Linus angry by sneaking stuff with unstable
> commit ids in before the PR on Sunday :)

The only Linus I care about has fur! :P

In fact, I seem to remember you asking human-Linus to pay his respects to
furry-Linus yourself?

--
Cheers, Lorenzo

