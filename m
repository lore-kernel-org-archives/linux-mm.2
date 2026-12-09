Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A84C7606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snnL9YCP
Received: by kanga.kvack.org (Postfix)
	id 0F3466B05B0; Wed,  9 Dec 2026 00:48:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A48D6B05B3; Wed,  9 Dec 2026 00:48:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED55B6B05B4; Wed,  9 Dec 2026 00:48:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BCF5C6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:48:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 170FC1C3531
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:48:51 +0000 (UTC)
X-FDA: 85523365662.07.FEA114B
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2EBB740009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:48:49 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=snnL9YCP;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf11.hostedemail.com: domain of kanishkasolanki456s@gmail.com designates 209.85.128.170 as permitted sender) smtp.mailfrom=kanishkasolanki456s@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796795329;
	b=7VZxcMOfZ3OHeDnKfK/l434MdxdwCS29W8Iuq5cAmXzdrL/orb8EIDBp5s2xCc7f3u2wHI
	1nvLoNcPl6TDYWhYtOuoLC5JjdlYtwti0quVNImaP/LdKbiAbugXgSXHsMYtW+CfdihShJ
	fYPckokR4XRqDAjn1govv41CJfUklxE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796795329;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ln/NIY/lwaONwIskLTxUuFnNLVH4kAjL5i49Xx9LcMo=;
	b=4NCWyzAHu0T9jqFjgcZM9CaotmTu2aCbDXj+mFQ72Wb1r5djzp+WNg0Cv9aP84hv6xLwPz
	GYyG1XxaGrchCLOhFPtTwryTu4gPsg8eFXi9xS7BGkt3wwpWCjsfz4TIE6+hgtj8B4F8w2
	v/QFHtKf1He6rr7Jq3R621ZBW5uGrj8=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=snnL9YCP;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf11.hostedemail.com: domain of kanishkasolanki456s@gmail.com designates 209.85.128.170 as permitted sender) smtp.mailfrom=kanishkasolanki456s@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4f4095a7aso6010247b3.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 21:48:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796795328; cv=none;
        d=google.com; s=arc-20260327;
        b=nWMuGwKmGPkoi+ql9c6yvhN5GabUWgk2LLanyvp02xnfCjR7jil9yjKYzgJqJJc1eL
         WEHRg6ikZ7UBSVEm3RbZKiqDyOLCDpVWpuYANIpd5boG3wZqebmGW5+2X83CRYIaw22G
         swsviSBNinHNu9C2VL35T+PnEWhjeOaOtGp8qMS6eWsHj82WmCWW+1QHBnvFw8pe0xNy
         M8sr0AcBPQajdjK7kbcmqru0z9nfH92fQ585Jo+EwnnIbV640nmc839/I62NygdOgAbG
         ND/NUjGRHfoHqDe9mrBivMWAYduhsamYi14o6IJpAnwUCxrFTwdpWKgeWZ7X/3wIkJcZ
         6D8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ln/NIY/lwaONwIskLTxUuFnNLVH4kAjL5i49Xx9LcMo=;
        fh=s+8yQBydQN0voZOAjpUcZZnm6X88zjOjmJ2+ispoO5U=;
        b=Im5cOL4DWdFJxXuTwyxG2Qi/GiqLtF1AC6QQydP+dWTNMO37VOihLH441N6o0kjLek
         bLLvNRtDdZPwAYaCxW6JP9roVXkOVbW4AELc+v1WSR6qUW0HQV0laFSd/37DeKOJPLCh
         IcTYNahFphMW+DKKN2mHNVamLqYbaBWatEq8OdpYFQ/4SxOsZOuneQezA90m+C9nkJdC
         SJ+yJcRVvhLkay/XZCwoRf37fXgDDlT+wBWDY/+nL1mgg7nlTZHeaDpriaH3qS8DYwWu
         mp36yPVf5HkW1+3tgtVXrvaB7ro3FbXLMh+9bgql+cF7b/00dBL/NLDL6SxfDnj56zoW
         /IjA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795328; x=1797400128; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ln/NIY/lwaONwIskLTxUuFnNLVH4kAjL5i49Xx9LcMo=;
        b=snnL9YCPUhS20nz+TUWFpOUBBD//z0QoTwOmK54S9BF4JBtbBMcwT4G4RerW5DZH3O
         GA3NPrGA0jlbzMQfbOzwDFX6bf+YtaNJO0AYj3S0yHBLERbEn5ElpGioLv3WB8DjLzi8
         3HM6nxuV85ArdDrd4Li11A0f1xFwmZo7UJuH8nQnJ7pdEIT9G21UQCFRp6e/tjeW14j5
         +yt6lDuH6R3AAQu+g8a5Jolx1ydukgzTVIBZ7UGdaWaekZBj6xE/qFWG5/PLViCmOUn5
         8dov7ml6NYJoLGEOmJHNJfTCYrsR2ULhsxMio2VEHDjk+B+gTfRidAt8lhCiDqGIZCu9
         npBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795328; x=1797400128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ln/NIY/lwaONwIskLTxUuFnNLVH4kAjL5i49Xx9LcMo=;
        b=qsH/3fQgN9lIFt+FxlGvdrsPsVq+iahX/SDmCcyS/1Nsil5hQIjrOMeaigXKrpSkFR
         GjHNeUerP06Rjxqgtk2e1stvHVZCoyBPbViCEkpslpCe6NFBWZnMtyyaFM2V8rvhCI3u
         +bOHZ+wmsXNAnSxlm/1mRXhSrE+Va3x+6QcFYs5+oiKvUXQlryg9fynWMbnvJulahEzn
         CEcbmvYVWYEQ8+m3A1u5wAsaCxlVberXakrf4WzElZuY4N74Ng1scCA1oUYWRdnv3MBw
         vC3CaSzrK+TuWCgDB2lwTGtJtQFjEBkiVUKwXNluup9T7kcH29WwXVy39WqzxsEF2kbS
         O5WQ==
