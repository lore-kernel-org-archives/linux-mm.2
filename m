Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 035B4606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUoAal7U
Received: by kanga.kvack.org (Postfix)
	id A33CB6B05B3; Sun,  6 Dec 2026 10:09:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0AA26B05B6; Sun,  6 Dec 2026 10:09:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FB356B05B7; Sun,  6 Dec 2026 10:09:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 678F66B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:09:42 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 009171607B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:09:41 +0000 (UTC)
X-FDA: 85513892562.29.725225C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id CE697180011
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:09:39 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fUoAal7U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796569780;
	b=jFs2svc9OtVpcWMdVbismDsx+oYFZCVths4eIX2qxumGhCT8ptcyJZvKHZjxpW/yWVBuVT
	HcfcwJu3Oe9sfZvZx9U4KvjAc2kd3WK4cnK87ftMeldXDq7mdevEEXHbiDiaOLCXlND9zp
	shzqVEtHvoooQ5hWbkbRKIbeZ7v+7P4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796569780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TP18BsGaCj1oTOCqU5AKGVm4NDItDqfL+HgYUq1+fg8=;
	b=xBQ78tByc2dcxKQQPfIHjHo/UMoyHKY+VaTQaJLzBGILOYNNvGm/rgQIjlh+RuP+I/2ldq
	ML2diEu0z5unXLRs7Ex1s5/A95cS52vuWN5lPENu5ClLemkwd7xBILWU70WrBLWmoFhx9d
	YwJfB2Dy+m7TLh9t+Ug049yC3/QVSaE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fUoAal7U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9145419B0;
	Sun,  6 Dec 2026 15:09:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16A931F0093B;
	Sun,  6 Dec 2026 15:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569778;
	bh=TP18BsGaCj1oTOCqU5AKGVm4NDItDqfL+HgYUq1+fg8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fUoAal7UQMvi5jY1CzqvjNqXwQpp4iPL367RXpH4GnJRrEg/VEzawmGO2dFR+YUKL
	 +yXKx2dOh5z0STweNPYReS6Xc9pBCrbHOq0w7khbOrjQ8/GQci8XnlK9fefvSVZjC8
	 e+7Ud1h1tE1VY7VWo6wE2F+hU1Y46QmpAhxjpXmK4cOz2eNCkyBX2MAtcuDy2JUUlg
	 NWqLn5EVRHJhP+FrbJNs8Niyhen/Z0CwtPcrTKtgWLgP90uSCCb46WO/ta87K1W3SF
	 6exmvuRDcs8A1cW6YrgN8sGy0up1I1rfOnJI+damJTngZswoRJdegMqLHUGMVqOM++
	 wwcJiwNZaYOTA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 56A5B780043;
	Sun,  6 Dec 2026 10:09:37 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 10:09:37 -0500
X-ME-Sender: <xms:sXoVa9Gj74UW4Buv8jQw4r9HvjMdUUe7kA2ICuKvYeHLxERQEyfxtw>
    <xme:sXoVa9JZcXKvDrv6FiWocDPbO_D3vcnO0Y8__PXCqxOQf-XxcNTWim8w2wZFQmK3H
    WT49f04tLLFdsB1LnOMtBVH4H8dmyyKpsb3F7I_ZGtEQ85Zv0dbjAJl>
