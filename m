Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 013D4606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJ4JI0tj
Received: by kanga.kvack.org (Postfix)
	id D6F0D6B05C5; Fri, 18 Dec 2026 13:01:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF8826B05C6; Fri, 18 Dec 2026 13:01:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC0E66B05C7; Fri, 18 Dec 2026 13:01:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7D9756B05C5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:01:24 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DC55D1206CE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:01:23 +0000 (UTC)
X-FDA: 85557870846.13.EAAA2BB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 07DCC40021
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:01:21 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AJ4JI0tj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797616882;
	b=AFTq7NlNsIkZZnq6eWklsqTiTEo6IooD2elSCgCJ6HFrB7O3Ds2qkud2mFcUN3IVWz+3ug
	ZbqQOhLDnNOMhh1hpnpxgUZ6MBI1jyPpINTAqTaIDJMr1Z6o0yN6+q/zCzE2ExtUxcDX5Y
	ORKj9k1WoE9LDvYqTK5L+mMeI3ZyDYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616882;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mP2kQRxLFs32LIB6BcJ1m5GBg36/wWV+mgreCWq44mk=;
	b=Htu49O7p8A4IEkQGgLPWzA/616duleBDZmHLY42Rd3+hzPwMuBHgSyDDrcJSzuYLTL1Rgs
	5/Ok+wO2wd8UXY6xY9yDpOwVUO9JYDmH83F9tSvhBendyu51f2M8bOPyngYkHyAeO2JwGo
	zolgo1Q3zqEStutvn8OqXjY2xa1/AHY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AJ4JI0tj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 63B40618D8;
	Fri, 18 Dec 2026 18:01:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08DFD1F000D9;
	Fri, 18 Dec 2026 18:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616881;
	bh=mP2kQRxLFs32LIB6BcJ1m5GBg36/wWV+mgreCWq44mk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AJ4JI0tjgjgsNdwMmCzJLWwyyKJUN2SVpPwfMjfdr3L6uY08+WgyeyDE5/NSiIrLm
	 h1GD5Z6G8wm44fl0KJ3TJ7TCozVGQFTfcPHAPPdNHEjAith1MFWdUxEYoprFuaznV1
	 5LPw52Z0ixTB/6cIl+o3le0UHdzExpH/4heY8oeBPwV+Er9wZBBXX/9/cTUs53BVIn
	 RDMUwvVHmdAHf/qsGIdlzZyjGXS1Zrz0sx2yG6FK5ZPPO+mvR0If7JGwuZma4BFSJL
	 qYWcEpNEeLWUaFdZc9X12V80S2xF/9Yiz3I5kCHJJ4SqaNS5ESPXd5h+Zv9m/cDylH
	 2qkBt2vgddeVQ==
Date: Fri, 18 Dec 2026 18:01:09 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com, peterz@infradead.org, 
	jannh@google.com, eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org, 
	jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, 
	david@kernel.org, vbabka@kernel.org, hughd@google.com, kees@kernel.org, 
	mingo@redhat.com, tglx@kernel.org, x86@kernel.org, gourry@gourry.net, 
	martin.kelly@crowdstrike.com, andrey.grodzovsky@crowdstrike.com, 
	linux-open-source@crowdstrike.com, linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
Message-ID: <ayV0ZGOfSrMpPRdE@gremlin>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
 <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 07DCC40021
