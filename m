Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85D2D606A326
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=QAKEN5CR
Received: by kanga.kvack.org (Postfix)
	id 7EE326B05C7; Mon, 14 Dec 2026 18:09:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79E836B05C9; Mon, 14 Dec 2026 18:09:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 692926B05CA; Mon, 14 Dec 2026 18:09:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D7EF96B05C7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:09:18 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1C766C05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:09:18 +0000 (UTC)
X-FDA: 85544131596.07.300D30A
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	by imf19.hostedemail.com (Postfix) with ESMTP id CE43F1A000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:09:15 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=QAKEN5CR;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.45 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797289756;
	b=I6o5voZnIAV7g3AN3xAmQ7/aELSoY6jL3tb4jZmGmqBVR6Shx1yBoLETLNBoYvP5DAymEk
	7308+N4RGPJLmPownWcBcwPJjGAFRmNn6X/xzbgQlq56l4U7MSO97MJGZSzLJNsm0FtKCZ
	guh7k2B6gpx0kiI4xdIWiQCzuhaGUGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797289756;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
	b=i+w7H2jAbmBtQY4nkW8YQy56e+TjAiQ09gZwETazRLlkDDY/wG6l2/JAM9fMswyLwTh3PZ
	jI3FOz4MQGhniWD5BGs5cq+xZ+ivOX+pcAGLKYqcRe6kTQ11xZ4hetrYDuPIKUep8zc8Pu
	vnIY0lyZS34wJUiO2nOeNxRvZbkN/ss=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=QAKEN5CR;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.45 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c527383d51eso30030366b.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797289754; x=1797894554; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=QAKEN5CR4JHlwU6A7NZi5nPlDZrKL9QDS/VtDaH10+YHhZP3pBzZ+Xwfm/e/t+QxhT
         XeVSPr8c2u+JX7f++e3m9rO4aYwuEgiFHybnekBZYLTe4UsDKgh6zdEDYa3xSDA5lmdY
         22EtKuod79G0jJEa8GNkgyUs5EEADNfKKDGks=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289754; x=1797894554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=yFMbZEE8WRLak9gxSPUHcbTgnND72L5nUuLI36SXPeuJ2MKW69FuHcICgVfuY1FEZg
         Lm/1nYX1PDmrZ7KOufvIsTKzBCA9gonmslBG98/qissZ6a7Ff/e6evtMY0mGqYjT1ci7
         tWcDgtOH+GvWToT9rFGsnTUA1JJ8OOfOfkueb37xwsWpbA1+ReBkwnkiEYVqUg+U5oqS
         lhjAZupYpb0FYMIGmXpB/WYQ2tZdSo5v8BEIyTFjfeUCVy7ulm+Kq9lPI9lU7zN5LCjf
         4ITApssPe3tFrEankk0vjN5PsWEUuGJOZLUbao4ZiERh12CMdW5LwKH2TsditMDEGxkA
         ylfg==
X-Forwarded-Encrypted: i=1; AL+hErHyP90lRKe9Km0bFemC316dfHAYh0iq6LNmfb1uAbpOtrRh6CcHOn0JjOBcGLQvlyp0hoP09d/OaA==@kvack.org
X-Gm-Message-State: AB4q+uEqfm38t4IkuCG2K0iXqjK6vJDmSeyYzOjdCo1B/NHbvgS0puIt
	sPUzQ+kQLamMwIF145lreYQJBnPKZSAv7OxROTswuC4nx7ooADwEyN6bKJJ4VtAeXtn2Y7DWNJ2
	Srg48mXM=
X-Gm-Gg: AZFdTZe89PWFWKPvJLlACEYqMYEpq4Crgb/KDiQyd2x0pic3cbBkQPZIOV8QkCLBEvS
	oZrZdcZcL40Xg8YmW1bsEN/z7DprKOqf9ucSwJx2B93HABDtLgA9hmAWZ7a3TLdZ5cnMFjPeK2T
	7LX/Co5YZ2l4xSNvt2h7ehT7yw/2fwGiZ20eu7dkMCRLuuAcbcu4hnRnwfa37TIlmbCSmlsaGSK
	x92BUTIUG7v7rQ3I0aqjMMTLKsDIeXx5NEWxPcsSR7Sl57pQvd2fXTXrnQ2a4ljS8zP/uwneuvT
	FZZyaAsEI4aehIjjgemlWtxdIYm84R+bvl2xQTvvkrST0zOzZu1UqXheOM5GIu/TvTQSXL5MyVt
	KWxjV0uPHKNjwa3QBJMWVM2XEiss6dTOp4UYffddCW8QL0dWoDS2x5nutWtsA8XH1bluFAI/IT6
	0vtnuEQsnLazD+VFhCKuzgRY+iEAZSty8V5z3LTKRL6Nfmc0Hek9JVR4QBhfjm3pfROhyzLyZTa
	oNS57SfVOvjIdiMO50F5oF5Ia/13spd7+8HBD9qgAlZF/wNW7t2JTVJfgWSF0279Y2zyLvvz1GM
	Q8i2O9eZaXcUyyKpi7EkuEUlacAawMCkBc63Es4LHsHML+Gjmt14z51RgD9ct68FCcz+OH/jZWb
	n8nNOSPGrFcrIZLXqZH+2YMMT
