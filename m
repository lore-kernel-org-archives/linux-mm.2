Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4901606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 03:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOjT1V0R
Received: by kanga.kvack.org (Postfix)
	id DD7576B00EF; Wed, 16 Dec 2026 22:06:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D88166B05B3; Wed, 16 Dec 2026 22:06:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C76366B05B4; Wed, 16 Dec 2026 22:06:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5E2976B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:06:01 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D9B4F1201BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:06:00 +0000 (UTC)
X-FDA: 85551985680.28.53DAB19
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf20.hostedemail.com (Postfix) with ESMTP id E53FE1C0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:05:58 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rOjT1V0R;
	spf=pass (imf20.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797476759;
	b=y+65TqjZn0RXy6hS1RqsIujjsq8j4GlAzjjb53MJAgV3RG9iYNFdH9p6bMjmN5uz0BJEKO
	4aPE/oNyRfOJfQNIhOLqHuR0E/Rg0dLrj++XaP1kNLw3MZEKMXymmAGc7hMRkPFirLT2tf
	5IK2qbu1GTyQRa8i8gS2hoWC89FQCoE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797476759;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
	b=uPBWRAB51wvXijK1R8IRETsBUffrMPZ7FCLIfZl+Ma6Ucih19fedregJjpieHx/WTNNcI3
	dNZo4/fZRznHXaa6sS6kOD46Gm7ZNrrcvDK3OtL/x2EPLy/Rof8Ltjlt9xjcQ7m1QOWlPu
	pBzQxz9qtZ/bUUi2GRttNoy5p/7CWLE=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rOjT1V0R;
	spf=pass (imf20.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so5355795e9.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:05:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476757; cv=none;
        d=google.com; s=arc-20260327;
        b=I3CCN5n4upZG62mcnbhhul8SBw3gE3gHBs3McmHsMqY8NXGJAp96q9LzvU+FRA5iwG
         Zwf44IntTM9YGMdaRtwO2FZS6Od5jCFg8FrZXDm5veLkwQ2f2Kd2XO1X9RpsKNtRW60E
         KIyvOWI5ANLU3JyPvCIkk6Hde5WeFq/BNPba7jA5e9nrvnbqcwgujZSD4v+vAJRMenwM
         3LbgaAkEsKk0vwI13fJXaFDuqnQwE5Xj/x38YYXDcvrH6HIpN7Q7vvOb258QlCHJo/z+
         Omr2nUeWrPp4OSUEgRwPRKo5t82MrDcoLZAkiMrLbFStIC5HHIGmSf8zFf69E9eTf65q
         HSsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        fh=KhEtUXclFcGZLmDmt2fj36168uumUc6mqWuzRjTkcCo=;
        b=YzeQkwk1kaBNzUSgbzt93P8rXUilqKCmLcFrzdW/DXQQtwqKxxFcMqFCZTXBJuKvyW
         7+qZ5pmDbIS4kWuiCshFZ0kIpZHiMYZbWQmbv50SLSGCHn9iimJ6VrgH7uqdV9AyRwvD
         sQAlE8tH1lOF1PqjP1mcFetcyjsVwD7rBnc+KeKvmOmiW9DP7uXuU7uFXRGfTnoY1JOE
         Ifjo2nXhhd5zqa9LwtZGDSOGZpjsCMq3YNpxxme0mcQP2CxWi0LW/Eori/IyTRxuxy6q
         X35SziHYYZdByRo4WuehGjxg46unYljXhGzv5mJqEQyogLjggD2zZy5olXIhvjJ9f9bo
         cTXw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476757; x=1798081557; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        b=rOjT1V0RWGa2dsUI8Dw3/gL/eIghnJ4gpMjq9+oU1Fj1Q6ZaJReTVj4WGsiAuZy9++
         fulo5V2Xf3lwx73VQhQ18VnHIL8AiYhpKN3sIH5SrtkyGOTZx0C770Eo0UcmGXQt4O1p
         3hSQse/hiMXGzRi6W43JpA0KEOXLhpN2zKr2wZQj4bpJL5n1wFN391AMF0CYWe6UkCK6
         trEnqzhYg+NuKTOFJCy06w2aP6amgfwoPeUo3Tur2WPOCG3P+cZsW/SJYfe24q1T3UFl
         DHdQd9E+J8pkdwuhycpjmHSXpKo+nKeEoR/BST7i+LoD2LE9eFmyTkojBiNxZDu+CLVA
         52zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476757; x=1798081557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        b=zL3nixjGxZQLn0R+JjlyrtJRaWvs5/zzr8OOj1lROrVqcaRNTxwVEmJBfeO02Hc9om
         F10Z7hN+4mrHmkQaVf9g4WcDxfrNU36sIcQ3ZRVJUo+I+jgVt5wU/ENoGNiwXn/rAbEH
         NspuTAKRsy2jKPrPJeeqG/m+vBebRmWikDZSXGEJdy3DDDc7iKM24ykak0XgsXx1npCH
         NGnt9vQXnTWUZX00Ln1jkDqhINF1blzFXceelwUEwqLc1QB5+ffYgyXvdqzzXT4OFHTT
         MwnDlCsWW+oQDXRsMmF9FjYGiBvUL9vZ3XHIMoOS0IcWhGdLudQzVlb4tVdzRYI3skq5
         9Qsg==
X-Forwarded-Encrypted: i=1; AL+hErGRmmbbcBY5RHeCi6wewm2/cgUOoCKoFUrcYZiYudWJWhJnMb1ZWAnrIUs611H6XpK4nGUxwIf3vw==@kvack.org
X-Gm-Message-State: AB4q+uFSkJAnyx1nPDD6pCd46jtptpJeAvve33WtuWhIEbOSH0/bbD3r
	F+p0t9na35XLrEwaJLqdwzUdq2jvP2SbwsQMMlBMi4RQ8nZQTw0e7IfU18slgfeaP19Y72S54zn
	ff4NuXPJ50DZQEKZuCFMYMHT7W1lUpvE=
X-Gm-Gg: AZFdTZeCt/qTQPj/ps8IxbrYvKbx7CtquaFEyS1gKB69jYn9YT6Cmkc3YcaoAYUPLQN
	1+7iFpgb2BnPLGvgI/qNdVtvyvpfT1XDdViya6K2HxWk5d79X31uZk9f3cBdIom4YgHh9Md4W55
	+Kbea7q93UptzT5CJ/7fiUehr8POuXKY5A1M0Mv/6WDda0scpan36cjzAdeT9UB9RU9rZE3yPGa
	dk9c9da9KiURKzoQtFD/ZiPomuKc7Fcz4iUdBpJM/NHE4GXK6eSIr9U3mzlEbbCgxr61yG/DD4e
	a5qOSwGXgmQv/TYwvMKb2wzSM6ssgq3UZse0rQvoXdZFW8sf/O2Dd7AoZGDjrw4XVj3h8Aeljmv
	YD1oqMeTIGSMMZSCOYyXuNwp9joeW5EIOCeEq2DcRxeF70IG/4mCJz4i+MZAOvfcZY5xOJ4rpQ6
	qG0IB1Pr8cpyFg15Z8skAMBta5+NoVuXYNgpe+IUjb0pSDWy9fEWuReUJEUov4Ja5PH6+DBDj/4
	UU=
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bd9e0f34d1mr8045615e9.4.1797476757510; Wed, 16 Dec 2026
 19:05:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:05:45 +0700
X-Gm-Features: Aa3M54qcwK0jh82s9ZflO65m4xYyth6t-2IhWZAgupP_LtnGbsXhtBlIfL4p2EI
Message-ID: <CAKEwX=MmGF3-QwOuTfdozJ_i_i-4=dG1+fkBMznvjktEjq2GMw@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 8jf5pz7ixhgru8in6fuajootesujcsuu
X-Rspam-User:
X-Rspamd-Queue-Id: E53FE1C0013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797476758-321560
X-HE-Meta: U2FsdGVkX1+ERWWILZOMIzaJRUw2VVEGzIhovJtksFntY+yviOtA4/niF02G6JKmhhOLtq9dyNE6OPcpF/zRTFTTeZpQMhHcxU2otTMb+HrwzJnSEI19dYitlkQoVxuaKdQfF8ogzJ7WwB2zzt4Ntuz4IqYqonsCX7Zh2H+qPw+/W9gAbIpK4gsgnGcurPLTaDb5wn6lB8jPYISwgm3w9SfcbkbW5tFspyK2PEF95A9wL6fbloXVvIIXUuX2rj+CRFrGmshmdLMUgWYwkU9ZmTSg1TPHDfN/R4JypSrbfUVTL8KtFnXPyE0p0eV/zXFirW04kvPJIju8yeMPJD7jRNQrNAKvRg2/IvL6SFZvgZiOQ5YEyEsa96R5XhR/GkPbNYefwr0I7bJCzCNr6Q+2PIjxQJ0wV9H3kCrSY7/TABwh2tdoOiedqN7Pe8j6Xj8TbcXHNbe9gY8P/92Nza8kWLKhwAiUNECSJwuiqsipVHaMirVjh5rMMT+XSuIWkQAI/imChK3DsVqYzvAWJtFF66yt3H6b0pYVI8ayzYKQSf5oKogGyoGb3Yevfjx8QOTXvJZA3NvKUNsmEsxVV9LQ4NMC5ziZhLdKZ09DkmXqvhPqs4JuoSnWEtcD4d7VIRSNtntf8MzgPqoLXNqgQ2Rj7vdq/OQaFx8jwmpomXMigdgVdKOvYqqHA9r/ghbrL20qZS9GEzvSUduNBaMvxPPlXj3UuUiDMdgolD2F/iqRopvx42rKk7pbJ8989Pf7ncW+NZ68BP1MK10MGtStcRsV8vvYcDfxFfx21VzdRKTE2cOBUFAT9ADiXSHrS9Hr7TlTlO5sT6wDrXW9n7ofB1ooqhhmhITLg0DJT5r9oSBnhu2oyGWa6Wh8cr7/YSi7ubH3Vt4/abOKO/mYfcVOnMuJ5M51hXkC2ETud1tdyNULv1JM/OLHolS0aE4Vr5zTXuLB+BFHaEUb1iEo5O5VTj4
 hxXnGzaf
 Gfb96DGEYTTQChp4x7rO2SXfMRnObjhc5x/6J40oix3LuppaeiksJTYWO4iQZZt8mWPgPxF7kGEqFoGHFDRGR6VlqjnyQ8FnxVCIsqEVqXznfaLoBnhJtR95hG0NPJ7XjHHHe+VCk1ga+kHDugOtbdjRDC7BeE8XwqLbAuLs4SBozQrno1qBx/qJ3eg2VOjiDKEeJOlxc17D/UWkwH2xN7b/fZWox58NLQyLf+sZwZkVWg/nUbMZYOSOkEeup4ORba1G6AbLFexC6x+vyWT8UjxH7Z8rvkSclhLz7M5g+rudsp2Ks7VNcvY9d+kO2uIO9EUkj34i8NB2szUNE0tL2lnJXK7oCdbom+fl/RBhZ6tQT5e8dutQ/qhMiAnO3zJ4QFcy+WPeoZoQqIrKacuAqFNUWx55I/vlfpxAtxRNhWqC6c7+698unGEjXtkE7dx8ROWz/98gBlG4xnWX6OJ4Ua2czWa1ZlesfX0imcznHSIE4cCHwNDJbpwaL7Zk93eiK7bRmU1g62VSEAJGtUipTWIwWWEWhFnIUKKPL9QHdumqFPr+tY3W/RUf5gyALAQAk9bDYyQPVqZGsYpN7wW89s6wAYiIrMW6Euq8/tlFK7BHhnhqH3Z9sSF3i0zuOr9z/2GCMFYkbVcBDBkpyHGIxBLMhQSlLN75T0+NxH7BC2+BJEgE8zul9ZGNwMp0jTbqUFtIO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 3:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
>  The batching framework established in this series allows us to make lock=
ing and
>  bulk-processing improvements in each stage of zswap_store(). One of the =
ideas
>  that has shown very promising results is to replace zsmalloc with SLUB
>  compressed caches and an RFC will be submitted separately for this idea,=
 that
>  directly optimizes zswap_update_entries(), where compressed buffers can =
be
>  binned based on size and bulk allocated from SLUB.


BTW, I'm *extremely* skeptical of this. SLUB might be more efficient
short-term, which looks nice on your benchmark, but on long-running
system it's really bad if you can't migrate compressed memory.

We've NACK-ed past allocators based on this criteria.

Also "binned based on size and bulk allocated from SLUB" raises all
sort of red flags to me. This sounds highly data-dependent, which will
be problematic with synthetic benchmarks...

