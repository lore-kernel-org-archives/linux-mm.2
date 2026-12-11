Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47885606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmzgH9Ic
Received: by kanga.kvack.org (Postfix)
	id 6FFF66B06D2; Fri, 11 Dec 2026 06:46:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D77E6B06DB; Fri, 11 Dec 2026 06:46:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C6946B06DD; Fri, 11 Dec 2026 06:46:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 38EAF6B06D2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:46:13 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BFD471209DB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:46:12 +0000 (UTC)
X-FDA: 85531523784.22.FDC5696
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	by imf20.hostedemail.com (Postfix) with ESMTP id C9A441C0003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:46:10 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GmzgH9Ic;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.48 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796989570;
	b=O66f2zBePTeLm2/bo06AG+RxD/3hqmwXnmksSFS9lTEhODCQP6vdWdGYTkKbJ0YHRGjWor
	y1PQk1U1+6I8c4WVchCgsThj8J7xYbE93ienu3PY+Kn5SR+7NOy0XgO00QyU09q7qIiBJD
	pww/FYI1Yqe8LjyfKXBuJJ7jpCmIjiE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796989570;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vkdRi+BIpMqgDNd2OfatmZJmblDmcMlPlQaOzIvS8ps=;
	b=6dhkUi7gtNB8LaEN1B7pCHFQAja2SDJWAJ5HsrJerOdGROBWMA+uUtWWPiTKZbnLFdD8pe
	DLS+I+uNFwoFXE2kSNBoifLSll/uM0qv5r9cOj4HpvV4KfFnYMArHyMZjbRwv7pP7WH8Zz
	2diy0DYIW7G+rCNNc4oLE/N8C4MNS5g=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GmzgH9Ic;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.48 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68025ff7ea2so728720d50.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:46:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989570; cv=none;
        d=google.com; s=arc-20260327;
        b=qCDNrCIR1wGHC6aMDw1fLJkWCSsu+xXLqxsLeEyE4CU+cC6FaFa1S2939W8FKJN7XV
         2CaDFQ5ue2SQgmRPmH0M0mmqd5Pv7A70rqzGKlZ08Bf1/MYca6y+muDOL3FUi+ewa4eT
         E6Q+7ZIt+PhDqJawFmbKKS4r8/gq39loKtPGr1vKyl3DpBRk5K7k0DjVD1TAOUl4Jw/c
         XIfidVtmHlRab6Yxd/N5kgz1swXUJl3gjsSmwXlSi02IhfKxZWSCrXGPB03aBBGMK3RS
         acyknkZq3FUkPmzv4xbUB7LyWlPdXzeBcvcoTwPw3fj5zouFFV8R031KvJb0+RIwRrcT
         3R+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vkdRi+BIpMqgDNd2OfatmZJmblDmcMlPlQaOzIvS8ps=;
        fh=L0P82xJwQW4bGC8z0RZM9LMbEKkmMggWUjvhtKB6Xvg=;
        b=iCNbb0DV0Qxu92U3xapttFXSvbhhFf1DR02zk9vxZY6kAFfQ7/J7if9sVZjUyHuqpH
         kjVeSmL+aMop7ERDUcd986QCeZSm7FktAdHnod2E5iSGsHdDwl4PtWuMqxR7tgq4kbf6
         5PnhuS56VA7IbIXU8Ve3xtYhGBNm4jdKpQTYd53F/dHnKdpzGDlpnaGuZsEvr3S4miFi
         bN77+G0c68Rm1ugU8bqGdbirRYZr9lGfCwWmDqTMirZS+4PuifXhZBBi3rQOksyih6Dd
         +Dx+D1z26KlXf4aCtrAyftSdWdWvcI3L1hIJWhWYAGuaNTwy3akFZhANpMRegMtBsRHD
         cLZw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989570; x=1797594370; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vkdRi+BIpMqgDNd2OfatmZJmblDmcMlPlQaOzIvS8ps=;
        b=GmzgH9Icsff4PBzH/MUrm6PC/ATYrc/0Aqu/eO+soh2EjIjm+/qSLWxfdRpSEEqgBP
         RSr0brhp5N3YiD4/hHNPHNpOSjiX2q/xXxfdzrpT6ejH9UIEOvEbQy8SptwVQd+zPOrl
         6mJKVmXfwrppRowa4d+UE+x9RJ4F7G2Ha1PHj6HXRFI6u0n3qlmmc4i/80OGaTvsmZBF
         bJfZPg2O8+Zj2hQ4TVd2DRq4N14gOgc5ha/vbDHG0UhjZEKmpzqn+kN1q/uhzcGBxdfY
         r/B5MvgdaadZOZSFCJgQRl84oWYDR+GhF6vL868b3LaxQUxAgNQlyUOUdzxAZFCThS8e
         35bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989570; x=1797594370;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkdRi+BIpMqgDNd2OfatmZJmblDmcMlPlQaOzIvS8ps=;
        b=FmnvBT6IYLS54Kxy+R4+/VnWItE+cMPv7uWFybFnNylI5ug+StOhPl4UujDgW/NMQ+
         ZDg6dDoQaCjnN/JUFDcGIwRx84aOxJTRqzNzdVb9MVtlSs5KLxxiW5i/+Typ7fKdlWI4
         1JP2AjU7rCI02IzkMtTZmk6RGBSuOJNVuQqltVi/RpWK9RSlOgEtN6WhotzPQ+QMZ/lK
         UpgZSmHqyFo4fly9fXTl8rwhjyFTB2TK5PQeKKoCijQxRQcI6qEV7XBpluIDWZgljOmp
         0RlToeY5MsYjNe6RWteL1ISSw1bogQhPAMY96xQwl6V2bDvT5w6NGWSoly3b4dpMTXtj
         ZHfA==
