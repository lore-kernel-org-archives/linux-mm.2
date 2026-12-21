Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90F9860BAC3F
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 17:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=baOqtyWG
Received: by kanga.kvack.org (Postfix)
	id A53226B05B3; Mon, 21 Dec 2026 12:23:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2A576B05B4; Mon, 21 Dec 2026 12:23:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 940336B05B5; Mon, 21 Dec 2026 12:23:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7BD646B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:23:46 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 037ED41642
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:23:45 +0000 (UTC)
X-FDA: 85568662452.07.34E6198
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1DB3FA001F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:23:43 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=baOqtyWG;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797873824;
	b=EZOA7ZFVS4e+67NFIbZHb6KMSV66/nvRS0dYusPhSJcQsf79Rbl9biONGQBbBb8OzvCIge
	4Iyjq+jsjW6y9lCnYv2EnsQl1nlc89xlfZvfL9rRbMGztHofmRvOLg9NeeTsiVKCMskfzU
	q9aQ4fG5NNR4hqXw7mwCSTbP/gnajqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797873824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bwsbFPLRYQV5sTPpOc9IR/MvIN4xFcWRbn/wYWpT6jw=;
	b=EmQRZkAtvuWDZo1umOHhYPKvLgRG50JUdGayzlZPaK3fg393rRrknvB4aJjoKtyn1V+ny2
	mMIhCdcW+6k0UvOnnsS4vnMNaNgY7cquNxtY3L+CCr1YNdo3JUVdqGAoxlbBAb82rxaQEX
	MjUocRQHcHBNP72csGdm/Hp1zxp1igI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=baOqtyWG;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3EB836239E;
	Mon, 21 Dec 2026 17:23:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD471F000DC;
	Mon, 21 Dec 2026 17:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797873822;
	bh=bwsbFPLRYQV5sTPpOc9IR/MvIN4xFcWRbn/wYWpT6jw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=baOqtyWGwDqDdQkrYthW9VD8AXyMUZ1yjzPdPPjrb1dBQt/zqb8QNAF4zWVO0+MQo
	 qItyxP+HD+xrP2qXKVrfF2r2nqGPPL/A0K6jszvIUuocnaezLmrGjvvTNCJhLjbczg
	 cRhQAUwPSXZZhkV334sKNruf5F510AE59PylC0X4=
Date: Mon, 21 Dec 2026 09:23:42 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Kurt Lin <lylin1023@gmail.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Shuah Khan
 <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, Oscar Salvador
 <osalvador@suse.de>, Mina Almasry <almasrymina@google.com>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: add a C version of
 charge_reserved_hugetlb.sh
Message-Id: <20261221092342.2c50746d1784ce44c67979bd@linux-foundation.org>
In-Reply-To: <aylGobRm00YAyHTP@kernel.org>
References: <20261219172300.1922581-1-lylin1023@gmail.com>
	<aylGobRm00YAyHTP@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 1DB3FA001F