X-Received: by 2002:a05:6938:a093:20b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c564b2e2a99mr22964566b.9.1797289754272;
        Mon, 14 Dec 2026 15:09:14 -0800 (PST)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com. [209.85.208.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510f3659sm3725366b.82.2026.12.14.15.09.13
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:09:13 -0800 (PST)
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso79225a12.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:09:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHt5hnpQyufCZXkACMHeVzYaKUSxHw8fVwk2bLGqKmr8rPM7EudIdxCPgRJvRmdpeGHbowZJUqfig==@kvack.org
X-Received: by 2002:a05:6402:c742:b0:6bb:82a:eb9 with SMTP id
 4fb4d7f45d1cf-6c7c5fdb4c5mr292523a12.5.1797289753457; Mon, 14 Dec 2026
 15:09:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
In-Reply-To: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:08:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Gm-Features: Aa3M54rrlXzloHepkaK1TiTCyOO6FWyUhzuCTx_wc7LfB3WdzqoVKydby9lXH1k
Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: qcnf4mw4hqo6kgtci6zxyjrwxchqjttn
X-Rspamd-Queue-Id: CE43F1A000B
X-HE-Tag: 1797289755-648956
X-HE-Meta: U2FsdGVkX19aMbRvmnEcPAEeub2d7TttMGFqPoB8gmNVMVdvIrp0sOgrJ3rjcv2v9LhVVCGAKAuVEeIqECziNfUgf310oFQ5oOsAyPg87tE8+ejUayFOq0quWfmCMTQl7uCq0nnq0HT8qaWToWsm+v0m0HkxLASo+n5qboWls6ECZuHRyTOHeVpBojtVZAx8df9RGGaj9yLVuIZeohApuGOhsA/6DiKqkebNC4GrWz6YwFeGfHA8ls07RHR4PbN9jkDyKAXaNe3FG0B/7JKp3FoRv10/buw7odyQNGffS9bFyQ7LyDzWaixH5mQx6J/8hBHdcLtJFMAGvShNQUYLc9fZe3DW/FVJCbDWaCAPhC6wx4P09NHKrN0nmu5wuK0EEl7eIzLHqrYTueJP5GzHifOsVjPAninenPEYh7PvQN07KbZb/NVTQ9dM6JPs6G8Pkhs9tYBrIi+oPYRPls22/uW1n+qN0lwu2tVi7SEWnoqV0RgbRvMpS3zBGclyCVT/wPp+ZIjxXFDQx/31Dyjuz0VepYZPQmRSR1vZs98rdzQLL1cS9M8HYWhiIXtXgx0riVBtdq9vPR1VEefLk1y9Q0rR1UT3OAmVkjQ2BOsVxZPsR73wEf7G1d62S0pzmx5hMCMrkKY2YTF2YxRyCBVtV4VKJSWUCHCmtsIO8esj5Y1Kj43ui+ZWi8iSuPjnbPsQKO6PEEsgOBdkH0NKa4nD7kjXuKJ57fpHFSGoEItNl5DxZAshA3ZZUmmT/gR6nXQ2ik4zul/yY/NAyALJfc1TQZqT+hEQxk4qqlWlYACMkmQpZT6ABN7AwWmWjKEti5pNo46qsKOobLxzpdxKjPQ7FifgY633yVuN3s2JovzIkYH3JPIVKD5pMKzSGuqroD6eJsM4pjvUXnfz0sM0jiK08/6MMfpvSKxtMVh5T6KYqCkiWqtgOEptZxdtArYxR1NgD74b2gjj+L9frlYRKRL
 oT8ETE91
 1qs+GDZ+1Ie5u4Aw2yyQArwR8FFwFB+0rohhMcKf3DDUq1bOcDZOi3XJ+V5OTb8x04ODi7YrTIpoWMuDOU6knv4hwywniiEwrP2zo0spvs2CWjkQmZsZ0LHhr1wQTNAhU+2a5ZOjWsSm8e54ZGL2pD7hVcTtaBSXXGc+P2PL9K7KBL/vU8CZn+Y74XSpOS+X9kZUPoa8H38/O6k1jafueqOEcpZUlM/JwMLN625c0U7dcS4/sIcFMWpjctZJU+SG+LkOok7gk9DGBmL8hX6MAOF29wkp0SO9eaC3dBUDQOrmCPC7TEa84fY5+NZfetcJkAIM3J/DuZLebswc7pf7txSdQjMltZ8DqrQgPXdZOlIswVxDxnWaRYYG6FWPRjpJY/Ng2LlTzPLxHz3TSW13+c0zuPIgp/x08P1ZTzSb+b7uo3FDkt76zLUGHQfG5SbQ4mwBTTHyUmftMYl/ERGTwxud+0BukegQsmmCxTgYJ3rXJ+8Z7oJDFmjDJKvgdhXkR+leUaID5hQ3mtEdBBZviA1pq2eCmLL40tzCogoarN/kaw57umPTQD/8AJPbOT59QQPdW75LMvMuUJY7vNF+KCd6wnKaPnuKoyorPbsqLcYloWxir3uC/y0tUiYerlyfe+0YRUsSLX5NMoBdvwAMD4wih9rGG3v0P+Cogs6XSdfLKudCccu5rleUJFarXajoaI2zZr479eLmB9BiAsfcCdEJtfxUmzFi1qSQ9JQhaGDcbtDZu/Lme52cbyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 14:45, Christian Brauner <brauner@kernel.org> wrote:
>
> Great, if you're doing this I'm all here for it.

So the first prototype was a fairly simple python script that scans
the whole kernel from the git tree - so you can scan different
versions without checking things out - and caches things by git blob
ID so that it doesn't have to re-do all the work every time.

It takes under a minute to scan the whole tree (ok, my git tree is
always in memory, so no IO) to generate the cscope-like list of calls,
and then a few minutes to analyze it. Part of that is scanning can be
done in parallel, the analysis is single-threaded.

It took your known bugs that you had mentioned, and verified that the
tool found the bug before the commit, and didn't mark it afterwards.

It follows the known operation structures, and also knows about the
special seq_operations rules.

Let my try to make it a bit more generic - right now it was *only*
looking for that namespace_sem -> user access pattern. And as you
already thought, it didn't find any remaining ones, at least with the
normal call sequence rules.

(Note: that tool does not find stranger patterns like the ones we have
where we do token pasting to generate the function names - things that
tracing and bpf etc do, for example)

But I already made it find a few other global locks, notably RTNL:

 - getsockopt(IP_MSFILTER / MCAST_MSFILTER): do_ip_getsockopt() takes
rtnl_lock() and then does copy_from_sockptr()/copy_to_sockptr() on the
user buffer. This dates from 87e9f0315952 (2015, a fix for a
lock-order deadlock). IPv6's MCAST_MSFILTER takes only the socket
lock.

 - ioctl(SIOCGIFCONF): dev_ifconf() =E2=86=92 rtnl_net_lock() (which is
rtnl_lock() plus a per-netns lock) =E2=86=92 inet_gifconf() does a
copy_to_user per address.

 - ioctl(SIOCGIFBR, BRCTL_GET_BRIDGES): br_ioctl_stub() takes
rtnl_lock(), then copies the arguments in and the index list out.
There's no capability check, and the bridge module is autoloaded.

 - With ns_capable(CAP_NET_ADMIN): the SIOCADDRT device-name copy and
the ethtool setters. The capability is per-namespace, but RTNL is
still global.

So honestly, I think that tool is *already* better than hacking up
some random lockdep test and then running things to try to find them.
It found exactly the kinds of things I mentioned: random ioctl calls
(or getsockopt) that may or may not be things that then get run in
testing.

This is why I like a static approach: it may miss call sequences that
it doesn't undserstand when the code is written to be too grotty, but
for the kinds of things it finds it doesn't require you to know to run
them.

Look what it also points out based on reading your notes:

 - exec_update_lock: proc_ns_readlink() copies the name out with
readlink_copy() while holding the target's exec_update_lock. name[] is
already a stack buffer, so the fix is to move one line after
up_read(). Christian's planned lockdep marking of this lock would
splat here first, so he should know.

 - cred_guard_mutex, a regression from this year: 4a9b16541ad3 ("lsm:
hold cred_guard_mutex for lsm_set_self_attr()", May 2026, Cc stable)
wraps security_setselfattr() in the mutex "just as
proc_pid_attr_write() already does". But security_setselfattr() does
memdup_user() internally, while proc_pid_attr_write() copies before
taking the mutex. So the locking was copied but not the order. This is
exactly the "people keep reintroducing these" problem.

Let me see if I can make it something that would be usable in general.

               Linus