X-Forwarded-Encrypted: i=1; AL+hErHmxzkC2IDAUsz8sJyinMALZHMRwoBXTyZgQaxjqby++fBa82IHqPfZkZAGXCDAGzQgnT4/Djw7Jw==@kvack.org
X-Gm-Message-State: AB4q+uGMPi4UHqGAr5U6z0T4nBVw8ZztvfXAchIXA1rm9h/DoX1yH1lj
	V1SsSBuchtDd2RkPAY1xGdyWnSeIg0drVNab2HQXZgkFK1qnxs1a4JKl4dKt9d4b88vbtuhJBkF
	IId9M5OjhUf8dzBXkziWvhp6b+R8bOyA=
X-Gm-Gg: AZFdTZeCuvqSTEf7/zS5y/veQaaoBYCXyQAVrgYtD4s0mUs1NQ7ANPy+yB9sDmq4cTv
	LD/2UNF8VLMhI0dpd78RP66lnASbxxJ5iewg0XlE9maq66Q2WovfHIFGuSXpgyJmGVFEpFwRFly
	2IQzdybVB/TaUE2ZCgswOx2YQDZD5rkNb3GcBlmXOT28PJSr0XwUFXMWgCFqpg3KNsK+DwT8dAr
	3kwFqVT6vw2SsRJqHpGL9EjiKAxufLQkgn8ozjztpzBot7jC3mtt9dTA/TJXxwMq14TpxliBF9J
	NkSAnzf6n8xCinsmfXZ7qLSEACOg7q0uYX4nUXBz0ja2d6Trk7hL2KshEL0echTfttw6+9Av6tp
	Y4/qVhW4JbAqN9JkJ5Q7wRCM3KbZHB3dNpZGkprXHI4gepfiJkPF7xI5TQfoYibfC6ixQRJeJjd
	3g+UC4zyesc3Eo/PR7vrqIqyDmjmOZRUcgrc7h6ma6iaRxh2ZL
X-Received: by 2002:a05:690e:4510:20b0:67d:b299:df5e with SMTP id
 956f58d0204a3-6805010a52bmr759921d50.108.1796989569668; Fri, 11 Dec 2026
 03:46:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com> <axtM4l7aYKZ3sLS5@minisforum>