X-Stat-Signature: 5h5ejrs4w6km4314fyd6au7a9nw5btj8
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797616881-429726
X-HE-Meta: U2FsdGVkX1+caqJKwU6Ho53fVl9uQYv9oPsNizAWoEmhMqTK96y3ktAmeXvsCpg1y4s6ATccsYrOfNTAyOEl02kswTIP6aWpWccbKjvP9m8qmBVATgTo4/GKnZByH1nXegobHgiJOuy6pNRUiOwKxKP9UQas8bxnFvaPdtBNvGpIIqxq+jPyixOHF5JZH5UMGsVP0x9imvfnTJrDQkouYfIu89LFOXsAWx+PFJ7iVFlrefElgP6bgVjQMaHDx2vSE7ykWjYqEqTj9sSvNtyE3UShk+wxtF8bVUcFQpfLFpA18LhLagMEfHVJ46DVl27kgLLP+G7IvNUSemh9cpYANLhJuFQ0m/p10UUvrXyeyYU+4+HFR0d9yAn2EmN4tqAT4IguaEY+VYgFN5tX5ean/k8ia4KtI/UjGVcDk9+aKgKedcwpCiiHZG8/rmqnQVfitCQYFzlWcZQQjrH66NSrE0JVeHfJyx4nyS4sykSterVwgzAhA3fi+jSPnYg5nFbsEaPxXCdbI11GMtRFM5612w5hC1xeHKldLz2h0bpLXmFdNtGmBFnrcRYVlVGEOm4sgE626SoOnt+umUBtWMkXqylE/wxylkzjsnTFSwt6SyPt60MLhk9RneAniPJ3CIs8p1fDF6b2DbIp6HR0zEnh2TtSjJscFjjbHWBo2Fd8iMk9q0e7ds9nhgBndKYtSsH2hjkDT80c5eSlDxuNk4tMkxE/pInPu2aB9GAmmLuCnTp2G+zlOcCzHOgbK3m4OVH4rm3oHB+byJztxbonennGiWI0BMEdZtiPbD/Oe4niYG3pyH896xhi1F5BFISI5QgUO5IjSRdBRb0vGlhUYLZnRh7aXkYB1LalrjLoIqOZVqKaMgz/CAZP8jjle/qqi/hyrAzHevOc2KS3PSwBWkqfZaF+j2bsxo4N6WBMPJ7JvOVIO6hAn56hAgMOUf1X1KWMUBnpv956q+qruRgGBp+
 xcRssQ8x
 Gsjsz0jOIhLm9mTxuM7Off38/aER46QlxK7VpZgnlQumYiS5ECsz99C+EOqf5OUyLOfdrGrAk7HbMrQ+4jZI4cUe5oofEC+VrNnd3Ge+bDht8Q+pipRNDVhtF7gxjebc+KJqaqKLt6MboiIyE+Yfp03LwdkGTydRX2c07L3s3qr6j2qei6zpNHg6iTqn6UHivwEJaPIqL8F+B/NoKyId/KKRNQlBk9cSE8MnrBu2Miv+M3l/CF91tOTWr6l9onGDdklMt01nn59x7H44G3qAUF2BDXxv3/QtYLs9rLwoYdjfwcFrC10vpY7l/jDnqpWRUmuQQ70sNLhF4XUHhlfQ6fHBptmhyUIpnid+uu0dzf7aXykR8+ZdNq9PpcaGQinCfLfKDFFaczSMim9Py5WzfFU34E/RoOPYj/dxg8FH+q5+Jdc11ELpDZ+b3Wh26HHph9nd8iq6C6ONkM39L9D1iuCOl7yRdw56HB+7KcZj84o5GMZQqVKsX6zshZ4pfPT9Kp1SoFZrcVAJdxRG1S1+AOIfnooFpU7SopfxYASVnp/lgfqM/cDWQlHx3ABCRaXC+iwqXQKVUVCzjfDZl2R2uMwtKsMWrRiTKkwM8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:54:06AM -0800, JP Kobryn (CrowdStrike) wrote:
> On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
> > On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
> >> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> >>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> >>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> >>>> I can rebase onto another tree if preferred.
> >>>
> >>> Once you respin the patches 1-3 should probably go via tip tree.
> >>> Later selftest/bpf can be applied via bpf-next.
> >>
> >> Ack. Will do.
> >
> > Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
> > forwards.
>
> I would say 7.5 as long as timing permits. Also, once we agree on a solution
> and it eventually lands I think it could be a backport candidate. Thoughts?
> I realize I should've probably added a fixes tag.
>
> Take a look at the overall approach though and let me know if it's going
> in the right direction. Aside from fixing the bot comments, the main change
> is that fork() will no longer allocate fixups. I'm going to try and use
> SRCU to keep unregistered uprobes needing fixup around until they get
> resolved.

Hmm but we're talking about quite a big redesign in v3? It's last working day of
-rc7 and you're talking about a respin right?

You're also putting a bunch of work in the fork path too potentially here in
dup_mmap().

I don't want any of that merged until VMA maintainers have had a chance to
review it, and Linus said to send early and not later.

So can this wait until 7.6?

I am also on holiday from, well now at least in theory :)

--
Cheers, Lorenzo