X-Stat-Signature: 5gysdm44nqtfyrciwra8xhj5e4ape19u
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797873823-155574
X-HE-Meta: U2FsdGVkX1/Xj+s4NI+gkdH2mp8kL76hT8JSpM4zkkBXN35PiznYd1mGHgEdZsV4j/7KEtpBXmfIa276G0TpYL4cb+rti7vPs+acjDMvdbSrbPSaWfx0yqzQCHz3ngD8AlzUewQOKVjQn09vLdO5ZvxP8NYGa5tERULtczev10WSIkbHPKqqotHF0zSnTS9xLYL2zWykb1GM8SXoNu/cVPa1BdipdE/OUjIJnculaSMUbFXwhFDN96EhR9jqEhJ1kfH+mSVbFK9xL+Me20KaYu+Jki137xvnsS55YQDclpBsE5HK7NnA/Vf8YLIe70OjrL0s4lHOKvUn1EQaXwbE+3Vv59p/nbX3tBay+ndKG1NAocZUnNkCRRg8IDAWsr49jI8U4sZ6S1OUhpG28JYVwCVWXptUOtxrmfbKm+l7ED6RrYWh/HIvo3QUE9+D/guu8tRVo6O9DWx4bizzrOOU5Ebo39Lo6FXtT8pdXYYonFRekhPWcGtXxl6I6khx9fwDVNaLlLWLlkKT4EIG83JoEVPFT3MvapVI0MfuvqEetiykD9AOra7AI7R23ic3xBRoIhPtqqTJHzRicBFxJDDG4oA8HASSdILQ0s45GNcVDQLxG8vx5VYDXamJDpthp1bDmWx9dlE3w+y6GWEUwJeHVPV9JYYlIeOcZnJeOVrFjwlsmg5V2C1WSwb0eKis2Kijpk6eFW4MFl1A0v12AaU9RC5ibdIKn9chv9q1FhFxvbhrIkpp2RonP/6Qwbno45+e7f/doBIz+4QG0/Ejn7K0bly5RnSlt5/+pXjKH9If/8fE93hnMMyTU9nsskzsIBUKOtztlc9dXdBSkCaNrae6XanCxgLmx1yES1CoX/AgdLNARsWJg8GheAtYuNbQXxI6g19ogvX80g/dyIlTEbjVAOrtZDer9Kl5wMda/Zap2T84my+XJHWsF5R2OTbQu7M4u2mzDNNM28nZd0MAlSC
 NPyP8X5H
 iVzgLmovYxoZ3Rl/Bs8cJmXXSFgCMph92mlROVDZdqzzLW5umwv+fXffggk00VDscjTQ0WGoPCIS2viyssAyaul//EFtzWret3zS5zFie/XtTqB3txnu1zGRae9Vos4i3dnZkssJaPAxEEvH0D178nopUAWcIrv0VKQOEOqOUmgJXin3B0Ecuig6YanoeywQiTNw0WvaDMOwNwNyrItkj1BFnMNzhToUgYaAM+6cHehZwgukcZ+MNgY9VQtwc+CuN3oh+IgdTO3VsKFWZxD/smnAOFYSnNMxrk/jD/1smaJ50NE1AzDyfUO0/7F2qyoieB0E0+J73JRI4xX8/SOj6dFHjb/XNLU01Q2qmS6+WjZUjGgYHN+XR8cK/pe/5OHKu8sZ4FBsweVcfBfe2/BqOWiT9o/cedjAdOPlAbM9D5rWtRQyHaUwkMoCv52rW3/pcphXHB4brV6dcjKRMjAAWioE6RwAs4TRyxbUxsaPtVvSD4qUc5KvDHRnaGG7iEIV9zUzE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 17:32:49 +0200 Mike Rapoport <rppt@kernel.org> wrote:

> On Sun, Dec 20, 2026 at 01:22:59AM +0800, Kurt Lin wrote:
> > charge_reserved_hugetlb.sh takes about a minute to run, which is too
> > slow for a selftest [1].  In the same virtme-ng guest,
> > "charge_reserved_hugetlb.sh -cgroup-v2" takes 62 s, while
> > "hugetlb_cgroup -cgroup-v2" takes about 0.6 s.
> > 
> > Add hugetlb_cgroup.c as a fast C version of charge_reserved_hugetlb.sh
> > under tools/testing/selftests/mm/, wired into Makefile (reusing
> > tools/testing/selftests/cgroup/lib/ via libcgroup.mk and
> > tools/lib/mm/hugepage_settings.h) and run_vmtests.sh.
> 
> I like the idea of rewriting the test in C.
> I still didn't review the tests itself, just one comment how about it's
> addition to run_vmtests.sh:
> 
> > diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
> > index 973cb715b326..bbe7094b9b0a 100755
> > --- a/tools/testing/selftests/mm/run_vmtests.sh
> > +++ b/tools/testing/selftests/mm/run_vmtests.sh
> > @@ -318,6 +318,7 @@ CATEGORY="mremap" run_test ./mremap_test
> >  
> >  CATEGORY="hugetlb" run_test ./thuge-gen
> >  CATEGORY="hugetlb" run_test ./charge_reserved_hugetlb.sh -cgroup-v2
> > +CATEGORY="hugetlb" run_test ./hugetlb_cgroup -cgroup-v2
> 
> Do we need still need to run both versions here?

I suggested that.  Keep the old version in place until the new version
is up and running.  Then zap the old version.

I've having trouble parsing Kurt's timing data but it looks like the
new version only takes 1-3 seconds.



