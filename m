Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FA91606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9O0ETd8
Received: by kanga.kvack.org (Postfix)
	id 23EF66B05B8; Mon,  7 Dec 2026 04:20:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 215F86B05B9; Mon,  7 Dec 2026 04:20:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 152466B05BA; Mon,  7 Dec 2026 04:20:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D95736B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:20:47 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4AD011A0883
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:20:47 +0000 (UTC)
X-FDA: 85516642134.13.B621C60
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9CEFCA0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:20:45 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M9O0ETd8;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796635245;
	b=JKQnlBAYPXWNyzwSLXTaZBpXmBRUHHzHNNdiVxMlSjJdSA3PpNmcQ9jkWKJnOMYofXSRPT
	+5DM5Crey1adesqfOxbGv+fsHbPB+41hKBoG887jI3LITL/07Q2vc7UtidUfPgLTibsk2g
	Y9DlHM/Csx8p0C1xB0km0mYMXUsLkxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796635245;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h89iEPb9u19fhlLiVpL2AnYa4bHTxcH4SYalHPoBQ34=;
	b=4/SKvMcjPqStY5aU8R3W97D29zFzcWnnZuxGFgO6iKg27BLroFq5tpyrg7xHL5MRidhGRO
	3vgbGqxf82bCjM+WaGEB6aW+Xeab0YeFDUOAjNnWQVRtmSGI12kQVCykgfNHAxO2Yhp1bk
	9uhiN42+MK4lw59sqYU2g4NSqyY2hi4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M9O0ETd8;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18CF061ECB;
	Mon,  7 Dec 2026 09:20:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AFE31F00936;
	Mon,  7 Dec 2026 09:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635244;
	bh=h89iEPb9u19fhlLiVpL2AnYa4bHTxcH4SYalHPoBQ34=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M9O0ETd85FkfU++K6ViCpQBhjOjwkvdQHDc65Y88HRJsRQMyaRutuDiwBEAgP7shD
	 4O33QTOtArg8HFFlIc/01eS/RZUKBZrre3nKryjfJjel9H8ara9PfCNIP69KbwSP5m
	 emp1NOkTROKE3nvXrlfYy2k3YRpD6hva5UAf8gX121BkE6Yq3dii+FlTly3F9SDM6s
	 ca3eKDB76nfLFlH8voGhC0IcuOU6/Emi/X8fB0+7l8M/9rwQjrSYhqjIRolA7MKYRE
	 o+OR3m3vVI5ZsKfzGeqQOSK+UVr3zcpeN4K3ClCEk5z9qnXSznhjZ0osr1QGmn0xYU
	 0Pz4xWvypOchQ==
Date: Mon, 7 Dec 2026 09:20:36 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Yosry Ahmed <yosry@kernel.org>, Usama Arif <usama.arif@linux.dev>, hughd@google.com, 
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	chrisl@kernel.org, kasong@tencent.com, baohua@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, 
	riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-ID: <axZ5bA0h9NEY1TxU@gremlin>
References: <axLYJ4jGuzVBHqZK@gremlin>
 <20261204153215.3310837-1-usama.arif@linux.dev>
 <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
 <c83e5dbd-9649-4133-8d7d-0092928d0572@kernel.org>
 <CAO9r8zNZUt7-Aaw-xjZiGyZP8CNN2DqoKqMQcVciiinN_rEkFg@mail.gmail.com>
 <20261204102652.df9598f8dbd35ebffcab0937@linux-foundation.org>
 <ab64d1bd-02af-4903-95b8-9c1cd00ee96e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ab64d1bd-02af-4903-95b8-9c1cd00ee96e@kernel.org>