X-ME-Proxy-Cause: dmFkZTFcfJ7oupgA6iPVY0qVZ0JlBhHzCTtkNG1RA/Grr+bR6TMdkiLXhx0pJIkepuMBaL
    QJYp5o2cp+uB05wjgUFgyFxUFquluGoS2jDEg8yXYf2W0+QBLCk12fNNuiOCVSj1AWxEcg
    8IMKzbeJbvkYtjXGBKdpp/H1iGba6WvMR7zlM0NNEeMYmcVNr1/zy1YtP/PTFBJ2kB+ZQr
    TeJZHCndrJ0+Gry/BQD7U8WqwG3ilFDzZMH+aGNlf4bDtkEx7ya7PoTIPAJmA8lfxjkGKZ
    HRae3QKLNU5yU2syUHsj/dtvZ5SKUqmpc90TyGP7pOsYDqZCv9qQ9xmFPuGcmIDDu/imo5
    VxGr/HgIinEBP8B67lirkTTQ7eNUnPl9w1Z4R/QuH5fNYl8UdHJxOA/o1LGHL4kkBGQaY4
    MZWIN4V7ztaAc7lDj6CQQyi+AHa19BMcifpCtoc/o+BpQ68bcvJ0bn6IBiGtg+YBQCVpcw
    r6/G0EdWVMHYqD6y4RtPBeoGOmTR6odlpKNoS/lcznYQbNpkZ477k/hQq/vixGBsComoa6
    aG5oTEuHpzg/JjkZExuvUCXIIrBLm6bbsVGV56zhkPc/Bg+GNUEurS7LW8uuh7j5HOva8n
    Pv3I7GRl948nu3gtNIegZuuTBoYG3/Sdwc3J5JjQ2kXNH+4c4dELTliRJPtg
X-ME-Proxy: <xmx:sXoVa3TertFv6i8XTHXAQSHfHxwfKrBlBm9dLE83QEpBsb0q0GSwVA>
    <xmx:sXoVa_vw0wceXPGmpL_dkMaQye5AB3nP0vu8jEHeSku_ICsdYeUHGw>
    <xmx:sXoVazTI4xyUgaK9R-LWokBwj1qOtpmJB4QSF4eEPZ-tK8jA-Wu7Xg>
    <xmx:sXoVa1j_PdyzoXlIAnuHH9_Jfkala_WCvEuh_EuIShIhaU3-UB8Q_Q>
    <xmx:sXoVaxv4s1wvsCHZxFvSmOwLV44CHdAHNyoXO3OILyr5Y_RzMmF16a9c>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id E7CF5F60088; Sun,  6 Dec 2026 10:09:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AOpDtXLsHCTR
Date: Sun, 06 Dec 2026 10:09:16 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: "Christian Brauner" <brauner@kernel.org>, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Andrew Morton" <akpm@linux-foundation.org>,
 "Peter Zijlstra" <peterz@infradead.org>, mingo@redhat.com,
 "Kees Cook" <kees@kernel.org>, viro@zeniv.linux.org.uk,
 "Jan Kara" <jack@suse.cz>, "Tejun Heo" <tj@kernel.org>,
 "Johannes Weiner" <hannes@cmpxchg.org>, mkoutny@suse.com,
 bsingharora@gmail.com, eddyz87@gmail.com,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, "Ihor Solodrai" <ihor.solodrai@linux.dev>,
 sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <ecd5a590-7824-4408-848f-f5776616243b@app.fastmail.com>
