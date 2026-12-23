Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9610D606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 16:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8ZFhcMz
Received: by kanga.kvack.org (Postfix)
	id 998E96B05B4; Wed, 23 Dec 2026 11:52:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 970526B05B5; Wed, 23 Dec 2026 11:52:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 887A36B05B6; Wed, 23 Dec 2026 11:52:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 104D56B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:52:50 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7A3421207F1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:52:48 +0000 (UTC)
X-FDA: 85575842016.05.FD4F2DF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id D09E91C0012
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:52:46 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G8ZFhcMz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798044766;
	b=fFOKbefV8xdIh3n71GYld8hhjaUXONNUyr9fjbtre39ZVQ2g3msn9aM6BOyyD1p5k5IUrd
	yGkbr5wJvh+LEAI+yckAc21eo1NlXIGJcqSLTp6krabv67+UTTS50T0CK41xii7//YpiQD
	L9t5l9kjF/jBXwZKt32R924V8crB4CU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798044766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/BQUHFp+V+xlzkKahO564YRb/6qtNOpi85HBsINwoAQ=;
	b=69xPR80P3FgEOVvene5Fomn856fjf7lClZ0rpYqQMsyA9dtsAS7WP4eNLVE/k4ynauxBIv
	+kmqMCQ01TsG5xhRhzxvVgF+0KxpsWyAuc3Npstq1Zg/ozeTUNOlWPz9arCI2jdy3SG47p
	qpTfahtb9NEpPgwn1OsLCU+6BbKqJO0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G8ZFhcMz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DD5C4443A6;
	Wed, 23 Dec 2026 16:52:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F59A1F000DC;
	Wed, 23 Dec 2026 16:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044765;
	bh=/BQUHFp+V+xlzkKahO564YRb/6qtNOpi85HBsINwoAQ=;
	h=Date:Subject:From:To:References:In-Reply-To;
	b=G8ZFhcMzwijqJTTHP0g4PK5haSMVp/vxKRgWqRZHQNcASsZrqlFPWauM64cHdfsTR
	 Lv5x/Ts4Em/PsNPkaVYM8rs1MaH3Ogl1B2eiyNUIi8DcXrQh4Gvj57I2tW1zlseWwo
	 PBqiLBEbaw4Yr+dGTOr6bQT2Dy8VjyC4aLE7UeysmP5UeMJRYilyP2BM0w0TGGH+SR
	 5bpEqbk5uJbR/yNYzp8V8FDmVJ6aSaySQqEze8o6hOgG2PnA9o69LiWgVAOsT3cdfC
	 74thiGNoHLmseaCziNviMdrZ+GS4cOeaBFNCkfSVWgXxiFhflfqnYdnU++jm+XQR9B
	 9wTH92Gl5Rdpg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 11:52:44 -0500
Message-Id: <DNS9O9OTBUP0.L4UN2P8DP5T9@kernel.org>
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
From: "Pasha Tatashin" <tatashin@kernel.org>
To: <sashiko-reviews@lists.linux.dev>, "Pasha Tatashin"
 <tatashin@kernel.org>, <rppt@kernel.org>, <akpm@linux-foundation.org>,
 <linux-mm@kvack.org>, <pratyush@kernel.org>, <liveupdate@lists.linux.dev>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261223153030.2289743-1-tatashin@kernel.org>
 <sashiko-outbox-286432@kernel.org>