X-Forwarded-Encrypted: i=1; AL+hErF/TUljHZTxsm5dKxcer2bgCRMdg3atEiW17p6zhUbEyrlF0l8V8v82nmMP2Mmd4tBjS5JK3XGOSg==@kvack.org
X-Gm-Message-State: APuU4Z9Yi/+0YzTlCj7JzGsTiocmk2Mo1xBruc23N3ufA4pDNsCESP6i
	wVkwSboJlE4gwd3MDIpENiKzFyMdCYC8C1526XA2af9BjzdItXxNRBTob36Rm9JeXuJrwShIcEp
	q/SWsb+2dcWQZyrpH7REsQKRLnJPteWU=
X-Gm-Gg: AZFdTZfhWnUmnnvJexPl1+K36ocXdagJG1FCOdn4rwOsGww7L+YiTTZDHWIZiiUt/hz
	mWWqfwS8VH80jMQYh8CCAMdyxSC3FkbdRyZALO5OuF3svBhJxuLlzfQaYzeLHvMlf42RgY9zmtz
	XiWa1UdZdJXBlgaWzjgxoPPkoOPSnPpZpbgumounH+xwfDHgcim8epXb2totjp9aHPMYIS0gXO/
	8NhxISuPTk7xCtt3HzmW0vc2mSzDlVl/O9U7lMrGhV9XIKfJ6Xtg59dwdR6OyYauMFo8s5DQXTF
	Ft1Anh0eL8YULXst4XMzFQKlZlK2dHVjibRqWDGHld6QV5J9lh/TvcAzvcHvQMgmwFHRZ2ZtNRk
	o/BE0MI5Y4nSUrWk1LzttGlGUkR0nvyzk7cX+G7L7N7H/NJXG0RhT1ExQALqtYGARXL05jA==
X-Received: by 2002:a05:690c:c509:b0:8b5:bc99:860b with SMTP id
 00721157ae682-8b735a6a261mr7745357b3.30.1796795328337; Tue, 08 Dec 2026
 21:48:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207175806.82385-1-kanishkasolanki456s@gmail.com> <axgcEs7KZ0QZhwve@thinkstation>