In-Reply-To: <axVzvMlqygT2xz5V@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org> <axQsx5oQQZVvd39o@redhat.com>
 <axVANhbORkGcrITl@redhat.com> <1796557165.1.218.0@kernel.org>
 <axVzvMlqygT2xz5V@redhat.com>
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: kdu5rftrhexs54qawfc9p6fji4y3mrbo
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CE697180011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796569779-5548
X-HE-Meta: U2FsdGVkX18GfvYXb0Dhy9INqkOE/MOSi/6CsYHNqgHdJ011LdtUPxxkSCkF0llvf7ggeW+M8daVn/ZODPof9a+98+TghR7CKpbLaWr6APK1rynnzeOGnbPASGK9hq8a4Hwnb/tOssxF+x+67CMvV3/IE2J8l1+uNVZQcdVP8HGtU/1+XwNNwJzsd0s007k6svU03FpL49ggk+gES6sb8Qct9wHmdxPnEhtyVLJSuafDRteifIHG3nhvKvwOfZ4XpA2Q2ZgJHSa2FiHryP504twVIJRGGuCH3NNQzf3jDKmGgRIUguYrAvoP8RDQQhjauoLbvhSpRu1WRh7vgRUEh50TQypJtoT49LvA/xg4RMWiUuhKmA9S/9Ps3oHDH8DDC2A1BKUyDxdOYFDkx3XZSnf/nrgqVn/eu9emQDTtMDYssGVBXjM4KrtYqmd9AOhWegDVOOLy15DUsgEwvzjwY+TOf25ZB9+4dlw6TsFCZ0nanm/J2JdnhVJM8LlrIeqv1wuQZNRkFNoCO1a7nrGdRwewpgP924GT2bbl9BtoE039KPoK3FT10/Qb3UwYo/Bcmc+b9Fm16QHPGCKIyo5RHfnW4fPvBC5BVxA+nvKserW/P45hQbGhdoSckljTHQtXs0R7wy+8jy7/dj5uMLXrvm4My9vz6ZGFaku9o2ziCs8WKda3jLjKhwz5JasRP/9vDe/ytdSc+DFo2BnQeUD7/OSjdzbL2gGF0O/5I0Syz5MKkLuul6BA69hV6K3RoBxq5UWLBu9rb4w7bv4Y9/6TijxvxRSQdY1vQwo8XKGUc4IE0AAU1Ka4Wp1fZ8aXd5gZgaq+cll9CKuNGdhDMM4sO47dWBLERFUvl7AjyEJkE+d7HfDuNuU4WavvCeGDlusBFLOIto1oC0yDJAU5pJpO9Rwo/oSFSkfmEjKmX/CPWdNgOtUF4SUpMNZn9j2XMUTEPjIOpscvWkqi/Cv5gBN
 e0MY7+rL
 tyT57lyxpf+P07YrolJwh2qxvz43PG8qV7bUZW+Ls/nk4R+LWkgVcKi+IArP8vxGtKx/onZEJaTvKtpCHbcKNQnHcC/em843fsQpdbRrShBVgHrS1jr6AKu08RYehqi6sdtBU9HgTU7hgbcElDLXLS2ESMc629fFgjzG8gXoXFUshblqot5fRJMCExsolBip1TzhXjlbS8xCcAlng5j7JXDdeRhYUFsOltUo3cJ5KCZTnQCjXmxmaQ0ThWDIoPHa/VSuuyljCUCDhSq4KTSCOcizI6b2Ak8+wRsksG9ghlYqfIFckAf94lPLfSkJEqLPk9aEUxBsaMk1aZZRvTRBEGx1i5yy06BzEydtKR3mffpvlkFOMhbiHJXQSTIPL9+dinPP/2SlwX90JLZ1BkUu/ZniAPC9TgT5Q7NElYaLP39bn0SR/Gl2fu2CrQXqJbMC0Tce1Zya3Dwd0K2CXwag/BxjPd8fLjpLsdqJQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026, at 9:39 AM, Oleg Nesterov wrote:
> On 12/06, Chris Mason wrote:
>>
>> On Sun, Dec 6, 2026, at 6:00 AM, Oleg Nesterov wrote:
>> > OK, this won't work if somebody increments signal->sigcnt, but probably
>> > __put_task_struct() can check tsk == tsk->signal->group_leader before
>> > put_signal_struct(). Still not sure...
>>
>> The last put_signal_struct() frees the leader, so others can hold a sigcnt
>> too.  The end of free_task() becomes:
>>
>> 	if (tsk != sig->group_leader)
>> 		free_task_struct(tsk);
>> 	put_signal_struct(sig);
>
> Not sure...
>
>> The catch is that BPF programs can still reach the leader in the meantime, so
>> its ->cgroups, ->exec_state and ->bpf_storage can't be left stale any more.
>
> Yes, this was my main concern...
>
> Chris, I can't work today (can't even think) but I'll try to make/send another
> just-for-discussion RFC. IMO, we also need to simplify the transition from
> task->group_leader to signal->group_leader.

Thanks for your help Oleg.  None of these are fixing regressions in 7.4,
so I don't see any reason to rush.  This is an area the LLMs are likely to
introduce bugs, and I'd rather take it slowly and get it right.

If you've got ideas you want to see sketched out, you can just reply here
and the bots will do it while I'm driving home this afternoon.  I've got a
v3 that I'll send Monday morning to address sashiko's rcu concerns, but
these all feel like merge window instead of late-rc to me.

-chris