In-Reply-To: <sashiko-outbox-286432@kernel.org>
X-Stat-Signature: jrb35rutwfm39w5u8d11iywgfeef4fif
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D09E91C0012
X-Rspamd-Server: rspam07
X-HE-Tag: 1798044766-197099
X-HE-Meta: U2FsdGVkX1+V7EOOvXFTnGD2kHeXUkLldoU2weZ3Ykt6TNmPCco6mogFT1suNkFZ7AF1VkTKoi8czYsd/Lx6D6jLpfd0+2BrKqKWRUxUI9EAHstbkxQFMsNiMT4b3cYU9KgIPG2y0CNKCv0beBcnyOCDPaMDLwufh+Y+nPB9+emHmtL5ewWYIEn95lt405+/BQrf1xBUYUJ/nRl/D7DWpctPQNxQizAIfujKEcwOZAY8rVo1Bip3WO/+r56a6aAJaymcYfN+HBa5c9tyLTBFjyeYjnmIj0kmlQjYUdjctc6gjwbe+/viU0qXv4CPHiJma6xTc7z8nussx0nJC31Aa54cftdK98VaHYavJtTCW8J0jshpr7eQUUWUG0bur54hjdtOZtqv3dI5UBV3kofehpoGSxwGBsXUi6sizPN0wEO4+VMOWtVFZIWNYvbXSRajiPSh/CHAkfTPj3GXsRglENhT1AW2shDJ0GRmuy9dMpwFj6xy8PMh/vE7/uGFdgL/5KLocbZzVSoFe+X6uZBvuQtKXn9zI+6AqPsLwr0M+coxeAai324sj2hUEp2TjtwcThFcrLW0GTEwmSem5o//QqNQuC8B3yjJFOGtvB4emOx3tEPDNsljge8XKKLovHOhbwWRPoA36BVAGJwdHTxURCFMhyEKhTkrN0DJKzIp+3Q79t9XSKgWWGurZiRhJvl7ucx/1/r3Bot7YyYiJwnAQZRlRjmfp/9EqXUilS/BBFbiTHfJIHCNHGl5LDHQznoMOmS2IDnaybxYpM6fFZmNNLO6G26A+ZkNADLhYj0nghj5mA4xnCVO0iJOwYwZ33qmph/n/ZDo+fRmm1owlev2DeFk23lFD0whr99TXOIYFnUFKwH9yaGIQIWbL59GXSonSR3FS2gUzSYAlShbMI5WWSeMxBJs6aj+oHf2li4lhbMYIfl4PnaafV8HuZQX8WnRdZYlCHZKUkoFykD3/rw
 JcrJia1l
 YSGiaxL+lThuIYlarQxZVbIdsGePLqdgpdPnbLSQboQsrrSrWYhMfWwC5FmFRAYsyOpvmbsyrBnZBisHCiGnqzc7zWoSIygLi0woAKBWSwSYnLs/3KJ6acFu59f+FTijoAcF4aJ8xxD5WvJ9mFw5cUJ6AITaWeIYcFZnMrNafmzvAMPZ2m8glKi6lGEyMRc9KtlezGFGmvny32sgODBFRkHmFQ157Dj8vopXscTzoaQWe12I8fYRBOfeEP68qMRP7t/dSea/ctwhG9Q2tPx1yq/JrX8krV4yEJE4y1n67/kWT8/WkDAqkFlyCADNx9QbbpsRUqLeXeIEAnn8QeSidccMiN62B6VnH7J09jcxtcPVK5HnZV+mbp5ynzj7e1LUSE9mEpqvOEPI33EjMiTYALKku8Nz1uXgXP5x3M4bxs5g4fAcoqnQkey9Z257SD6FB2Ze6KXsj8FCEdAoO5fjqnjIIvLsNKUrDTAdZr9YTcUFo7mMEgtTkl16zXIG7zUh/rECD7wN33DDszzVrZ2TKiYhYjQBiAEi0D7m/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 23, 2026 at 11:51 AM EST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/memfd_luo: missing Fixes trailer for f_pos data race fix
> --
>
> commit 7c995e082fa1c74862a26802cda4ad948fc069a8
> Author: Pasha Tatashin <tatashin@kernel.org>
>
>> mm/memfd_luo: snapshot the file position only at freeze time
>>
>> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
>> KCSAN confirmed races with concurrent lseek() in both
>> memfd_luo_preserve() and memfd_luo_freeze().
>>
>> Drop the redundant snapshot in memfd_luo_preserve(), since
>> memfd_luo_freeze() always saves the position before handover.
>>
>> Userspace can still access the memfd during freeze. Taking f_pos_lock
>> would not exclude all position updates, as sendfile(), splice() and
>> copy_file_range() can update f_pos without taking that lock. Waiting
>> for the lock could also stall kexec behind an ongoing I/O operation.
>>
>> Use data_race(READ_ONCE()) to take a best-effort snapshot without
>> blocking or failing the update. Userspace must quiesce operations
>> that change the file position before freeze if it needs an exact
>> offset.
>>
>> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
>
> [Severity: Low]
> This fixes KCSAN-confirmed f_pos data races originally introduced when
> memfd preservation was added.  Should this include:
>
>   Fixes: b3749f174d68 ("mm: memfd_luo: allow preserving memfd")

I specifically omitted the Fixes tag, as there is no reason to
backport it to stable.

--=20
Pasha