In-Reply-To: <axgcEs7KZ0QZhwve@thinkstation>
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
Date: Wed, 9 Dec 2026 11:18:37 +0530
X-Gm-Features: Aa3M54oAb_NrKbSt_4-3W666jT2k58VTIu_dQyjCiFRlXZ4Ooru3jrDSZA_VCPc
Message-ID: <CA+khhQv3Q8Zef4kE2MMAPhQa_rVBLw4HNW26twC7_KqiYRkR0Q@mail.gmail.com>
Subject: Re: [PATCH] mm/page_owner: use per-CPU buffer for saving stack traces
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2EBB740009
X-Rspam-User:
X-Stat-Signature: 9kfjakfswwitpa356hryshfsqkai1ogj
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796795329-340693
X-HE-Meta: U2FsdGVkX1+rPCkgodGGNPc6cDpBBgsGBexLGkLUloGA4jd+jo/2Ta646JR02xd4DRDe/Y2iIbbFMC96x/DPqMSRGRbmsRCWoDNQ8O6IJ+PFSaSDGEz3J4edfddPTphosQ0zduTawuxcGD9dSkzDuodXTZN4NH9HajcaH1QAOPb8Ic5z/aF+XPG4yCRSAmFaRQPi4jkOBVgt3gt1ulmWsCl2EB81q+SZWkdQCxHvbDD7FzjQrebISM1tnkKkSMpYH4zKzqfJYj0sQyHqytEsyA/aTwGpzz2s94c0ovt5tQXbYadUkJZGeu06+bgHnXvIeynfMg3/yHr1AoTgLB4/ytsy7iM0eU/Ql6D+x4c5ds105SNqtijyvs42t6ivtF4WhQPxJaf8/XzrzDf5qGUkKcGvyG+uYVGB8yteiEsghAOTsje2E+BgksMFlhhfWzMVWcz3yuP7Svjdasa40jQNwxfOAbr/IN1M7tAf45MKf3EzY3/Uop9YSkTaWxuZyS+P80opJHWCQM/2C1rKNF18Revrs6PjopT+GKpgrZ3Hyx+G+F9PkNQAHhn8Dg/t8n/2RWPMvZcxqLHiDg6mw82RBOLMYFcCdjdKExo/xB80/jnUHh8shr3zceWEH55eM3Wxt6XkhOGQpZfFt//3fGtCjEpf0vXagpNAd1pt/GdCeIAS564GM46ZWgpiH9hdYIfkhocIqbeiJe9Z/rV7TUMYnqur8hWPvkmU1U12HZd1CD/heII8jKsHglq2D8NJff4NcvptIM9ysm4FRBkwO+5ZvNZKErekXrztTU0Upy8d6NPGpEwgIE3GS3ouZMzEoUcSpWbD5Wj50e4Up8Ww+m495g6o11/BARKBqqZDMjeFfIcgLHljaV8zLsy4nMkXyNQlkA/xOG2zuucipSTUEZAvPbdFJwecIrheP7QeQlbbjib9G2n7Pc7WTRoQRQS96BhTHkBOfiEyY21wUj5eO6g
 bdYqfQkJ
 /K79DanZ7EhFRmb7l8f2soJHi0mIMiUMfkMH5QkKG6x1cYT40CfogGtCRrxjAIVyUZ5fkL8qQw6STbmicJc5zfHPEsKtIJzKM8VyHbtM+RV2WB7J/TG5PrLUKyNFSNB6cyMi6Gqhp4WD8+Km74gzoRgOYdJTaxVsgGNt9915tqP4t1LJ5fFX79oMt34lUVhlfuwkvJ4btJzZHjb+8Ko3up60S5W0TA0K4+OML5iEiR6/1y/hX2EpVmql88dybvK6lwqdFFeKFLMybYbFcInppUKxDy3IRLLSnAkE+uqRutXBLSONA0xS6HEL8yx6mwpx73PKIUZfqfJyzav5dWZcWbPwtmymT861aYcSnSa6XN4sc3kuCnjmzRhfj+Kp+jPn34RcQvOdP83m4gv7ORXdpzPZPDfmjJzBmMFOSaLY4HP6ZBiDcfrtK+NBipvZNEfogaarCHCL3YFWVzExMQGU7m5dRQerGetxmK+gsPb+U0lbEyktTNkcfTAJhjyKTjzi1OBk7w+FUf3wH0ApGw0SMcKJnlqVG8+NmfJBhf/3BmumtrKb0Rj2NdFBH9ztv6y7mUq5PJje0CCM8F8MRSeQSzRiLs4WsTAM2ae3jP0vxE0OpxUcRrXr/5Y6YpDh2DAQkFtPrvBnb8FhbpsVAcVnzOmzgarwiPaGUHxqnpNbnzds7/Hrqzd/G6VBHnEB8CGqEqNAe6/v5mWnv/1fxMKP7Pjc9rQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 8:45=E2=80=AFPM Harry Yoo <harry@kernel.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:28:06PM +0530, Kanishka Solanki wrote:
> > Currently, save_stack() allocates an entries[PAGE_OWNER_STACK_DEPTH]
> > array (128 bytes) on the kernel stack on every page allocation and
> > free when page_owner is enabled, increasing stack pressure in deep
> > allocation paths.
>
> I'm not sure it's worth the complexity.
>
> with the fallback it doesn't reduce stack usage in the worst case
> anyway?

Fair point, it makes the worst case scenario slightly deeper too.
Thanks for taking a look, let's drop this patch.

Thanks,
Kanishka

> > Allocate a per-CPU struct page_owner_stack buffer via alloc_percpu()
> > during init_page_owner() and synchronize access with an atomic in_use
> > flag. When page_owner_stack is not yet initialized or the current
> > CPU's buffer is already in use (such as when a task holding it was
> > preempted), fall back to a stack-allocated array via
> > save_stack_fallback() and adjust skipnr so captured stack frames
> > remain aligned.
> >
> > Signed-off-by: Kanishka Solanki  <kanishkasolanki456s@gmail.com>
> > ---
>
> --
> Cheers,
> Harry / Hyeonggon

