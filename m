Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7497606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kASHfA57
Received: by kanga.kvack.org (Postfix)
	id B7F926B05FD; Fri, 18 Dec 2026 13:05:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B56B36B05FF; Fri, 18 Dec 2026 13:05:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A93176B0600; Fri, 18 Dec 2026 13:05:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 822E46B05FD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:05:57 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0B5C7140923
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:05:57 +0000 (UTC)
X-FDA: 85557882354.16.4DE429C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 66DAE80015
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:05:55 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kASHfA57;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617155;
	b=P/f9DlDh8otjfQRLvHwTbB5Fw+0/NHsc/OlN32pfFq7vN/kHPJB0sF/KgIztasTfxKvcVs
	n/qT4uZSzZeS4bIzeoSemeLpXzEjxZSHeGDuMGIlYAed7FwWAOdrLhUNd35VYszQ5WFPI2
	PwUPU3OOl58HaUFkcq1AY0DaMVliLls=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617155;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JRRmA+qayS72PYuOy5lJBXUD54c7IxZJhwRpQKRqL9E=;
	b=M689OatS3CDbRvNPCaSE4vb+sQ1fpo2/EophG8pllXqifIV3Pv5drmghGHnDChArw9ZwCW
	nfwTNIJBayrWbZQhTlbaUinRZlr3Kznp28wtDlHudvutKxpTurIBHrHHThvga4/UcroWjc
	xJE0+EZzul3SJRRVo0WDyAs5EYv7UXQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kASHfA57;
	spf=pass (imf30.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEF98618D8;
	Fri, 18 Dec 2026 18:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C251F000D9;
	Fri, 18 Dec 2026 18:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617154;
	bh=JRRmA+qayS72PYuOy5lJBXUD54c7IxZJhwRpQKRqL9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kASHfA57fnaTB7iU04kG9SCBSOcG/t1QBVXVCL+7GTa+T8VQjdewV53R2h4zY8HSn
	 NAT8iDzJQwtQ+597csFazboG/Su6z8xOceQ82G5u9DuiNqO54xYVY/TZjEHxdvPn6c
	 jpzU+3SzgrgR8g06MakZ+MGSAbg/gWnSHXkzCJ3rKadV7Y7TYUXmZcv1jZD3858sJA
	 S7vWBplg/CXPpjH8IoNKVGvEebOAIhp7qCcB7ivjsOsE6R2s8LN1d5cWfVZ5lOFczB
	 OWpyYBHpCVws8QFNPT8Si0uA9Du3/8mHL5NVZ5neZgRysxlfNBTEu4vugCGaaAq1eV
	 +iik9Y1okKxCg==
Date: Fri, 18 Dec 2026 18:05:44 +0000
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
Message-ID: <ayV13vZnYfP-M4NO@gremlin>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
 <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
 <ayV0ZGOfSrMpPRdE@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayV0ZGOfSrMpPRdE@gremlin>
X-Stat-Signature: jfmk8aau9irgutw43cxj76c3e411kexh
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 66DAE80015
X-Rspamd-Server: rspam01
X-HE-Tag: 1797617155-773511
X-HE-Meta: U2FsdGVkX1+G4Jh/YydAZQpMZzT9yjegDBnuvdLuGkCnZODFr7S/OD8T/ng0XNTeSzINE4enzs0CbXapAQMZoJLcZ+PX+6GM0BgiMWidU1y91oX5sglXsubUEqnTnlyKUyWm4ySb+Pz/EhUJEi+PTaEldcCAHqGkMcJdTH6oVjTXAXb3Kil1wY9jxRaO8pLF6ozwa1VXY9RCY2DHNcCpNbnQmsEntBf6t5+6fLmuyRa5vHJ+j0Ef4SZN8yZp49TyUhNE0UMUa9K95BJCt1uQXAymK+W7YamqLWhmFRa38MOMP+yFwDU5zrGwGaqG1dKA7teNMdrmX7k9nGAonKhOyigDxWDR9J0xFlNalZydelo0q1J40IVplF3ReeHlFwHXUBWvMYmxPh+fH9bO95ibvlK9sgk86Qkrw9Jc4f9ZAaZh8DEyXK2kxPir9tgJMakF0sWKtR00N/d96dN/TNSPjj0yN89F0xt70CqBaAg8WDmX+0g1rW3ipYA/3kqOaoaZRr7Cigspyoi0P3IGGPnCv4E6nqOwwewdqFSCbryRAv8S15dfGN26Jw7VB3rmL+y1V4Pwy/lSpQAAESAeix2fB+wJyRCBAz9K77Nt+dQV+W2PHOvaT9qT54NcfHcexDeEXMAUyOGkhz+ya+vgvD0mJdTebZqNbQCWp4nHlJO4uxVMZQmTLL4XkdpnSVXkhYf1j3mUfau441LDAaVRibp5zvfYAQf/VyGgNEDQ5acH2SVBW1O9jv0CfWjG5OGQTZl8gUAMPhZMhPJRc12pYFEHjEG52ensCtU5j24RGjfG01HAgLk5Tnw2+E2cIn7vDormVZC/Z52ruZE5lrRTyQ7uKf7FrfRD1MCTFEpI+5knsQVfla5nkUnF6g8DtVhT3PunnZNiBrcDcn6KyvLn3DqEzoHypnAz7kmdD0LNfQl2z8eOU338JVEEr+TVSqxTVLwRjms6DwMRvIaHNUQ+YWI
 aUdqtzpC
 +6PkwUJ0bu3iSob5SGYy2bQIzGcEfBf/wB1z/QpeM6+qAMlF8KFkgUVlII8nCmqFgRzRGhm/4CMbs0E2/vOeS187EAGHmeTAobfFX+D75yAwKM9a/IuDCyi9iNL8Vj3F3xu79kY8Y/Hmg6qlYcO6EddSz4yoQokLHjZzkv+x/inh696fc9ec4O16W65ytcwhkNP2yPCmUbxXbVGCvjQKchGil0YvBgddKbm17QcuUJuQrvOedtKVKFSvTa6ZTmAbVdDRgg0J2YsJvNnldcUThtw1yDmFXnxAB+Y6wdOhYNIjGUYSYuQYe8dTbECJ0KbgYIdokQctPhZiUc+WLb5xmTgIeOUHZQ8ntF5oek6oQDqQyjEln5ZVLKlCLzPqAVJzjKk2f1ML/3tkRjkWggHk45ru5ZCqyUa0tXy+gMzKgph2m806qqyosqZ+a4iGjnZccZICZBN6+Is63C13kxiM4fZJgMrpEeRUkkZuT4hrleCFB5481ygmGiGHFzcaNM0X7UTczeeE1aVnyet0IMEXX3l1D7KZ4o5eJKeB30rA7jAKfErCVBgKI6B6yyOWkr/cvcC1wF3PvCeDn230NszhJ4tvdo6JcTfSHO3Vf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 06:01:09PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 18, 2026 at 09:54:06AM -0800, JP Kobryn (CrowdStrike) wrote:
> > On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
> > > On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
> > >> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> > >>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> > >>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> > >>>> I can rebase onto another tree if preferred.
> > >>>
> > >>> Once you respin the patches 1-3 should probably go via tip tree.
> > >>> Later selftest/bpf can be applied via bpf-next.
> > >>
> > >> Ack. Will do.
> > >
> > > Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
> > > forwards.
> >
> > I would say 7.5 as long as timing permits. Also, once we agree on a solution
> > and it eventually lands I think it could be a backport candidate. Thoughts?
> > I realize I should've probably added a fixes tag.
> >
> > Take a look at the overall approach though and let me know if it's going
> > in the right direction. Aside from fixing the bot comments, the main change
> > is that fork() will no longer allocate fixups. I'm going to try and use
> > SRCU to keep unregistered uprobes needing fixup around until they get
> > resolved.
>
> Hmm but we're talking about quite a big redesign in v3? It's last working day of
> -rc7 and you're talking about a respin right?
>
> You're also putting a bunch of work in the fork path too potentially here in
> dup_mmap().
>
> I don't want any of that merged until VMA maintainers have had a chance to
> review it, and Linus said to send early and not later.
>
> So can this wait until 7.6?
>
> I am also on holiday from, well now at least in theory :)

I have no issue with you sending patches 1 + 2 separately for 7.5 obviously.

--
Cheers, Lorenzo