X-Stat-Signature: 6i6aj95t39yyzozmjx44uw6ue3zyxz3w
X-Rspam-User:
X-Rspamd-Queue-Id: 9CEFCA0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796635245-330957
X-HE-Meta: U2FsdGVkX19QeQrsG8s79i5DdXEd3ymr8GWX7Gb277RboSKLKxjRUOBZMZRB94qtwNzp4ArkPJ4zG0B1j7Jv6vx+z9xflXAC8epaDNk8CkBLjPHr5MaT4qNsK+NgenaxoOMokyujsrmjJUT0Dymvsh5KIlUKrZEVyNxRdaFmExeO9/+hwmEX3EAQ/5ryS5ZbvrjlzUb7vMTJK+kqa/1XJ4E7xHBuGwajmOE6g1gL3p9kts7mgRO2rOUHqQuNgZzqUPqCdcOO1W+/CjATbgErCFLOkuv1BSw0P3NN2auNrTPa9lkZtBrYPCI5cXEo4AQ10mgsDwuqFDZ8vflhzoP/N3w9N+p0LzwU/ugMO2Awr4ZhXFMfxYhWBpCIsBMPRGHGDMYMhBOzl5J0EqVduTZGSypHnyQGlBdv+gdw4bj20v8pNHAYUbh0MLxM3+cNaOV/GBbeTyGh62FTNmGRfBHco0pIlKTmQwwxKE6w7GCElo7GruMMWSzBn7WkBqPcQzzWj0xp0mW+FEh1sPW7olGBXvm+bmgvN1XdTR2AXk5BzMWHzdfY+7j4aMHO3oHUlEDx61689qRmuI0yoR6/0hbYL5I/zttYkPGTiFE667QX0NftppXsT3Ztn/8+3XRf8JsHUCHB536Wc6dZcyHR17VSbpLEYJ2AJS2jToymQ9gH2lcGXb9znvknqAFhFFVXhAM+WghpgDzK7oH4wVGyMzYqDVqpwMeVYK/xYCZDuVbG+YCfyl97Knvy5l1WrDJILOVuOclGcixxv9MMgMylWdHZRjPTuBWw1pl77fOFhh9bJzIZttrYZ9GaQhl436b6QFn854ZFegfA2EC5ZcAfgKyo5kY727t4UogrMfTIPbsiCiKxX2z+TTEhlv8J+Mgm27KuL0mgB09RRugOMwv7rSUPmYo0N6bKQmZuPdXg35D1a4ukmOPVeOMRIqxFhnONXvd7fxRfTFrHJUup0jqRlmx
 UJ2QbNPf
 U94EcKFSFDw2Ep9v1AVRFX+Wpmo/PgyyoJE+fAhOQ5pRbNa3aX/P7EQGXpUm9CGdSBOVRqd/f8MSOmq/4InDreiy+lQkjJY+30ZkxgMXHwAbfyH+R0PRfT2cWAQsAZhRGdVqUsQH6VK/20D3cCMl1xj35jph+nDHQ/8AGJ6HDujNfw0KtgfOCgKW4M6qXsia0duj6A433LYgv4zipRpSmRbVy4R5IOjyoQVxTo7ub66eGHYoZp4W7V7IrCys4fkKsD6w1t8HMxmARERyQ2bki5k7iDlG0josDdyicIqpInKqUe2KqSonCk6GsXeYv6l9aXdx3FNCHs/XPgssvg0bQmqsw//2oFzvWVrx6yPVkr1+5vTzitZFU72Y2yjVff/mCh3fVrx5uOYLIzJj1ti0TzbXQIRYibJe4nA+yf/rDCPmmsghQR4+DxSdVIVK7QeOBBauQKLF/6OScgPfIW0BBtGCLay3UAdFmficXhHedGQDae/cSm5Tp6vyMi4AcceJWxcplG6/DCtOklAIEQLQgvsns+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 06:19:03PM +0100, David Hildenbrand (Arm) wrote:
> On 12/4/26 19:26, Andrew Morton wrote:
> > On Fri, 4 Dec 2026 09:28:05 -0800 Yosry Ahmed <yosry@kernel.org> wrote:
> >
> >> On Fri, Dec 4, 2026 at 9:23 AM David Hildenbrand (Arm) <david@kernel.org> wrote:
> >>>
> >>>
> >>> Yeah, I'm dropping it again, I didn't realize the dependency.
> >>>
> >>> I only compiled the integration branch that goes into -next, not core/for-next.
> >>>
> >>> So Andrew should just take it.
> >>
> >> Thank you. Is the plan that Andrew will keep taking zswap/zsmalloc
> >> changes in the short-term?
> >
> > As far as I know, yes, until something changes.  Maybe not very
> > "short".
>
> There is a lot of overlap with swap and memory.c, so I can certainly start also
> picking swap stuff in the next cycle. Until we figure out how to route that
> stuff in a better way long-term (and how to better separate it out).

Yeah, we spoke about separating out memory.c before, maybe it's actually worth
doing something like that as a late-merge window thing for 7.5.

That way we can get it done without worrying about conflicts as people have to
rebase for 7.5-rc1 anyway.

Thoughts?

--
Cheers, Lorenzo