In-Reply-To: <axtM4l7aYKZ3sLS5@minisforum>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Fri, 11 Dec 2026 20:45:58 +0900
X-Gm-Features: Aa3M54qn8r6e3atR1MDYx3nHPAYDbj_tosWZaUo1UsR8XqdobNRvAfVu3EEMgtI
Message-ID: <CABFDxMEk_QLmqap-hayFxe8CbYin9kp0Pt1-T7dhnvO2cZS46A@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: ibkydqae5q7cq1xqznesppmzht9zmony
X-Rspamd-Queue-Id: C9A441C0003
X-HE-Tag: 1796989570-705379
X-HE-Meta: U2FsdGVkX19xCFJiYsZTMTvOsvkIbYjRQ4bK6BacmFockFFFl6P5gbQkuoIYXnmdUlsnHnTz6wSGCx5QM6zuBEkmYrdIAodIBfRrt0D4T5kpUImjCtWEFXXG7J0k3o3+uUB7MSMi/DtJhESyDSTl6xhYUjM+PcAcrf/eArYSUOME6tRsoom3MzpKG8yQDJAk1oxSLNvJ4f+PsP/WxUjLVT6g3xmh5FiKma72C93OHcP37SKg4Ym0lbYb1bbwIgj8eDQrXdl+aG6zql4pVWtiusFrCYykqSyyETlqnQVVFjrPGeQbgIYE9oKiF7e/21uiYT8rGDWseJ1b4Pw02jsuziSuKU6fe7NNyVdpVzfzr4ddLlYkRm488EN8f5QfVay5MK/2kxzz/BXifduQOVgHI/NwK4dJ6y9vV6UyQ+7U3rghCxBCLhNkLwp1y1nG8oWKgVqmp7J7Wa0uRenO7gs4UixwIBR+R5FosG9liw1K8iedprRAoGOM6RciqMj/oS16XJv1KdVYM+s1KtZHkvfZLV+s1T1CKVdCgPCREWdcFwAheX3i2vXBAwbuopiFRmdxCuoV/c31XCr65jrTSdk/igRAYnAmNyZ0+Mj56xkSxqItg1zH9PLN7BGqjeBhXcSmauPXt0SN80GwsBWbLBUgYq7saBOh9N+m4fc6XTRzR/ISRNOWu++FhOLCTpSdZ1bw4gfyYOXDrGPn4yVkcSPjqdFHY2ReFdo9TsPVKGsXLr4ew9bhCtpJ110QHyUpYHCOSUTKxJXmE4uwdJP+8E54GcgLhbwVebUf/E9UvG1YrXpBAg7R6P/JvJHE/VfhVZTT4r9vjld53qZVdrs3LAt1crWRh13UjyavC1Vi6enob9V9n1PWMfIVzDkAHdh8rlVWfdCiUzN6FZCbYubUm373KTDaobrawl7INSvvOyyh0sg8oB9R1QXdkZIa1qVOeZyB4huzcaBII3EdCH3Qvgd
 ce+6sadd
 1qlyiNtrzao+qaRs0w1njF6NAo32I4jAGh0kkcxg1QZrF5LQxG0PcRwpjJxDzAmfAX354xbnVb0wLvtnCCTTkTGo28eiQcpFTR6z0gNtZ4w0rY1K/Dx1fSbv5SlM/du+M0xyEr1S/mO6n3SVvU1Fb8FxJdXGh6OVndFs6K2coTmM1l8k1/JYorG/Gf7ZtoVQPHc+3yL7uzUMhIB7JVNOCTF1QqYZwdC4v/rj5Lgu2fz4gwMMOlYm59gfdTVQh7Ox2xkqV6EDoTKLti7LEGANeKwTMiRd2ejQb4gp+2s+xDBmT5JYhxwaMCLOu96od61u92cLvIicjKYvZjHqDFye14QYJSoQr9cSl5HdRqHe7QPV6jDIO6fc7NOUMbi7vpv3D8oH5hXjndgSURy3AZ+oJHgtbQ8dXLCK0fabg4LG86wJNcamRHkZ9EgvyJx7a8+UJnfVQMWyqS7fVAegtIJwg1ND0wYFbmCzpe64LZP1Lq8dTfpLgBC6pf2SN5i6Ja6Tck/W5vRp+cMIzzbxn0IGbs+zJiq9BVUIIyyZrB34/e4tatQfcrxEaz/Lv7UkhvVKxiwT5Lis5lzd9gdOko80lPjqLk6eW0g3Xnau9g71AHySwGtfhvHmiXzv5B5huwaur/tTS+Sfv8A3mXMeDtn0F02R3JoHk0eqsazCr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=EC=A0=84 10:13,=
 Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Wed, Dec 09, 2026 at 01:58:10AM +0900, Sang-Heon Jeon wrote:
> > If SLAB_STORE_USER is enabled, the requested size is tracked and
> > kzalloc() zeroes only the requested size.
> >
> > But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> > the requested size up to ksize(p), which might be non-zero even if
> > __GFP_ZERO is set.
> >
> > So factor out realloc_orig_size() from __do_krealloc() and use it in
> > kvrealloc(). Since realloc_orig_size() returns the size of big kmalloc
> > objects, remove the zero handling of orig_size as well.
> >
> > Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> > Suggested-by: Harry Yoo <harry@kernel.org>
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> > ---
>
> We should probably pick this up as part of PR for 7.5-rc1.
> (unlike other patches that are less urgent).
>
> Hmm, apparently my suggestion led to quite an intrusive patch to be
> backported :) Sorry.
>
> v1 looks more appropriate for backporting.
>
> I need more thoughts on how to refactor this and improve readability,
> but let's fix the bug first.
>
> I'll review v1 of this and either pick it up or adjust :)

Cool. I'll keep an eye on that thread too.

> Thank you and sorry for the noise!

With your suggestion, we can now see which is better. So I believe it
was quite worthwhile.

As I replied in another thread, I'll continue working on this after
7.5-rc1. Thanks for reviewing :)

> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon

